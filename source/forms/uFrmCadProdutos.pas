unit uFrmCadProdutos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, System.UITypes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask,
  Vcl.DBCtrls, Data.DB, Vcl.Grids, Vcl.DBGrids, Datasnap.DBClient, uDmProdutos,
  Vcl.ComCtrls;

type
  TFrmCadProdutos = class(TForm)
    pnPrincipal: TPanel;
    btIncluir: TButton;
    btEditar: TButton;
    btExcluir: TButton;
    grdProdutos: TDBGrid;
    btSalvar: TButton;
    edtCodigo: TDBEdit;
    lblCodigo: TLabel;
    lblNome: TLabel;
    lblDescricao: TLabel;
    lblPreco: TLabel;
    edtNome: TDBEdit;
    edtDescricao: TDBEdit;
    edtPreco: TDBEdit;
    btCancelar: TButton;
    procedure btIncluirClick(Sender: TObject);
    procedure btEditarClick(Sender: TObject);
    procedure btExcluirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure grdProdutosCellClick(Column: TColumn);
    procedure edtPrecoExit(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
  private
    { Private declarations }
    FStatusForm: Integer;

    procedure HabilitarCampos;
    procedure DesabilitarCampos;
    procedure LimparCampos;
    procedure CarregarProdutos;
  public
    { Public declarations }
  end;

var
  FrmCadProdutos: TFrmCadProdutos;

implementation

{$R *.dfm}

procedure TFrmCadProdutos.btEditarClick(Sender: TObject);
begin
  if edtCodigo.Text = '' then
  begin
    ShowMessage('Selecione um produto no grid.');
    Exit;
  end;

  HabilitarCampos;

  btSalvar.Enabled := True;
  btIncluir.Enabled := False;
  btExcluir.Enabled := False;
  btCancelar.Enabled := True;

  FStatusForm := 2;
end;

procedure TFrmCadProdutos.btExcluirClick(Sender: TObject);
begin
  if edtCodigo.Text = '' then
  begin
    ShowMessage('Selecione um produto no grid.');
    Exit;
  end;

  if MessageDlg('Deseja realmente excluir este produto?',
     mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    dmProdutos.qryProdutos.Close;
    dmProdutos.qryProdutos.SQL.Text :=
      'DELETE FROM PRODUTOS WHERE ID = :ID';
    dmProdutos.qryProdutos.ParamByName('ID').AsInteger :=
      StrToInt(edtCodigo.Text);
    dmProdutos.qryProdutos.ExecSQL;

    ShowMessage('Produto excluído!');

    CarregarProdutos;
    LimparCampos;
  end;
end;

procedure TFrmCadProdutos.btIncluirClick(Sender: TObject);
begin
  LimparCampos;
  HabilitarCampos;

  edtNome.SetFocus;

  btSalvar.Enabled := True;
  btEditar.Enabled := False;
  btExcluir.Enabled := False;
  btCancelar.Enabled := True;

  FStatusForm := 1;

  dmProdutos.cdsProdutos.Close;
  dmProdutos.cdsProdutos.Open;

  dmProdutos.cdsProdutos.EmptyDataSet;
end;

procedure TFrmCadProdutos.btCancelarClick(Sender: TObject);
begin
  LimparCampos;
  CarregarProdutos;
  DesabilitarCampos;

  btSalvar.Enabled := False;
  btIncluir.Enabled := True;
  btEditar.Enabled := False;
  btExcluir.Enabled := False;
end;

procedure TFrmCadProdutos.btSalvarClick(Sender: TObject);
begin
  if Trim(edtNome.Text) = '' then
  begin
    ShowMessage('Informe o nome do produto.');
    edtNome.SetFocus;
    Exit;
  end;

  if Trim(edtDescricao.Text) = '' then
  begin
    ShowMessage('Informe a descrição do produto.');
    edtDescricao.SetFocus;
    Exit;
  end;

  if StrToFloatDef(edtPreco.Text, 0) <= 0 then
  begin
    ShowMessage('Informe um preço válido.');
    edtPreco.SetFocus;
    Exit;
  end;

  if FStatusForm = 1 then  // INCLUSÃO
  begin
    dmProdutos.qryProdutos.Close;
    dmProdutos.qryProdutos.SQL.Text :=
      'INSERT INTO PRODUTOS (NOME, DESCRICAO, PRECO) ' +
      'VALUES (:NOME, :DESCRICAO, :PRECO)';
  end
  else              // EDIÇÃO
  begin
    dmProdutos.qryProdutos.Close;
    dmProdutos.qryProdutos.SQL.Text :=
      'UPDATE PRODUTOS SET NOME = :NOME, ' +
      'DESCRICAO = :DESCRICAO, PRECO = :PRECO ' +
      'WHERE ID = :ID';
    dmProdutos.qryProdutos.ParamByName('ID').AsInteger :=
      StrToInt(edtCodigo.Text);
  end;

  dmProdutos.qryProdutos.ParamByName('NOME').AsString := edtNome.Text;
  dmProdutos.qryProdutos.ParamByName('DESCRICAO').AsString := edtDescricao.Text;
  dmProdutos.qryProdutos.ParamByName('PRECO').AsFloat := StrToFloat(edtPreco.Text);
  dmProdutos.qryProdutos.ExecSQL;

  ShowMessage('Produto salvo com sucesso!');

  CarregarProdutos;
  DesabilitarCampos;

  btSalvar.Enabled := False;
  btIncluir.Enabled := True;
  btEditar.Enabled := False;
  btExcluir.Enabled := False;
  btCancelar.Enabled := False;
end;

procedure TFrmCadProdutos.CarregarProdutos;
begin
  dmProdutos.qryProdutos.Close;
  dmProdutos.qryProdutos.SQL.Text := 'SELECT * FROM PRODUTOS ORDER BY ID';
  dmProdutos.qryProdutos.Open;

  dmProdutos.cdsProdutos.Close;
  dmProdutos.cdsProdutos.Open;
end;

procedure TFrmCadProdutos.DesabilitarCampos;
begin
  lblNome.Enabled      := False;
  lblDescricao.Enabled := False;
  lblPreco.Enabled     := False;
  edtCodigo.Enabled    := False;
  edtNome.Enabled      := False;
  edtDescricao.Enabled := False;
  edtPreco.Enabled     := False;
end;

procedure TFrmCadProdutos.edtPrecoExit(Sender: TObject);
begin
  btSalvar.SetFocus;
end;

procedure TFrmCadProdutos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if dmProdutos.cdsProdutos.ChangeCount > 0 then
    dmProdutos.cdsProdutos.ApplyUpdates(0);
end;

procedure TFrmCadProdutos.FormShow(Sender: TObject);
begin
  FStatusForm := 0;
  btSalvar.Enabled := False;
  btExcluir.Enabled := False;
  btEditar.Enabled := False;
  btCancelar.Enabled := False;

  DesabilitarCampos;
  CarregarProdutos;
  LimparCampos;

  grdProdutos.SelectedRows.Clear;
end;

procedure TFrmCadProdutos.grdProdutosCellClick(Column: TColumn);
begin
  btEditar.Enabled   := not dmProdutos.qryProdutos.IsEmpty;
  btExcluir.Enabled  := not dmProdutos.qryProdutos.IsEmpty;
  btCancelar.Enabled := False;


  if not dmProdutos.qryProdutos.IsEmpty then
  begin
    edtCodigo.Text    := dmProdutos.qryProdutos.FieldByName('ID').AsString;
    edtNome.Text      := dmProdutos.qryProdutos.FieldByName('NOME').AsString;
    edtDescricao.Text := dmProdutos.qryProdutos.FieldByName('DESCRICAO').AsString;
    edtPreco.Text     := dmProdutos.qryProdutos.FieldByName('PRECO').AsString;
  end;
end;

procedure TFrmCadProdutos.HabilitarCampos;
begin
  lblNome.Enabled      := True;
  lblDescricao.Enabled := True;
  lblPreco.Enabled     := True;
  edtNome.Enabled      := True;
  edtDescricao.Enabled := True;
  edtPreco.Enabled     := True;
end;

procedure TFrmCadProdutos.LimparCampos;
begin
  edtCodigo.Clear;
  edtNome.Clear;
  edtDescricao.Clear;
  edtPreco.Clear;
end;

end.

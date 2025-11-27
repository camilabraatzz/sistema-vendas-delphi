unit uFrmVendas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids, Data.DB,
  Datasnap.DBClient, uDmVendas, ACBrCEP, ACBrBase, ACBrSocket;

type
  TFrmVendas = class(TForm)
    pnlDados: TPanel;
    lblCliente: TLabel;
    edtCliente: TEdit;
    lblCEP: TLabel;
    edtCEP: TEdit;
    btnBuscarCEP: TButton;
    lblEndereco: TLabel;
    edtEndereco: TEdit;
    edtNumero: TEdit;
    lblNumero: TLabel;
    edtBairro: TEdit;
    lblBairro: TLabel;
    edtCidade: TEdit;
    lblCidade: TLabel;
    edtUF: TEdit;
    lblUF: TLabel;

    pnlProdutos: TPanel;
    lblProdutos: TLabel;
    btnBuscarProduto: TButton;
    lblQtd: TLabel;
    edtQtd: TEdit;
    btnAdicionarProduto: TButton;
    btnRemoverProduto: TButton;
    pnlProdutosVenda: TPanel;
    lblProdutosVenda: TLabel;

    pnlRodape: TPanel;
    lblTotal: TLabel;
    edtTotal: TEdit;
    btnFinalizar: TButton;
    btnCancelar: TButton;
    ACBrCEP: TACBrCEP;
    edtProduto: TEdit;
    grdProdutos: TDBGrid;

    procedure FormShow(Sender: TObject);
    procedure btnBuscarProdutoClick(Sender: TObject);
    procedure btnAdicionarProdutoClick(Sender: TObject);
    procedure btnRemoverProdutoClick(Sender: TObject);
    procedure CalcularTotal;
    procedure btnFinalizarClick(Sender: TObject);
    procedure btnBuscarCEPClick(Sender: TObject);
    procedure ACBrCEPBuscaEfetuada(Sender: TObject);

    procedure LimparCampos;
    procedure SalvarVenda;

  private
    FProdutoID: Integer;
    FProdutoNome: string;
    FProdutoPreco: Double;
    FTotalVenda: Double;

  public
    { Public declarations }
  end;

var
  FrmVendas: TFrmVendas;

implementation

uses
  uFrmBuscaProduto;

{$R *.dfm}

procedure TFrmVendas.FormShow(Sender: TObject);
begin
  FProdutoID := 0;
  FProdutoNome := '';
  FProdutoPreco := 0;
  FTotalVenda := 0;

  LimparCampos;
end;

procedure TFrmVendas.LimparCampos;
begin
  edtCliente.Text := '';
  edtCEP.Text := '';
  edtEndereco.Text := '';
  edtNumero.Text := '';
  edtBairro.Text := '';
  edtCidade.Text := '';
  edtUF.Text := '';

  edtProduto.Text := '';
  edtQtd.Text := '';
  edtTotal.Text := '';
end;

procedure TFrmVendas.SalvarVenda;
var
  NovoIDVenda: Integer;
begin
  try
    if not dmVendas.cdsVendas.Active then
      dmVendas.cdsVendas.CreateDataSet;

    dmVendas.cdsVendas.Append;
    dmVendas.cdsVendas.FieldByName('CLIENTE_NOME').AsString := edtCliente.Text;
    dmVendas.cdsVendas.FieldByName('CEP').AsString := edtCEP.Text;
    dmVendas.cdsVendas.FieldByName('RUA').AsString := edtEndereco.Text;
    dmVendas.cdsVendas.FieldByName('NUMERO').AsString := edtNumero.Text;
    dmVendas.cdsVendas.FieldByName('BAIRRO').AsString := edtBairro.Text;
    dmVendas.cdsVendas.FieldByName('CIDADE').AsString := edtCidade.Text;
    dmVendas.cdsVendas.FieldByName('ESTADO').AsString := edtUF.Text;
    dmVendas.cdsVendas.FieldByName('VALOR_TOTAL').AsFloat := FTotalVenda;
    dmVendas.cdsVendas.Post;

    dmVendas.cdsVendas.ApplyUpdates(0);

    dmVendas.cdsVendas.Close;
    dmVendas.cdsVendas.Open;

    NovoIDVenda := dmVendas.cdsVendas.FieldByName('ID').AsInteger;

    dmVendas.cdsVendasItens.First;
    while not dmVendas.cdsVendasItens.Eof do
    begin
      dmVendas.cdsVendasItens.Edit;
      dmVendas.cdsVendasItens.FieldByName('ID_VENDA').AsInteger := NovoIDVenda;
      dmVendas.cdsVendasItens.Post;
      dmVendas.cdsVendasItens.Next;
    end;
  finally
    dmVendas.cdsVendasItens.ApplyUpdates(0);
    dmVendas.cdsVendasItens.Close;
  end;

  LimparCampos;
end;

procedure TFrmVendas.btnBuscarProdutoClick(Sender: TObject);
begin
  FrmBuscaProduto := TFrmBuscaProduto.Create(Self);
  try
    if FrmBuscaProduto.ShowModal = mrOk then
    begin
      FProdutoID    := FrmBuscaProduto.FCodigoProduto;
      FProdutoNome  := FrmBuscaProduto.FNomeProduto;
      FProdutoPreco := FrmBuscaProduto.FPrecoProduto;

      edtProduto.Text := FProdutoID.ToString + ' - ' + FProdutoNome;
    end;
  finally
    FrmBuscaProduto.Free;
  end;
end;

procedure TFrmVendas.ACBrCEPBuscaEfetuada(Sender: TObject);
var
   i : integer;
begin
  for I := 0 to ACBrCEP.Enderecos.Count -1 do
  begin
    edtCEP.Text      := ACBrCEP.Enderecos[i].CEP;
    edtEndereco.Text := ACBrCEP.Enderecos[i].Logradouro;
    edtCidade.Text   := ACBrCEP.Enderecos[i].Municipio;
    edtUF.Text       := ACBrCEP.Enderecos[i].UF;
    edtBairro.Text   := ACBrCEP.Enderecos[i].Bairro;
  end;
end;

procedure TFrmVendas.btnAdicionarProdutoClick(Sender: TObject);
var
  Qtd: Integer;
begin
  Qtd := StrToIntDef(edtQtd.Text, 0);

  if FProdutoID = 0 then
  begin
    ShowMessage('Selecione um produto antes de adicionar.');
    Exit;
  end;

  if Qtd = 0 then
  begin
    ShowMessage('Informe uma quantidade antes de adicionar.');
    Exit;
  end;

  if not dmVendas.cdsVendasItens.Active then
    dmVendas.cdsVendasItens.CreateDataSet;

  dmVendas.cdsVendasItens.Append;
  dmVendas.cdsVendasItens.FieldByName('ID_PRODUTO').AsInteger := FProdutoID;
  dmVendas.cdsVendasItens.FieldByName('NOME_PRODUTO').AsString := FProdutoNome;
  dmVendas.cdsVendasItens.FieldByName('QUANTIDADE').AsInteger := Qtd;
  dmVendas.cdsVendasItens.FieldByName('PRECO_UNITARIO').AsFloat := FProdutoPreco;
  dmVendas.cdsVendasItens.FieldByName('VALOR_TOTAL').AsFloat := FProdutoPreco * Qtd;
  dmVendas.cdsVendasItens.Post;

  CalcularTotal;

  FProdutoID := 0;
  FProdutoNome := '';
  FProdutoPreco := 0;
end;

procedure TFrmVendas.btnRemoverProdutoClick(Sender: TObject);
begin
  if not dmVendas.cdsVendasItens.IsEmpty then
  begin
    dmVendas.cdsVendasItens.Delete;

    edtProduto.Text := '';
    edtQtd.Text := '' ;

    CalcularTotal;
  end;
end;

procedure TFrmVendas.CalcularTotal;
begin
  FTotalVenda := 0;

  dmVendas.cdsVendasItens.DisableControls;
  try
    dmVendas.cdsVendasItens.First;
    while not dmVendas.cdsVendasItens.Eof do
    begin
      FTotalVenda := FTotalVenda + dmVendas.cdsVendasItens.FieldByName('VALOR_TOTAL').AsFloat;
      dmVendas.cdsVendasItens.Next;
    end;
  finally
    dmVendas.cdsVendasItens.EnableControls;
  end;

  edtTotal.Text := FormatFloat('0.00', FTotalVenda);
end;

procedure TFrmVendas.btnFinalizarClick(Sender: TObject);
begin
  if edtCliente.Text = '' then
  begin
    ShowMessage('Informe o nome do cliente.');
    Exit;
  end;

  if dmVendas.cdsVendasItens.IsEmpty then
  begin
    ShowMessage('Nenhum item foi adicionado à venda.');
    Exit;
  end;

  SalvarVenda;
  ShowMessage('Venda finalizada com sucesso!');
end;

procedure TFrmVendas.btnBuscarCEPClick(Sender: TObject);
begin
  ACBrCEP.BuscarPorCEP(edtCEP.Text);
end;

end.

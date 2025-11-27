unit uFrmBuscaProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids, uDmProdutos;

type
  TFrmBuscaProduto = class(TForm)
    grdProdutos: TDBGrid;
    procedure FormShow(Sender: TObject);
    procedure grdProdutosCellClick(Column: TColumn);
  private
    { Private declarations }
  public
    { Public declarations }
    FCodigoProduto: Integer;
    FNomeProduto: String;
    FPrecoProduto: Double;
  end;

var
  FrmBuscaProduto: TFrmBuscaProduto;

implementation

{$R *.dfm}

procedure TFrmBuscaProduto.FormShow(Sender: TObject);
begin
  FCodigoProduto := 0;
  FNomeProduto   := '';
  FPrecoProduto  := 0;
  dmProdutos.qryProdutos.Close;

  dmProdutos.qryProdutos.SQL.Text := 'SELECT * FROM PRODUTOS ORDER BY ID';
  dmProdutos.qryProdutos.Open;

  dmProdutos.cdsProdutos.Close;
  dmProdutos.cdsProdutos.Open;
end;

procedure TFrmBuscaProduto.grdProdutosCellClick(Column: TColumn);
begin
  FCodigoProduto := dmProdutos.qryProdutos.FieldByName('ID').AsInteger;
  FNomeProduto   := dmProdutos.qryProdutos.FieldByName('NOME').AsString;
  FPrecoProduto  := dmProdutos.qryProdutos.FieldByName('PRECO').AsFloat;

  ModalResult := mrOk;
end;

end.

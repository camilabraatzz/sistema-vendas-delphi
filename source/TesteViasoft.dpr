program TesteViasoft;

uses
  Vcl.Forms,
  uFrmPrincipal in 'forms\uFrmPrincipal.pas' {FrmPrincipal},
  uDmConexao in 'data\uDmConexao.pas' {dmConexao: TDataModule},
  uVenda in 'model\uVenda.pas',
  uFrmCadProdutos in 'forms\uFrmCadProdutos.pas' {FrmCadProdutos},
  uDmProdutos in 'data\uDmProdutos.pas' {dmProdutos: TDataModule},
  uDmVendas in 'data\uDmVendas.pas' {dmVendas: TDataModule},
  uProduto in 'model\uProduto.pas',
  uFrmBuscaProduto in 'forms\uFrmBuscaProduto.pas' {FrmBuscaProduto},
  uFrmVendas in 'forms\uFrmVendas.pas' {Form1},
  uRelVendas in 'util\uRelVendas.pas' {FrmRelVendas};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmPrincipal, FrmPrincipal);
  Application.CreateForm(TdmConexao, dmConexao);
  Application.CreateForm(TFrmCadProdutos, FrmCadProdutos);
  Application.CreateForm(TdmProdutos, dmProdutos);
  Application.CreateForm(TFrmVendas, FrmVendas);
  Application.CreateForm(TdmVendas, dmVendas);
  Application.CreateForm(TFrmBuscaProduto, FrmBuscaProduto);
  Application.CreateForm(TFrmRelVendas, FrmRelVendas);
  Application.Run;
end.

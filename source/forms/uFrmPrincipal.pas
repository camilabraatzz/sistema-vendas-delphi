unit uFrmPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Menus;

type
  TFrmPrincipal = class(TForm)
    pnPrincipal: TPanel;
    MainMenu1: TMainMenu;
    mmCadastros: TMenuItem;
    mmOperacoes: TMenuItem;
    mmRelatorios: TMenuItem;
    mmAjuda: TMenuItem;
    cadProdutos: TMenuItem;
    opVendas: TMenuItem;
    relVendas: TMenuItem;
    actFechar: TMenuItem;
    procedure cadProdutosClick(Sender: TObject);
    procedure opVendasClick(Sender: TObject);
    procedure relVendasClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPrincipal: TFrmPrincipal;

implementation

uses
  uFrmCadProdutos, uFrmVendas, uRelVendas;

{$R *.dfm}

procedure TFrmPrincipal.cadProdutosClick(Sender: TObject);
begin
  FrmCadProdutos.ShowModal;
end;

procedure TFrmPrincipal.opVendasClick(Sender: TObject);
begin
  FrmVendas.ShowModal;
end;

procedure TFrmPrincipal.relVendasClick(Sender: TObject);
begin
  FrmRelVendas.ShowModal;
end;

end.

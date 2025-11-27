unit uDmProdutos;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Datasnap.DBClient,
  Datasnap.Provider, Data.DB, Data.SqlExpr;

type
  TdmProdutos = class(TDataModule)
    qryProdutos: TSQLQuery;
    dsProdutos: TDataSource;
    dspProdutos: TDataSetProvider;
    cdsProdutos: TClientDataSet;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmProdutos: TdmProdutos;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

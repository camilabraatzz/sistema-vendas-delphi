unit uDmVendas;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmVendas = class(TDataModule)
    qryVendas: TSQLQuery;
    qryVendasItens: TSQLQuery;
    dspVendas: TDataSetProvider;
    dspVendasItens: TDataSetProvider;
    cdsVendasItens: TClientDataSet;
    dsVendas: TDataSource;
    dsVendasItens: TDataSource;
    cdsVendas: TClientDataSet;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmVendas: TdmVendas;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

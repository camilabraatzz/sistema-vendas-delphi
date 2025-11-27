unit uRelVendas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.FMTBcd, Data.DB, Data.SqlExpr,
  ppDB, ppDBPipe, ppComm, ppRelatv, ppProd, ppClass, ppReport, ppBands, ppCache,
  ppDesignLayer, ppParameter, Datasnap.DBClient, Datasnap.Provider, ppCtrls,
  ppPrnabl, uDmConexao, daDataView, daQueryDataView, daDBExpress, ppModule,
  daDataModule, Vcl.ComCtrls, Vcl.StdCtrls;

type
  TFrmRelVendas = class(TForm)
    plVendasItens: TppDBPipeline;
    qryVendasItens: TSQLQuery;
    dsVendasItens: TDataSource;
    rptRelVendas: TppReport;
    ppParameterList1: TppParameterList;
    ppDesignLayers1: TppDesignLayers;
    ppDesignLayer1: TppDesignLayer;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    dspVendasItens: TDataSetProvider;
    cdsVendasItens: TClientDataSet;
    plVendas: TppDBPipeline;
    qryVendas: TSQLQuery;
    dsVendas: TDataSource;
    dspVendas: TDataSetProvider;
    cdsVendas: TClientDataSet;
    edtDataInicial: TDateTimePicker;
    edtDataFinal: TDateTimePicker;
    edtIdVenda: TEdit;
    edtCliente: TEdit;
    edtCidade: TEdit;
    btnGerar: TButton;
    lblDataIni: TLabel;
    lblDataFin: TLabel;
    lblCodVenda: TLabel;
    lblCliente: TLabel;
    lblCidade: TLabel;
    qryVendasItensID: TIntegerField;
    qryVendasItensID_VENDA: TIntegerField;
    qryVendasItensID_PRODUTO: TIntegerField;
    qryVendasItensPRODUTO: TWideStringField;
    qryVendasItensQUANTIDADE: TFMTBCDField;
    qryVendasItensPRECO_UNITARIO: TFMTBCDField;
    qryVendasItensTOTAL_ITEM: TFMTBCDField;
    cdsVendasItensID: TIntegerField;
    cdsVendasItensID_VENDA: TIntegerField;
    cdsVendasItensID_PRODUTO: TIntegerField;
    cdsVendasItensPRODUTO: TWideStringField;
    cdsVendasItensQUANTIDADE: TFMTBCDField;
    cdsVendasItensPRECO_UNITARIO: TFMTBCDField;
    cdsVendasItensTOTAL_ITEM: TFMTBCDField;
    ppLabel10: TppLabel;
    ppDBText1: TppDBText;
    ppLabel11: TppLabel;
    ppDBText11: TppDBText;
    ppLabel12: TppLabel;
    ppDBText12: TppDBText;
    ppLabel13: TppLabel;
    ppDBText13: TppDBText;
    ppLabel14: TppLabel;
    ppDBText14: TppDBText;
    ppLabel6: TppLabel;
    ppDBText7: TppDBText;
    ppHeaderBand1: TppHeaderBand;
    ppLabel1: TppLabel;
    ppDBText2: TppDBText;
    ppLabel2: TppLabel;
    ppDBText3: TppDBText;
    ppLabel3: TppLabel;
    ppDBText4: TppDBText;
    ppLabel4: TppLabel;
    ppDBText5: TppDBText;
    ppLabel5: TppLabel;
    ppDBText6: TppDBText;
    ppLabel7: TppLabel;
    ppDBText8: TppDBText;
    ppLabel8: TppLabel;
    ppDBText9: TppDBText;
    ppLabel9: TppLabel;
    ppDBText10: TppDBText;
    procedure btnGerarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure AplicarFiltros;
  end;

var
  FrmRelVendas: TFrmRelVendas;

implementation

{$R *.dfm}

procedure TFrmRelVendas.AplicarFiltros;
begin
  qryVendas.Close;
  qryVendas.ParamByName('DATA_INI').AsDate := edtDataInicial.Date;
  qryVendas.ParamByName('DATA_FIM').AsDate := edtDataFinal.Date;
  qryVendas.ParamByName('ID_VENDA').AsInteger := StrToIntDef(edtIdVenda.Text, 0);
  qryVendas.ParamByName('CLIENTE').AsString := edtCliente.Text;
  qryVendas.ParamByName('CIDADE').AsString := edtCidade.Text;
  qryVendas.Open;

  qryVendasItens.ParamByName('ID_VENDA').AsInteger :=
    qryVendas.FieldByName('ID_VENDA').AsInteger;

  qryVendasItens.Open;

  cdsVendas.Close;
  cdsVendas.Open;

  cdsVendasItens.Close;
  cdsVendasItens.Open;
end;

procedure TFrmRelVendas.btnGerarClick(Sender: TObject);
begin
  rptRelVendas.Print;
end;

end.

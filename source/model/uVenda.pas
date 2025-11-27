unit uVenda;

interface

uses
  System.Generics.Collections, Data.DB, System.JSON;

type
  TVendaItem = class
  private
    FCodVendaItem: Integer;
    FCodVenda: Integer;
    FCodProduto: Integer;
    FNomeProduto: string;
    FQuantidade: Double;
    FPrecoUnitario: Currency;
    FValorTotal: Currency;
  public
    property CodVendaItem: Integer read FCodVendaItem write FCodVendaItem;
    property CodVenda: Integer read FCodVenda write FCodVenda;
    property CodProduto: Integer read FCodProduto write FCodProduto;
    property NomeProduto: string read FNomeProduto write FNomeProduto;
    property Quantidade: Double read FQuantidade write FQuantidade;
    property PrecoUnitario: Currency read FPrecoUnitario write FPrecoUnitario;
    property ValorTotal: Currency read FValorTotal write FValorTotal;

    constructor Create; overload;
    destructor Destroy; override;
    function ParaJSON: TJSONObject;
  end;

  TVenda = class
  private
    FCodigo: Integer;
    FDataVenda: TDateTime;
    FNomeCliente: string;
    FCEP: string;
    FLogradouro: string;
    FNumero: string;
    FBairro: string;
    FCidade: string;
    FEstado: string;
    FValorTotal: Currency;
    FItens: TObjectList<TVendaItem>;
  public
    constructor Create; overload;
    destructor Destroy; override;

    property Codigo: Integer read FCodigo write FCodigo;
    property DataVenda: TDateTime read FDataVenda write FDataVenda;
    property NomeCliente: string read FNomeCliente write FNomeCliente;
    property CEP: string read FCEP write FCEP;
    property Logradouro: string read FLogradouro write FLogradouro;
    property Numero: string read FNumero write FNumero;
    property Bairro: string read FBairro write FBairro;
    property Cidade: string read FCidade write FCidade;
    property Estado: string read FEstado write FEstado;
    property ValorTotal: Currency read FValorTotal write FValorTotal;
    property Itens: TObjectList<TVendaItem> read FItens;

    procedure DataSetParaObjeto(ADadosVenda: TDataSet; ADadosItens: TDataSet);

    function ParaJSON: TJSONObject;
  end;
implementation

uses
  System.SysUtils;

{ TVendaItem }

constructor TVendaItem.Create;
begin
  inherited Create;
  FCodVendaItem := 0;
  FCodVenda := 0;
  FCodProduto := 0;
  FNomeProduto := '';
  FQuantidade := 0;
  FPrecoUnitario := 0;
  FValorTotal := 0;
end;

function TVendaItem.ParaJSON: TJSONObject;
begin
  Result := TJSONObject.Create;
  Result.AddPair('codigo_venda_item', TJSONNumber.Create(FCodVendaItem));
  Result.AddPair('codigo_produto', TJSONNumber.Create(FCodProduto));
  Result.AddPair('nome_produto', FNomeProduto);
  Result.AddPair('quantidade', TJSONNumber.Create(FQuantidade));
  Result.AddPair('preco_unitario', TJSONNumber.Create(FPrecoUnitario));
  Result.AddPair('valor_total', TJSONNumber.Create(FValorTotal));
end;

destructor TVendaItem.Destroy;
begin
   //
  inherited;
end;

{ TVenda }

constructor TVenda.Create;
begin
inherited Create;
  FCodigo := 0;
  FDataVenda := Now;
  FNomeCliente := '';
  FCEP := '';
  FLogradouro := '';
  FNumero := '';
  FBairro := '';
  FCidade := '';
  FEstado := '';
  FValorTotal := 0;
  FItens := TObjectList<TVendaItem>.Create(True);
end;

procedure TVenda.DataSetParaObjeto(ADadosVenda, ADadosItens: TDataSet);
var
  item: TVendaItem;
begin
  if (ADadosVenda = nil) then Exit;
  if not ADadosVenda.Active then ADadosVenda.Open;
  if ADadosVenda.IsEmpty then Exit;

  // Cabeçalho
  FCodigo := ADadosVenda.FieldByName('ID').AsInteger;
  FDataVenda := ADadosVenda.FieldByName('DATA_VENDA').AsDateTime;
  FNomeCliente := ADadosVenda.FieldByName('NOME_CLIENTE').AsString;
  FCEP := ADadosVenda.FieldByName('CEP').AsString;
  FLogradouro := ADadosVenda.FieldByName('LOGRADOURO').AsString;
  FNumero := ADadosVenda.FieldByName('NUMERO').AsString;
  FBairro := ADadosVenda.FieldByName('BAIRRO').AsString;
  FCidade := ADadosVenda.FieldByName('CIDADE').AsString;
  FEstado := ADadosVenda.FieldByName('ESTADO').AsString;
  FValorTotal := ADadosVenda.FieldByName('VALOR_TOTAL').AsCurrency;

  // Itens
  FItens.Clear;
  if (ADadosItens <> nil) then
  begin
    if not ADadosItens.Active then ADadosItens.Open;
    ADadosItens.First;
    while not ADadosItens.Eof do
    begin
      item := TVendaItem.Create;
      if ADadosItens.FieldDefs.IndexOf('ID') >= 0 then
        item.FCodVendaItem := ADadosItens.FieldByName('ID').AsInteger;
      item.FCodProduto := ADadosItens.FieldByName('ID_PRODUTO').AsInteger;
      if ADadosItens.FieldDefs.IndexOf('NOME') >= 0 then
        item.NomeProduto := ADadosItens.FieldByName('NOME').AsString
      else if ADadosItens.FieldDefs.IndexOf('NOME_PRODUTO') >= 0 then
        item.NomeProduto := ADadosItens.FieldByName('NOME_PRODUTO').AsString
      else
        item.NomeProduto := '';
      item.Quantidade := ADadosItens.FieldByName('QUANTIDADE').AsFloat;
      item.PrecoUnitario := ADadosItens.FieldByName('PRECO_UNITARIO').AsCurrency;
      item.ValorTotal := ADadosItens.FieldByName('VALOR_TOTAL').AsCurrency;
      FItens.Add(item);
      ADadosItens.Next;
    end;
  end;
end;

destructor TVenda.Destroy;
begin
  FItens.Free;
  inherited;
end;

function TVenda.ParaJSON: TJSONObject;
var
  arr: TJSONArray;
  i: Integer;
begin
  Result := TJSONObject.Create;
  Result.AddPair('codigo', TJSONNumber.Create(FCodigo));
  Result.AddPair('data_venda', TJSONString.Create(FormatDateTime('yyyy-mm-dd hh:nn:ss', FDataVenda)));
  Result.AddPair('nome_cliente', FNomeCliente);
  Result.AddPair('cep', FCEP);
  Result.AddPair('logradouro', FLogradouro);
  Result.AddPair('numero', FNumero);
  Result.AddPair('bairro', FBairro);
  Result.AddPair('cidade', FCidade);
  Result.AddPair('estado', FEstado);
  Result.AddPair('valor_total', TJSONNumber.Create(FValorTotal));

  arr := TJSONArray.Create;
  for i := 0 to FItens.Count - 1 do
    arr.AddElement(FItens[i].ParaJSON);
  Result.AddPair('itens', arr);
end;

end.

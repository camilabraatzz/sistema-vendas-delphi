unit uProduto;

interface

uses
  System.SysUtils;

  type
  TProduto = class
  private
    FCodigo: Integer;
    FNome: string;
    FDescricao: string;
    FPreco: Currency;
  public
    property Codigo: Integer read FCodigo write FCodigo;
    property Nome: string read FNome write FNome;
    property Descricao: string read FDescricao write FDescricao;
    property Preco: Currency read FPreco write FPreco;

    constructor Create; overload;
  end;

implementation

{ TProduto }

constructor TProduto.Create;
begin
  inherited Create;
  FCodigo := 0;
  FNome := '';
  FDescricao := '';
  FPreco := 0;
end;

end.

object FrmVendas: TFrmVendas
  Left = 0
  Top = 0
  Caption = 'Registro de Vendas'
  ClientHeight = 620
  ClientWidth = 834
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 13
  object pnlDados: TPanel
    Left = 0
    Top = 0
    Width = 834
    Height = 166
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object lblCliente: TLabel
      Left = 16
      Top = 40
      Width = 36
      Height = 13
      Caption = 'Cliente'
    end
    object lblCEP: TLabel
      Left = 16
      Top = 72
      Width = 19
      Height = 13
      Caption = 'CEP'
    end
    object lblEndereco: TLabel
      Left = 16
      Top = 100
      Width = 48
      Height = 13
      Caption = 'Endere'#231'o'
    end
    object lblNumero: TLabel
      Left = 398
      Top = 107
      Width = 41
      Height = 13
      Caption = 'N'#250'mero'
    end
    object lblBairro: TLabel
      Left = 548
      Top = 107
      Width = 31
      Height = 13
      Caption = 'Bairro'
    end
    object lblCidade: TLabel
      Left = 16
      Top = 142
      Width = 36
      Height = 13
      Caption = 'Cidade'
    end
    object lblUF: TLabel
      Left = 314
      Top = 142
      Width = 14
      Height = 13
      Caption = 'UF'
    end
    object edtCliente: TEdit
      Left = 88
      Top = 37
      Width = 300
      Height = 21
      TabOrder = 0
    end
    object edtCEP: TEdit
      Left = 88
      Top = 69
      Width = 100
      Height = 21
      TabOrder = 1
    end
    object btnBuscarCEP: TButton
      Left = 198
      Top = 68
      Width = 100
      Height = 25
      Caption = 'Buscar CEP'
      TabOrder = 2
      OnClick = btnBuscarCEPClick
    end
    object edtEndereco: TEdit
      Left = 88
      Top = 104
      Width = 300
      Height = 21
      TabOrder = 3
    end
    object edtNumero: TEdit
      Left = 458
      Top = 104
      Width = 80
      Height = 21
      TabOrder = 4
    end
    object edtBairro: TEdit
      Left = 598
      Top = 104
      Width = 200
      Height = 21
      TabOrder = 5
    end
    object edtUF: TEdit
      Left = 348
      Top = 139
      Width = 40
      Height = 21
      TabOrder = 7
    end
    object edtCidade: TEdit
      Left = 88
      Top = 139
      Width = 185
      Height = 21
      TabOrder = 6
    end
  end
  object pnlProdutos: TPanel
    Left = 0
    Top = 166
    Width = 834
    Height = 64
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitTop = 161
    object lblProdutos: TLabel
      Left = 8
      Top = 11
      Width = 47
      Height = 13
      Caption = 'Produtos'
    end
    object lblQtd: TLabel
      Left = 331
      Top = 33
      Width = 61
      Height = 13
      Caption = 'Quantidade'
    end
    object Label1: TLabel
      Left = 117
      Top = 33
      Width = 42
      Height = 13
      Caption = 'Produto'
    end
    object btnBuscarProduto: TButton
      Left = 6
      Top = 30
      Width = 105
      Height = 25
      Caption = 'Buscar Produto'
      TabOrder = 0
      OnClick = btnBuscarProdutoClick
    end
    object edtQtd: TEdit
      Left = 398
      Top = 32
      Width = 50
      Height = 21
      TabOrder = 1
    end
    object btnAdicionarProduto: TButton
      Left = 475
      Top = 30
      Width = 104
      Height = 25
      Caption = 'Adicionar Produto'
      TabOrder = 2
      OnClick = btnAdicionarProdutoClick
    end
    object btnRemoverProduto: TButton
      Left = 596
      Top = 30
      Width = 102
      Height = 25
      Caption = 'Remover Produto'
      TabOrder = 3
      OnClick = btnRemoverProdutoClick
    end
    object edtProduto: TEdit
      Left = 165
      Top = 33
      Width = 147
      Height = 21
      ReadOnly = True
      TabOrder = 4
    end
  end
  object pnlProdutosVenda: TPanel
    Left = 0
    Top = 230
    Width = 834
    Height = 390
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitTop = 225
    ExplicitHeight = 395
    object lblProdutosVenda: TLabel
      Left = 8
      Top = 6
      Width = 76
      Height = 13
      Caption = 'Itens da Venda'
    end
    object grdProdutos: TDBGrid
      Left = 0
      Top = 25
      Width = 834
      Height = 365
      Align = alBottom
      DataSource = dmVendas.dsVendasItens
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'ID_PRODUTO'
          ReadOnly = True
          Title.Caption = 'C'#243'digo'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NOME_PRODUTO'
          Title.Caption = 'Produto'
          Width = 181
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'QUANTIDADE'
          Title.Caption = 'Quantidade'
          Width = 97
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PRECO_UNITARIO'
          Title.Caption = 'Valor Unit'#225'rio'
          Width = 133
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VALOR_TOTAL'
          Title.Caption = 'Valor Total'
          Width = 122
          Visible = True
        end>
    end
  end
  object pnlRodape: TPanel
    Left = 8
    Top = 550
    Width = 804
    Height = 60
    BevelOuter = bvNone
    TabOrder = 3
    object lblTotal: TLabel
      Left = 8
      Top = 10
      Width = 75
      Height = 13
      Caption = 'Total da Venda'
    end
    object edtTotal: TEdit
      Left = 100
      Top = 7
      Width = 120
      Height = 21
      ReadOnly = True
      TabOrder = 0
      Text = '0,00'
    end
    object btnFinalizar: TButton
      Left = 600
      Top = 7
      Width = 90
      Height = 40
      Caption = 'Finalizar'
      TabOrder = 1
      OnClick = btnFinalizarClick
    end
    object btnCancelar: TButton
      Left = 700
      Top = 7
      Width = 90
      Height = 40
      Caption = 'Cancelar'
      TabOrder = 2
    end
  end
  object ACBrCEP: TACBrCEP
    ProxyPort = '8080'
    ContentsEncodingCompress = []
    NivelLog = 0
    WebService = wsRepublicaVirtual
    PesquisarIBGE = True
    OnBuscaEfetuada = ACBrCEPBuscaEfetuada
    Left = 496
    Top = 40
  end
end

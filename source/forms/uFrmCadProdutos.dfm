object FrmCadProdutos: TFrmCadProdutos
  Left = 0
  Top = 0
  Caption = 'Cadastro de Produtos'
  ClientHeight = 515
  ClientWidth = 687
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesigned
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnPrincipal: TPanel
    Left = 0
    Top = 0
    Width = 687
    Height = 216
    Align = alTop
    BevelOuter = bvNone
    ParentBackground = False
    TabOrder = 0
    object lblCodigo: TLabel
      Left = 16
      Top = 65
      Width = 69
      Height = 15
      Caption = 'C'#243'digo:.........'
      Enabled = False
    end
    object lblNome: TLabel
      Left = 16
      Top = 105
      Width = 81
      Height = 15
      Caption = 'Nome:...............'
    end
    object lblDescricao: TLabel
      Left = 16
      Top = 145
      Width = 69
      Height = 15
      Caption = 'Descri'#231#227'o:.....'
    end
    object lblPreco: TLabel
      Left = 16
      Top = 185
      Width = 69
      Height = 15
      Caption = 'Pre'#231'o:............'
    end
    object btIncluir: TButton
      Left = 16
      Top = 17
      Width = 75
      Height = 25
      Caption = 'Incluir'
      TabOrder = 0
      OnClick = btIncluirClick
    end
    object btEditar: TButton
      Left = 104
      Top = 17
      Width = 75
      Height = 25
      Caption = 'Editar'
      TabOrder = 1
      OnClick = btEditarClick
    end
    object btExcluir: TButton
      Left = 192
      Top = 17
      Width = 75
      Height = 25
      Caption = 'Excluir'
      TabOrder = 2
      OnClick = btExcluirClick
    end
    object btSalvar: TButton
      Left = 280
      Top = 17
      Width = 75
      Height = 25
      Caption = 'Salvar'
      TabOrder = 3
      OnClick = btSalvarClick
    end
    object edtCodigo: TDBEdit
      Left = 76
      Top = 57
      Width = 121
      Height = 23
      DataField = 'ID'
      DataSource = dmProdutos.dsProdutos
      Enabled = False
      ReadOnly = True
      TabOrder = 4
    end
    object edtNome: TDBEdit
      Left = 76
      Top = 97
      Width = 367
      Height = 23
      DataField = 'NOME'
      DataSource = dmProdutos.dsProdutos
      TabOrder = 5
    end
    object edtDescricao: TDBEdit
      Left = 76
      Top = 137
      Width = 367
      Height = 23
      DataField = 'DESCRICAO'
      DataSource = dmProdutos.dsProdutos
      TabOrder = 6
    end
    object edtPreco: TDBEdit
      Left = 76
      Top = 177
      Width = 121
      Height = 23
      DataField = 'PRECO'
      DataSource = dmProdutos.dsProdutos
      TabOrder = 7
      OnExit = edtPrecoExit
    end
    object btCancelar: TButton
      Left = 368
      Top = 17
      Width = 75
      Height = 25
      Caption = 'Cancelar'
      TabOrder = 8
      OnClick = btCancelarClick
    end
  end
  object grdProdutos: TDBGrid
    Left = 0
    Top = 216
    Width = 687
    Height = 299
    Align = alClient
    DataSource = dmProdutos.dsProdutos
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnCellClick = grdProdutosCellClick
    Columns = <
      item
        Expanded = False
        FieldName = 'ID'
        Title.Caption = 'C'#243'digo'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NOME'
        Title.Caption = 'Nome'
        Width = 85
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DESCRICAO'
        Title.Caption = 'Descri'#231#227'o'
        Width = 228
        Visible = True
      end
      item
        Alignment = taRightJustify
        Expanded = False
        FieldName = 'PRECO'
        Title.Caption = 'Pre'#231'o'
        Visible = True
      end>
  end
end

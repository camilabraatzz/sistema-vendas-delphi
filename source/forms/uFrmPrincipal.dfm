object FrmPrincipal: TFrmPrincipal
  Left = 0
  Top = 0
  Caption = 'Teste Viasoft'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  WindowState = wsMaximized
  TextHeight = 15
  object pnPrincipal: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 441
    Align = alClient
    TabOrder = 0
  end
  object MainMenu1: TMainMenu
    Left = 568
    Top = 16
    object mmCadastros: TMenuItem
      Caption = 'Cadastros'
      object cadProdutos: TMenuItem
        Caption = 'Produtos'
        OnClick = cadProdutosClick
      end
    end
    object mmOperacoes: TMenuItem
      Caption = 'Opera'#231#245'es'
      object opVendas: TMenuItem
        Caption = 'Vendas'
        OnClick = opVendasClick
      end
    end
    object mmRelatorios: TMenuItem
      Caption = 'Relat'#243'rios'
      object relVendas: TMenuItem
        Caption = 'Relat'#243'rio de Vendas'
        OnClick = relVendasClick
      end
    end
    object mmAjuda: TMenuItem
      Caption = 'Ajuda'
      object actFechar: TMenuItem
        Caption = 'Fechar'
      end
    end
  end
end

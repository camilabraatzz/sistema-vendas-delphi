object FrmRelVendas: TFrmRelVendas
  Left = 0
  Top = 0
  Caption = 'Relat'#243'rio de Vendas'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object lblDataIni: TLabel
    Left = 8
    Top = 48
    Width = 58
    Height = 15
    Caption = 'Data Inicial'
  end
  object lblDataFin: TLabel
    Left = 214
    Top = 48
    Width = 52
    Height = 15
    Caption = 'Data Final'
  end
  object lblCodVenda: TLabel
    Left = 8
    Top = 91
    Width = 90
    Height = 15
    Caption = 'C'#243'digo da Venda'
  end
  object lblCliente: TLabel
    Left = 8
    Top = 144
    Width = 37
    Height = 15
    Caption = 'Cliente'
  end
  object lblCidade: TLabel
    Left = 8
    Top = 192
    Width = 37
    Height = 15
    Caption = 'Cidade'
  end
  object edtDataInicial: TDateTimePicker
    Left = 72
    Top = 40
    Width = 89
    Height = 23
    Date = 45987.000000000000000000
    Time = 0.996019490739854500
    TabOrder = 0
  end
  object edtDataFinal: TDateTimePicker
    Left = 272
    Top = 40
    Width = 89
    Height = 23
    Date = 45987.000000000000000000
    Time = 0.996019490739854500
    TabOrder = 1
  end
  object edtIdVenda: TEdit
    Left = 104
    Top = 88
    Width = 257
    Height = 23
    TabOrder = 2
  end
  object edtCliente: TEdit
    Left = 51
    Top = 141
    Width = 310
    Height = 23
    TabOrder = 3
  end
  object edtCidade: TEdit
    Left = 51
    Top = 189
    Width = 310
    Height = 23
    TabOrder = 4
  end
  object btnGerar: TButton
    Left = 256
    Top = 240
    Width = 105
    Height = 25
    Caption = 'Gerar relat'#243'rio'
    TabOrder = 5
    OnClick = btnGerarClick
  end
  object plVendasItens: TppDBPipeline
    DataSource = dsVendas
    OpenDataSource = False
    AutoCreateFields = False
    UserName = 'plVendasItens'
    Left = 536
    Top = 88
    MasterDataPipelineName = 'plVendas'
    object plVendasItensppField1: TppField
      Alignment = taRightJustify
      FieldAlias = 'ID'
      FieldName = 'ID'
      FieldLength = 0
      DataType = dtInteger
      DisplayWidth = 10
      Position = 0
    end
    object plVendasItensppField2: TppField
      Alignment = taRightJustify
      FieldAlias = 'ID_VENDA'
      FieldName = 'ID_VENDA'
      FieldLength = 0
      DataType = dtInteger
      DisplayWidth = 10
      Position = 1
    end
    object plVendasItensppField3: TppField
      Alignment = taRightJustify
      FieldAlias = 'ID_PRODUTO'
      FieldName = 'ID_PRODUTO'
      FieldLength = 0
      DataType = dtInteger
      DisplayWidth = 10
      Position = 2
    end
    object plVendasItensppField4: TppField
      FieldAlias = 'PRODUTO'
      FieldName = 'PRODUTO'
      FieldLength = 100
      DisplayWidth = 100
      Position = 3
    end
    object plVendasItensppField5: TppField
      Alignment = taRightJustify
      FieldAlias = 'QUANTIDADE'
      FieldName = 'QUANTIDADE'
      FieldLength = 2
      DataType = dtDouble
      DisplayWidth = 21
      Position = 4
    end
    object plVendasItensppField6: TppField
      Alignment = taRightJustify
      FieldAlias = 'PRECO_UNITARIO'
      FieldName = 'PRECO_UNITARIO'
      FieldLength = 2
      DataType = dtDouble
      DisplayWidth = 21
      Position = 5
    end
    object plVendasItensppField7: TppField
      Alignment = taRightJustify
      FieldAlias = 'TOTAL_ITEM'
      FieldName = 'TOTAL_ITEM'
      FieldLength = 4
      DataType = dtDouble
      DisplayWidth = 21
      Position = 6
    end
  end
  object qryVendasItens: TSQLQuery
    DataSource = dsVendas
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'ID_VENDA'
        ParamType = ptInput
      end>
    SQL.Strings = (
      'SELECT'
      '  I.ID,'
      '  I.ID_VENDA,'
      '  I.ID_PRODUTO,'
      '  P.NOME AS PRODUTO,'
      '  I.QUANTIDADE,'
      '  I.PRECO_UNITARIO,'
      '  (I.QUANTIDADE * I.PRECO_UNITARIO) AS TOTAL_ITEM'
      'FROM VENDAS_ITENS I'
      'JOIN PRODUTOS P ON P.ID = I.ID_PRODUTO'
      'WHERE I.ID_VENDA = :ID_VENDA')
    SQLConnection = dmConexao.SQLConnection
    Left = 536
    Top = 152
    object qryVendasItensID: TIntegerField
      FieldName = 'ID'
      Required = True
    end
    object qryVendasItensID_VENDA: TIntegerField
      FieldName = 'ID_VENDA'
      Required = True
    end
    object qryVendasItensID_PRODUTO: TIntegerField
      FieldName = 'ID_PRODUTO'
      Required = True
    end
    object qryVendasItensPRODUTO: TWideStringField
      FieldName = 'PRODUTO'
      Required = True
      FixedChar = True
      Size = 100
    end
    object qryVendasItensQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      Required = True
      Precision = 20
      Size = 2
    end
    object qryVendasItensPRECO_UNITARIO: TFMTBCDField
      FieldName = 'PRECO_UNITARIO'
      Required = True
      Precision = 20
      Size = 2
    end
    object qryVendasItensTOTAL_ITEM: TFMTBCDField
      FieldName = 'TOTAL_ITEM'
      Precision = 20
      Size = 4
    end
  end
  object dsVendasItens: TDataSource
    AutoEdit = False
    DataSet = cdsVendasItens
    Left = 536
    Top = 216
  end
  object rptRelVendas: TppReport
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 297000
    PrinterSetup.mmPaperWidth = 210000
    PrinterSetup.PaperSize = 9
    Template.FileName = 'C:\workspace\teste-viasoft\source\util\RelVendas.rtm'
    ArchiveFileName = '($MyDocuments)\ReportArchive.raf'
    DeviceType = 'Screen'
    DefaultFileDeviceType = 'PDF'
    EmailSettings.ReportFormat = 'PDF'
    EmailSettings.ConnectionSettings.MailService = 'SMTP'
    EmailSettings.ConnectionSettings.WebMail.GmailSettings.OAuth2.AuthStorage = [oasAccessToken, oasRefreshToken, oasEncryptTokens]
    EmailSettings.ConnectionSettings.WebMail.GmailSettings.OAuth2.RedirectURI = 'http://localhost'
    EmailSettings.ConnectionSettings.WebMail.GmailSettings.OAuth2.RedirectPort = 0
    EmailSettings.ConnectionSettings.WebMail.GmailSettings.OAuth2.RefreshTokenLifeSpan = 365
    EmailSettings.ConnectionSettings.WebMail.Outlook365Settings.OAuth2.AuthStorage = [oasAccessToken, oasRefreshToken, oasEncryptTokens]
    EmailSettings.ConnectionSettings.WebMail.Outlook365Settings.OAuth2.RedirectURI = 'http://localhost'
    EmailSettings.ConnectionSettings.WebMail.Outlook365Settings.OAuth2.RedirectPort = 0
    EmailSettings.ConnectionSettings.WebMail.Outlook365Settings.OAuth2.RefreshTokenLifeSpan = 365
    EmailSettings.ConnectionSettings.EnableMultiPlugin = False
    EmailSettings.ConnectionSettings.ConnectionStatusInfo = [csiStatusBar]
    LanguageID = 'Default'
    OpenFile = False
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = True
    OutlineSettings.Visible = True
    ThumbnailSettings.Enabled = True
    ThumbnailSettings.Visible = True
    ThumbnailSettings.DeadSpace = 30
    ThumbnailSettings.PageHighlight.Width = 3
    ThumbnailSettings.ThumbnailSize = tsSmall
    PDFSettings.EmbedFontOptions = [efUseSubset]
    PDFSettings.EncryptSettings.AllowCopy = True
    PDFSettings.EncryptSettings.AllowInteract = True
    PDFSettings.EncryptSettings.AllowModify = True
    PDFSettings.EncryptSettings.AllowPrint = True
    PDFSettings.EncryptSettings.AllowExtract = True
    PDFSettings.EncryptSettings.AllowAssemble = True
    PDFSettings.EncryptSettings.AllowQualityPrint = True
    PDFSettings.EncryptSettings.Enabled = False
    PDFSettings.EncryptSettings.KeyLength = kl40Bit
    PDFSettings.EncryptSettings.EncryptionType = etRC4
    PDFSettings.DigitalSignatureSettings.SignPDF = False
    PDFSettings.FontEncoding = feAnsi
    PDFSettings.ImageCompressionLevel = 25
    PDFSettings.PDFAFormat = pafNone
    PDFSettings.Layers = False
    PDFSettings.Outline = False
    PreviewFormSettings.PageBorder.mmPadding = 0
    RTFSettings.AppName = 'ReportBuilder'
    RTFSettings.Author = 'ReportBuilder'
    RTFSettings.DefaultFont.Charset = DEFAULT_CHARSET
    RTFSettings.DefaultFont.Color = clWindowText
    RTFSettings.DefaultFont.Height = -13
    RTFSettings.DefaultFont.Name = 'Arial'
    RTFSettings.DefaultFont.Style = []
    RTFSettings.Title = 'Report'
    TextFileName = '($MyDocuments)\Report.pdf'
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    XLSSettings.AppName = 'ReportBuilder'
    XLSSettings.Author = 'ReportBuilder'
    XLSSettings.Subject = 'Report'
    XLSSettings.Title = 'Report'
    XLSSettings.WorksheetName = 'Report'
    CloudDriveSettings.DropBoxSettings.OAuth2.AuthStorage = [oasAccessToken, oasRefreshToken, oasEncryptTokens]
    CloudDriveSettings.DropBoxSettings.OAuth2.RedirectURI = 'http://localhost'
    CloudDriveSettings.DropBoxSettings.OAuth2.RedirectPort = 0
    CloudDriveSettings.DropBoxSettings.OAuth2.RefreshTokenLifeSpan = 365
    CloudDriveSettings.DropBoxSettings.DirectorySupport = True
    CloudDriveSettings.DropBoxSettings.SharedResources = True
    CloudDriveSettings.GoogleDriveSettings.OAuth2.AuthStorage = [oasAccessToken, oasRefreshToken, oasEncryptTokens]
    CloudDriveSettings.GoogleDriveSettings.OAuth2.RedirectURI = 'http://localhost'
    CloudDriveSettings.GoogleDriveSettings.OAuth2.RedirectPort = 0
    CloudDriveSettings.GoogleDriveSettings.OAuth2.RefreshTokenLifeSpan = 365
    CloudDriveSettings.GoogleDriveSettings.DirectorySupport = False
    CloudDriveSettings.GoogleDriveSettings.SharedResources = False
    CloudDriveSettings.OneDriveSettings.OAuth2.AuthStorage = [oasAccessToken, oasRefreshToken, oasEncryptTokens]
    CloudDriveSettings.OneDriveSettings.OAuth2.RedirectURI = 'http://localhost'
    CloudDriveSettings.OneDriveSettings.OAuth2.RedirectPort = 0
    CloudDriveSettings.OneDriveSettings.OAuth2.RefreshTokenLifeSpan = 365
    CloudDriveSettings.OneDriveSettings.DirectorySupport = True
    CloudDriveSettings.OneDriveSettings.SharedResources = True
    Left = 480
    Top = 32
    Version = '23.02'
    mmColumnWidth = 0
    object ppHeaderBand1: TppHeaderBand
      Border.mmPadding = 0
      mmBottomOffset = 0
      mmHeight = 51858
      mmPrintPosition = 0
      object ppLabel1: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label1'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'CEP:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4763
        mmLeft = 8996
        mmTop = 25665
        mmWidth = 16140
        BandType = 0
        LayerName = Foreground
      end
      object ppDBText2: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText2'
        Border.mmPadding = 0
        DataField = 'CEP'
        DataPipeline = plVendas
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'plVendas'
        mmHeight = 4763
        mmLeft = 26988
        mmTop = 25665
        mmWidth = 32808
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel2: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label2'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'Estado:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4763
        mmLeft = 122238
        mmTop = 43392
        mmWidth = 17463
        BandType = 0
        LayerName = Foreground
      end
      object ppDBText3: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText3'
        Border.mmPadding = 0
        DataField = 'ESTADO'
        DataPipeline = plVendas
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'plVendas'
        mmHeight = 4763
        mmLeft = 142082
        mmTop = 43392
        mmWidth = 21696
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel3: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label3'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'Cidade:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4763
        mmLeft = 8996
        mmTop = 43392
        mmWidth = 16140
        BandType = 0
        LayerName = Foreground
      end
      object ppDBText4: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText4'
        Border.mmPadding = 0
        DataField = 'CIDADE'
        DataPipeline = plVendas
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'plVendas'
        mmHeight = 4763
        mmLeft = 26988
        mmTop = 43392
        mmWidth = 93134
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel4: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label4'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'N'#250'mero:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4763
        mmLeft = 122238
        mmTop = 33867
        mmWidth = 17463
        BandType = 0
        LayerName = Foreground
      end
      object ppDBText5: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText5'
        Border.mmPadding = 0
        DataField = 'NUMERO'
        DataPipeline = plVendas
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'plVendas'
        mmHeight = 4763
        mmLeft = 142082
        mmTop = 33867
        mmWidth = 21696
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel5: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label5'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'Rua'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4763
        mmLeft = 8996
        mmTop = 33867
        mmWidth = 16140
        BandType = 0
        LayerName = Foreground
      end
      object ppDBText6: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText6'
        Border.mmPadding = 0
        DataField = 'RUA'
        DataPipeline = plVendas
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'plVendas'
        mmHeight = 4763
        mmLeft = 26988
        mmTop = 33867
        mmWidth = 93134
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel7: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label7'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'Cliente:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4763
        mmLeft = 8996
        mmTop = 17463
        mmWidth = 16140
        BandType = 0
        LayerName = Foreground
      end
      object ppDBText8: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText8'
        Border.mmPadding = 0
        DataField = 'CLIENTE_NOME'
        DataPipeline = plVendas
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'plVendas'
        mmHeight = 4763
        mmLeft = 26988
        mmTop = 17463
        mmWidth = 136790
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel8: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label8'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'Data/Hora da Venda:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4763
        mmLeft = 80433
        mmTop = 8202
        mmWidth = 39688
        BandType = 0
        LayerName = Foreground
      end
      object ppDBText9: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText9'
        Border.mmPadding = 0
        DataField = 'DATA_VENDA'
        DataPipeline = plVendas
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'plVendas'
        mmHeight = 4763
        mmLeft = 122238
        mmTop = 8202
        mmWidth = 41540
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel9: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label9'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'C'#243'digo:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4763
        mmLeft = 8996
        mmTop = 8202
        mmWidth = 16140
        BandType = 0
        LayerName = Foreground
      end
      object ppDBText10: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText10'
        Border.mmPadding = 0
        DataField = 'ID_VENDA'
        DataPipeline = plVendas
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'plVendas'
        mmHeight = 4763
        mmLeft = 26988
        mmTop = 8202
        mmWidth = 32808
        BandType = 0
        LayerName = Foreground
      end
    end
    object ppDetailBand1: TppDetailBand
      Border.mmPadding = 0
      mmBottomOffset = 0
      mmHeight = 41540
      mmPrintPosition = 0
      object ppLabel10: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label10'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'C'#243'digo produto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4763
        mmLeft = 9525
        mmTop = 8202
        mmWidth = 37306
        BandType = 4
        LayerName = Foreground
      end
      object ppDBText1: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText1'
        Border.mmPadding = 0
        DataField = 'ID_PRODUTO'
        DataPipeline = plVendasItens
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'plVendasItens'
        mmHeight = 4763
        mmLeft = 47890
        mmTop = 8202
        mmWidth = 32808
        BandType = 4
        LayerName = Foreground
      end
      object ppLabel11: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label11'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'Produto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4763
        mmLeft = 9525
        mmTop = 14023
        mmWidth = 37306
        BandType = 4
        LayerName = Foreground
      end
      object ppDBText11: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText11'
        Border.mmPadding = 0
        DataField = 'PRODUTO'
        DataPipeline = plVendasItens
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'plVendasItens'
        mmHeight = 4763
        mmLeft = 47890
        mmTop = 14023
        mmWidth = 111390
        BandType = 4
        LayerName = Foreground
      end
      object ppLabel12: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label12'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'Quantidade'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4763
        mmLeft = 9525
        mmTop = 19844
        mmWidth = 37306
        BandType = 4
        LayerName = Foreground
      end
      object ppDBText12: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText12'
        Border.mmPadding = 0
        DataField = 'QUANTIDADE'
        DataPipeline = plVendasItens
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'plVendasItens'
        mmHeight = 4763
        mmLeft = 47890
        mmTop = 19844
        mmWidth = 67733
        BandType = 4
        LayerName = Foreground
      end
      object ppLabel13: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label13'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'Pre'#231'o unit'#225'rio'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4763
        mmLeft = 9525
        mmTop = 25665
        mmWidth = 37306
        BandType = 4
        LayerName = Foreground
      end
      object ppDBText13: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText13'
        Border.mmPadding = 0
        DataField = 'PRECO_UNITARIO'
        DataPipeline = plVendasItens
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'plVendasItens'
        mmHeight = 4763
        mmLeft = 47890
        mmTop = 25665
        mmWidth = 67733
        BandType = 4
        LayerName = Foreground
      end
      object ppLabel14: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label14'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'Total item'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4763
        mmLeft = 9525
        mmTop = 31485
        mmWidth = 37306
        BandType = 4
        LayerName = Foreground
      end
      object ppDBText14: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText14'
        Border.mmPadding = 0
        DataField = 'TOTAL_ITEM'
        DataPipeline = plVendasItens
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'plVendasItens'
        mmHeight = 4763
        mmLeft = 47890
        mmTop = 31485
        mmWidth = 67733
        BandType = 4
        LayerName = Foreground
      end
    end
    object ppFooterBand1: TppFooterBand
      Border.mmPadding = 0
      mmBottomOffset = 0
      mmHeight = 38894
      mmPrintPosition = 0
      object ppLabel6: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label6'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'Valor total'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4763
        mmLeft = 8996
        mmTop = 9260
        mmWidth = 33338
        BandType = 8
        LayerName = Foreground
      end
      object ppDBText7: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText7'
        Border.mmPadding = 0
        DataField = 'VALOR_TOTAL'
        DataPipeline = plVendas
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'plVendas'
        mmHeight = 4763
        mmLeft = 43392
        mmTop = 9260
        mmWidth = 67733
        BandType = 8
        LayerName = Foreground
      end
    end
    object ppDesignLayers1: TppDesignLayers
      object ppDesignLayer1: TppDesignLayer
        UserName = 'Foreground'
        LayerType = ltBanded
        Index = 0
      end
    end
    object ppParameterList1: TppParameterList
    end
  end
  object dspVendasItens: TDataSetProvider
    DataSet = qryVendasItens
    Left = 536
    Top = 368
  end
  object cdsVendasItens: TClientDataSet
    Aggregates = <>
    AutoCalcFields = False
    FieldDefs = <
      item
        Name = 'ID'
        Attributes = [faRequired]
        DataType = ftInteger
      end
      item
        Name = 'ID_VENDA'
        Attributes = [faRequired]
        DataType = ftInteger
      end
      item
        Name = 'ID_PRODUTO'
        Attributes = [faRequired]
        DataType = ftInteger
      end
      item
        Name = 'PRODUTO'
        Attributes = [faRequired, faFixed]
        DataType = ftWideString
        Size = 100
      end
      item
        Name = 'QUANTIDADE'
        Attributes = [faRequired]
        DataType = ftFMTBcd
        Precision = 20
        Size = 2
      end
      item
        Name = 'PRECO_UNITARIO'
        Attributes = [faRequired]
        DataType = ftFMTBcd
        Precision = 20
        Size = 2
      end
      item
        Name = 'TOTAL_ITEM'
        DataType = ftFMTBcd
        Precision = 20
        Size = 4
      end>
    IndexDefs = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'ID_VENDA'
        ParamType = ptInput
      end>
    ProviderName = 'dspVendasItens'
    StoreDefs = True
    Left = 536
    Top = 296
    object cdsVendasItensID: TIntegerField
      FieldName = 'ID'
      Required = True
    end
    object cdsVendasItensID_VENDA: TIntegerField
      FieldName = 'ID_VENDA'
      Required = True
    end
    object cdsVendasItensID_PRODUTO: TIntegerField
      FieldName = 'ID_PRODUTO'
      Required = True
    end
    object cdsVendasItensPRODUTO: TWideStringField
      FieldName = 'PRODUTO'
      Required = True
      FixedChar = True
      Size = 100
    end
    object cdsVendasItensQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      Required = True
      Precision = 20
      Size = 2
    end
    object cdsVendasItensPRECO_UNITARIO: TFMTBCDField
      FieldName = 'PRECO_UNITARIO'
      Required = True
      Precision = 20
      Size = 2
    end
    object cdsVendasItensTOTAL_ITEM: TFMTBCDField
      FieldName = 'TOTAL_ITEM'
      Precision = 20
      Size = 4
    end
  end
  object plVendas: TppDBPipeline
    DataSource = dsVendas
    OpenDataSource = False
    AutoCreateFields = False
    UserName = 'plVendas'
    Left = 424
    Top = 88
    object plVendasppField1: TppField
      Alignment = taRightJustify
      FieldAlias = 'ID_VENDA'
      FieldName = 'ID_VENDA'
      FieldLength = 0
      DataType = dtInteger
      DisplayWidth = 10
      Position = 0
    end
    object plVendasppField2: TppField
      FieldAlias = 'DATA_VENDA'
      FieldName = 'DATA_VENDA'
      FieldLength = 0
      DataType = dtDateTime
      DisplayWidth = 34
      Position = 1
    end
    object plVendasppField3: TppField
      FieldAlias = 'CLIENTE_NOME'
      FieldName = 'CLIENTE_NOME'
      FieldLength = 200
      DisplayWidth = 200
      Position = 2
    end
    object plVendasppField4: TppField
      Alignment = taRightJustify
      FieldAlias = 'VALOR_TOTAL'
      FieldName = 'VALOR_TOTAL'
      FieldLength = 2
      DataType = dtDouble
      DisplayWidth = 21
      Position = 3
    end
    object plVendasppField5: TppField
      FieldAlias = 'RUA'
      FieldName = 'RUA'
      FieldLength = 150
      DisplayWidth = 150
      Position = 4
    end
    object plVendasppField6: TppField
      FieldAlias = 'NUMERO'
      FieldName = 'NUMERO'
      FieldLength = 20
      DisplayWidth = 20
      Position = 5
    end
    object plVendasppField7: TppField
      FieldAlias = 'CIDADE'
      FieldName = 'CIDADE'
      FieldLength = 100
      DisplayWidth = 100
      Position = 6
    end
    object plVendasppField8: TppField
      FieldAlias = 'ESTADO'
      FieldName = 'ESTADO'
      FieldLength = 2
      DisplayWidth = 2
      Position = 7
    end
    object plVendasppField9: TppField
      FieldAlias = 'CEP'
      FieldName = 'CEP'
      FieldLength = 10
      DisplayWidth = 10
      Position = 8
    end
  end
  object qryVendas: TSQLQuery
    DataSource = dsVendas
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftUnknown
        Name = 'DATA_INI'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'DATA_INI'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'DATA_FIM'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'DATA_FIM'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'CLIENTE'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'CLIENTE'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'CIDADE'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'CIDADE'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'ID_VENDA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'ID_VENDA'
        ParamType = ptInput
      end>
    SQL.Strings = (
      'SELECT'
      '    V.ID AS ID_VENDA,'
      '    V.DATA_VENDA,'
      '    V.CLIENTE_NOME,'
      '    V.CEP,'
      '    V.RUA,'
      '    V.NUMERO,'
      '    V.BAIRRO,'
      '    V.CIDADE,'
      '    V.ESTADO,'
      '    V.VALOR_TOTAL AS TOTAL_VENDA,'
      '    I.ID AS ID_VENDAITEM,'
      '    I.ID_PRODUTO,'
      '    P.NOME AS PRODUTO,'
      '    I.QUANTIDADE,'
      '    I.PRECO_UNITARIO,'
      '    I.VALOR_TOTAL AS TOTAL_ITEM'
      'FROM VENDAS V'
      'LEFT JOIN VENDAS_ITENS I ON I.ID_VENDA = V.ID'
      'LEFT JOIN PRODUTOS P ON P.ID = I.ID_PRODUTO'
      'WHERE'
      '    (:DATA_INI IS NULL OR V.DATA_VENDA >= :DATA_INI)'
      '    AND (:DATA_FIM IS NULL OR V.DATA_VENDA <= :DATA_FIM)'
      
        '    AND (COALESCE(:CLIENTE, '#39#39') = '#39#39' OR V.CLIENTE_NOME LIKE :CLI' +
        'ENTE)'
      '    AND (COALESCE(:CIDADE, '#39#39') = '#39#39' OR V.CIDADE LIKE :CIDADE)'
      '    AND (COALESCE(:ID_VENDA, 0) = 0 OR V.ID = :ID_VENDA)'
      'ORDER BY'
      '    V.ID,'
      '    I.ID;')
    SQLConnection = dmConexao.SQLConnection
    Left = 424
    Top = 152
  end
  object dsVendas: TDataSource
    AutoEdit = False
    DataSet = cdsVendas
    Left = 424
    Top = 216
  end
  object dspVendas: TDataSetProvider
    DataSet = qryVendas
    Left = 424
    Top = 368
  end
  object cdsVendas: TClientDataSet
    Aggregates = <>
    AutoCalcFields = False
    FieldDefs = <
      item
        Name = 'ID_VENDA'
        Attributes = [faRequired]
        DataType = ftInteger
      end
      item
        Name = 'DATA_VENDA'
        Attributes = [faRequired]
        DataType = ftTimeStamp
      end
      item
        Name = 'CLIENTE_NOME'
        Attributes = [faRequired, faFixed]
        DataType = ftWideString
        Size = 200
      end
      item
        Name = 'VALOR_TOTAL'
        Attributes = [faRequired]
        DataType = ftFMTBcd
        Precision = 20
        Size = 2
      end
      item
        Name = 'RUA'
        Attributes = [faFixed]
        DataType = ftWideString
        Size = 150
      end
      item
        Name = 'NUMERO'
        Attributes = [faFixed]
        DataType = ftWideString
        Size = 20
      end
      item
        Name = 'CIDADE'
        Attributes = [faFixed]
        DataType = ftWideString
        Size = 100
      end
      item
        Name = 'ESTADO'
        Attributes = [faFixed]
        DataType = ftWideString
        Size = 2
      end
      item
        Name = 'CEP'
        Attributes = [faFixed]
        DataType = ftWideString
        Size = 10
      end>
    IndexDefs = <>
    Params = <>
    ProviderName = 'dspVendas'
    StoreDefs = True
    Left = 424
    Top = 296
  end
end

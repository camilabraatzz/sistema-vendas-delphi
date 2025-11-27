object dmVendas: TdmVendas
  Height = 480
  Width = 640
  object qryVendas: TSQLQuery
    MaxBlobSize = -1
    Params = <>
    SQL.Strings = (
      'SELECT * FROM VENDAS ORDER BY ID DESC')
    SQLConnection = dmConexao.SQLConnection
    Left = 96
    Top = 64
  end
  object qryVendasItens: TSQLQuery
    MaxBlobSize = -1
    Params = <>
    SQL.Strings = (
      'SELECT * FROM VENDAS_ITENS ORDER BY ID_VENDA DESC')
    SQLConnection = dmConexao.SQLConnection
    Left = 96
    Top = 160
  end
  object dspVendas: TDataSetProvider
    DataSet = qryVendas
    Left = 184
    Top = 64
  end
  object dspVendasItens: TDataSetProvider
    DataSet = qryVendasItens
    Left = 184
    Top = 160
  end
  object cdsVendasItens: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'ID'
        DataType = ftInteger
      end
      item
        Name = 'ID_VENDA'
        DataType = ftInteger
      end
      item
        Name = 'ID_PRODUTO'
        Attributes = [faRequired]
        DataType = ftInteger
      end
      item
        Name = 'QUANTIDADE'
        Attributes = [faRequired]
        DataType = ftInteger
      end
      item
        Name = 'PRECO_UNITARIO'
        Attributes = [faRequired]
        DataType = ftFMTBcd
        Precision = 20
        Size = 2
      end
      item
        Name = 'VALOR_TOTAL'
        Attributes = [faRequired]
        DataType = ftFMTBcd
        Precision = 20
        Size = 2
      end
      item
        Name = 'NOME_PRODUTO'
        Attributes = [faRequired, faFixed]
        DataType = ftWideString
        Size = 100
      end>
    IndexDefs = <>
    MasterFields = 'ID'
    MasterSource = dsVendas
    PacketRecords = 0
    Params = <>
    ProviderName = 'dspVendasItens'
    StoreDefs = True
    Left = 272
    Top = 160
  end
  object dsVendas: TDataSource
    Left = 360
    Top = 64
  end
  object dsVendasItens: TDataSource
    DataSet = cdsVendasItens
    Left = 360
    Top = 160
  end
  object cdsVendas: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'ID'
        DataType = ftInteger
      end
      item
        Name = 'DATA_VENDA'
        DataType = ftTimeStamp
      end
      item
        Name = 'CLIENTE_NOME'
        Attributes = [faRequired, faFixed]
        DataType = ftWideString
        Size = 200
      end
      item
        Name = 'CEP'
        Attributes = [faFixed]
        DataType = ftWideString
        Size = 10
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
        Name = 'BAIRRO'
        Attributes = [faFixed]
        DataType = ftWideString
        Size = 100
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
        Name = 'VALOR_TOTAL'
        Attributes = [faRequired]
        DataType = ftFMTBcd
        Precision = 20
        Size = 2
      end>
    IndexDefs = <>
    Params = <>
    ProviderName = 'dspVendas'
    StoreDefs = True
    Left = 272
    Top = 64
  end
end

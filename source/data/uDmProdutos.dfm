object dmProdutos: TdmProdutos
  Height = 480
  Width = 640
  object qryProdutos: TSQLQuery
    MaxBlobSize = -1
    Params = <>
    SQL.Strings = (
      'SELECT * FROM PRODUTOS ORDER BY ID')
    SQLConnection = dmConexao.SQLConnection
    Left = 80
    Top = 88
  end
  object dsProdutos: TDataSource
    DataSet = cdsProdutos
    Left = 336
    Top = 88
  end
  object dspProdutos: TDataSetProvider
    DataSet = qryProdutos
    Left = 168
    Top = 88
  end
  object cdsProdutos: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'ID'
        Attributes = [faRequired]
        DataType = ftInteger
      end
      item
        Name = 'NOME'
        Attributes = [faRequired, faFixed]
        DataType = ftWideString
        Size = 100
      end
      item
        Name = 'DESCRICAO'
        Attributes = [faRequired, faFixed]
        DataType = ftWideString
        Size = 500
      end
      item
        Name = 'PRECO'
        Attributes = [faRequired]
        DataType = ftFloat
      end>
    IndexDefs = <>
    Params = <>
    ProviderName = 'dspProdutos'
    StoreDefs = True
    Left = 256
    Top = 88
  end
end

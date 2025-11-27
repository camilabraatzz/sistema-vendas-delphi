object dmConexao: TdmConexao
  Height = 480
  Width = 640
  object SQLConnection: TSQLConnection
    DriverName = 'DevartFirebird'
    LoginPrompt = False
    Params.Strings = (
      'DriverUnit=DbxDevartInterBase'
      
        'DriverPackageLoader=TDBXDynalinkDriverLoader,DBXCommonDriver290.' +
        'bpl'
      
        'MetaDataPackageLoader=TDBXDevartInterBaseMetaDataCommandFactory,' +
        'DbxDevartInterBaseDriver290.bpl'
      'ProductName=DevartFirebird'
      'GetDriverFunc=getSQLDriverFirebird'
      'LibraryName=dbexpida41.dll'
      'VendorLib=fbclient.dll'
      'LibraryNameOsx=libdbexpida41.dylib'
      'VendorLibOsx=libfbclient.dylib'
      'DataBase=C:\workspace\teste-viasoft\database\TESTE_VIASOFT.FDB'
      'User_Name=sysdba'
      'Password=masterkey'
      'SQLDialect=3'
      'MaxBlobSize=-1'
      'LocaleCode=0000'
      'DevartInterBase TransIsolation=ReadCommitted'
      'WaitOnLocks=True'
      'CharLength=0'
      'EnableBCD=True'
      'OptimizedNumerics=True'
      'LongStrings=True'
      'UseQuoteChar=False'
      'FetchAll=False'
      'DeferredBlobRead=False'
      'DeferredArrayRead=False'
      'ForceUsingDefaultPort=False'
      'ForceUnloadClientLibrary=False'
      'WireCompression=False'
      'UseSSL=False'
      'UseUnicode=True'
      'BlobSize=-1'
      'ErrorResourceFile='
      'DevartFirebird TransIsolation=ReadCommitted')
    Connected = True
    Left = 408
    Top = 176
  end
end

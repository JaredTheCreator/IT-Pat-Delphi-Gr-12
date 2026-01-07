object frmData: TfrmData
  OnCreate = db
  Height = 480
  Width = 640
  object tblRouteDM: TADOTable
    CursorType = ctStatic
    TableName = 'tblRoute'
    Left = 264
    Top = 128
  end
  object tblPackage: TADOTable
    Connection = tblPackageConnect
    CursorType = ctStatic
    TableName = 'tblPackage'
    Left = 272
    Top = 264
  end
  object tblPackageConnect: TADOConnection
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=C:\Users\jared\OneD' +
      'rive\Documents\Delpi\gr12\PAT\Pat\RouteXpert\Project Files\Win32' +
      '\Debug\Databases\dbLogin.mdb;Mode=ReadWrite;Persist Security Inf' +
      'o=False;'
    LoginPrompt = False
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 152
    Top = 256
  end
  object tblRouteDS: TDataSource
    DataSet = tblRouteDM
    Left = 360
    Top = 136
  end
  object tblPackageDS: TDataSource
    DataSet = tblPackage
    Left = 360
    Top = 264
  end
  object qryDrivers: TADOQuery
    CursorType = ctStatic
    DataSource = tblPackageDS
    ParamCheck = False
    Parameters = <>
    Prepared = True
    SQL.Strings = (
      'SELECT * FROM tblLogin WHERE Role = '#39'Driver'#39)
    Left = 160
    Top = 392
  end
  object qryPackages: TADOQuery
    Parameters = <>
    Left = 240
    Top = 392
  end
end

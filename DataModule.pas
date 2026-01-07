unit DataModule;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Data.Win.ADODB, Data.FMTBcd,
  Data.SqlExpr;

type
  TfrmData = class(TDataModule)
    dbLoginTbl: TADOTable;
    qryMain: TADOQuery;
    tblRouteDM: TADOTable;
    tblPackage: TADOTable;
    tblPackageConnect: TADOConnection;
    tblRouteDS: TDataSource;
    tblPackageDS: TDataSource;
    qryDrivers: TADOQuery;
    qryPackages: TADOQuery;
    dbLoginConnect: TADOConnection;
    dbLoginDS: TDataSource;
    procedure DB(Sender: TObject);

  private
    { Private declarations }

  public
    { Public declarations }
  end;

var
  frmData: TfrmData;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TfrmData.DB(Sender: TObject);
begin
  dbLoginConnect := TADOConnection.Create(frmData);
  dbLoginTbl := TADOTable.Create(frmData);
  dbLoginDS := TDataSource.Create(frmData);
  qryMain := TADOQuery.Create(frmData);
  qryMain.Connection := dbLoginConnect;

  // Close connection if open
  dbLoginConnect.Close;

  // Set Jet 4.0 connection string for Access .mdb
  dbLoginConnect.ConnectionString :=
    'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=Databases\dbLogin.mdb;Persist Security Info=False';

  dbLoginConnect.LoginPrompt := False;
  dbLoginConnect.Open;

  // Link the table to the connection and open it
  dbLoginTbl.Connection := dbLoginConnect;
  dbLoginTbl.TableName := 'tblLogin';
  dbLoginTbl.Open;

  // Connect DataSource to the table
  dbLoginDS.DataSet := dbLoginTbl;

  tblPackage.Connection := dbLoginConnect;
  tblRouteDM.Connection := dbLoginConnect;

  tblRouteDM.Active := True;
  tblPackage.Active := True;

end;

end.

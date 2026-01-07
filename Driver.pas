unit Driver;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons, Vcl.StdCtrls, Data.DB,
  Vcl.Grids, Vcl.DBGrids, Vcl.Imaging.jpeg, Vcl.ExtCtrls;

type
  TfrmDriver = class(TForm)
    btnBack: TButton;
    btnClose: TBitBtn;
    dbGridDriver: TDBGrid;
    lblDelivery: TLabel;
    memOut: TMemo;
    lblRoute: TLabel;
    btnRoute: TButton;
    imgBG: TImage;
    btnUpdate: TButton;
    btnD: TButton;
    btnNext: TButton;
    btnSBack: TButton;
    edtSearch: TEdit;
    procedure btnBackClick(Sender: TObject);
    procedure dbTblConnect(Sender: TObject);
    procedure btnRouteClick(Sender: TObject);
    procedure btnDClick(Sender: TObject);
    procedure btnNextClick(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure btnSBackClick(Sender: TObject);
    procedure btnUpdateClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDriver: TfrmDriver;

implementation

uses
  Login, DataModule, Oop_u;

{$R *.dfm}

procedure TfrmDriver.btnBackClick(Sender: TObject);
begin
  Self.Hide;
  frmLogin.show;
end;

procedure TfrmDriver.btnDClick(Sender: TObject);
var
  tDownload: TextFile; // Declare a variable of type TTextFile
  FileName: string;


begin

// Specify the file name where the content will be saved
  FileName := 'Download.txt';

  // Assign the file to the text file variable
  AssignFile(tDownload, FileName);

  // Create or overwrite the file
  Rewrite(tDownload);

  // Write the content of the memo to the text file
  WriteLn(tDownload, memOut.Lines.Text);

  // Close the file after writing
  CloseFile(tDownload);

end;

procedure TfrmDriver.btnNextClick(Sender: TObject);
begin
  with frmData do
  begin
    qryMain.next;
  end;
end;

procedure TfrmDriver.btnRouteClick(Sender: TObject);
var
sDriver : string;

begin
  //
 sDriver := InputBox('Start Delivery', 'Driver Username', '');

  with frmData do
  begin
    qryDrivers.Close;
    qryDrivers.SQL.Text := 'SELECT * FROM tblLogin WHERE Role = "Driver" AND Username = "' + sDriver + '"';
    qryDrivers.Open;

    if qryDrivers.RecordCount > 0 then
    begin
      qryMain.Close;
      qryMain.SQL.Text := 'UPDATE tblPackage SET Delivered = True WHERE Driver = "' + sDriver + '" AND Delivered = False';
      qryMain.ExecSQL;

      memOut.Lines.Add('Delivery started for driver: ' + sDriver);
    end
    else
      memOut.Lines.Add('Driver "' + sDriver + '" not found!');
  end;

end;

procedure TfrmDriver.btnSBackClick(Sender: TObject);
begin
  with frmData do
  begin
    qryMain.Prior;
  end;
end;

procedure TfrmDriver.btnUpdateClick(Sender: TObject);
begin

with frmData do
  begin
    qryMain.Close;
    qryMain.SQL.Text := 'SELECT PackageID, Driver, Delivered FROM tblPackage';
    qryMain.Open;

    memOut.Clear;
    while not qryMain.Eof do
    begin
      memOut.Lines.Add('Package ID: ' + qryMain.FieldByName('PackageID').AsString +
        ' | Driver: ' + qryMain.FieldByName('Driver').AsString +
        ' | Delivered: ' + BoolToStr(qryMain.FieldByName('Delivered').AsBoolean, True));
      qryMain.Next;
    end;
  end;

end;

procedure TfrmDriver.dbTblConnect(Sender: TObject);
 begin with frmData do
  begin dbGridDriver.DataSource := dbLoginDS;

    dbGridDriver.Columns[0].Width := 40; dbGridDriver.Columns[1].Width := 40;
    dbGridDriver.Columns[2].Width := 40; dbGridDriver.Columns[3].Width := 40;
    dbGridDriver.Columns[4].Width := 40;


  end;

 end;
procedure TfrmDriver.Edit1Change(Sender: TObject);
var
sSearch : string;

begin
sSearch := edtSearch.Text;
with frmData do
begin
  qryMain.Close;
  qryMain.SQL.Clear;

  qryMain.SQL.Add('SELECT * FROM tbllogin WHERE Username LIKE :Search');

  qryMain.Parameters.ParamByName('Search').Value := '%' + sSearch + '%';

  qryMain.Open;
end;
end;

end.

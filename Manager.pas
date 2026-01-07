unit Manager;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Login,
  Data.DB, Vcl.Grids, Vcl.DBGrids, Vcl.Imaging.jpeg, Vcl.ExtCtrls;

type
  TfrmManager = class(TForm)
    BitBtn1: TBitBtn;
    btnBack: TButton;
    mGrid: TDBGrid;
    btnAssign: TButton;
    btnUA: TButton;
    bgGreen: TImage;
    lblDelivery: TLabel;
    memOut: TMemo;
    btnD: TButton;
    btnClear: TButton;
    btnPackages: TButton;
    lblPack: TLabel;
    edtSearch: TEdit;
    btnDrivers: TButton;
    procedure btnBackClick(Sender: TObject);
    procedure btnAssignClick(Sender: TObject);
    procedure btnPackagesClick(Sender: TObject);
    procedure btnDriversClick(Sender: TObject);
    procedure btnDClick(Sender: TObject);
    procedure btnUAClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManager: TfrmManager;

implementation

uses

  DataModule, Packages, oop_u;

{$R *.dfm}

procedure TfrmManager.btnAssignClick(Sender: TObject);
var
  sAssign: String;
begin
  // Ask manager for driver username
  sAssign := InputBox('Assign Package to Driver', 'Driver Username', '');

  with frmData do
  begin
    // Check if driver exists
    qryDrivers.Close;
    qryDrivers.SQL.Add
      ('SELECT * FROM tblLogin WHERE Role = "Driver" AND Username = "' +
      sAssign + '"');
    qryDrivers.Open;

    if qryDrivers.RecordCount > 0 then
    begin
      // Update package to mark it as assigned (Delivered = False) and link the driver
      qryMain.Close;
      qryMain.SQL.Add('UPDATE tblPackage SET Delivered = False, Driver = "' +
        sAssign + '" WHERE Delivered = False');
      qryMain.ExecSQL;

      memOut.Lines.Add('Package successfully assigned to driver: ' + sAssign);
    end
    else
      memOut.Lines.Add('Driver "' + sAssign + '" not found!');

  end;
end;

procedure TfrmManager.btnBackClick(Sender: TObject);
begin
  self.Hide;
  frmLogin.Show;
end;

procedure TfrmManager.btnDClick(Sender: TObject);
var
  i: Integer;
begin

// Save trip details into a text file using your OOP TripLog
  TTripLog.AppendLog('TripHistory.txt',
    'Driver delivered package at ' + frmPackages.edtPack.Text);

  ShowMessage('Trip saved to text file!');

end;

procedure TfrmManager.btnDriversClick(Sender: TObject);
begin
  with frmData do
  begin
    qryDrivers.SQL.Clear;
    qryDrivers.SQL.Add
      ('SELECT Username, Role FROM tblLogin WHERE Role = ''Driver'';');
    qryDrivers.Open;
  end;
end;

procedure TfrmManager.btnPackagesClick(Sender: TObject);
begin
  self.Hide;
  frmPackages.Show;
end;

procedure TfrmManager.btnUAClick(Sender: TObject);
var
sAssign : String;

begin
// Ask manager for driver username to unassign
  sAssign := InputBox('Unassign Packages from Driver', 'Driver Username', '');

  with frmData do
  begin
    // Check if driver exists
    qryDrivers.Close;
    qryDrivers.SQL.Add
      ('SELECT * FROM tblLogin WHERE Role = "Driver" AND Username = "' +
      sAssign + '"');
    qryDrivers.Open;

    if qryDrivers.RecordCount > 0 then
    begin
      // Unassign packages by clearing driver and marking as not delivered
      qryMain.Close;
      qryMain.SQL.Add('UPDATE tblPackage SET Driver = NULL, Delivered = False ' +
        'WHERE Driver = "' + sAssign + '"');
      qryMain.ExecSQL;

      memOut.Lines.Add('Driver "' + sAssign + '" has been unassigned from all packages.');
    end
    else
      memOut.Lines.Add('Driver "' + sAssign + '" not found!');
  end;
end;

end.

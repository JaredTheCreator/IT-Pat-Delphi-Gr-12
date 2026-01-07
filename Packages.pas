unit Packages;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.jpeg, Vcl.ExtCtrls,
  Vcl.StdCtrls, Data.DB, Vcl.Grids, Vcl.DBGrids, Vcl.Buttons;

type
  TfrmPackages = class(TForm)
    imgBG: TImage;
    DBGrid1: TDBGrid;
    cmbWeight: TComboBox;
    cmbPriority: TComboBox;
    edtPack: TEdit;
    btnAdd: TButton;
    lblPack: TLabel;
    lblPriority: TLabel;
    lblWeight: TLabel;
    btnSBack: TButton;
    btnSNext: TButton;
    btnBack: TButton;
    btnClose: TBitBtn;
    lblAdd: TLabel;
    lblDestination: TLabel;
    procedure btnBackClick(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure btnSNextClick(Sender: TObject);
    procedure btnSBackClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPackages: TfrmPackages;

implementation

uses
Driver, DataModule;

{$R *.dfm}

procedure TfrmPackages.btnAddClick(Sender: TObject);
begin
// Validate input
  if (cmbWeight.Text = '') or (cmbPriority.Text = '') or (edtPack.Text = '') then
  begin
    ShowMessage('Please complete all fields.');
    Exit;
  end;

  // Execute single SQL statement with subquery for DriverID
  with frmData.qryMain do
  begin
    SQL.Clear;
    SQL.Add('INSERT INTO Packages (Weight, Priority, Destination, DriverID)');
    SQL.Add('VALUES (:Weight, :Priority, :Destination,');
    SQL.Add('  (SELECT Username FROM tbllogin WHERE Role = ''driver'' ))');
    Parameters.ParamByName('Weight').Value := cmbWeight.Text;
    Parameters.ParamByName('Priority').Value := cmbPriority.Text;
    Parameters.ParamByName('Destination').Value := edtPack.Text;
    ExecSQL;
  end;

  // Clear inputs and refresh
  cmbWeight.ItemIndex := -1;
  cmbPriority.ItemIndex := -1;
  edtPack.Clear;
  frmData.qryMain.Close;
  frmData.qryMain.SQL.Text := 'SELECT * FROM tblPackages';
  frmData.qryMain.Open;

  ShowMessage('Package added successfully!');
end;

procedure TfrmPackages.btnBackClick(Sender: TObject);
begin
self.hide;
frmDriver.show;
end;

procedure TfrmPackages.btnSBackClick(Sender: TObject);
begin
  with frmData do
  begin
    qryMain.Prior;
  end;
end;

procedure TfrmPackages.btnSNextClick(Sender: TObject);
begin
  with frmData do
  begin
    qryMain.next;
  end;
end;

end.

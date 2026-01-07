unit Admin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Data.DB,
  Vcl.Grids, Vcl.DBGrids, Vcl.Mask, Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.Imaging.jpeg;

type
  TfrmAdmin = class(TForm)
    btnClose: TBitBtn;
    btnBack: TButton;
    tblLoginShow: TDBGrid;
    btnADD: TButton;
    btnRemove: TButton;
    bgBlue: TImage;
    edtDB: TEdit;
    lblRoleC: TLabel;
    btnChange: TButton;
    lblLogin: TLabel;
    btnLogin: TButton;
    btnSelect: TButton;
    lblShowTable: TLabel;
    btnS2: TButton;
    btnShow2: TButton;
    lblU: TLabel;
    lblR: TLabel;
    lblP: TLabel;
    procedure btnBackClick(Sender: TObject);
    procedure btnADDClick(Sender: TObject);
    procedure LoginShow(Sender: TObject);
    procedure btnRemoveClick(Sender: TObject);
    procedure btnChangeClick(Sender: TObject);
    procedure btnLoginClick(Sender: TObject);
    procedure btnSelectClick(Sender: TObject);
    procedure btnS2Click(Sender: TObject);
    procedure btnShow2Click(Sender: TObject);


  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAdmin: TfrmAdmin;
sUN, sRole, sName: string;
iPassword : Integer;

implementation

uses
 Driver, Login, DataModule;

{$R *.dfm}

procedure TfrmAdmin.btnADDClick(Sender: TObject);
begin

sUN := InputBox('Add UserName','Enter A Username:', '');
sRole := InputBox('Add Role','Enter A Role:', '');
iPassword := StrToInt( InputBox('Add Password','Enter A Password:', ''));


 if sUN = '' then
 begin
   showmessage('You have Not entered A Username');
 end
 else
if sRole = '' then
 begin
   showmessage('You have Not entered A Role');
 end
 else
if iPassword = 0 then
 begin
  showmessage('You have Not entered A Password')
 end
 else
 begin

  with frmdata do
  begin
   dbLoginTbl.Insert;
   dbLoginTbl['Username'] := sUN;
   dbLoginTbl['Role'] := sRole;
   dbLoginTbl['Password'] := iPassword;
   dbLoginTbl.Post;
  end;

 end;



end;

procedure TfrmAdmin.btnBackClick(Sender: TObject);
begin
Self.Hide;
frmLogin.Show;
end;

procedure TfrmAdmin.btnChangeClick(Sender: TObject);


begin

sName := InputBox('Name','Enter Username: ','');
sRole := InputBox('Change User Role','Enter Role: ','');

with frmData do
 begin
  if dbLoginTbl.Locate('Username', sName, []) then
   begin
    dbLoginTbl.Edit;// Enable editing of the located record

    // Enable editing of the located record   and Checks for the role

   if sRole = 'Client' then
    begin
     dbLoginTbl['Role'] := 'Client';
    end
    else
   if sRole = 'Driver' then
    begin
     dbLoginTbl['Role'] := 'Driver';
    end
   else
   if sRole = 'Admin' then
    begin
     dbLoginTbl['Role'] := 'Admin';
    end
    else
     if sRole = 'Manager' then
    begin
     dbLoginTbl['Role'] := 'Manager';
    end;


    dbLoginTbl.Post;  // Save changes to the database

   end;
 end;

end;



procedure TfrmAdmin.btnLoginClick(Sender: TObject);
begin
self.Hide;
frmDriver.Show;
end;

procedure TfrmAdmin.btnRemoveClick(Sender: TObject);
var
sRemove : String;

begin


// Removes User
if edtDB.Text = '' then
 begin
   showmessage('You have entered in Nothing');
 end;


sRemove := edtDB.Text;

with frmData do
 begin
  if dbLoginTbl.Locate('LoginID',sRemove,[]) = true then
   begin
     dbLoginTbl.Delete;
   end
   else
   begin
     showmessage('Record Not Found');
   end;

 end;

end;

procedure TfrmAdmin.btnS2Click(Sender: TObject);
begin

 with frmdata do
 begin
   qryMain.SQL.Clear;
   qryMain.SQL.Add('Select * from tblPackage');
   qryMain.ExecSQL;
 end;
end;

procedure TfrmAdmin.btnSelectClick(Sender: TObject);
begin

 with frmdata do
 begin
   qryMain.SQL.Clear;
   qryMain.SQL.Add('Select * from tblLogin');
   qryMain.ExecSQL;
 end;
end;

procedure TfrmAdmin.btnShow2Click(Sender: TObject);
begin

 with frmdata do
 begin
   qryMain.SQL.Clear;
   qryMain.SQL.Add('Select * from tblRoute');
   qryMain.ExecSQL;
 end;
end;

procedure TfrmAdmin.LoginShow(Sender: TObject);
begin

  with frmData Do
  begin
   tblLoginShow.DataSource :=  dbLoginDS  ;

    tblLoginShow.Columns[0].Width := 40;
    tblLoginShow.Columns[1].Width := 40;
    tblLoginShow.Columns[2].Width := 40;
    tblLoginShow.Columns[3].Width := 40;
    tblLoginShow.Columns[4].Width := 40;


  end;

end;

end.

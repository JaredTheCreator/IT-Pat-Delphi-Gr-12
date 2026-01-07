unit Login;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls, Vcl.Imaging.jpeg, Vcl.Buttons;

type
  TfrmLogin = class(TForm)
    imgLogin: TImage;
    edtUsernameL: TEdit;
    edtPasswordL: TEdit;
    lblUsername: TLabel;
    lblpassword: TLabel;
    lblForgot: TLabel;
    lblWelcomeL: TLabel;
    lblLogin: TLabel;
    imgbg: TImage;
    btnClose: TBitBtn;
    LbtnLogin: TButton;
    procedure LbtnLoginClick(Sender: TObject);
    procedure lblForgotClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmLogin: TfrmLogin;

implementation

uses
  Driver, Signup, Admin, DataModule, Manager;

{$R *.dfm}

procedure TfrmLogin.lblForgotClick(Sender: TObject);
begin
  Self.Hide;
  frmSignup.Show;
end;

procedure TfrmLogin.LbtnLoginClick(Sender: TObject);
var
  sUN, sP: String;
  s, b, bLogin: boolean;

begin
  // declares variables

  sUN := edtUsernameL.Text;
  sP := edtPasswordL.Text;

  // Search for Username and Password
  s := false;
  b := false;
  // check for blanks
  bLogin := false;

  if (edtUsernameL.Text = '') OR (edtPasswordL.Text = '') then
  begin
    ShowMessage('All fields Required');
  end
  else
  begin
    with frmdata do
    begin
      dbLoginTbl.First;
      while Not dbLoginTbl.Eof do
      begin

        // checks for Username and Password is correct
        if (dbLoginTbl['Username'] = sUN) AND (dbLoginTbl['Password'] = sP) then
        begin
          if dbLoginTbl['Role'] = 'Admin' then
          begin
            ShowMessage('Login Successful');
            frmLogin.Hide;
            frmAdmin.Show;
            bLogin := true;
            break
          end
          else if dbLoginTbl['Role'] = 'Driver' then
          begin
            ShowMessage('Login Successful');
            frmLogin.Hide;
            frmDriver.Show;
            bLogin := true;
            break
          end
          else if dbLoginTbl['Role'] = 'Manager' then
          begin
            ShowMessage('Login Successful');
            frmLogin.Hide;
            frmManager.Show;
            bLogin := true;
            break
          end;
        end;
        dbLoginTbl.Next;
      end;

      if bLogin = false then
        ShowMessage('Ueername/Password Incorrect!');
    end;
  end;
end;

end.

unit Signup;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.jpeg, Vcl.ExtCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.Imaging.pngimage, Vcl.Samples.Spin;

type
  TfrmSignup = class(TForm)
    imgBG2: TImage;
    edtUN: TEdit;
    edtP: TEdit;
    cbRole: TComboBox;
    btnClose: TBitBtn;
    lblForgot: TLabel;
    imgLogin: TImage;
    lblWelcomeL: TLabel;
    lblLogin: TLabel;
    lblUsername: TLabel;
    lblpassword: TLabel;
    SbtnLogin: TButton;
    lblNote: TLabel;
    edtName: TEdit;
    edtSurname: TEdit;
    lblName: TLabel;
    lblSurname: TLabel;
    spnAge: TSpinEdit;
    lblAge: TLabel;
    lblRole: TLabel;
    procedure SbtnLoginClick(Sender: TObject);
    procedure lblForgotClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSignup: TfrmSignup;

implementation

uses

  Login, DataModule;

{$R *.dfm}

procedure TfrmSignup.lblForgotClick(Sender: TObject);
begin
  Self.Hide;
  frmLogin.Show;
end;

procedure TfrmSignup.SbtnLoginClick(Sender: TObject);
var
  sUsername, sPassword, sRole, sName, sSurname: String;
  iAge: Integer;
  bExists: boolean;

begin

  // searches for spaces/ validaton check
  if edtUN.Text = '' then
  begin
    showmessage('Username Not Entered');
  end
  else if edtP.Text = '' then
  begin
    showmessage('Password Not Entered');
  end;

  // declares Variables
  sName := edtName.Text;
  sSurname := edtSurname.Text;
  iAge := spnAge.Value;
  sUsername := edtUN.Text;
  sPassword := edtP.Text;
  sRole := cbRole.Items[cbRole.ItemIndex];

  if iAge >= 18 then
  begin

    with frmData do
    begin
      // Check if the username already exists in the database
      bExists := dbLoginTbl.Locate('Username', sUsername, []);

      if bExists then
      begin
        showmessage('This username already exists!!');
      end
      else
      begin

        { {// Insert into tblLogin
          qryMain.Close;
          SQL.Clear;
          { SQL.Add('INSERT INTO tblLogin (Username, Password, Role) ' +
          'VALUES (''' + sUsername + ''', ''' + sPassword + ''', ''' +
          sRole + ''')');
          SQL.add('INSERT INTO tblLogin (Username, Password, Role) VALUES (' + ''
          + sUsername + '' + '' + sPassword + '' + sRole + '' + ')');
          qryMain.Open;
          ExecSQL; }

        { qryMain.Close;
          SQL.Clear;
          SQL.add('INSERT INTO tblUser (Name, Surname, Age, Username) ' +
          'VALUES (''' + sName + ''',''' + sSurname + ''',' + IntToStr(iAge) +
          ',''' + sUsername + ''')');
          qryMain.Open;
          ExecSQL; }

        with frmData.qryMain do
        begin

          // Insert the new user into the database
          dbLoginTbl.Insert;
          dbLoginTbl['Username'] := sUsername;
          dbLoginTbl['Password'] := sPassword;
          dbLoginTbl['Role'] := sRole;
          dbLoginTbl['Name'] := sName;
          dbLoginTbl['Surname'] := sSurname;
          dbLoginTbl['Age'] := iAge;

          dbLoginTbl.Post; // Save the changes to the database

        end;
        // Hide the signup form and show the login form

        showmessage('Signup Successful');
        Self.Hide;
        frmLogin.Show;

      end;

    end;
  end
  else if iAge < 18 then
  begin
    showmessage('You are too Young to be a Driver');
  end;

end;

end.

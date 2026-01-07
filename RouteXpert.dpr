program RouteXpert;

uses
  Vcl.Forms,
  Login in 'Login.pas' {frmLogin},
  DataModule in 'DataModule.pas' {frmData: TDataModule},
  Signup in 'Signup.pas' {frmSignup},
  Driver in 'Driver.pas' {frmDriver},
  Admin in 'Admin.pas' {frmAdmin},
  Manager in 'Manager.pas' {frmManager},
  Oop_u in 'Oop_u.pas',
  Vcl.Themes,
  Vcl.Styles,
  Packages in 'Packages.pas' {frmPackages};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  TStyleManager.TrySetStyle('Obsidian');
  Application.CreateForm(TfrmLogin, frmLogin);
  Application.CreateForm(TfrmData, frmData);
  Application.CreateForm(TfrmSignup, frmSignup);
  Application.CreateForm(TfrmDriver, frmDriver);
  Application.CreateForm(TfrmAdmin, frmAdmin);
  Application.CreateForm(TfrmManager, frmManager);
  Application.CreateForm(TfrmPackages, frmPackages);
  Application.Run;
end.

unit Oop_u;

interface

type
  TRoute = class
  private
    FPackageID: Integer;
    FDriverID: Integer;
    FStartLocation: string;
    FEndLocation: string;
    FDistance: Double;
    FPriority: string;
  public
    constructor Create(aPackageID, aDriverID: Integer; aStart, aEnd: string; aDistance: Double; aPriority: string);
    procedure Save;  // Saves the route to the database
  end;

  // ========== TRIP LOG (TEXT FILES) ==========
  TTripLog = class
  public
    class procedure AppendLog(const AFilePath, ATextLine: string);
  end;




implementation

uses SysUtils, dataModule;

{ ===== TRIP LOG ===== }

class procedure TTripLog.AppendLog(const AFilePath, ATextLine: string);
var
  F: TextFile;
begin
  AssignFile(F, AFilePath);
  if FileExists(AFilePath) then
    Append(F)
  else
    Rewrite(F);

  Writeln(F, DateTimeToStr(Now) + ' | ' + ATextLine);
  CloseFile(F);
end;

{ TRoute }

constructor TRoute.Create(aPackageID, aDriverID: Integer; aStart, aEnd: string;
  aDistance: Double; aPriority: string);
begin
  FPackageID := aPackageID;
  FDriverID := aDriverID;
  FStartLocation := aStart;
  FEndLocation := aEnd;
  FDistance := aDistance;
  FPriority := aPriority;
end;

procedure TRoute.Save;
begin
 with frmData do
 begin
    qryMain.SQL.Clear;
    qryMain.SQL.Add('INSERT INTO tblRoute (PackageID, DriverID, StartLocation, EndLocation, Distance, ETA)');
    qryMain.SQL.Add('SELECT :PackageID, UserID, :StartLocation, :EndLocation, :Distance, :ETA');
    qryMain.SQL.Add('FROM tblLogin');
    qryMain.SQL.Add('WHERE UserID = :DriverID AND Role = ''Driver'';');

    qryMain.Parameters.ParamByName('PackageID').Value     := FPackageID;
    qryMain.Parameters.ParamByName('StartLocation').Value := FStartLocation;
    qryMain.Parameters.ParamByName('EndLocation').Value   := FEndLocation;
    qryMain.Parameters.ParamByName('Distance').Value      := FDistance;
    qryMain.Parameters.ParamByName('ETA').Value           := FPriority;  // your ETA/priority
    qryMain.Parameters.ParamByName('DriverID').Value      := FDriverID;

   qryMain.ExecSQL;
 end;
end;

end.

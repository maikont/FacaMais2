unit APPdb.Utils;

interface

  function ReadIni(const IniFile, Section, Entry : string) : string;

implementation

uses
  System.IniFiles,
  System.SysUtils;

function ReadIni(const IniFile, Section, Entry : string) : string;
var
 LIni : TIniFile;
begin
  Result := '';
  if not FileExists(IniFile) then
    Exit;
  LIni := TIniFile.Create(IniFile);
  Result := LIni.ReadString(Section, Entry, '');
  LIni.Free;
end;

end.

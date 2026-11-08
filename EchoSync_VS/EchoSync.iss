; Instalator Echo Sync (Inno Setup - znany instalator, antywirusy go nie biorą za trojana jak własny .exe z drugim .exe w środku)
; kompilacja: zbuduj.ps1 (Visual Studio Release + ISCC)
#define AppName "Echo Sync"
#define AppVer "2.4"

[Setup]
AppId={{B7E2C1A4-5D3F-4E8B-9C21-ECHOSYNC0001}
AppName={#AppName}
AppVersion={#AppVer}
AppPublisher=MichAel
DefaultDirName={code:InstallDir}
UsePreviousAppDir=yes
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=Instalator
OutputBaseFilename=EchoSync-Setup-{#AppVer}
SetupIconFile=EchoSync\app.ico
UninstallDisplayIcon={app}\EchoSync.exe
Compression=lzma2/ultra
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes

[Languages]
Name: "pl"; MessagesFile: "compiler:Languages\Polish.isl"

[Tasks]
Name: "desktop"; Description: "Skrót na pulpicie"
Name: "autostart"; Description: "Uruchamiaj z Windows (ikona przy zegarze, automatyczne synchronizacje)"

[Files]
Source: "EchoSync\bin\Release\EchoSync.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "EchoSync\bin\Release\EchoSync.exe.config"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist

[InstallDelete]
; dawny własny deinstalator i stara nazwa programu
Type: files; Name: "{app}\Odinstaluj.exe"
Type: files; Name: "{app}\Synchronizator.exe"
Type: files; Name: "{userprograms}\Mój Synchronizator folderów.lnk"
Type: files; Name: "{userdesktop}\Mój Synchronizator folderów.lnk"

[Icons]
Name: "{userprograms}\{#AppName}"; Filename: "{app}\EchoSync.exe"
Name: "{userdesktop}\{#AppName}"; Filename: "{app}\EchoSync.exe"; Tasks: desktop

[Registry]
; ten sam wpis co przełącznik „Uruchamiaj z Windows” w programie
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "MojSynchronizator"; ValueData: """{app}\EchoSync.exe"" /tray"; Tasks: autostart; Flags: uninsdeletevalue
; stary wpis „Programy i funkcje” z dawnego instalatora - zastępuje go ten
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Uninstall\MojSynchronizator"; Flags: deletekey dontcreatekey

[Run]
Filename: "{app}\EchoSync.exe"; Description: "Uruchom {#AppName}"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
Type: files; Name: "{app}\EchoSync.exe.config"

[Code]
// aktualizacja trafia do folderu dawnej instalacji - zadania (zadania.xml) i dzienniki zostają
function InstallDir(Param: String): String;
var D: String;
begin
  if RegQueryStringValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Uninstall\MojSynchronizator', 'InstallLocation', D) and DirExists(D) then
    Result := D
  else
    Result := ExpandConstant('{localappdata}\Programs\Echo Sync');
end;

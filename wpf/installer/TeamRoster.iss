[Setup]
AppId=TeamRoster.Exam
AppName=TeamRoster
AppVersion=1.2.0
DefaultDirName={localappdata}\Programs\TeamRoster
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=..\publish
OutputBaseFilename=TeamRoster-setup
SetupIconFile=..\src\TeamRoster\Images\app.ico
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
UninstallDisplayIcon={app}\TeamRoster.exe

[Languages]
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; Flags: unchecked

[Files]
Source: "..\publish\TeamRoster.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\publish\*.dll"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist
Source: "..\publish\Images\*"; DestDir: "{app}\Images"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\TeamRoster"; Filename: "{app}\TeamRoster.exe"
Name: "{autodesktop}\TeamRoster"; Filename: "{app}\TeamRoster.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\TeamRoster.exe"; Description: "{cm:LaunchProgram,TeamRoster}"; Flags: nowait postinstall skipifsilent

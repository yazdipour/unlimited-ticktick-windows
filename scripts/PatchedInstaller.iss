; This is a new installer, not a reconstruction of the vendor's setup code.
[Setup]
AppId=UnlimitedTickTick.Windows.Patched
AppName=TickTick
AppVersion={#AppVersion}
DefaultDirName={localappdata}\Programs\TickTick
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
OutputBaseFilename=TickTick Unlimited
SetupIconFile=..\ticktick.ico
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
DisableProgramGroupPage=yes
UninstallDisplayIcon={app}\TickTick.exe
CloseApplications=no

[Files]
Source: "{#PayloadDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; Flags: unchecked

[Icons]
Name: "{autoprograms}\TickTick"; Filename: "{app}\TickTick.exe"
Name: "{autodesktop}\TickTick"; Filename: "{app}\TickTick.exe"; Tasks: desktopicon

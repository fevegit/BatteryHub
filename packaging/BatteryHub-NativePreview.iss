#ifndef Version
#define Version "1.7.4"
#endif
[Setup]
AppId=BatteryHub.NativePreview.Isolated
AppName=BatteryHub Native Preview
AppVersion={#Version}
DefaultDirName={localappdata}\Programs\BatteryHub Native Preview
DefaultGroupName=BatteryHub Native Preview
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64os
ArchitecturesInstallIn64BitMode=x64os
MinVersion=10.0.22000
AppMutex=Local\BatteryHub.Experimental.CentralPreviewSupervisor.v1
CloseApplications=no
RestartApplications=no
OutputDir=.
OutputBaseFilename=BatteryHub-{#Version}-windows-x64-native-preview-setup
SetupIconFile=BatteryHub-Native-Preview\batteryhub.ico
UninstallDisplayIcon={app}\BatteryHub-Central.exe
Compression=lzma2
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a desktop icon"; Flags: unchecked

[Files]
Source: "BatteryHub-Native-Preview\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\BatteryHub Native Preview"; Filename: "{app}\BatteryHub-Central.exe"; WorkingDir: "{app}"
Name: "{userdesktop}\BatteryHub Native Preview"; Filename: "{app}\BatteryHub-Central.exe"; WorkingDir: "{app}"; Tasks: desktopicon

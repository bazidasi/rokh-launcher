; Inno Setup script for Rokh Launcher.
; Compile from repo root after PyInstaller:
;   ISCC.exe packaging\rokh-installer.iss
; Expects dist\Rokh\ (PyInstaller onedir output, incl. installed.flag).
; Output: dist\installer\Rokh-Launcher-Setup-1.0.0.exe

#define MyAppName "Rokh Launcher"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "Amir Hossein Faramarzi"
#define MyAppExeName "Rokh.exe"
#define MyAppURL "https://github.com/bazidasi/rokh-launcher"

[Setup]
; Keep this AppId stable across versions so upgrades replace in place.
AppId={{8E4B1C2A-6F3D-4A9E-B5C1-7D2F0A9E6B31}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}/issues
AppUpdatesURL={#MyAppURL}/releases
DefaultDirName={localappdata}\Programs\Rokh Launcher
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
; Per-user install: no admin prompt. User data lives separately under
; %LOCALAPPDATA%\Kestrel Launcher\data (internal name kept for compat)
; and is never touched by install/uninstall.
PrivilegesRequired=lowest
OutputDir=..\dist\installer
OutputBaseFilename=Rokh-Launcher-Setup-{#MyAppVersion}
SetupIconFile=..\ui\assets\rokh.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "..\dist\Rokh\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent

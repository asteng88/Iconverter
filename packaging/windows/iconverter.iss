; Inno Setup 6 installer script for Iconverter (Windows x64)
; Compiles via ISCC.exe in GitHub Actions.

#ifndef AppVersion
  #define AppVersion "1.0.3"
#endif

#define AppName "Iconverter"
#define AppPublisher "Station 88 (asteng88)"
#define AppURL "https://github.com/asteng88/Iconverter"
#define AppExeName "Iconverter.exe"

[Setup]
AppId={{9A3C12D4-6B2F-4D81-8E11-5C77B2A00202}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL={#AppURL}
AppSupportURL={#AppURL}/issues
AppUpdatesURL={#AppURL}/releases
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
LicenseFile=..\..\LICENSE
OutputDir=..\..\release-artifacts
OutputBaseFilename=Iconverter-{#AppVersion}-windows-x64-setup
#ifdef AppIconFile
SetupIconFile={#AppIconFile}
#endif
UninstallDisplayIcon={app}\{#AppExeName}
UninstallDisplayName={#AppName}
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
CloseApplications=yes
RestartApplications=no

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "..\..\dist\Iconverter\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\{#AppName}"; Filename: "{app}\{#AppExeName}"; IconFilename: "{app}\{#AppExeName}"; Comment: "Icon & Vector Studio — Raster to SVG and 12-Slot ICNS/ICO Converter"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExeName}"; IconFilename: "{app}\{#AppExeName}"; Tasks: desktopicon; Comment: "Icon & Vector Studio — Raster to SVG and 12-Slot ICNS/ICO Converter"

[UninstallDelete]
Type: filesandordirs; Name: "{app}"

[Run]
Filename: "{app}\{#AppExeName}"; Description: "Launch {#AppName}"; Flags: nowait postinstall skipifsilent

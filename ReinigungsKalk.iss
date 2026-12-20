;; ReinigungsKalk Setup - Inno Setup 6/7
; Keine #define / {#...} - vermeidet "Undeclared identifier"

[Setup]
AppId={{A7C3E291-8F4B-4D2E-9C1A-7E21A10F0190}
AppName=ReinigungsKalk
AppVersion=1.9.0
AppVerName=ReinigungsKalk 1.9.0
AppPublisher=Reinigungs-Express-Mitteldeutschland
AppPublisherURL=https://stielkeandy-cpu.github.io/gebaeudereinigung-kalkulator/
AppSupportURL=https://stielkeandy-cpu.github.io/gebaeudereinigung-kalkulator/
DefaultDirName={localappdata}\ReinigungsKalk
DefaultGroupName=ReinigungsKalk
DisableProgramGroupPage=yes
LicenseFile=files\LICENSE.txt
OutputDir=dist
OutputBaseFilename=ReinigungsKalk-Setup-1.9.0
SetupIconFile=icon.ico
UninstallDisplayIcon={app}\icon.ico
UninstallDisplayName=ReinigungsKalk
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
VersionInfoVersion=1.9.0.0
VersionInfoCompany=Reinigungs-Express-Mitteldeutschland
VersionInfoProductName=ReinigungsKalk
VersionInfoCopyright=Copyright (C) 2026 Reinigungs-Express-Mitteldeutschland

[Languages]
Name: "german"; MessagesFile: "compiler:Languages\German.isl"

[Tasks]
Name: "desktopicon"; Description: "Desktop-Verknüpfung erstellen"; GroupDescription: "Zusätzliche Icons:"; Flags: checkedonce

[Files]
Source: "files\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\ReinigungsKalk"; Filename: "{app}\ReinigungsKalk.vbs"; IconFilename: "{app}\icon.ico"; WorkingDir: "{app}"
Name: "{group}\Deinstallieren ReinigungsKalk"; Filename: "{uninstallexe}"
Name: "{autodesktop}\ReinigungsKalk"; Filename: "{app}\ReinigungsKalk.vbs"; IconFilename: "{app}\icon.ico"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\ReinigungsKalk.vbs"; Description: "ReinigungsKalk jetzt starten"; Flags: nowait postinstall skipifsilent shellexec

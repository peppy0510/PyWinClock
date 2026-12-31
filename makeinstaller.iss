; http://www.jrsoftware.org/ishelp/index.php

[Setup]
AppName="PyWinClock"
AppVerName="PyWinClock 0.1.1"
DefaultDirName="{autopf}\PyWinClock"
DefaultGroupName="PyWinClock"
AppVersion="0.1.1"
AppCopyright="Taehong Kim"
AppPublisher="Taehong Kim"
UninstallDisplayIcon="{app}\PyWinClock.exe"
Compression=lzma2/max
SolidCompression=yes
OutputDir=".dist"
OutputBaseFilename="PyWinClock-0.1.1-Setup"
; VersionInfoVersion="0.1.1"
VersionInfoProductVersion="0.1.1"
VersionInfoCompany="Taehong Kim"
VersionInfoCopyright="Taehong Kim"
ArchitecturesInstallIn64BitMode="x64compatible"
CloseApplications=force
RestartApplications=no

[Files]
Source: ".dist\*"; DestDir: "{app}"; Flags: recursesubdirs

[Icons]
Name: "{group}\PyWinClock"; Filename: "{app}\PyWinClock.exe"
Name: "{commondesktop}\PyWinClock"; Filename: "{app}\PyWinClock.exe"

[Run]
; Explorer starts it with a clean environment. After an in-app update Setup has the one of the
; old copy, and a onefile exe would look for that copy's files. makebuild.py renames {win}\name.exe
Filename: "{%WINDIR}\explorer.exe"; Parameters: """{app}\PyWinClock.exe"""; Description: "Launch PyWinClock"; Flags: nowait postinstall skipifsilent

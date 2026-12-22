; Installatore Windows di InkFlow - (c) Enrico Migliorati IU1MVI
Unicode true
!define APP "InkFlow"
!ifndef VERSION
!define VERSION "1.0.0"
!endif
Name "${APP} ${VERSION}"
OutFile "InkFlow-Setup.exe"
InstallDir "$LOCALAPPDATA\Programs\InkFlow"
RequestExecutionLevel user
Icon "InkFlow.ico"
UninstallIcon "InkFlow.ico"
SetCompressor /SOLID lzma
Page directory
Page instfiles
UninstPage uninstConfirm
UninstPage instfiles
Section "Install"
  nsExec::Exec 'taskkill /F /IM InkFlow.exe'
  Sleep 800
  SetOutPath "$INSTDIR"
  File "InkFlow.exe"
  File "InkFlow.ico"
  File "LEGGIMI.txt"
  WriteUninstaller "$INSTDIR\Disinstalla.exe"
  CreateShortCut "$SMPROGRAMS\InkFlow.lnk" "$INSTDIR\InkFlow.exe" "" "$INSTDIR\InkFlow.ico"
  CreateShortCut "$DESKTOP\InkFlow.lnk" "$INSTDIR\InkFlow.exe" "" "$INSTDIR\InkFlow.ico"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\InkFlow" "DisplayName" "InkFlow"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\InkFlow" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\InkFlow" "Publisher" "Enrico Migliorati IU1MVI"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\InkFlow" "DisplayIcon" "$INSTDIR\InkFlow.ico"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\InkFlow" "UninstallString" '"$INSTDIR\Disinstalla.exe"'
  ; porte per telefoni, tablet e altri computer: aperte SOLO sulle reti private (e di dominio), mai sulle pubbliche.
  ; Windows chiede il permesso (una volta); se si risponde No, InkFlow lo richiede dalla pagina Controllo.
  nsExec::ExecToStack 'powershell -NoProfile -NonInteractive -Command "if (Get-NetFirewallRule -DisplayName ''InkFlow telefoni e tablet'' -ErrorAction SilentlyContinue) { ''ok'' }"'
  Pop $0
  Pop $1
  StrCmp $1 "ok$\r$\n" fwdone
  ExecShellWait "runas" "powershell.exe" "-NoProfile -WindowStyle Hidden -Command $\"Get-NetFirewallRule -DisplayName 'InkFlow*' -ErrorAction SilentlyContinue | Remove-NetFirewallRule; New-NetFirewallRule -DisplayName 'InkFlow telefoni e tablet' -Direction Inbound -Action Allow -Protocol TCP -LocalPort 8461 -Profile Private,Domain $\"" SW_HIDE
  fwdone:
  Exec '"$INSTDIR\InkFlow.exe"'
SectionEnd
Section "Uninstall"
  nsExec::Exec 'taskkill /F /IM InkFlow.exe'
  Sleep 800
  Delete "$INSTDIR\InkFlow.exe"
  Delete "$INSTDIR\InkFlow.exe.old"
  Delete "$INSTDIR\InkFlow.ico"
  Delete "$INSTDIR\LEGGIMI.txt"
  Delete "$INSTDIR\Disinstalla.exe"
  RMDir "$INSTDIR"
  Delete "$SMPROGRAMS\InkFlow.lnk"
  Delete "$DESKTOP\InkFlow.lnk"
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "InkFlow"
  DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\InkFlow"
  ExecShellWait "runas" "powershell.exe" "-NoProfile -WindowStyle Hidden -Command $\"Get-NetFirewallRule -DisplayName 'InkFlow*' -ErrorAction SilentlyContinue | Remove-NetFirewallRule$\"" SW_HIDE
SectionEnd

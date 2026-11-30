; Startup + chrome-remote-desktop-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Chrome Remote Desktop" '"$INSTDIR\Chrome Remote Desktop.exe"'
  WriteRegStr HKCU "Software\Classes\chrome-remote-desktop-windows" "" "URL:Chrome Remote Desktop"
  WriteRegStr HKCU "Software\Classes\chrome-remote-desktop-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\chrome-remote-desktop-windows\shell\open\command" "" '"$INSTDIR\Chrome Remote Desktop.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Chrome Remote Desktop"
  DeleteRegKey HKCU "Software\Classes\chrome-remote-desktop-windows"
!macroend

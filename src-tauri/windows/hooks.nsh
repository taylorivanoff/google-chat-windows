; Startup + google-chat-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Google Chat" '"$INSTDIR\Google Chat.exe"'
  WriteRegStr HKCU "Software\Classes\google-chat-windows" "" "URL:Google Chat"
  WriteRegStr HKCU "Software\Classes\google-chat-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\google-chat-windows\shell\open\command" "" '"$INSTDIR\Google Chat.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Google Chat"
  DeleteRegKey HKCU "Software\Classes\google-chat-windows"
!macroend

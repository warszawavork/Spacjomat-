Set FSO = CreateObject("Scripting.FileSystemObject")
Set WshShell = CreateObject("WScript.Shell")
AppDir = FSO.GetParentFolderName(WScript.ScriptFullName)
WshShell.CurrentDirectory = AppDir
ExePath = AppDir & "\Spacjomat.exe"
If FSO.FileExists(ExePath) Then
    WshShell.Run """" & ExePath & """", 0, False
Else
    WshShell.Run "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File """ & AppDir & "\Spacjomat.ps1""", 0, False
End If

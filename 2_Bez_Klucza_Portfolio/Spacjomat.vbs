' Spacjomat - lekki nadzorca w tle (zero okna konsoli, auto-restart po awarii)
Set FSO = CreateObject("Scripting.FileSystemObject")
Set WshShell = CreateObject("WScript.Shell")
AppDir = FSO.GetParentFolderName(WScript.ScriptFullName)
WshShell.CurrentDirectory = AppDir
ExePath = AppDir & "\Spacjomat.exe"
Ps1Path = AppDir & "\Spacjomat.ps1"

Dim envProc
Set envProc = WshShell.Environment("PROCESS")
envProc("SPACJOMAT_DIR") = AppDir

Dim rapidCrashes, lastCrashTimer, rc, cmd
rapidCrashes = 0
lastCrashTimer = 0

Do
    If FSO.FileExists(ExePath) Then
        cmd = """" & ExePath & """"
    Else
        cmd = "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File """ & Ps1Path & """"
    End If

    rc = WshShell.Run(cmd, 0, True)

    ' Kod 99 = celowe zamkniecie (Zakoncz / Restart / aplikacja juz dziala) -> wyjdz czysto
    If rc = 99 Then Exit Do

    ' Nieoczekiwane zamkniecie -> cichy auto-restart z ochrona przed petla awarii
    envProc("SPACJOMAT_SILENT") = "1"
    If (Timer - lastCrashTimer) < 60 And (Timer >= lastCrashTimer) Then
        rapidCrashes = rapidCrashes + 1
    Else
        rapidCrashes = 1
    End If
    lastCrashTimer = Timer

    If rapidCrashes > 5 Then
        WScript.Sleep 15000
    Else
        WScript.Sleep 1500
    End If
Loop

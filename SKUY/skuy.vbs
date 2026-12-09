Set WshShell = CreateObject("WScript.Shell")

WshShell.CurrentDirectory = CreateObject("Scripting.FileSystemObject").GetParentFolderName(WScript.ScriptFullName)

WshShell.Run "powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File ""start.ps1""", 0, False

Set WshShell = Nothing

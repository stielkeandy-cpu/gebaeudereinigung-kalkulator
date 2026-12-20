Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
dir = fso.GetParentFolderName(WScript.ScriptFullName)
html = dir & "\index.html"
uri = "file:///" & Replace(html, "\", "/")
Function RunApp(exe)
  On Error Resume Next
  If fso.FileExists(exe) Then
    sh.Run """" & exe & """ --app=""" & uri & """ --window-size=1360,900", 1, False
    RunApp = True
  Else
    RunApp = False
  End If
End Function
ok = RunApp("C:\Program Files\Microsoft\Edge\Application\msedge.exe")
If Not ok Then ok = RunApp("C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe")
If Not ok Then ok = RunApp("C:\Program Files\Google\Chrome\Application\chrome.exe")
If Not ok Then ok = RunApp("C:\Program Files (x86)\Google\Chrome\Application\chrome.exe")
If Not ok Then sh.Run """" & html & """", 1, False

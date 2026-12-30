Attribute VB_Name = "Module1"
Option Explicit

' The VB6 side of the reproducer: node scripts/bug_repro.mjs vb6 usercontrol-not-created-on-second-load
' Form1 holds one user control. It is loaded, used and unloaded twice, and VB6 creates the
' control each time. UC1's Initialize event writes to file 9 while LogOpen is True. VB6 also raises
' the event while it builds the project, when the file is not open.

Public LogOpen As Boolean

Private Sub UseForm(ByVal Which As String)
    Dim Ctl As UC1
    Load Form1
    On Error Resume Next
    Set Ctl = Form1.UC1_1
    If Err.Number <> 0 Then
        Print #9, Which & ": error " & Err.Number & " " & Err.Description
    Else
        Print #9, Which & ": Value " & Ctl.Value
    End If
    On Error GoTo 0
    Set Ctl = Nothing
    Unload Form1
End Sub

Sub Main()
    On Error GoTo Fail
    Open App.Path & "\out.txt" For Output As #9
    LogOpen = True
    UseForm "load 1"
    UseForm "load 2"
    LogOpen = False
    Close #9
    Exit Sub
Fail:
    On Error Resume Next
    Print #9, "unhandled error " & Err.Number & ": " & Err.Description
    Close #9
End Sub

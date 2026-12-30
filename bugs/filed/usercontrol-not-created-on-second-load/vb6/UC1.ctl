VERSION 5.00
Begin VB.UserControl UC1
   ClientHeight    =   1000
   ClientLeft      =   0
   ClientTop       =   0
   ClientWidth     =   1000
   ScaleHeight     =   1000
   ScaleWidth      =   1000
End
Attribute VB_Name = "UC1"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = True
Attribute VB_PredeclaredId = False
Attribute VB_Exposed = False
Option Explicit

Private Sub UserControl_Initialize()
    If LogOpen Then Print #9, "UC1 Initialize"
End Sub

Public Property Get Value() As Long
    Value = 7
End Property

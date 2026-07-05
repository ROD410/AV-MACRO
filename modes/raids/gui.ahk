; ==========================
; Raids MODE GUI
; ==========================
CreateRaidsGUI()
{
    global

    Gui, Raids:New
    Gui, Raids:+AlwaysOnTop -MaximizeBox
    Gui, Raids:Margin, 30, 20
    Gui, Raids:Color, 121212

    Gui, Raids:Add, Text, x0 y0 w450 h3 Background3A8DFF

    Gui, Raids:Font, s9 Bold, Segoe UI
    Gui, Raids:Add, Button, x20 y15 w80 h30 gBackToMain, < Back

    Gui, Raids:Font, s22 Bold, Segoe UI
    Gui, Raids:Add, Text, cFFFFFF Center w450 y+15, RAIDS

    Gui, Raids:Font, s14 Bold, Segoe UI
    Gui, Raids:Add, Text, cFFAA00 Center w450 y+60, Coming Soon

    Gui, Raids:Font, s9, Segoe UI
    Gui, Raids:Add, Text, cAAAAAA Center w450 y+15, This mode is under development

    Gui, Raids:Font, s8 Bold, Segoe UI
    Gui, Raids:Add, Text, x30 y+100 w390 Right c888888, RODNEY PH YT

    Gui, Raids:Show, w450 h330, AV Macro - Raids
}

RaidsGuiClose:
Gosub, BackToMain
return

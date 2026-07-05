; ==========================
; Odyssey MODE GUI
; ==========================
CreateOdysseyGUI()
{
    global

    Gui, Odyssey:New
    Gui, Odyssey:+AlwaysOnTop -MaximizeBox
    Gui, Odyssey:Margin, 30, 20
    Gui, Odyssey:Color, 121212

    Gui, Odyssey:Add, Text, x0 y0 w450 h3 Background3A8DFF

    Gui, Odyssey:Font, s9 Bold, Segoe UI
    Gui, Odyssey:Add, Button, x20 y15 w80 h30 gBackToMain, < Back

    Gui, Odyssey:Font, s22 Bold, Segoe UI
    Gui, Odyssey:Add, Text, cFFFFFF Center w450 y+15, ODYSSEY

    Gui, Odyssey:Font, s14 Bold, Segoe UI
    Gui, Odyssey:Add, Text, cFFAA00 Center w450 y+60, Coming Soon

    Gui, Odyssey:Font, s9, Segoe UI
    Gui, Odyssey:Add, Text, cAAAAAA Center w450 y+15, This mode is under development

    Gui, Odyssey:Font, s8 Bold, Segoe UI
    Gui, Odyssey:Add, Text, x30 y+100 w390 Right c888888, RODNEY PH YT

    Gui, Odyssey:Show, w450 h330, AV Macro - Odyssey
}

OdysseyGuiClose:
Gosub, BackToMain
return

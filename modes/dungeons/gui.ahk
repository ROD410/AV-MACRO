; ==========================
; Dungeons MODE GUI
; ==========================
CreateDungeonsGUI()
{
    global

    Gui, Dungeons:New
    Gui, Dungeons:+AlwaysOnTop -MaximizeBox
    Gui, Dungeons:Margin, 30, 20
    Gui, Dungeons:Color, 121212

    Gui, Dungeons:Add, Text, x0 y0 w450 h3 Background3A8DFF

    Gui, Dungeons:Font, s9 Bold, Segoe UI
    Gui, Dungeons:Add, Button, x20 y15 w80 h30 gBackToMain, < Back

    Gui, Dungeons:Font, s22 Bold, Segoe UI
    Gui, Dungeons:Add, Text, cFFFFFF Center w450 y+15, DUNGEONS

    Gui, Dungeons:Font, s14 Bold, Segoe UI
    Gui, Dungeons:Add, Text, cFFAA00 Center w450 y+60, Coming Soon

    Gui, Dungeons:Font, s9, Segoe UI
    Gui, Dungeons:Add, Text, cAAAAAA Center w450 y+15, This mode is under development

    Gui, Dungeons:Font, s8 Bold, Segoe UI
    Gui, Dungeons:Add, Text, x30 y+100 w390 Right c888888, RODNEY PH YT

    Gui, Dungeons:Show, w450 h330, AV Macro - Dungeons
}

DungeonsGuiClose:
Gosub, BackToMain
return

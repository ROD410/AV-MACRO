; ==========================
; Legend MODE GUI
; ==========================
CreateLegendGUI()
{
    global

    Gui, Legend:New
    Gui, Legend:+AlwaysOnTop -MaximizeBox
    Gui, Legend:Margin, 30, 20
    Gui, Legend:Color, 121212

    Gui, Legend:Add, Text, x0 y0 w450 h3 Background3A8DFF

    Gui, Legend:Font, s9 Bold, Segoe UI
    Gui, Legend:Add, Button, x20 y15 w80 h30 gBackToMain, < Back

    Gui, Legend:Font, s22 Bold, Segoe UI
    Gui, Legend:Add, Text, cFFFFFF Center w450 y+15, LEGEND STAGES

    Gui, Legend:Font, s14 Bold, Segoe UI
    Gui, Legend:Add, Text, cFFAA00 Center w450 y+60, Coming Soon

    Gui, Legend:Font, s9, Segoe UI
    Gui, Legend:Add, Text, cAAAAAA Center w450 y+15, This mode is under development

    Gui, Legend:Font, s8 Bold, Segoe UI
    Gui, Legend:Add, Text, x30 y+100 w390 Right c888888, RODNEY PH YT

    Gui, Legend:Show, w450 h330, AV Macro - Legend
}

LegendGuiClose:
Gosub, BackToMain
return

; ==========================
; Worldlines MODE GUI
; ==========================
CreateWorldlinesGUI()
{
    global

    Gui, Worldlines:New
    Gui, Worldlines:+AlwaysOnTop -MaximizeBox
    Gui, Worldlines:Margin, 30, 20
    Gui, Worldlines:Color, 121212

    Gui, Worldlines:Add, Text, x0 y0 w450 h3 Background3A8DFF

    Gui, Worldlines:Font, s9 Bold, Segoe UI
    Gui, Worldlines:Add, Button, x20 y15 w80 h30 gBackToMain, < Back

    Gui, Worldlines:Font, s22 Bold, Segoe UI
    Gui, Worldlines:Add, Text, cFFFFFF Center w450 y+15, WORLDLINES

    Gui, Worldlines:Font, s14 Bold, Segoe UI
    Gui, Worldlines:Add, Text, cFFAA00 Center w450 y+60, Coming Soon

    Gui, Worldlines:Font, s9, Segoe UI
    Gui, Worldlines:Add, Text, cAAAAAA Center w450 y+15, This mode is under development

    Gui, Worldlines:Font, s8 Bold, Segoe UI
    Gui, Worldlines:Add, Text, x30 y+100 w390 Right c888888, RODNEY PH YT

    Gui, Worldlines:Show, w450 h330, AV Macro - Worldlines
}

WorldlinesGuiClose:
Gosub, BackToMain
return

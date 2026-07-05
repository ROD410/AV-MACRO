; ==========================
; Boss MODE GUI
; ==========================
CreateBossGUI()
{
    global

    Gui, Boss:New
    Gui, Boss:+AlwaysOnTop -MaximizeBox
    Gui, Boss:Margin, 30, 20
    Gui, Boss:Color, 121212

    Gui, Boss:Add, Text, x0 y0 w450 h3 Background3A8DFF

    Gui, Boss:Font, s9 Bold, Segoe UI
    Gui, Boss:Add, Button, x20 y15 w80 h30 gBackToMain, < Back

    Gui, Boss:Font, s22 Bold, Segoe UI
    Gui, Boss:Add, Text, cFFFFFF Center w450 y+15, BOSS EVENT

    Gui, Boss:Font, s14 Bold, Segoe UI
    Gui, Boss:Add, Text, cFFAA00 Center w450 y+60, Coming Soon

    Gui, Boss:Font, s9, Segoe UI
    Gui, Boss:Add, Text, cAAAAAA Center w450 y+15, This mode is under development

    Gui, Boss:Font, s8 Bold, Segoe UI
    Gui, Boss:Add, Text, x30 y+100 w390 Right c888888, RODNEY PH YT

    Gui, Boss:Show, w450 h330, AV Macro - Boss
}

BossGuiClose:
Gosub, BackToMain
return

; ==========================
; Challenges MODE GUI
; ==========================
CreateChallengesGUI()
{
    global

    Gui, Challenges:New
    Gui, Challenges:+AlwaysOnTop -MaximizeBox
    Gui, Challenges:Margin, 30, 20
    Gui, Challenges:Color, 121212

    Gui, Challenges:Add, Text, x0 y0 w450 h3 Background3A8DFF

    Gui, Challenges:Font, s9 Bold, Segoe UI
    Gui, Challenges:Add, Button, x20 y15 w80 h30 gBackToMain, < Back

    Gui, Challenges:Font, s22 Bold, Segoe UI
    Gui, Challenges:Add, Text, cFFFFFF Center w450 y+15, CHALLENGES

    Gui, Challenges:Font, s14 Bold, Segoe UI
    Gui, Challenges:Add, Text, cFFAA00 Center w450 y+60, Coming Soon

    Gui, Challenges:Font, s9, Segoe UI
    Gui, Challenges:Add, Text, cAAAAAA Center w450 y+15, This mode is under development

    Gui, Challenges:Font, s8 Bold, Segoe UI
    Gui, Challenges:Add, Text, x30 y+100 w390 Right c888888, RODNEY PH YT

    Gui, Challenges:Show, w450 h330, AV Macro - Challenges
}

ChallengesGuiClose:
Gosub, BackToMain
return

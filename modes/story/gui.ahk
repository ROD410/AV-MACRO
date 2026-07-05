; ==========================
; Story MODE GUI
; ==========================
CreateStoryGUI()
{
    global

    Gui, Story:New
    Gui, Story:+AlwaysOnTop -MaximizeBox
    Gui, Story:Margin, 30, 20
    Gui, Story:Color, 121212

    Gui, Story:Add, Text, x0 y0 w450 h3 Background3A8DFF

    Gui, Story:Font, s9 Bold, Segoe UI
    Gui, Story:Add, Button, x20 y15 w80 h30 gBackToMain, < Back

    Gui, Story:Font, s22 Bold, Segoe UI
    Gui, Story:Add, Text, cFFFFFF Center w450 y+15, STORY MODE

    Gui, Story:Font, s14 Bold, Segoe UI
    Gui, Story:Add, Text, cFFAA00 Center w450 y+60, Coming Soon

    Gui, Story:Font, s9, Segoe UI
    Gui, Story:Add, Text, cAAAAAA Center w450 y+15, This mode is under development

    Gui, Story:Font, s8 Bold, Segoe UI
    Gui, Story:Add, Text, x30 y+100 w390 Right c888888, RODNEY PH YT

    Gui, Story:Show, w450 h330, AV Macro - Story
}

StoryGuiClose:
Gosub, BackToMain
return

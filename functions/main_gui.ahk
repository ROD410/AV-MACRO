; ==========================
; MAIN MENU GUI
; ==========================
CreateGUI()
{
    global

    Gui, Main:New
    Gui, Main:+AlwaysOnTop -MaximizeBox
    Gui, Main:Margin, 30, 20
    Gui, Main:Color, 121212

    ; ===== ACCENT BAR =====
    Gui, Main:Add, Text, x0 y0 w520 h3 Background3A8DFF

    ; ===== TITLE (ABSOLUTE POSITION) =====
    Gui, Main:Font, s22 Bold, Segoe UI
    Gui, Main:Add, Text, x0 y25 cFFFFFF Center w520, AV MACRO

    ; ===== SUBTITLE =====
    Gui, Main:Font, s10, Segoe UI
    Gui, Main:Add, Text, x0 y65 cAAAAAA Center w520, Choose a mode to configure

    ; ===== SETTINGS ICON (top-right, absolute) =====
    Gui, Main:Add, Picture, x475 y15 w30 h30 gOpenSettings, %IMG%settings_icon.png

    ; ===== MODE BUTTONS =====
    Gui, Main:Font, s10 Bold, Segoe UI
    
    ; Row 1
    Gui, Main:Add, Button, x30 y110 w150 h50 gOpenStoryGUI, Story Mode
    Gui, Main:Add, Button, x+15 yp w150 h50 gOpenLegendGUI, Legend Stages
    Gui, Main:Add, Button, x+15 yp w150 h50 gOpenChallengesGUI, Challenges
    
    ; Row 2
    Gui, Main:Add, Button, x30 y+15 w150 h50 gOpenBossGUI, Boss Event
    Gui, Main:Add, Button, x+15 yp w150 h50 gOpenRaidsGUI, Raids
    Gui, Main:Add, Button, x+15 yp w150 h50 gOpenDungeonsGUI, Dungeons
    
    ; Row 3
    Gui, Main:Add, Button, x30 y+15 w150 h50 gOpenWorldlinesGUI, Worldlines
    Gui, Main:Add, Button, x+15 yp w150 h50 gOpenOdysseyGUI, Odyssey
    Gui, Main:Add, Button, x+15 yp w150 h50 gOpenAdventureGUI Background3A8DFF, Adventure

    ; ===== WATERMARK =====
    Gui, Main:Font, s8 Bold, Segoe UI
    Gui, Main:Add, Text, x30 y+30 w460 Right c888888, RODNEY PH YT

    Gui, Main:Show, w520 h370, AV Macro
}

; ==========================
; MODE GUI OPENERS
; ==========================
OpenAdventureGUI:
Gui, Main:Hide
SelectedMode := "Adventure"
ModeGuiOpen := true
CreateAdventureGUI()
return

OpenStoryGUI:
Gui, Main:Hide
SelectedMode := "Story"
ModeGuiOpen := true
CreateStoryGUI()
return

OpenLegendGUI:
Gui, Main:Hide
SelectedMode := "Legend"
ModeGuiOpen := true
CreateLegendGUI()
return

OpenChallengesGUI:
Gui, Main:Hide
SelectedMode := "Challenges"
ModeGuiOpen := true
CreateChallengesGUI()
return

OpenBossGUI:
Gui, Main:Hide
SelectedMode := "Boss"
ModeGuiOpen := true
CreateBossGUI()
return

OpenRaidsGUI:
Gui, Main:Hide
SelectedMode := "Raids"
ModeGuiOpen := true
CreateRaidsGUI()
return

OpenDungeonsGUI:
Gui, Main:Hide
SelectedMode := "Dungeons"
ModeGuiOpen := true
CreateDungeonsGUI()
return

OpenWorldlinesGUI:
Gui, Main:Hide
SelectedMode := "Worldlines"
ModeGuiOpen := true
CreateWorldlinesGUI()
return

OpenOdysseyGUI:
Gui, Main:Hide
SelectedMode := "Odyssey"
ModeGuiOpen := true
CreateOdysseyGUI()
return

; ==========================
; BACK TO MAIN
; ==========================
BackToMain:
Gui, Adventure:Destroy
Gui, Story:Destroy
Gui, Legend:Destroy
Gui, Challenges:Destroy
Gui, Boss:Destroy
Gui, Raids:Destroy
Gui, Dungeons:Destroy
Gui, Worldlines:Destroy
Gui, Odyssey:Destroy
ModeGuiOpen := false
Gui, Main:Show
return

MainGuiClose:
ExitApp
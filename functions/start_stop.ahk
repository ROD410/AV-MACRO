; ==========================
; START BUTTON
; ==========================
StartMacro:
if (!Running)
{
    FloorsCleared := 0
    BossCount := 0
    
    ; Reset stats in current mode's GUI
    if (SelectedMode = "Adventure")
    {
        GuiControl, Adventure:, AdvFloorCount, 0
        GuiControl, Adventure:, AdvBossCount, 0
        Gui, Adventure:Hide
    }
    ; Add other modes here as they're built
    
    Running := true
    LastActionTime := A_TickCount
    
    CreateMiniGUI()
    RunSelectedMode()
}
return

; ==========================
; MODE ROUTER
; ==========================
RunSelectedMode()
{
    global SelectedMode
    
    if (SelectedMode = "Adventure")
        SetTimer, AdventureLoop, 300
    else if (SelectedMode = "Story")
        SetTimer, StoryLoop, 300
    else if (SelectedMode = "Legend")
        SetTimer, LegendLoop, 300
    else if (SelectedMode = "Challenges")
        SetTimer, ChallengesLoop, 300
    else if (SelectedMode = "Boss")
        SetTimer, BossLoop, 300
    else if (SelectedMode = "Raids")
        SetTimer, RaidsLoop, 300
    else if (SelectedMode = "Dungeons")
        SetTimer, DungeonsLoop, 300
    else if (SelectedMode = "Worldlines")
        SetTimer, WorldlinesLoop, 300
    else if (SelectedMode = "Odyssey")
        SetTimer, OdysseyLoop, 300
}

; ==========================
; STOP BUTTON
; ==========================
StopMacro:
if (Running)
{
    Running := false
    
    SetTimer, AdventureLoop, Off
    SetTimer, WaitLoop, Off
    SetTimer, StoryLoop, Off
    SetTimer, LegendLoop, Off
    SetTimer, ChallengesLoop, Off
    SetTimer, BossLoop, Off
    SetTimer, RaidsLoop, Off
    SetTimer, DungeonsLoop, Off
    SetTimer, WorldlinesLoop, Off
    SetTimer, OdysseyLoop, Off
    
    Gui, Mini:Destroy
    
    ; Show the current mode's GUI again
    if (SelectedMode = "Adventure")
        Gui, Adventure:Show
    ; Add other modes here as they're built
}
return

; ==========================
; HOTKEY TOGGLE (F1)
; Only works when a mode GUI is open (not on main menu)
; ==========================
F1::
; Block F1 when on main menu (no mode selected yet)
if (!ModeGuiOpen)
    return

if (Running)
    Gosub, StopMacro
else
    Gosub, StartMacro
return
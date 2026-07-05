; ==========================
; MINI GUI (Used by all modes)
; ==========================
CreateMiniGUI()
{
    global

    Gui, Mini:New
    Gui, Mini:+AlwaysOnTop -Caption +ToolWindow
    Gui, Mini:Color, 181818
    Gui, Mini:Margin, 12, 10

    Gui, Mini:Font, s10 Bold, Segoe UI
    Gui, Mini:Add, Text, vMiniModeText c3A8DFF Center w180, %SelectedMode%
    
    Gui, Mini:Font, s9 Bold, Segoe UI
    Gui, Mini:Add, Text, vMiniStatusText c00FF00 Center w180 y+5, RUNNING

    Gui, Mini:Font, s8, Segoe UI
    Gui, Mini:Add, Text, vMiniStatsText cBBBBBB Center w180 y+6, F: %FloorsCleared%   B: %BossCount%
    
    Gui, Mini:Font, s7, Segoe UI
    Gui, Mini:Add, Text, c666666 Center w180 y+8, F1 to Stop

    Gui, Mini:Show, x10 y60 w200 h100, MiniAV
    WinSet, Transparent, 210, MiniAV
}

; ==========================
; STATUS UPDATE (Mini GUI Only)
; ==========================
UpdateStatus(text, color := "FFFFFF")
{
    global
    GuiControl, Mini:, MiniStatusText, %text%
}

; ==========================
; STATS HELPERS
; ==========================
IncrementFloor()
{
    global
    FloorsCleared++
    
    if (SelectedMode = "Adventure")
        GuiControl, Adventure:, AdvFloorCount, %FloorsCleared%
    
    GuiControl, Mini:, MiniStatsText, F: %FloorsCleared%   B: %BossCount%
}

IncrementBoss()
{
    global
    BossCount++
    
    if (SelectedMode = "Adventure")
        GuiControl, Adventure:, AdvBossCount, %BossCount%
    
    GuiControl, Mini:, MiniStatsText, F: %FloorsCleared%   B: %BossCount%
}
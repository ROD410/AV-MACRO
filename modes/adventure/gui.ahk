; ==========================
; ADVENTURE MODE GUI
; ==========================
CreateAdventureGUI()
{
    global

    Gui, Adventure:New
    Gui, Adventure:+AlwaysOnTop -MaximizeBox
    Gui, Adventure:Margin, 30, 20
    Gui, Adventure:Color, 121212

    Gui, Adventure:Add, Text, x0 y0 w450 h3 Background3A8DFF

    Gui, Adventure:Font, s9 Bold, Segoe UI
    Gui, Adventure:Add, Button, x20 y15 w80 h30 gBackToMain, < Back

    Gui, Adventure:Add, Picture, x405 y15 w30 h30 gOpenAdventureOptions, %IMG%settings_icon.png

    Gui, Adventure:Font, s22 Bold, Segoe UI
    Gui, Adventure:Add, Text, x0 y70 cFFFFFF Center w450, ADVENTURE
    
    Gui, Adventure:Font, s9, Segoe UI
    Gui, Adventure:Add, Text, x0 y110 cAAAAAA Center w450, Auto-farm floors with zero badge detection

    Gui, Adventure:Font, s9, Segoe UI
    Gui, Adventure:Add, Text, x30 y160 cAAAAAA Center w195, FLOORS
    Gui, Adventure:Add, Text, x225 y160 cAAAAAA Center w195, BOSSES

    Gui, Adventure:Font, s24 Bold, Segoe UI
    Gui, Adventure:Add, Text, vAdvFloorCount x30 y180 c3A8DFF Center w195, 0
    Gui, Adventure:Add, Text, vAdvBossCount x225 y180 c3A8DFF Center w195, 0

    Gui, Adventure:Font, s11 Bold, Segoe UI
    Gui, Adventure:Add, Button, x75 y250 w140 h45 vAdvStartBtn gStartAdventure Background00AA00, START
    Gui, Adventure:Add, Button, x235 y250 w140 h45 vAdvStopBtn gStopMacro Disabled BackgroundAA0000, STOP

    Gui, Adventure:Font, s8, Segoe UI
    Gui, Adventure:Add, Text, x0 y310 cAAAAAA Center w450, Press F1 to Start/Stop

    Gui, Adventure:Font, s8 Bold, Segoe UI
    Gui, Adventure:Add, Text, x30 y360 w390 Right c888888, RODNEY PH YT

    Gui, Adventure:Show, w450 h400, AV Macro - Adventure
}


CreateAdventureOptionsGUI()
{
    global
    
    Gui, AdvOpts:New
    Gui, AdvOpts:+AlwaysOnTop -MaximizeBox +Owner
    Gui, AdvOpts:Color, 121212
    Gui, AdvOpts:Margin, 25, 20
    
    Gui, AdvOpts:Add, Text, x0 y0 w380 h3 Background3A8DFF
    
    Gui, AdvOpts:Font, s16 Bold, Segoe UI
    Gui, AdvOpts:Add, Text, x0 y20 cFFFFFF Center w380, ADVENTURE OPTIONS
    
    Gui, AdvOpts:Font, s9, Segoe UI
    Gui, AdvOpts:Add, Text, x0 y55 cAAAAAA Center w380, Configure Adventure mode behavior
    
    checkedStitches := StitchesAutoClose ? "Checked" : ""
    checkedTreasure := AdvStopTreasure ? "Checked" : ""
    checkedSkip := AutoSkipEnabled ? "Checked" : ""
    checkedCard := AutoCardEnabled ? "Checked" : ""
    
    Gui, AdvOpts:Font, s10, Segoe UI
    Gui, AdvOpts:Add, CheckBox, vOptAutoStitches x30 y100 w320 cFFFFFF %checkedStitches%, Auto-close Stitches Shop
    Gui, AdvOpts:Add, CheckBox, vOptStopTreasure x30 y125 w320 cFFFFFF %checkedTreasure%, Stop on Treasure Room
    Gui, AdvOpts:Add, CheckBox, vOptAutoSkip x30 y150 w320 cFFFFFF %checkedSkip%, Auto-Skip Card Selection (Elite)
    Gui, AdvOpts:Add, CheckBox, vOptAutoCard x30 y175 w320 cFFFFFF %checkedCard%, Auto-Select Card (Skull)
    
    Gui, AdvOpts:Font, s10 Bold, Segoe UI
    Gui, AdvOpts:Add, Text, x30 y210 cFFFFFF, FLOOR PRIORITY:
    
    Gui, AdvOpts:Font, s9, Segoe UI
    Gui, AdvOpts:Add, Text, x30 y235 cAAAAAA, 1st Priority:
    Gui, AdvOpts:Add, DropDownList, vOptPriority1 x120 y232 w200, Chest|Skull|Elite
    
    Gui, AdvOpts:Add, Text, x30 y265 cAAAAAA, 2nd Priority:
    Gui, AdvOpts:Add, DropDownList, vOptPriority2 x120 y262 w200, Chest|Skull|Elite
    
    Gui, AdvOpts:Add, Text, x30 y295 cAAAAAA, 3rd Priority:
    Gui, AdvOpts:Add, DropDownList, vOptPriority3 x120 y292 w200, Chest|Skull|Elite
    
    if (FloorPriority1 = "Chest")
        GuiControl, AdvOpts:Choose, OptPriority1, 1
    else if (FloorPriority1 = "Skull")
        GuiControl, AdvOpts:Choose, OptPriority1, 2
    else if (FloorPriority1 = "Elite")
        GuiControl, AdvOpts:Choose, OptPriority1, 3
    
    if (FloorPriority2 = "Chest")
        GuiControl, AdvOpts:Choose, OptPriority2, 1
    else if (FloorPriority2 = "Skull")
        GuiControl, AdvOpts:Choose, OptPriority2, 2
    else if (FloorPriority2 = "Elite")
        GuiControl, AdvOpts:Choose, OptPriority2, 3
    
    if (FloorPriority3 = "Chest")
        GuiControl, AdvOpts:Choose, OptPriority3, 1
    else if (FloorPriority3 = "Skull")
        GuiControl, AdvOpts:Choose, OptPriority3, 2
    else if (FloorPriority3 = "Elite")
        GuiControl, AdvOpts:Choose, OptPriority3, 3
    
    Gui, AdvOpts:Font, s8, Segoe UI
    Gui, AdvOpts:Add, Text, x30 y330 cAAAAAA, Priority: Mythic > Legendary > Epic > Rare (Cards)
    
    Gui, AdvOpts:Font, s10 Bold, Segoe UI
    Gui, AdvOpts:Add, Button, x30 y365 w150 h38 gSaveAdventureOptions Background00AA00, Save
    Gui, AdvOpts:Add, Button, x200 y365 w150 h38 gCancelAdventureOptions BackgroundAA0000, Cancel
    
    Gui, AdvOpts:Show, w380 h430, Adventure Options
}


; ==========================
; LABELS (Outside all functions)
; ==========================

StartAdventure:
Gosub, StartMacro
return

OpenAdventureOptions:
CreateAdventureOptionsGUI()
return

SaveAdventureOptions:
Gui, AdvOpts:Submit, NoHide

; VALIDATION: Check for duplicate priorities
if (OptPriority1 = OptPriority2 || OptPriority1 = OptPriority3 || OptPriority2 = OptPriority3)
{
    MsgBox, % (48+4096), Invalid Priority, All 3 priorities must be different!`n`nExample: Chest > Skull > Elite
    return
}

StitchesAutoClose := OptAutoStitches
AdvStopTreasure := OptStopTreasure
AutoSkipEnabled := OptAutoSkip
AutoCardEnabled := OptAutoCard
FloorPriority1 := OptPriority1
FloorPriority2 := OptPriority2
FloorPriority3 := OptPriority3

configFile := A_ScriptDir . "\config\adventure.ini"
IniWrite, %StitchesAutoClose%, %configFile%, Options, AutoStitches
IniWrite, %AdvStopTreasure%, %configFile%, Options, StopTreasure
IniWrite, %AutoSkipEnabled%, %configFile%, Options, AutoSkip
IniWrite, %AutoCardEnabled%, %configFile%, Options, AutoCard
IniWrite, %FloorPriority1%, %configFile%, Options, Priority1
IniWrite, %FloorPriority2%, %configFile%, Options, Priority2
IniWrite, %FloorPriority3%, %configFile%, Options, Priority3

Gui, AdvOpts:Destroy

; Show success message on top
MsgBox, % (64+4096), Settings Saved, Adventure options saved successfully!
return

CancelAdventureOptions:
Gui, AdvOpts:Destroy
return

AdventureGuiClose:
Gosub, BackToMain
return

AdvOptsGuiClose:
Gui, AdvOpts:Destroy
return
#SingleInstance Force
#Persistent
SetBatchLines, -1
CoordMode, Pixel, Screen
CoordMode, Mouse, Screen

; ==========================
; 1. ALL GLOBAL VARIABLES
; ==========================
global IMG := A_ScriptDir . "\images\"

; Map region for 1280x1024
global MapX1 := 55,  MapY1 := 225, MapX2 := 905,  MapY2 := 850
global BtnX1 := 930, BtnY1 := 300, BtnX2 := 1230, BtnY2 := 560

global NodeOffsetX := -40
global NodeOffsetY := 8

global Running := false
global LastActionTime := A_TickCount
global LastSkipCheck := 0
global LastCardCheck := 0

global FloorsCleared := 0
global BossCount := 0

; Cached image sizes
global ZeroW, ZeroH, AinzW, AinzH, EscanorW, EscanorH
global SelectBtnW, SelectBtnH, TreasureW, TreasureH, ShopW, ShopH
global StitchesXW, StitchesXH
global SkipW, SkipH
global CardMythicW, CardMythicH, CardLegendaryW, CardLegendaryH
global CardEpicW, CardEpicH, CardRareW, CardRareH
global ChooseCardW, ChooseCardH
global SkullW, SkullH, ChestW, ChestH, RedIconW, RedIconH

; Mode selection
global SelectedMode := "Adventure"

; Global settings (from Settings menu)
global StuckTimerSec := 30
global DetectionVariation := 100
global ScreenshotEnabled := true
global SoundAlertsEnabled := true

; Adventure-specific settings
global StitchesAutoClose := true
global AdvStopTreasure := true
global AutoSkipEnabled := true
global AutoCardEnabled := true

; Floor priority settings
global FloorPriority1 := "Chest"
global FloorPriority2 := "Skull"
global FloorPriority3 := "Elite"

global ModeGuiOpen := false

; ==========================
; 2. START THE APP
; ==========================
CacheImageSizes()
LoadSettings()
CreateGUI()
return

; ==========================
; 3. CACHE IMAGE SIZES (ONCE)
; ==========================
CacheImageSizes()
{
    GetImageSize(IMG . "zero.png", ZeroW, ZeroH)
    GetImageSize(IMG . "ainz.png", AinzW, AinzH)
    GetImageSize(IMG . "escanor.png", EscanorW, EscanorH)
    GetImageSize(IMG . "select_floor.png", SelectBtnW, SelectBtnH)
    GetImageSize(IMG . "treasure_room.png", TreasureW, TreasureH)
    GetImageSize(IMG . "stitches_shop.png", ShopW, ShopH)
    GetImageSize(IMG . "stitches_x.png", StitchesXW, StitchesXH)
    GetImageSize(IMG . "skip.png", SkipW, SkipH)
    GetImageSize(IMG . "card_mythic.png", CardMythicW, CardMythicH)
    GetImageSize(IMG . "card_legendary.png", CardLegendaryW, CardLegendaryH)
    GetImageSize(IMG . "card_epic.png", CardEpicW, CardEpicH)
    GetImageSize(IMG . "card_rare.png", CardRareW, CardRareH)
    GetImageSize(IMG . "choose_card.png", ChooseCardW, ChooseCardH)
    GetImageSize(IMG . "skull.png", SkullW, SkullH)
    GetImageSize(IMG . "chest.png", ChestW, ChestH)
    GetImageSize(IMG . "red_icon.png", RedIconW, RedIconH)
}

; ==========================
; 4. LOAD ALL SETTINGS
; ==========================
LoadSettings()
{
    global
    
    configDir := A_ScriptDir . "\config"
    if !FileExist(configDir)
        FileCreateDir, %configDir%
    
    LoadMainConfig()
    LoadAdventureConfig()
}

LoadMainConfig()
{
    global
    configFile := A_ScriptDir . "\config\main.ini"
    
    if !FileExist(configFile)
    {
        SaveDefaultMainConfig()
        return
    }
    
    IniRead, StuckTimerSec, %configFile%, General, StuckTimerSec, 30
    IniRead, DetectionVariation, %configFile%, General, DetectionVariation, 100
    IniRead, ScreenshotEnabled, %configFile%, Features, ScreenshotEnabled, 1
    IniRead, SoundAlertsEnabled, %configFile%, Features, SoundAlertsEnabled, 1
}

SaveDefaultMainConfig()
{
    global
    configFile := A_ScriptDir . "\config\main.ini"
    
    IniWrite, 30, %configFile%, General, StuckTimerSec
    IniWrite, 100, %configFile%, General, DetectionVariation
    IniWrite, 1, %configFile%, Features, ScreenshotEnabled
    IniWrite, 1, %configFile%, Features, SoundAlertsEnabled
}

LoadAdventureConfig()
{
    global
    configFile := A_ScriptDir . "\config\adventure.ini"
    
    if !FileExist(configFile)
    {
        SaveDefaultAdventureConfig()
        return
    }
    
    IniRead, StitchesAutoClose, %configFile%, Options, AutoStitches, 1
    IniRead, AdvStopTreasure, %configFile%, Options, StopTreasure, 1
    IniRead, AutoSkipEnabled, %configFile%, Options, AutoSkip, 1
    IniRead, AutoCardEnabled, %configFile%, Options, AutoCard, 1
    IniRead, FloorPriority1, %configFile%, Options, Priority1, Chest
    IniRead, FloorPriority2, %configFile%, Options, Priority2, Skull
    IniRead, FloorPriority3, %configFile%, Options, Priority3, Elite
}

SaveDefaultAdventureConfig()
{
    global
    configFile := A_ScriptDir . "\config\adventure.ini"
    
    IniWrite, 1, %configFile%, Options, AutoStitches
    IniWrite, 1, %configFile%, Options, StopTreasure
    IniWrite, 1, %configFile%, Options, AutoSkip
    IniWrite, 1, %configFile%, Options, AutoCard
    IniWrite, Chest, %configFile%, Options, Priority1
    IniWrite, Skull, %configFile%, Options, Priority2
    IniWrite, Elite, %configFile%, Options, Priority3
}

; ==========================
; 5. ALL INCLUDES (ORDER MATTERS!)
; ==========================

; Core Utils
#Include %A_ScriptDir%\functions\image_utils.ahk
#Include %A_ScriptDir%\functions\screenshot_system.ahk

; All Mode Loops FIRST
#Include %A_ScriptDir%\modes\adventure\main.ahk
#Include %A_ScriptDir%\modes\adventure\floor_system.ahk
#Include %A_ScriptDir%\modes\adventure\boss_system.ahk
#Include %A_ScriptDir%\modes\adventure\wait_system.ahk
#Include %A_ScriptDir%\modes\adventure\detect_system.ahk
#Include %A_ScriptDir%\modes\adventure\card_system.ahk

#Include %A_ScriptDir%\modes\story\main.ahk
#Include %A_ScriptDir%\modes\legend\main.ahk
#Include %A_ScriptDir%\modes\challenges\main.ahk
#Include %A_ScriptDir%\modes\boss_event\main.ahk
#Include %A_ScriptDir%\modes\raids\main.ahk
#Include %A_ScriptDir%\modes\dungeons\main.ahk
#Include %A_ScriptDir%\modes\worldlines\main.ahk
#Include %A_ScriptDir%\modes\odyssey\main.ahk

; All Mode GUIs
#Include %A_ScriptDir%\modes\adventure\gui.ahk
#Include %A_ScriptDir%\modes\story\gui.ahk
#Include %A_ScriptDir%\modes\legend\gui.ahk
#Include %A_ScriptDir%\modes\challenges\gui.ahk
#Include %A_ScriptDir%\modes\boss_event\gui.ahk
#Include %A_ScriptDir%\modes\raids\gui.ahk
#Include %A_ScriptDir%\modes\dungeons\gui.ahk
#Include %A_ScriptDir%\modes\worldlines\gui.ahk
#Include %A_ScriptDir%\modes\odyssey\gui.ahk

; Core GUI Systems
#Include %A_ScriptDir%\functions\main_gui.ahk
#Include %A_ScriptDir%\functions\mini_gui.ahk
#Include %A_ScriptDir%\functions\settings_gui.ahk

; Start/Stop (MUST BE LAST)
#Include %A_ScriptDir%\functions\start_stop.ahk

F3::
{
    badgeX := []
    badgeY := []
    zeroPath := IMG . "zero.png"
    sx := MapX1
    sy := MapY1
    
    Loop
    {
        ImageSearch, zx, zy, %sx%, %sy%, %MapX2%, %MapY2%, *140 %zeroPath%
        if (ErrorLevel != 0)
            break
        
        badgeX.Push(zx)
        badgeY.Push(zy)
        
        sx := zx + ZeroW
        if (sx > MapX2 - ZeroW)
        {
            sx := MapX1
            sy := zy + ZeroH
        }
        
        if (sy > MapY2)
            break
    }
    
    badgeCount := badgeX.Length()
    result := "Priority: " . FloorPriority1 . " > " . FloorPriority2 . " > " . FloorPriority3 . "`n`n"
    result .= "Found " . badgeCount . " badges:`n`n"
    
    Loop, %badgeCount%
    {
        floorType := GetFloorType(badgeX[A_Index], badgeY[A_Index])
        result .= "Badge " . A_Index . " at (" . badgeX[A_Index] . "," . badgeY[A_Index] . ") = " . floorType . "`n"
    }
    
    MsgBox, %result%
}
return
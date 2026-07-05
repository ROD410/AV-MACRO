; ==========================
; SETTINGS BUTTON
; ==========================
OpenSettings:
CreateSettingsGUI()
return

; ==========================
; SETTINGS GUI (Global settings only)
; ==========================
CreateSettingsGUI()
{
    global
    
    Gui, Settings:New
    Gui, Settings:+AlwaysOnTop -MaximizeBox
    Gui, Settings:Color, 121212
    Gui, Settings:Margin, 25, 20
    
    Gui, Settings:Font, s16 Bold, Segoe UI
    Gui, Settings:Add, Text, cFFFFFF Center w350, GLOBAL SETTINGS
    
    Gui, Settings:Font, s9, Segoe UI
    Gui, Settings:Add, Text, cAAAAAA Center w350 y+3, Applies to all modes
    
    Gui, Settings:Font, s10, Segoe UI
    Gui, Settings:Add, Text, cAAAAAA y+20, Anti-Stuck Timer (seconds):
    Gui, Settings:Add, Edit, vStuckTimerEdit w300 y+3, %StuckTimerSec%
    
    Gui, Settings:Add, Text, cAAAAAA y+15, Detection Variation (higher = more lenient):
    Gui, Settings:Add, Edit, vVariationEdit w300 y+3, %DetectionVariation%
    
    checkedScreenshot := ScreenshotEnabled ? "Checked" : ""
    checkedSound := SoundAlertsEnabled ? "Checked" : ""
    
    Gui, Settings:Add, CheckBox, vScreenshotCheck y+20 cFFFFFF %checkedScreenshot%, Enable Stuck Screenshots
    Gui, Settings:Add, CheckBox, vSoundCheck y+10 cFFFFFF %checkedSound%, Enable Sound Alerts
    
    Gui, Settings:Font, s10 Bold, Segoe UI
    Gui, Settings:Add, Button, x25 y+25 w150 h35 gSaveSettings Background00AA00, Save
    Gui, Settings:Add, Button, x+15 yp w150 h35 gCancelSettings BackgroundAA0000, Cancel
    
    Gui, Settings:Show, w350 h340, AV Macro Settings
}


; ==========================
; LABELS (Outside all functions)
; ==========================

SaveSettings:
Gui, Settings:Submit, NoHide

StuckTimerSec := StuckTimerEdit
DetectionVariation := VariationEdit
ScreenshotEnabled := ScreenshotCheck
SoundAlertsEnabled := SoundCheck

configFile := A_ScriptDir . "\config\main.ini"
IniWrite, %StuckTimerSec%, %configFile%, General, StuckTimerSec
IniWrite, %DetectionVariation%, %configFile%, General, DetectionVariation
IniWrite, %ScreenshotEnabled%, %configFile%, Features, ScreenshotEnabled
IniWrite, %SoundAlertsEnabled%, %configFile%, Features, SoundAlertsEnabled

Gui, Settings:Destroy

MsgBox, % (64+4096), Settings Saved, Global settings saved successfully!
return

CancelSettings:
Gui, Settings:Destroy
return
; ==========================
; ADVENTURE MODE MAIN LOOP
; ==========================
AdventureLoop:
if (!Running)
    return

; SPECIAL ROOM DETECTION
if DetectSpecialRoom()
{
    SetTimer, AdventureLoop, Off
    return
}

; ANTI-STUCK CHECK
if (A_TickCount - LastActionTime > (StuckTimerSec * 1000))
{
    if (ScreenshotEnabled)
    {
        UpdateStatus("STUCK - SAVING SCREENSHOT...", "FF8800")
        screenshotFile := TakeStuckScreenshot()
    }
    
    if (SoundAlertsEnabled)
        SoundBeep, 2000, 300
    
    UpdateStatus("STUCK - RECOVERING...", "FF8800")
    LastActionTime := A_TickCount
    
    Send, {Escape}
    Sleep, 500
    
    centerX := (MapX1 + MapX2) // 2
    centerY := (MapY1 + MapY2) // 2
    Click, %centerX%, %centerY%
    Sleep, 500
    
    UpdateStatus("RECOVERED - RESUMING", "00FFFF")
    return
}

; TRY SELECT FLOOR
if TryNextFloor()
{
    IncrementFloor()
    UpdateStatus("FLOOR SELECTED", "00FFFF")
    LastActionTime := A_TickCount

    SetTimer, AdventureLoop, Off
    SetTimer, WaitLoop, 400
}
return
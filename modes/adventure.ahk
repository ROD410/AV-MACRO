; ==========================
; ADVENTURE MODE
; Uses Zero badge detection + special rooms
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


; ==========================
; ADVENTURE FLOOR SELECTION LOGIC
; ==========================
TryNextFloor()
{
    global Img, MapX1, MapY1, MapX2, MapY2
    global NodeOffsetX, NodeOffsetY, ZeroW, ZeroH
    global DetectionVariation

    UpdateStatus("Checking floors...", "FFFF00")

    zeroPath := IMG . "zero.png"
    sx := MapX1
    sy := MapY1

    Loop
    {
        ImageSearch, zx, zy, %sx%, %sy%, %MapX2%, %MapY2%, *%DetectionVariation% %zeroPath%
        if (ErrorLevel != 0)
            break

        nodeX := zx + NodeOffsetX
        nodeY := zy + (ZeroH // 2) + NodeOffsetY

        if IsBossNear(nodeX, nodeY)
        {
            IncrementBoss()
            return true
        }

        Click, %nodeX%, %nodeY%
        
        Loop, 3
        {
            Sleep, 200
            if ClickSelectButton()
                return true
        }

        sx := zx + ZeroW
        if (sx > MapX2 - ZeroW)
        {
            sx := MapX1
            sy := zy + ZeroH
        }
        
        if (sy > MapY2)
            break
    }

    return false
}
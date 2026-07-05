; ==========================
; WAIT LOOP (Between Floors)
; ==========================
WaitLoop:
if (!Running)
{
    SetTimer, WaitLoop, Off
    return
}

; Reset stuck timer while WaitLoop is active
LastActionTime := A_TickCount

; CHECK SPECIAL ROOMS WHILE WAITING
if DetectSpecialRoom()
{
    SetTimer, WaitLoop, Off
    return
}

; ==========================
; AUTO CARD SELECTION (Skull Floors)
; ==========================
if (AutoCardEnabled && (A_TickCount - LastCardCheck > 800))
{
    LastCardCheck := A_TickCount
    
    if TryAutoSelectCard()
    {
        Sleep, 800
        return
    }
}

; ==========================
; AUTO CLICK SKIP BUTTON (Elite Floors)
; ==========================
if (AutoSkipEnabled && (A_TickCount - LastSkipCheck > 800))
{
    LastSkipCheck := A_TickCount
    
    skipPath := IMG . "skip.png"
    SkipX1 := 550
    SkipY1 := 900
    SkipX2 := 730
    SkipY2 := 990

    ImageSearch, skx, sky, %SkipX1%, %SkipY1%, %SkipX2%, %SkipY2%, *40 %skipPath%
    if (ErrorLevel = 0)
    {
        clickX := skx + (SkipW // 2)
        clickY := sky + (SkipH // 2)
        Click, %clickX%, %clickY%
        UpdateStatus("SKIP CLICKED", "00FFFF")
        Sleep, 800
    }
}

UpdateStatus("Waiting for map...", "FFFF00")

; Map return detection - use STRICTER variation (*100) to avoid false positives
ImageSearch, fx, fy, %MapX1%, %MapY1%, %MapX2%, %MapY2%, *100 %IMG%\zero.png
if (ErrorLevel = 0)
{
    Sleep, 300
    ImageSearch, fx2, fy2, %MapX1%, %MapY1%, %MapX2%, %MapY2%, *100 %IMG%\zero.png
    if (ErrorLevel = 0)
    {
        SetTimer, WaitLoop, Off
        LastActionTime := A_TickCount
        SetTimer, AdventureLoop, 300
    }
}
return
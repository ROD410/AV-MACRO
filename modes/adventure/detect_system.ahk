; ==========================
; SPECIAL ROOM DETECTION
; ==========================
DetectSpecialRoom()
{
    global Img, TreasureW, TreasureH, ShopW, ShopH, StitchesXW, StitchesXH
    global StitchesAutoClose, SoundAlertsEnabled, AdvStopTreasure

    ; Only check special rooms once every 2000ms
    static LastSpecialCheck := 0
    if (A_TickCount - LastSpecialCheck < 2000)
        return false

    LastSpecialCheck := A_TickCount

    treasurePath := IMG . "treasure_room.png"
    shopPath := IMG . "stitches_shop.png"
    xPath := IMG . "stitches_x.png"

    PopupX1 := 390
    PopupY1 := 250
    PopupX2 := 890
    PopupY2 := 780

    ; WIDER X search area to catch new game layout
    XSearchX1 := 750
    XSearchY1 := 260
    XSearchX2 := 890
    XSearchY2 := 360

    ; TREASURE ROOM = STOP MACRO
    if (AdvStopTreasure)
    {
        ImageSearch, tx, ty, %PopupX1%, %PopupY1%, %PopupX2%, %PopupY2%, *35 %treasurePath%
        if (ErrorLevel = 0)
        {
            Gosub, StopMacro
            UpdateStatus("TREASURE ROOM! MACRO STOPPED", "FF0000")

            if (SoundAlertsEnabled)
            {
                Loop, 3
                {
                    SoundBeep, 1500, 400
                    Sleep, 200
                }
            }

            return true
        }
    }

    ; STITCHES SHOP = AUTO-CLOSE
    if (StitchesAutoClose)
    {
        ImageSearch, sx, sy, %PopupX1%, %PopupY1%, %PopupX2%, %PopupY2%, *35 %shopPath%
        if (ErrorLevel = 0)
        {
            UpdateStatus("STITCHES SHOP DETECTED", "FFAA00")
            if (SoundAlertsEnabled)
                SoundBeep, 1200, 150

            Sleep, 500  ; give popup time to fully render

            ; Try with lenient variation first
            ImageSearch, xx, xy, %XSearchX1%, %XSearchY1%, %XSearchX2%, %XSearchY2%, *80 %xPath%
            if (ErrorLevel = 0)
            {
                clickX := xx + (StitchesXW // 2)
                clickY := xy + (StitchesXH // 2)

                Click, %clickX%, %clickY%
                Sleep, 500

                UpdateStatus("STITCHES CLOSED", "00FF00")
            }
            else
            {
                ; FALLBACK: Click the known X position directly
                UpdateStatus("STITCHES X NOT FOUND - USING FALLBACK", "FF8800")
                Click, 830, 300
                Sleep, 500
                
                if (SoundAlertsEnabled)
                    SoundBeep, 800, 400
                TakeStuckScreenshot()
            }

            return false
        }
    }

    return false
}
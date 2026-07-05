; ==========================
; FLOOR SELECTION LOGIC
; ==========================
TryNextFloor()
{
    global Img, MapX1, MapY1, MapX2, MapY2
    global NodeOffsetX, NodeOffsetY, ZeroW, ZeroH
    global AinzW, AinzH, EscanorW, EscanorH
    global DetectionVariation
    global FloorPriority1, FloorPriority2, FloorPriority3

    UpdateStatus("Checking floors...", "FFFF00")

    ; STEP 1: Collect all zero badges on map
    badgeX := []
    badgeY := []
    badgeType := []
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
        badgeType.Push("")
        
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
    if (badgeCount = 0)
        return false

    ; STEP 2: Identify what type each badge is
    hasKnownFloor := false
    Loop, %badgeCount%
    {
        badgeType[A_Index] := GetFloorType(badgeX[A_Index], badgeY[A_Index])
        if (badgeType[A_Index] = "Chest" || badgeType[A_Index] = "Skull" || badgeType[A_Index] = "Elite")
            hasKnownFloor := true
    }
    
    ; ==========================
    ; STEP 3: Try clicking by priority FIRST (Chest/Skull/Elite)
    ; ==========================
    priorities := [FloorPriority1, FloorPriority2, FloorPriority3]
    
    for i, priority in priorities
    {
        Loop, %badgeCount%
        {
            if (badgeType[A_Index] = priority)
            {
                nodeX := badgeX[A_Index] + NodeOffsetX
                nodeY := badgeY[A_Index] + (ZeroH // 2) + NodeOffsetY

                UpdateStatus("Clicking " . priority . " floor", "00FFFF")
                Click, %nodeX%, %nodeY%
                
                Loop, 3
                {
                    Sleep, 200
                    if ClickSelectButton()
                        return true
                }
            }
        }
    }
    
    ; ==========================
    ; STEP 4: Fallback - click any known floor type
    ; ==========================
    Loop, %badgeCount%
    {
        currentType := badgeType[A_Index]
        if (currentType = "Chest" || currentType = "Skull" || currentType = "Elite")
        {
            nodeX := badgeX[A_Index] + NodeOffsetX
            nodeY := badgeY[A_Index] + (ZeroH // 2) + NodeOffsetY

            UpdateStatus("Clicking " . currentType . " floor (fallback)", "FFAA00")
            Click, %nodeX%, %nodeY%
            
            Loop, 3
            {
                Sleep, 200
                if ClickSelectButton()
                    return true
            }
        }
    }
    
    ; ==========================
    ; STEP 5: BOSS CHECK - Only if NO regular floors exist on map
    ; This means the boss IS the next available floor
    ; ==========================
    if (!hasKnownFloor)
    {
        ainzPath := IMG . "ainz.png"
        escanorPath := IMG . "escanor.png"
        
        ; Try Ainz
        ImageSearch, bx, by, %MapX1%, %MapY1%, %MapX2%, %MapY2%, *%DetectionVariation% %ainzPath%
        if (ErrorLevel = 0)
        {
            clickX := bx + (AinzW // 2)
            clickY := by + (AinzH // 2)
            UpdateStatus("AINZ DETECTED - Clicking!", "FF00FF")
            Click, %clickX%, %clickY%
            Sleep, 600
            
            Loop, 6
            {
                if ClickSelectButton()
                {
                    IncrementBoss()
                    return true
                }
                Sleep, 300
            }
            return true
        }
        
        ; Try Escanor
        ImageSearch, bx, by, %MapX1%, %MapY1%, %MapX2%, %MapY2%, *%DetectionVariation% %escanorPath%
        if (ErrorLevel = 0)
        {
            clickX := bx + (EscanorW // 2)
            clickY := by + (EscanorH // 2)
            UpdateStatus("ESCANOR DETECTED - Clicking!", "FF00FF")
            Click, %clickX%, %clickY%
            Sleep, 600
            
            Loop, 6
            {
                if ClickSelectButton()
                {
                    IncrementBoss()
                    return true
                }
                Sleep, 300
            }
            return true
        }
    }
    
    return false
}


; ==========================
; DETECT FLOOR TYPE (Chest/Skull/Elite/Regular)
; ==========================
GetFloorType(bx, by)
{
    global Img
    
    areaX1 := bx - 70
    areaY1 := by - 50
    areaX2 := bx + 70
    areaY2 := by + 50
    
    ImageSearch, cx, cy, %areaX1%, %areaY1%, %areaX2%, %areaY2%, *100 %IMG%chest.png
    if (ErrorLevel = 0)
        return "Chest"
    
    ImageSearch, sx, sy, %areaX1%, %areaY1%, %areaX2%, %areaY2%, *100 %IMG%skull.png
    if (ErrorLevel = 0)
        return "Skull"
    
    ImageSearch, ex, ey, %areaX1%, %areaY1%, %areaX2%, %areaY2%, *100 %IMG%red_icon.png
    if (ErrorLevel = 0)
        return "Elite"
    
    return "Regular"
}


; ==========================
; SELECT BUTTON CLICKER
; ==========================
ClickSelectButton()
{
    global Img, BtnX1, BtnY1, BtnX2, BtnY2
    global SelectBtnW, SelectBtnH, DetectionVariation

    imgPath := IMG . "select_floor.png"

    ImageSearch, bx, by, %BtnX1%, %BtnY1%, %BtnX2%, %BtnY2%, *%DetectionVariation% %imgPath%
    if (ErrorLevel != 0)
        return false

    clickX := bx + (SelectBtnW // 2)
    clickY := by + (SelectBtnH // 2)
    Click, %clickX%, %clickY%
    return true
}
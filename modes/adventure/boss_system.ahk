; ==========================
; BOSS DETECTION
; ==========================
IsBossNear(x, y)
{
    global Img, AinzW, AinzH, EscanorW, EscanorH, DetectionVariation

    ainzPath := IMG . "ainz.png"
    escanorPath := IMG . "escanor.png"

    areaX1 := x - 60
    areaY1 := y - 60
    areaX2 := x + 60
    areaY2 := y + 60

    ImageSearch, bx, by, %areaX1%, %areaY1%, %areaX2%, %areaY2%, *%DetectionVariation% %ainzPath%
    if (ErrorLevel = 0)
    {
        clickX := bx + (AinzW // 2)
        clickY := by + (AinzH // 2)
        Click, %clickX%, %clickY%
        Sleep, 300
        if ClickSelectButton()
            return true
    }

    ImageSearch, bx, by, %areaX1%, %areaY1%, %areaX2%, %areaY2%, *%DetectionVariation% %escanorPath%
    if (ErrorLevel = 0)
    {
        clickX := bx + (EscanorW // 2)
        clickY := by + (EscanorH // 2)
        Click, %clickX%, %clickY%
        Sleep, 300
        if ClickSelectButton()
            return true
    }

    return false
}
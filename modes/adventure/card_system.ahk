; ==========================
; AUTO CARD SELECTION (Skull Floors)
; Only runs when "Choose a basic card" is visible
; Priority: Mythic > Legendary > Epic > Rare
; ==========================
TryAutoSelectCard()
{
    global Img, AutoCardEnabled
    
    if (!AutoCardEnabled)
        return false
    
    triggerPath := IMG . "choose_card.png"
    
    TriggerX1 := 300
    TriggerY1 := 30
    TriggerX2 := 1000
    TriggerY2 := 120
    
    ImageSearch, tx, ty, %TriggerX1%, %TriggerY1%, %TriggerX2%, %TriggerY2%, *40 %triggerPath%
    if (ErrorLevel != 0)
        return false
    
    ; CRITICAL FIX: Wait for cards to FULLY render before checking
    ; Cards have a fade-in animation that can cause misdetection
    Sleep, 800
    
    CardX1 := 150
    CardY1 := 200
    CardX2 := 1100
    CardY2 := 700
    
    tiers := ["mythic", "legendary", "epic", "rare"]
    tierCount := 4
    
    Loop, %tierCount%
    {
        tier := tiers[A_Index]
        cardPath := IMG . "card_" . tier . ".png"
        
        matches := []
        sx := CardX1
        sy := CardY1
        
        Loop
        {
            ImageSearch, cx, cy, %sx%, %sy%, %CardX2%, %CardY2%, *80 %cardPath%
            if (ErrorLevel != 0)
                break
            
            matches.Push({x: cx, y: cy})
            
            sx := cx + 50
            if (sx > CardX2 - 50)
            {
                sx := CardX1
                sy := cy + 30
            }
            
            if (sy > CardY2)
                break
        }
        
        matchCount := matches.Length()
        if (matchCount > 0)
        {
            Random, randomIndex, 1, %matchCount%
            selected := matches[randomIndex]
            
            clickX := selected.x + 40
            clickY := selected.y + 200
            
            Click, %clickX%, %clickY%
            Sleep, 500
            
            UpdateStatus("PICKED " . tier, "00FFFF")
            return true
        }
    }
    
    UpdateStatus("CARD SCREEN - WAITING", "FFAA00")
    return false
}
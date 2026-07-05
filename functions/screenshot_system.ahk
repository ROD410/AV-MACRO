; ==========================
; SCREENSHOT SYSTEM
; Takes screenshot when macro gets stuck
; ==========================
TakeStuckScreenshot()
{
    ; Create timestamp for filename
    FormatTime, timestamp,, yyyy-MM-dd_HH-mm-ss
    
    ; Full path for screenshot
    filename := A_ScriptDir . "\screenshots\Stuck_" . timestamp . ".png"
    
    ; Use PowerShell to take screenshot (built into Windows, no libraries needed)
    psCommand := "Add-Type -AssemblyName System.Windows.Forms;"
              . "Add-Type -AssemblyName System.Drawing;"
              . "$screen = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds;"
              . "$bitmap = New-Object System.Drawing.Bitmap $screen.Width, $screen.Height;"
              . "$graphics = [System.Drawing.Graphics]::FromImage($bitmap);"
              . "$graphics.CopyFromScreen($screen.Location, [System.Drawing.Point]::Empty, $screen.Size);"
              . "$bitmap.Save('" . filename . "');"
              . "$graphics.Dispose();"
              . "$bitmap.Dispose();"
    
    RunWait, PowerShell.exe -Command "%psCommand%",, Hide
    
    return filename
}
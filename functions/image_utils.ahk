GetImageSize(file, ByRef w, ByRef h)
{
    Gui, ImgSize:Add, Picture, hwndhPic, %file%
    GuiControlGet, sz, ImgSize:Pos, %hPic%
    Gui, ImgSize:Destroy
    w := szW
    h := szH
}
local PANEL = {}

function PANEL:Init()
    self:SetSize(ScrW()*0.4,ScrH())
    self:SetText("options")
end

vgui.Register("Nyx.MOTD.GameOptions", PANEL, "NYX.MOTD.SubMenu")
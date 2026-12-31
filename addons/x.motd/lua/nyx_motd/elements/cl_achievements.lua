local PANEL = {}

function PANEL:Init()
    self:SetSize(ScrW()*0.4,ScrH())
    self:SetText("achievements")
end

vgui.Register("Nyx.MOTD.Achievements", PANEL, "NYX.MOTD.SubMenu")
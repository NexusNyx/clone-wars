local PANEL = {}

function PANEL:Init()
    self:SetSize(ScrW()*0.4,ScrH())
    self:SetText("rules")
end

vgui.Register("Nyx.MOTD.Rules", PANEL, "NYX.MOTD.SubMenu")
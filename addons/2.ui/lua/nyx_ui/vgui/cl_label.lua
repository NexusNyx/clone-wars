local PANEL = {}

function PANEL:Init()
    self:Dock(TOP)
    self:DockMargin(12,12,12,12)
    self:SetFont("StarJediParagraph")
    self:SetAutoStretchVertical(true)
    self:SetContentAlignment( 5)
end

vgui.Register( "NYX.UI.Label", PANEL, "DLabel" )

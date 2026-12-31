local PANEL = {}

function PANEL:Init()
    self.TextEntry = vgui.Create("DTextEntry",self)
    self.TextEntry:SetPlaceholderText( "search inventory...")
    self.TextEntry:SetFont("StarJediSubHeader")
    self.TextEntry:SetTextColor( NYX.UI.Outline)
    self.TextEntry:SetPaintBackground(false)
    self.TextEntry:Dock(FILL)
    self.TextEntry:DockMargin(2,2,2,2)
end

vgui.Register( "NYX.UI.InputField", PANEL, "NYX.UI.Panel" )
local PANEL = {}

function PANEL:Init()

end

function PANEL:Paint( w, h )
	surface.SetDrawColor( NYX.UI.Primary)
	surface.DrawRect(0,0,w,h)

	surface.SetDrawColor( NYX.UI.Outline)
	surface.DrawOutlinedRect(0,0,w,h,2)
end

vgui.Register( "NYX.UI.Panel", PANEL, "EditablePanel" )
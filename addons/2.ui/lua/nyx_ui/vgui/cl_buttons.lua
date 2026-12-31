local PANEL = {}

function PANEL:Init()
	self:SetFont("StarJediSubHeader")
	self:SetContentAlignment(5)
	self:SizeToContents()
	
	self.Hover = false
end

function PANEL:Paint( w, h )
	surface.SetDrawColor(NYX.UI.Primary)
	surface.DrawRect(0,0,w,h)

	surface.SetDrawColor( NYX.UI.Outline)
	surface.DrawOutlinedRect(0,0,w,h,2)
end

-- function PANEL:OnCursorEntered() --Way too annoying.
-- 	surface.PlaySound("everfall/miscellaneous/ux/navigation/navigation_tab_01.mp3")
-- end

function PANEL:DoClickInternal() --Cheap and dirt fix.
	surface.PlaySound("everfall/miscellaneous/ux/navigation/navigation_activate_01.mp3")
end

vgui.Register( "NYX.UI.Button", PANEL, "DButton" )
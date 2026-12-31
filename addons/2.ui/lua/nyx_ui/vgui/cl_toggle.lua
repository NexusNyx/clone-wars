local PANEL = {}

function PANEL:Init()
	self:SetFont("StarJediSubHeader")
	self:SetContentAlignment(5)
	self:SizeToContents()
    self:SetText("Enabled")
	
	self.Hover = false 

	self.Toggle = true
end


function PANEL:OnToggled(state)
	if state then
    	self:SetText("Enabled")
	else	
    	self:SetText("Disabled")
	end
end

function PANEL:Paint( w, h )
	surface.SetDrawColor(NYX.UI.Primary)
	surface.DrawRect(0,0,w,h)

	surface.SetDrawColor( NYX.UI.Outline)
	surface.DrawOutlinedRect(0,0,w,h,2)
end

function PANEL:GetToggle()
	return self.Toggle
end

function PANEL:SetToggle(bool)
	self.Toggle = bool
	self:OnToggled(self:GetToggle())
end


function PANEL:DoClickInternal() --Cheap and dirt fix.
	surface.PlaySound("everfall/miscellaneous/ux/navigation/navigation_activate_01.mp3")
	self:SetToggle(not self:GetToggle())
	self:OnToggled(self:GetToggle())
end

vgui.Register( "NYX.UI.ToggleButton", PANEL, "DButton" )
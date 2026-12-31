local PANEL = {}

function PANEL:Init()
    local sbar = self:GetVBar()
    function sbar:Paint(w, h)
	surface.SetDrawColor( NYX.UI.Outline)
        surface.DrawOutlinedRect(0,0,w,h,2)
    end
    function sbar.btnUp:Paint(w, h)
	surface.SetDrawColor( NYX.UI.Outline)
        surface.DrawOutlinedRect(0,0,w,h,2)
    end
    function sbar.btnDown:Paint(w, h)
	    surface.SetDrawColor( NYX.UI.Outline)
        surface.DrawOutlinedRect(0,0,w,h,2)
    end
    function sbar.btnGrip:Paint(w, h)
        draw.RoundedBox(0, 0, 0, w, h, NYX.UI.Outline)
    end
end

function PANEL:Paint(w,h)
	surface.SetDrawColor(NYX.UI.Primary)
	surface.DrawRect(0,0,w,h)
end

function PANEL:PaintOver(w,h)
	surface.SetDrawColor( NYX.UI.Outline)
	surface.DrawOutlinedRect(0,0,w,h,2)
end

vgui.Register( "NYX.UI.ScrollPanel", PANEL, "DScrollPanel" )
local PANEL = {}

function PANEL:Init()
    self:MakePopup()

    self.Header = vgui.Create("DPanel",self)
    self.Header:Dock(TOP)
    self.Header:SetTall(100)
    self.Header:DockMargin(0,0,0,12)
    function self.Header:Paint(w,h)

	    surface.SetDrawColor(NYX.UI.Primary)
        surface.DrawRect(0,0,w,h)
	    draw.SimpleText( self:GetParent().Title, "StarJediHeader", w/2, h/2, color_white, TEXT_ALIGN_CENTER,TEXT_ALIGN_CENTER )
	    surface.SetDrawColor( NYX.UI.Outline)
        surface.DrawOutlinedRect(0,0,w,h,2)
    end

    self.CloseButton = vgui.Create("NYX.UI.Button",self.Header)
    self.CloseButton:Dock(RIGHT)
    self.CloseButton:SetWide(100,100)
    self.CloseButton:DockMargin(12,12,12,12)
    self.CloseButton:SetText("x")
    function self.CloseButton:DoClick()
        self:GetParent():GetParent():Remove()
    end    
    function self.CloseButton:DoClickInternal()
        surface.PlaySound("everfall/miscellaneous/ux/navigation/navigation_back_01.mp3")
    end

end

function PANEL:SetTitle(text)
    self.Title = text
end

function PANEL:Paint( w, h )
	surface.SetDrawColor(NYX.UI.Primary)
	surface.DrawRect(0,100+12,w,h)

	surface.SetDrawColor( NYX.UI.Outline)
	surface.DrawOutlinedRect(0,100+12,w,h-112,2)
end

vgui.Register( "NYX.UI.Frame", PANEL, "EditablePanel" )
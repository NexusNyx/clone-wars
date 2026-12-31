local PANEL = {}

function PANEL:Init()
    self:MakePopup()

    self.TitleText = ""

    self.Title = vgui.Create("NYX.UI.Panel",self)
    self.Title:Dock(TOP)
    self.Title:SetSize(ScrW(),ScrH()*.08)
    function self.Title:PaintOver(w,h)
        draw.SimpleText(self:GetParent().TitleText,"StarJediHeader",w/2,h*.5,color_white,TEXT_ALIGN_CENTER,TEXT_ALIGN_CENTER)
    end
end

function PANEL:SetText(string)
    self.TitleText = string
end

function PANEL:OnSizeChanged(w, h)
    self:SetPos((0-w)+(ScrW()*0.2),0)
    self:MoveTo(ScrW()*0.2,0,.5,0)
end

vgui.Register("NYX.MOTD.SubMenu", PANEL, "NYX.UI.Panel")
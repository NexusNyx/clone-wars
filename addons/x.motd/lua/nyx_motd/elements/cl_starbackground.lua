local PANEL = {}

function PANEL:Init()
    self:MakePopup()
    self:SetPopupStayAtBack(true)
    self:SetSize(ScrW(),ScrH())
    self.pos = {}

    for i = 1,100 do
        self.pos[i] = {}
        self.pos[i].x = math.random(0,ScrW())
        self.pos[i].y = math.random(0,ScrH())
    end
end

function PANEL:Paint(w,h)
    surface.SetDrawColor(0,0,0)
    surface.DrawRect(0, 0, w, h)

    surface.SetDrawColor(255,255,255)
    for i = 1,100 do
        surface.DrawRect(self.pos[i].x, self.pos[i].y, 1, 1)
    end
end

function PANEL:Think()
    for i = 1,100 do
        if self.pos[i].x > ScrW() then
            self.pos[i].x = 0
        else
            self.pos[i].x = self.pos[i].x + 1 
        end
    end
end

vgui.Register("Nyx.MOTD.StarBackground", PANEL, "DPanel")
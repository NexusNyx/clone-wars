local intro = [[
    the year is 19 bby.

    the galactic republic is at war with a 
    separatist alliance known as the 
    "confederacy of independent systems".

    we are losing.

    the cis have taken control of our worlds,
    and have laid waste to kamino, the source
    of the republic's clone army.

    coruscant was our last bastion -
    the most secure capital in the galaxy.

    but not anymore.

    the cis has seized control of Coruscant, 
    scattering the republic across the known 
    galaxy.

    initial reports have confirmed heavy 
    military casualties on coruscant. the 
    supreme chancellor's wherabouts are 
    unknown.

    now, surviving leaders of coruscant 
    must prepare their response...

    units of highly-trained "clone troopers" 
    are ready to retake our home, one planet 
    at a time..

    this is a near-suicidal mission.

    but these troopers are the best of the 
    best.

    and restoring the republic could be the 
    most difficult mission of the war...
]]

local PANEL = {}

function PANEL:Init()
    self.IntroMusic = CreateSound( game.GetWorld(), "death_topthorn.ogg")
    self.IntroMusic:SetSoundLevel(0)

    self:MakePopup()
    self:SetSize(ScrW(),ScrH())
    self:SetPos(0,0)

    self.Fade = 0

    self.Text = vgui.Create("DLabel",self)
    self.Text:SetPos(0,ScrH())

    self.Text:SetFont("StarJediHeader")
    self.Text:SetText(intro)
    self.Text:SizeToContents()

    self.Text:MoveTo(0,-self.Text:GetTall(),90,5,-1,function()
        self.IntroMusic:FadeOut(3)
        timer.Simple(3, function()
            self:Remove()
        end)
    end)
end

function PANEL:Paint(w,h)
    surface.SetDrawColor(0,0,0,self.Fade)
    surface.DrawRect(0, 0, w, h)
end

function PANEL:Think()
    if self.Fade ~= 255 then
        self.Fade = self.Fade + 5
    else
        if input.IsKeyDown(KEY_X) then
            self:Remove()
        end
    end
    if !self.IntroMusic:IsPlaying() then
        self.IntroMusic:Play()
    end
end

function PANEL:OnRemove()
    self.IntroMusic:Stop()
    self:GetParent().Music:Play()
    vgui.Create("Nyx.MOTD.Menu",self:GetParent())
end

vgui.Register("Nyx.MOTD.Intro", PANEL, "DPanel")
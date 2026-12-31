local PANEL = {}

function PANEL:Init()   
    LocalPlayer():ConCommand("stopsound")

    self:GetParent().Music = CreateSound( game.GetWorld(), "ohama_beach.ogg")
    self:GetParent().Music:SetSoundLevel(0)

    self.StartFade = false

    self:MakePopup()
    self:SetSize(ScrW(),ScrH())


    self.StartButton = vgui.Create("NYX.UI.Button",self)
    self.StartButton:SetPos(ScrW()*0.45,ScrH()*0.75)
    self.StartButton:SetSize(ScrW()*.1,ScrH()*0.025)
    if LocalPlayer().IsNew then    
	    self.StartButton:SetText("Play Intro") 
	    self.StartButton.DoClick = function()
            vgui.Create("Nyx.MOTD.Intro",self:GetParent()) --open intro (intro will be over the current panel, fading it to black)
            self:GetParent().Music:FadeOut( 3)

            timer.Simple(2,function()
                self:Remove()
            end)
        end
    else
	    self.StartButton:SetText("Continue")
	    self.StartButton.DoClick = function()
            self:Remove()
            vgui.Create("Nyx.MOTD.Menu",self:GetParent())
        end
    end

    self.Disconnect = vgui.Create("NYX.UI.Button",self)
    self.Disconnect:SetPos(ScrW()*0.45,ScrH()*0.8)
    self.Disconnect:SetSize(ScrW()*.1,ScrH()*0.025)
	self.Disconnect:SetText("Disconnect")
    self.Disconnect.DoClick = function()
        LocalPlayer():ConCommand("disconnect")
    end
end

function PANEL:Paint(w,h)
	draw.DrawText( "clone wars\nvengeance", "StarJediHeader", ScrW() * 0.5, ScrH() * 0.4, color_white, TEXT_ALIGN_CENTER )
end

function PANEL:Think()
    if !self:GetParent().Music:IsPlaying() then
        self:GetParent().Music:Play()
    end
end

vgui.Register("Nyx.MOTD.StartMenu", PANEL, "DPanel")
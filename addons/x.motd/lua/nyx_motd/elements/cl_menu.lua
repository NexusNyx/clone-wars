local navigation = {
    [1] = {
        text = "rules",
        func = function(panel)
            if panel.SubMenu ~= nil then
               panel.SubMenu:Remove() 
            end
            panel.SubMenu = vgui.Create("Nyx.MOTD.Rules",panel:GetParent())
            panel:MoveToFront()
        end
    },
    [2] = {
        text = "join game",
        func = function(panel)
            if panel.SubMenu ~= nil then
               panel.SubMenu:Remove() 
            end
            panel.SubMenu = vgui.Create("Nyx.MOTD.JobSelect",panel:GetParent())
            panel:MoveToFront()
            -- panel:GetParent():Remove()
        end
    },
    [3] = {
        text = "play intro",
        func = function(panel)
            if panel.SubMenu ~= nil then
               panel.SubMenu:Remove() 
            end
            vgui.Create("Nyx.MOTD.Intro",panel:GetParent()) --open intro (intro will be over the current panel, fading it to black)
            panel:GetParent().Music:FadeOut( 3)

            panel:Remove()
        end
    },
    [4] = {
        text = "achievements",
        func = function(panel)
            if panel.SubMenu ~= nil then
               panel.SubMenu:Remove() 
            end
            panel.SubMenu = vgui.Create("Nyx.MOTD.Achievements",panel:GetParent())
            panel:MoveToFront()

        end
    },
    [5] = {
        text = "options",
        func = function(panel)
            if panel.SubMenu ~= nil then
               panel.SubMenu:Remove() 
            end
            panel.SubMenu = vgui.Create("Nyx.MOTD.GameOptions",panel:GetParent())
            panel:MoveToFront()
        end
    },
    [6] = {
        text = "disconnect",
        func = function(panel)
            LocalPlayer():ConCommand("disconnect")
        end
    },
    [7] = {
        text = "bypass",
        func = function(panel)
            panel:GetParent():Remove()
        end
    },
}

local PANEL = {}

function PANEL:Init()
    self:MakePopup()
    self:SetSize(ScrW()*0.2,ScrH())
    self:SetPos(-(ScrW()*0.2),0)
    self:MoveTo(0,0,0.5,0)

    
    self.navigation = vgui.Create("DPanel", self)
        self.navigation:SetSize(ScrW()*0.15, ScrH()*.9)
        self.navigation:Center()
        self.navigation.Paint = function() end

    self.navigation.icon = vgui.Create("DImage",self.navigation)
    self.navigation.icon:SetSize(self.navigation:GetWide(),self.navigation:GetWide())
    self.navigation.icon:SetImage("nyx/icons/republic-crest.vmt")
    self.navigation.icon:Dock(TOP)
    self.navigation.icon:DockMargin(0,0,0,25)

    for k, v in ipairs(navigation) do
        self.navigation.button = vgui.Create("NYX.UI.Button",self.navigation)
        self.navigation.button:Dock(TOP)
        self.navigation.button:DockMargin(0,0,0,25)
        self.navigation.button:SetText(v.text)
        self.navigation.button.DoClick = function()
            v.func(self)
        end
    end
end

function PANEL:Think()
    if !self:GetParent().Music:IsPlaying() then
        self:GetParent().Music:Play()
    end
end

vgui.Register("Nyx.MOTD.Menu", PANEL, "NYX.UI.Panel")
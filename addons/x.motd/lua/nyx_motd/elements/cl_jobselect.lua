local PANEL = {}

function PANEL:Init()
    self:SetSize(ScrW()*0.2,ScrH())
    self:SetText("join game")

    --Draw recruit job
    
    self.button = vgui.Create("NYX.UI.Button",self)
    self.button:Dock(TOP)
    self.button:DockMargin(0,0,0,25)
    self.button:SetText("Recruit")
    self.button.DoClick = function()
        LocalPlayer():ConCommand("say /recruit")
        self:GetParent():Remove()
    end

    net.Start("NYX.Whitelist.Data")
        net.WritePlayer(LocalPlayer())
    net.SendToServer()

    net.Receive("NYX.Whitelist.Data", function(len)
        local data = net.ReadTable(true)

        PrintTable(data)
        self.button:Remove()
        for k, v in pairs(data) do
            local JobTable = DarkRP.getJobByCommand(v.Job)
            self.button = vgui.Create("NYX.UI.Button",self)
            self.button:Dock(TOP)
            self.button:DockMargin(0,0,0,25)
            self.button:SetText(JobTable.name)
            self.button.DoClick = function()
                LocalPlayer():ConCommand("say /" .. v.Job)
                self:GetParent():Remove()
            end
        end
    end)
end

vgui.Register("Nyx.MOTD.JobSelect", PANEL, "NYX.MOTD.SubMenu")
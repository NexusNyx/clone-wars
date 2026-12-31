if SERVER then
    util.AddNetworkString("NYX.UI.RequestPanel")

    local ply = FindMetaTable("Player")

    function ply:CreateUI(panel, customcheck)
        if customcheck ~= nil then 
            if !customcheck(self) then return false end
        end
        net.Start("NYX.UI.RequestPanel")
            net.WriteString(panel)
        net.Send(self)
    end
else
    --Possibly something here to send requests to the server in the future.

    net.Receive("NYX.UI.RequestPanel",function()
        local panel = net.ReadString()
        if IsValid(NYX.UI.ActivePanel) then --Problem: This will be problematic if you want multiple things open at once. Note to self: Modify later to check for panel of same name instead.
            NYX.UI.ActivePanel:Remove()
        end
        NYX.UI.ActivePanel = vgui.Create(panel)
    end)

end
hook.Add( "InitPostEntity", "Nyx.MOTD.SendMOTD", function()
    local container = vgui.Create("Nyx.MOTD.StarBackground")
    local start = vgui.Create("Nyx.MOTD.StartMenu", container)
end )
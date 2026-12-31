if SERVER then
    util.AddNetworkString("NYX.SendMessage")
    util.AddNetworkString("NYX.SendAudio")

    function NYX.BroadcastMessage(...)
        local arguments = {...}
        net.Start("NYX.SendMessage")
            net.WriteTable(arguments,true)
        net.Broadcast()
    end

    function NYX.BroadcastSound(audio)
        net.Start("NYX.SendAudio")
            net.WriteString(audio)
        net.Broadcast()
    end
else
    net.Receive("NYX.SendMessage",function()
        local data = net.ReadTable(true)
        chat.AddText(unpack(data))
    end)
    net.Receive("NYX.SendAudio", function()
        local data = net.ReadString()
        surface.PlaySound(data)
    end)
end
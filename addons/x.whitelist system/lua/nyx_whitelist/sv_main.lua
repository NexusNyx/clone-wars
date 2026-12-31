



function NYX.Whitelist.IsWhitelisted(SteamID,TeamID)
    local data = NYX.Whitelist.GetWhitelists(SteamID)

    for k, v in pairs(data) do
        local _,TeamIndex = DarkRP.getJobByCommand(v.Job)
        if TeamID == TeamIndex then
            return true
        end
    end
end



hook.Add("playerCanChangeTeam","NYX.Whitelist.CanChangeTeam",function(ply,TeamID,force)
    if force then return true end
    if NYX.Whitelist.Config.UnrestrictedJobs[TeamID] then return true end
    if NYX.Whitelist.IsWhitelisted(ply:SteamID64(),TeamID) then
        return true
    else
        return false, "Not Whitelisted"
    end
end)

-- Send data between server and client
util.AddNetworkString("NYX.Whitelist.Data")

net.Receive("NYX.Whitelist.Data",function(len,ply)
    local Target = net.ReadPlayer()
    local data = NYX.Whitelist.GetWhitelists(Target:SteamID64())
    if data == nil then return end

    net.Start("NYX.Whitelist.Data")
        net.WriteTable(data,true)
    net.Send(ply)
end)
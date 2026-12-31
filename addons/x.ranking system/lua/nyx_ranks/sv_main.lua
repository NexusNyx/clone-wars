-- function NYX.Ranks.SetRankBySteamID(SteamID,branch,rank)
--     sql.Query("INSERT INTO NYX_PlayerRanks (SteamID64, "..branch..") VALUES ("..SteamID..", "..rank..") ON CONFLICT(SteamID64) DO UPDATE SET "..branch.." = excluded."..branch..";")
--     player.GetBySteamID64(SteamID):SetNWString(branch.."Rank",rank)
-- end

function NYX.Ranks.SetRankByPlayer(ply,branch,rank)
    sql.Query("INSERT INTO NYX_PlayerRanks (SteamID64, "..branch..") VALUES ("..ply:SteamID64()..", "..rank..") ON CONFLICT(SteamID64) DO UPDATE SET "..branch.." = excluded."..branch..";")
    ply:SetNWInt(branch.."Rank",rank)
end

function NYX.Ranks.GetRankByPlayer(ply,branch)
    return sql.QueryValue("SELECT "..branch.." FROM NYX_PlayerRanks WHERE SteamID64 = "..ply:SteamID64()) or 1 --Submit the first rank if no entry exists
end

hook.Add("OnPlayerChangedTeam", "NYX.Ranks.SetRankOnSpawn",function(ply,map)
    local Branch = NYX.Ranks.Config.Branches[ply:getJobTable().category]
    if Branch != nil then
        ply:SetNWInt(Branch.."Rank",NYX.Ranks.GetRankByPlayer(ply,Branch))
    end
end)
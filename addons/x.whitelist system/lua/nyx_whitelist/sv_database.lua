function NYX.Whitelist.InitSQL()
    if !sql.TableExists("NYX_Whitelist") then
	    sql.Query("CREATE TABLE NYX_Whitelist ( SteamID64 CHAR(18) NOT NULL, Job TINYTEXT NOT NULL, CONSTRAINT unique_whitelist UNIQUE (SteamID64,Job));")
	end
end

NYX.Whitelist.InitSQL()

function NYX.Whitelist.SetWhitelist(SteamID,Command,Bool)
    if Bool then
	    sql.Query("INSERT INTO NYX_Whitelist ( SteamID64, Job ) VALUES ( '" ..  SteamID .. "', '" .. Command .. "' )")
    else
        sql.Query("DELETE FROM NYX_Whitelist WHERE SteamID64='".. SteamID .."' AND Job='".. Command .."';")
    end
end

function NYX.Whitelist.GetWhitelists(SteamID)
	return sql.Query("SELECT Job FROM NYX_Whitelist WHERE SteamID64 ='" .. SteamID .. "'")
end
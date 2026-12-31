function NYX.Ranks.InitSQL()
    if !sql.TableExists("NYX_PlayerRanks") then
	    sql.Query([[CREATE TABLE NYX_PlayerRanks (
	    	SteamID64 VARCHAR(18) NOT NULL,
	    	Army INT,
	    	Navy INT,
            PRIMARY KEY (SteamID64)
	    );]])
	end
end
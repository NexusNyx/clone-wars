function NYX.Ship.InitSQL()
    if sql.TableExists("NYX_Ship") then return end
	sql.Query("CREATE TABLE NYX_Ship ( Key TEXT PRIMARY KEY, Value INTEGER )")
end

NYX.Ship.InitSQL()
function NYX.Ship.Reactor.InitSQL()
    if sql.TableExists("NYX_Ship") then
        sql.Query("INSERT OR IGNORE INTO NYX_Ship ( Key, Value ) VALUES ('CoolantAmount',"..NYX.Ship.Reactor.Config.CoolantCapacity..")")
    end

    timer.Simple(0,function()
        NYX.Ship.Reactor.SetCoolant(sql.QueryValue("SELECT Value FROM NYX_Ship WHERE Key = 'CoolantAmount'"))
    end)
end

NYX.Ship.Reactor.InitSQL()

function NYX.Ship.Reactor.SaveData()
    sql.Query("REPLACE INTO NYX_Ship ( Key, Value ) VALUES ('CoolantAmount',"..NYX.Ship.Reactor.GetCoolant()..")")
end

hook.Add("ShutDown","NYX.Ship.Reactor.SaveCoolant",function()
    NYX.Ship.Reactor.SaveData()
end)
function NYX.Ship.Reactor.SetUpCoolant()
    NYX.Ship.Reactor.CoolantRate = 1
    
    NYX.Ship.Coolant1 = ents.Create("nyx_ship_coolant")
    NYX.Ship.Coolant1:SetPos(Vector(-1913, 3744.5, -1550))
    NYX.Ship.Coolant1:SetAngles(Angle(0,0,0))
    NYX.Ship.Coolant1:Spawn()

    NYX.Ship.Coolant2 = ents.Create("nyx_ship_coolant")
    NYX.Ship.Coolant2:SetPos(Vector(-1342, 3744.5, -1550))
    NYX.Ship.Coolant2:SetAngles(Angle(0,0,0))
    NYX.Ship.Coolant2:Spawn()

end



function NYX.Ship.Reactor.SetCoolant(amount)
    SetGlobal2Int("NYX.Ship.Reactor.Coolant",math.Clamp(amount,0,NYX.Ship.Reactor.Config.CoolantCapacity))
end
function NYX.Ship.Reactor.GetCoolant()
    return GetGlobal2Int("NYX.Ship.Reactor.Coolant",NYX.Ship.Reactor.Config.CoolantCapacity)
end

function NYX.Ship.Reactor.CoolantActive()
    return NYX.Ship.Reactor.Data.CoolantActive
end
function NYX.Ship.Reactor.GetCoolantRate()
    return NYX.Ship.Reactor.CoolantRate or 1
end

hook.Add("Think","NYX.Ship.Reactor.Coolant",function()
    if NYX.Ship.Reactor.CoolantActive() then
        NYX.Ship.Reactor.SetCoolant(math.max(NYX.Ship.Reactor.GetCoolant()-1,0))
    end
end)

hook.Add("NYX.Ship.SystemDestroyed","NYX.Ship.Reactor.ReduceCoolantRate",function(ent)
    if ent.Coolant then
        NYX.Ship.Reactor.CoolantRate = NYX.Ship.Reactor.CoolantRate - .5
    end
end)

hook.Add("PostCleanupMap","NYX.Ship.Reactor.ResetCoolantRate",function(ent)
    NYX.Ship.Reactor.SetUpCoolant()
end)
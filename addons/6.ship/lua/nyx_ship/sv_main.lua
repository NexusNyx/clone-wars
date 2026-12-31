function NYX.Ship.LoadComponents()
    NYX.Ship.Radar = ents.Create("nyx_ship_radar")
    NYX.Ship.Radar:SetPos(Vector(0, 5360, 2381.031006))
    NYX.Ship.Radar:Spawn()

    NYX.Ship.Antenna = ents.Create("nyx_ship_antenna")
    NYX.Ship.Antenna:SetPos(Vector(0, 1050, 407))
    NYX.Ship.Antenna:Spawn()

    NYX.Ship.LifeSupport = ents.Create("nyx_ship_lifesupport")
    NYX.Ship.LifeSupport:SetPos(Vector(0, -4500, -2000))
    NYX.Ship.LifeSupport:Spawn()
    
    -- for i =0,2 do
    --     local reactorpanel = ents.Create("nyx_ship_reactor_controls")
    --     reactorpanel:SetPos(Vector(-4834, -7935.8+(i*640), -2880))
    --     reactorpanel:SetAngles(Angle(0,90,0))
    --     reactorpanel:Spawn()
    -- end
end

hook.Add("PostCleanupMap", "NYX.Ship.RespawnComponents",function()
    NYX.Ship.LoadComponents()
end)
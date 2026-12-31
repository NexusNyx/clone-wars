function NYX.Ship.SetUpTurbolasers()
    NYX.Ship.Turbolasers = {}
    for i=1,8 do    
        NYX.Ship.Turbolasers[i] = ents.Create("nyx_ship_turbolaser")
        NYX.Ship.Turbolasers[i]:Spawn()
    end
    NYX.Ship.Turbolasers[1]:SetPos(Vector(-1428.979980, 6318.000000, 523.377014))
    NYX.Ship.Turbolasers[2]:SetPos(Vector(-1427.979980, 4706.000000, 430.377014))
    NYX.Ship.Turbolasers[3]:SetPos(Vector(-1427.750000, 3113.000000, 327.377014))
    NYX.Ship.Turbolasers[4]:SetPos(Vector(-1424.750000, 1605.000000, 242.376999))
    NYX.Ship.Turbolasers[5]:SetPos(Vector(1420.000000, 6318.000000, 523.377014))
    NYX.Ship.Turbolasers[6]:SetPos(Vector(1420.000000, 4706.000000, 430.377014))
    NYX.Ship.Turbolasers[7]:SetPos(Vector(1410.000000, 3113.000000, 327.377014))
    NYX.Ship.Turbolasers[8]:SetPos(Vector(1417.000000, 1604.000000, 242.376999))

    for _, ent in pairs(ents.FindByName("turbolaser_console")) do
        ent:SetSubMaterial(12,"models/rendertarget")
    end
end

hook.Add("PostCleanupMap","NYX.Ship.ResetTurbolasers",function(ent)
    NYX.Ship.SetUpTurbolasers()
end)


util.AddNetworkString("NYX.Ship.EnterCannon")
hook.Add("PlayerEnteredVehicle","NYX.Ship.EnterCannon",function(ply,veh)
    if !string.StartWith(veh:GetName(), "turbolaser_seat_") then return end

    local index = tonumber(string.Right(veh:GetName(), 1))
    local cannon = NYX.Ship.Turbolasers[index]

    net.Start("NYX.Ship.EnterCannon")
        net.WriteEntity(cannon)
    net.Send(ply)

    cannon:SetGunner(ply)
    cannon.Camera:Fire( "SetOn", "", 0.0 )
    ply.Cannon = cannon
end)

util.AddNetworkString("NYX.Ship.ExitCannon")
hook.Add("PlayerLeaveVehicle","NYX.Ship.ExitCannon",function(ply,veh)
    if !string.StartWith(veh:GetName(), "turbolaser_seat_") then return end
    net.Start("NYX.Ship.ExitCannon")
    net.Send(ply)

    ply.Cannon:SetGunner(nil)
    ply.Cannon.Camera:Fire( "SetOff", "", 0.0 )
    ply.Cannon = nil
end)

hook.Add("SetupPlayerVisibility","NYX.Ship.DrawCannons",function(ply,ViewEnt)
    if ply.Cannon == nil then return end
    AddOriginToPVS(ply.Cannon:GetPos())
end)
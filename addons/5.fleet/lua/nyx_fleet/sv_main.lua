function NYX.Fleet.JumpIn(class,pos,angle)
    local ship = ents.Create(class)
    ship:SetAngles(Angle(0,0,0))
    ship:SetPos(pos)
    ship:Spawn()

    return ship
end

function NYX.Fleet.JumpOut(ent)
    ent:Remove()
end


NYX.Fleet.ActiveShips = NYX.Fleet.ActiveShips or {}
function NYX.Fleet.AddShip(ent)
    NYX.Fleet.ActiveShips[ent] = true 
end
function NYX.Fleet.RemoveShip(ent)
    NYX.Fleet.ActiveShips[ent] = nil 
end
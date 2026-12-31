hook.Add("PlayerEnteredVehicle", "NYX.Ship.OpenPowerPanel", function(ply, ent, num)
    if ply:GetVehicle():GetName() ~= NYX.Ship.Reactor.Config.ChairID then return end
    ply:CreateUI("NYX.Ship.PowerPanel",NYX.Ship.Config.NavalCheck)
    NYX.Ship.Reactor.SyncChanges(ply)
end)


function NYX.Ship.Reactor.ToggleReactor(bool)
    NYX.Ship.Reactor.Active = bool
    hook.Run("NYX.Ship.Reactor.PowerToggled",bool)
end

function NYX.Ship.Reactor.IsActive()
    if NYX.Ship.Reactor.Active == nil then return true end
    return NYX.Ship.Reactor.Active
end


function NYX.Ship.Reactor.EmergencyCooldown()
    if NYX.Ship.Reactor.IsCoolingDown then return end
    print("Timer start")
    NYX.Ship.Reactor.ToggleReactor(false)
    NYX.Ship.Reactor.IsCoolingDown = true

    timer.Simple(NYX.Ship.Reactor.Config.EmergencyCooldown,function()
        print("Timer end")
        NYX.Ship.Reactor.ToggleReactor(true)
        NYX.Ship.Reactor.IsCoolingDown = false
    end)
end
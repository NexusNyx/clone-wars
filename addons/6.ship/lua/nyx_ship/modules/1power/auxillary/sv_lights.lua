local LightsOn = LightsOn or true

function NYX.Ship.Reactor.ToggleLights(state)
    if state == LightsOn then return end
    
    if state then
        for _, ent in pairs(ents.FindByName("base")) do
            ent:Fire("TurnOn")
        end
    else
        for _, ent in pairs(ents.FindByName("base")) do
            ent:Fire("TurnOff")
        end
    end
    LightsOn = state
end


hook.Add("NYX.Ship.Reactor.ValuesUpdated","NYX.Ship.Reactor.Lights",function(tbl)
    if NYX.Ship.Reactor.IsActive() then
        NYX.Ship.Reactor.ToggleLights(NYX.Ship.Reactor.AuxIsEnabled("Lights"))
    end
end)

hook.Add("NYX.Ship.Reactor.PowerToggled","NYX.Ship.Reactor.ShouldLights",function(active)
    if active then
        NYX.Ship.Reactor.ToggleLights(NYX.Ship.Reactor.AuxIsEnabled("Lights"))
    else
        NYX.Ship.Reactor.ToggleLights(false)
    end
end)
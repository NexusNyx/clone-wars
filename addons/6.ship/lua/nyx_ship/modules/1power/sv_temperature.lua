function NYX.Ship.Reactor.SetTemperature(value)
    SetGlobal2Int("NYX.Ship.Reactor.Temperature",math.Clamp(value,NYX.Ship.Reactor.Config.IdleTemperature,NYX.Ship.Reactor.Config.MaxTemperature))
end
function NYX.Ship.Reactor.GetTemperature()
    return GetGlobal2Int("NYX.Ship.Reactor.Temperature",NYX.Ship.Reactor.Config.IdleTemperature)
end

function NYX.Ship.Reactor.SetStability(value)
    SetGlobal2Int("NYX.Ship.Reactor.Stability",math.Clamp(value, 0, 100))
end
function NYX.Ship.Reactor.GetStability()
    return GetGlobal2Int("NYX.Ship.Reactor.Stability",100)
end

local function TempIncrement()
    local rate = -5
    if NYX.Ship.Reactor.IsActive() then
        rate = rate+((NYX.Ship.Reactor.GetTotalOutput()/NYX.Ship.Reactor.Config.MaxOutput)*10)
        if NYX.Ship.Reactor.CoolantActive() and NYX.Ship.Reactor.GetCoolant() ~= 0 then
            rate = rate-(15*NYX.Ship.Reactor.GetCoolantRate())
        end
    end
    return rate
end

hook.Add("Think","NYX.Ship.Reactor.Temperature",function()
    NYX.Ship.Reactor.SetTemperature(NYX.Ship.Reactor.GetTemperature() + TempIncrement() )

    if NYX.Ship.Reactor.GetTemperature() == NYX.Ship.Reactor.Config.MaxTemperature then
        --if safety off then
            --decrease stability
        --else
            -- if HasShutdown then return end
            NYX.Ship.Reactor.EmergencyCooldown()
        --end
    end
end)
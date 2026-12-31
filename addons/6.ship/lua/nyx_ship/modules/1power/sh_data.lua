--We can send the values to the person using the terminal, and any change in values on the client should match the servers without sync.
--This is not proven to me yet, and this could have a negative effect.
                    
--[[------------------------------------
Data 
]]--------------------------------------
if SERVER then
    util.AddNetworkString("NYX.Ship.Reactor.Update")

    SetGlobal2Int("NYX.Ship.Reactor.Coolant",0)
    SetGlobal2Int("NYX.Ship.Reactor.Temperature",0)
    SetGlobal2Int("NYX.Ship.Reactor.Stability",100)
    SetGlobal2Int("NYX.Ship.Reactor.Fuel",NYX.Ship.Reactor.Config.FuelCap)
    SetGlobal2Int("NYX.Ship.Reactor.Overcharge",0)
    SetGlobal2Bool("NYX.Ship.Reactor.Active",true)

end
NYX.Ship.Reactor.Data = NYX.Ship.Reactor.Data or { --This is the data that will be occassionally synced between client and server
    Power = {
        ["Engines"] = 1,
        ["Shields"] = 1,
        ["Weapons"] = 1
    },
    Total = 1,
    CoolantActive = false,
    AuxActive = {}
}

for k, _ in pairs(NYX.Ship.Reactor.Config.Aux) do
    NYX.Ship.Reactor.Data.AuxActive[k] = true
end
                    
--[[------------------------------------
Shared helper functions
]]--------------------------------------

function NYX.Ship.Reactor.PowerFraction(SubSystem)
    return NYX.Ship.Reactor.Data.Power[SubSystem]
end

function NYX.Ship.Reactor.GetAvailablePower()
    return 25000*NYX.Ship.Reactor.Data.Total
end

function NYX.Ship.Reactor.GetSystemOutput(SubSystem)
    local total = math.max(NYX.Ship.Reactor.Data.Power["Engines"] + NYX.Ship.Reactor.Data.Power["Shields"] + NYX.Ship.Reactor.Data.Power["Weapons"],1)
    
    return NYX.Ship.Reactor.GetAvailablePower()*(NYX.Ship.Reactor.PowerFraction(SubSystem)/total)
end

function NYX.Ship.Reactor.GetTotalOutput()
    return NYX.Ship.Reactor.GetSystemOutput("Engines") + NYX.Ship.Reactor.GetSystemOutput("Shields") + NYX.Ship.Reactor.GetSystemOutput("Weapons")
end

function NYX.Ship.Reactor.AuxIsEnabled(AuxSystem)
    return NYX.Ship.Reactor.Data.AuxActive[AuxSystem]
end
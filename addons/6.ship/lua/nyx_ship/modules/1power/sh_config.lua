NYX.Ship.Reactor = NYX.Ship.Reactor or {}
NYX.Ship.Reactor.Config = NYX.Ship.Reactor.Config or {}

NYX.Ship.Reactor.Config.ChairID = "console_power"

NYX.Ship.Reactor.Config.MaxOutput = 25000 --The max power draw of the main reactor
NYX.Ship.Reactor.Config.EmergencyCooldown = 5 --Time to restore power after sudden shutdown.
NYX.Ship.Reactor.Config.TemperatureTreshold = .5 -- At what point our reactor heats up
NYX.Ship.Reactor.Config.MaxTemperature = 25000
NYX.Ship.Reactor.Config.IdleTemperature = 0 --0-1, how hot the reactor is at idle. A cooler idle temp means greater sustained loads.
NYX.Ship.Reactor.Config.FuelCap = 25000

NYX.Ship.Reactor.Config.CoolantBarrelSize = 100 --Amount of coolant added per barrel
NYX.Ship.Reactor.Config.CoolantCapacity = 25000 --Amount of coolant added per barrel


NYX.Ship.Reactor.Config.Aux = {
    ["Lights"] = 200,
    ["Comms"] = 200,
    ["Oxygen"] = 200,
    ["Medbay"] = 200,
    ["Intruder Detection"] = 200,
    ["A.U.R.A. Mainframe"] = 200,
    ["Charging Stations"] = 200,
}
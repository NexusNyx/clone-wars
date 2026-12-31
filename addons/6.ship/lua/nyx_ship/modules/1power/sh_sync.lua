--[[------------------------------------
Synchronisation
]]--------------------------------------

function NYX.Ship.Reactor.SyncChanges(DataOrPly)
    if SERVER then
        net.Start("NYX.Ship.Reactor.Update")
            net.WriteTable(NYX.Ship.Reactor.Data,false)
        net.Send(DataOrPly)
    else
        -- local tbl = {}
        -- tbl[DataOrPly] = NYX.Ship.Reactor.Data[DataOrPly]

        net.Start("NYX.Ship.Reactor.Update")
            net.WriteTable(NYX.Ship.Reactor.Data,false)
            -- net.WriteTable(tbl,false)
        net.SendToServer()
    end
end


if SERVER then
    net.Receive("NYX.Ship.Reactor.Update", function(len,ply)
        if !NYX.Ship.Config.NavalCheck(ply) then return end
        if ply:GetVehicle():GetName() ~= NYX.Ship.Reactor.Config.ChairID then return end

        --Data validation
        local data = net.ReadTable(false) --NOTE, needs data validation!
        
        for key, value in pairs(data) do
            if NYX.Ship.Reactor.Data[key] == nil then return end
            if type(NYX.Ship.Reactor.Data[key]) != type(data[key]) then return end
        end
        if NYX.Ship.Reactor.Data.Total < 0 or NYX.Ship.Reactor.Data.Total > 1 then return end

        for key, value in pairs(data.AuxActive) do
            if NYX.Ship.Reactor.Data.AuxActive[key] == nil then return end
            if type(NYX.Ship.Reactor.Data.AuxActive[key]) != type(data.AuxActive[key]) then return end
        end
        for key, value in pairs(data.Power) do
            if NYX.Ship.Reactor.Data.Power[key] == nil then return end
            if !isnumber(NYX.Ship.Reactor.Data.Power[key]) then return end
            if NYX.Ship.Reactor.Data.Power[key] < 0 or NYX.Ship.Reactor.Data.Power[key] > 1 then return end
        end
        
        table.Merge(NYX.Ship.Reactor.Data,data)
        PrintTable(NYX.Ship.Reactor.Data)

        hook.Run("NYX.Ship.Reactor.ValuesUpdated",NYX.Ship.Reactor.Data)
    end)
end


NYX.Ceasefire.Active = false

function NYX.Ceasefire.ToggleCeasefire(bool)
    NYX.Ceasefire.Active = bool
    hook.Run("NYX.Ceasefire.Update",bool)
end

function NYX.Ceasefire.GetCeasefire()
    return NYX.Ceasefire.Active
end


--[[------------------------------------
Stop current NPCs from shooting.
]]--------------------------------------
hook.Add("NYX.Ceasefire.Update","NYX.Ceasefire.UpdateCurrentNPCs",function(bool)

end)

--[[------------------------------------
Stop new NPCs from shooting.
]]--------------------------------------

--[[------------------------------------
Breaking the ceasefire (Player-triggered, since the CIS wouldn't be able to do it on their own)
]]--------------------------------------
hook.Add( "ScaleNPCDamage", "NYX.Ceasefire.BreakNPC", function( npc, hitgroup, dmginfo )

end )

--[[------------------------------------
Send message to clients
]]--------------------------------------

hook.Add( "NYX.Ceasefire.Update", "NYX.Ceasefire.UpdateClient", function(bool)
end )


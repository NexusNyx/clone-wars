hook.Add( "PlayerSpawn", "Nyx.MenuSpawn", function(ply)
    if ply:Team() == TEAM_MENU then
        ply:Lock()
		ply:SetNoDraw(true)
		-- ply:DrawWorldModel(false)
		-- ply:SetRenderMode(true and RENDERMODE_TRANSALPHA or RENDERMODE_NORMAL) --I need to figure out how this works. If it does.
		-- ply:Fire("alpha", true and 0 or 255, 0)
    else
        ply:UnLock()
		ply:SetNoDraw(false)
    end
end)
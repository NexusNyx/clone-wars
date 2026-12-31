hook.Add( "playerGetSalary", "NYX.DisablePayday", function()
    return true
end)

hook.Add( "PlayerInitialSpawn", "NYX.DisableHints", function( ply )
	ply:SuppressHint( "Annoy1" )
	ply:SuppressHint( "Annoy2" )
    
	ply:SuppressHint( "OpeningMenu" )
    
	ply:SuppressHint( "OpeningContext" )
	ply:SuppressHint( "ContextClick" )

	ply:SuppressHint( "PhysgunFreeze" )
	ply:SuppressHint( "PhysgunUnfreeze" )
	ply:SuppressHint( "PhysgunUse" )
    
	ply:SuppressHint( "VehicleView" )

	ply:SuppressHint( "ColorRoom" )

	ply:SuppressHint( "EditingSpawnlists" )
	ply:SuppressHint( "EditingSpawnlistsSave" )
end)

properties.Add( "NYX.Ranks.SetRank", {
	MenuLabel = "Set Rank", -- Name to display on the context menu
	Order = 999, -- The order to display this property relative to other properties
	MenuIcon = "icon16/fire.png", -- The icon to display next to the property

	Filter = function( self, ent, ply ) -- A function that determines whether an entity is valid for this property
		if ( !IsValid( ent ) ) then return false end
		if ( !ent:IsPlayer() ) then return false end

        return NYX.Ranks.Config.CustomCheck(ply,ent)
	end,

    MenuOpen = function(self, option, ent, tr)
        local submenu = option:AddSubMenu()

        local Branch = NYX.Ranks.Config.Branches[LocalPlayer():getJobTable().category]
		local PlayerRank = tonumber(LocalPlayer():GetNWInt(Branch.."Rank",1))

		for k,v in SortedPairs(NYX.Ranks.Config.Ranks[Branch]) do
			if k >= PlayerRank then continue end
			if v.Officer and !NYX.Ranks.Config.Ranks[Branch][PlayerRank].Commander then continue end

        	submenu:AddOption(v.Name, function()
			end)
		end
    end,

	Action = function( self, ent ) -- The action to perform upon using the property ( Clientside )


	end,
	Receive = function( self, length, ply ) -- The action to perform upon using the property ( Serverside )

	end 
} )
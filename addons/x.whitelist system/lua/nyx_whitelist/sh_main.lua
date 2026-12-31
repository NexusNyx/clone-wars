properties.Add( "NYX.Whitelist.ContextMenu", {
	MenuLabel = "Whitelists", -- Name to display on the context menu
	Order = 999, -- The order to display this property relative to other properties
	MenuIcon = "icon16/fire.png", -- The icon to display next to the property

	Filter = function( self, ent, ply ) -- A function that determines whether an entity is valid for this property
        return ent:IsPlayer()
	end,

    MenuOpen = function(self,option,ent,tr)
        local Menu = option:AddSubMenu()

        --Add Whitelist

        local AddWhitelist = Menu:AddSubMenu("Add Whitelist")
        
        for k, v in pairs(DarkRP.getCategories().jobs) do
            if v.name == LocalPlayer():getJobTable().category or v.name == "Recruit" then
                AddWhitelist:AddSubMenu(v.name)
            end
        end

        --Remove Whitelist

        local RemoveWhitelist = Menu:AddSubMenu("Remove Whitelist")

        net.Start("NYX.Whitelist.Data")
            net.WritePlayer(ent)
        net.SendToServer()

        net.Receive("NYX.Whitelist.Data",function(len)
            local data = net.ReadTable(true)
        end)
    end

} )
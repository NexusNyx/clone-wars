NYX.Whitelist.Config = {}

NYX.Whitelist.Config.UnrestrictedJobs = { --Jobs that don't need a whitelist.
    [TEAM_RECRUIT] = true
}

NYX.Whitelist.Config.DonatorCategoryGroups = {
    ["Droids"] = "package_droids",
    ["Confederacy of Independent Systems"] = "package_events",
}


NYX.Whitelist.Config.CanWhitelist = function(whitelister,whitelistee,TeamID)
    
end
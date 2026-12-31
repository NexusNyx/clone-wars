NYX.Ship.Config = {}

NYX.Ship.MainMap = "rp_venator_extensive_v1_4" --Map all of the system should be applied to.

NYX.Ship.Config.CaptainCheck = function(ply) --Who gets recognised as captain?
    return true
end

local teams = {
    [TEAM_NAVY] = true
}

NYX.Ship.Config.NavalCheck = function(ply) --Who can access naval features?
    if teams[ply:Team()] then
        return true
    end
end
NYX.Ranks.Config = {}

NYX.Ranks.Config.Ranks = {
    ["Army"] = {
        [1] = {
            Name = "Private",
            Officer = false
        },
        [2] = {
            Name = "Corporal",
            Officer = false
        },
        [3] = {
            Name = "Sergeant",
            Officer = false
        },
        [4] = {
            Name = "Sergeant Major",
            Officer = false
        },
        [5] = {
            Name = "2nd Lieutenant",
            Officer = true
        },
        [6] = {
            Name = "Lieutenant",
            Officer = true
        },
        [7] = {
            Name = "Captain",
            Officer = true
        },
        [8] = {
            Name = "Major",
            Officer = true
        },
        [9] = {
            Name = "Commander",
            Officer = true,
            Commander = true
        },
    },
    ["Navy"] = {
        [1] = {
            Name = "Crewman",
            Officer = false
        },
        [2] = {
            Name = "Senior Crewman",
            Officer = false
        },
        [3] = {
            Name = "Petty Officer",
            Officer = false
        },
        [4] = {
            Name = "Chief Petty Officer",
            Officer = false
        },
        [5] = {
            Name = "Ensign",
            Officer = true
        },
        [6] = {
            Name = "Lieutenant",
            Officer = true
        },
        [7] = {
            Name = "Commander",
            Officer = true
        },
        [8] = {
            Name = "Captain",
            Officer = true
        },
        [9] = {
            Name = "Captain",
            Officer = true,
            Commander = true
        },
    }
}

NYX.Ranks.Config.Branches = {
    ["331st Velites Legion"] = "Army",
    ["5th Logistics Division"] = "Army",
    ["97th Military Police"] = "Army",

    ["1st Fleet Naval Staff"] = "Navy",
}

NYX.Ranks.Config.CustomCheck = function(promoter,promotee) --Checks elegibility, if so, allow access to changing player rank.
    --if promoter staff return true end
    if promoter:getJobTable().category != promotee:getJobTable().category then return false end

    local Branch = NYX.Ranks.Config.Branches[promoter:getJobTable().category] --We checked that both are same category/unit, so we can assume branches are the same.
    if Branch == nil then return false end

    if SERVER then
        local PromoterRank = tonumber(NYX.Ranks.GetRankByPlayer(promoter,Branch))
        local PromoteeRank = tonumber(NYX.Ranks.GetRankByPlayer(promotee,Branch))

        if !NYX.Ranks.Config.Ranks[Branch][PromoterRank].Officer then return false end
        if NYX.Ranks.Config.Ranks[Branch][PromoteeRank].Officer and !NYX.Ranks.Config.Ranks[Branch][PromoterRank].Commander then return false end

        if PromoterRank > PromoteeRank then return true end
    end

    if CLIENT then
        local PromoterRank = tonumber(promoter:GetNWInt(Branch.."Rank",1))
        local PromoteeRank = tonumber(promotee:GetNWInt(Branch.."Rank",1))

        if !NYX.Ranks.Config.Ranks[Branch][PromoterRank].Officer then return false end
        if NYX.Ranks.Config.Ranks[Branch][PromoteeRank].Officer and !NYX.Ranks.Config.Ranks[Branch][PromoterRank].Commander then return false end

        if PromoterRank > PromoteeRank then return true end
    end
end
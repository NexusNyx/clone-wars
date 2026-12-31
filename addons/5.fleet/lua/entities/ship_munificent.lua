AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "ship_base"
ENT.PrintName = "Munificent"
ENT.Spawnable = true
ENT.Category = "NYX: Ships"
ENT.Model = "models/megarex/federation.mdl"

ENT.TURRETS = {
	[1] = { --Right wing
		pos = Vector(-270,5500,210),
		ang = Angle(0,-90,0)
	},
	[2] = { --Right wing
		pos = Vector(-270,4000,240),
		ang = Angle(0,-90,0)
	},
	[3] = { --Left wing
		pos = Vector(-270,-5500,210),
		ang = Angle(0,-90,0)
	},
	[4] = { --Left wing
		pos = Vector(-270,-4000,240),
		ang = Angle(0,-90,0)
	},

	
	[5] = { -- Bottom left
		pos = Vector(-1500,-2900,-154),
		ang = Angle(0,0,180)
	},
	[6] = { -- Bottom left
		pos = Vector(-8400,-1000,-154),
		ang = Angle(0,0,180)
	},
	[7] = { -- Bottom Right
		pos = Vector(-1500,2900,-154),
		ang = Angle(0,0,180)
	},
	[6] = { -- Bottom right
		pos = Vector(-8400,1000,-154),
		ang = Angle(0,0,180)
	},
}

ENT.FACTION = 1
ENT.FORWARD = Vector(1,0,0)

ENT.FIGHTERS = {
	"lvs_starfighter_droidtrifighter"
}
ENT.FIGHTER_COOLDOWN = 10
ENT.FIGHTER_CAP = 3
ENT.ANTENNA_POS = Vector(0,0,0)
ENT.FIGHTER_SPAWN_POS = Vector(0,0,-1100)
ENT.AllowSpawning = true
ENT.FighterStorage = 5

ENT.MAX_HEALTH = 50000
ENT.MAX_SHIELD = 50000


if SERVER then

end

if CLIENT then
	
end
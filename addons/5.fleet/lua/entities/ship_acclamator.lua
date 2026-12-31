AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "ship_base"
ENT.PrintName = "Acclamator"
ENT.Spawnable = true
ENT.Category = "NYX: Ships"
ENT.Model = "models/megarex/repubublicacclamator.mdl"

ENT.TURRETS = {
	[1] = {
		pos = Vector(-1250,520,1555),
		ang = Angle(0,-90,0)
	},
	[2] = {
		pos = Vector(500,520,1555),
		ang = Angle(0,-90,0)
	},
	[3] = {
		pos = Vector(-1250,-520,1555),
		ang = Angle(0,90,0)
	},
	[4] = {
		pos = Vector(500,-520,1555),
		ang = Angle(0,90,0)
	},

	[5] = {
		pos = Vector(-1250,2600,150),
		ang = Angle(0,-90,180)
	},
	[6] = {
		pos = Vector(500,2600,150),
		ang = Angle(0,-90,180)
	},
	[7] = {
		pos = Vector(-1250,-2600,150),
		ang = Angle(0,90,180)
	},
	[8] = {
		pos = Vector(500,-2600,150),
		ang = Angle(0,90,180)
	},
}

ENT.FACTION = 2
ENT.FORWARD = Vector(1,0,0)

ENT.FIGHTERS = {
	"lvs_starfighter_arc170"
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
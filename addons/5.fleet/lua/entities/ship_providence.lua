AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "ship_base"
ENT.PrintName = "Providence"
ENT.Spawnable = true
ENT.Category = "NYX: Ships"
ENT.Model = "models/megarexcis/cisbattlefront.mdl"

ENT.TURRETS = {
}

ENT.FACTION = 1
ENT.FORWARD = Vector(-1,0,0)
ENT.ANGLE_OFFSET = Angle(0,180,0)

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
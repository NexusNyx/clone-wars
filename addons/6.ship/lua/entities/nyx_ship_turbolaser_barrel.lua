AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"

ENT.PrintName = "nyx_ship_turbolaser_barrel"

ENT.Spawnable = false
ENT.Category = "NYX: Venator"

if SERVER then
    function ENT:Initialize()
        self:SetModel("models/kingpommes/starwars/venator/turbolaser_barrel.mdl")

		self:PhysicsInit( SOLID_VPHYSICS )
		self:SetMoveType( MOVETYPE_NONE )
        local phys = self:GetPhysicsObject()
        if phys:IsValid() then phys:EnableMotion(false) end
    end
end


if CLIENT then
	function ENT:Draw()
		self:DrawModel()
	end
end

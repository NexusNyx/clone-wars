AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"

ENT.PrintName = "Coolant Barrel"

ENT.Spawnable = true
ENT.Category = "NYX: Venator"

if SERVER then
    function ENT:Initialize()
        self:SetModel("models/reizer_props/srsp/sci_fi/barrel_03/barrel_03.mdl")

		self:PhysicsInit( SOLID_VPHYSICS )
		self:SetMoveType( MOVETYPE_VPHYSICS )
        local phys = self:GetPhysicsObject()
        if phys:IsValid() then 
            phys:Wake()
        end
        self:SetUseType( SIMPLE_USE )
    end

    function ENT:Use(ply)
        ply:PickupObject(self)
    end

    function ENT:Touch(ent)
        if ent:GetName() ~= "CoolantInsert" then return end
        if NYX.Ship.Reactor.GetCoolant() > (NYX.Ship.Reactor.Config.CoolantCapacity-NYX.Ship.Reactor.Config.CoolantBarrelSize) then return end
        
        NYX.Ship.Reactor.SetCoolant(math.min(NYX.Ship.Reactor.GetCoolant()+NYX.Ship.Reactor.Config.CoolantBarrelSize),100)
        --play sound
        self:Remove()

    end

    function ENT:OnTakeDamage( dmginfo )
    end

    function ENT:Destroy(dmginfo) end
end


if CLIENT then
	function ENT:Draw()
		self:DrawModel()
	end
end

AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"

ENT.PrintName = "nyx_ship_baseclass"

ENT.Spawnable = false
ENT.Category = "NYX: Venator"

ENT.HP = 100
ENT.Model = ""

ENT.NYX_SHIP = true
ENT.LVS = true

if SERVER then
    function ENT:Initialize()
        self:SetModel( self.Model )

		self:PhysicsInit( SOLID_VPHYSICS )
		self:SetMoveType( MOVETYPE_NONE )
        local phys = self:GetPhysicsObject()
        if phys:IsValid() then phys:EnableMotion(false) end

        self:SetHealth(self.HP)
        self:SetMaxHealth(self.HP)
    end

    function ENT:OnTakeDamage( dmginfo )
        if self:Health() <= 0 then return end
        self:SetHealth(self:Health()-dmginfo:GetDamage())

        if self:Health() <= 0 then
            self:Destroy(dmginfo)
            hook.Run("NYX.Ship.SystemDestroyed", self)
        end
    end

    function ENT:Destroy(dmginfo) end

    function ENT:IsDestroyed(dmginfo) 
        return self:Health() <= 0
    end


    --LVS spoofing
    function ENT:GetAI()
        return true
    end

    function ENT:IsEnemy()
        return false
    end

    function ENT:GetAITEAM()
        return 2
    end
end


if CLIENT then
	function ENT:Draw()
		self:DrawModel()
	end
end

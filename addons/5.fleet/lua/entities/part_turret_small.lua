AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "part_turret_small"
ENT.Spawnable = false
ENT.Category = "NYX: Ships"


if SERVER then

    function ENT:Initialize()
		self:SetModel("models/megarex/bfhangergun_ud.mdl") 

        self.Ship = self:GetParent() or nil

		self.SmoothAngles = self:GetAngles()

        self:SetHealth(100)
		
    end

	--[[------------------------------------
	Think
	]]--------------------------------------
    function ENT:Think()
        if NYX.Ceasefire.GetCeasefire() then return end
        if self.Ship.HyperdriveCharging then return end
        if !IsValid(self:FindTarget()) then return end
        self:Aim()
        self:FireTurret()
    end
	--[[------------------------------------
	Health
	]]--------------------------------------
    function ENT:OnTakeDamage(dmginfo) --Find out if deflector shields also protect turrets in lore.
		self:SetHealth(self:Health() - dmginfo:GetDamage())
		if self:Health() <= 0 then
			self:Destroy()
		end
    end
    function ENT:Destroy()
        local effectdata = EffectData()
        effectdata:SetOrigin(self:GetPos())
        effectdata:SetScale(100)
        util.Effect( "lvs_explosion", effectdata, true, true )
        self:Remove()
    end

	--[[------------------------------------
	AI
	]]--------------------------------------

    function ENT:FindTarget()
        local nearestDist = 3000*3000
        local target = nil
        
        
        for _, ent in ents.Iterator() do
            if not ent.LVS and not ent.CAPITAL_SHIP then continue end
            if IsValid(ent) and ent ~= self then
                local isValid = false
                if ent.CAPITAL_SHIP then
                    if self.Ship.FACTION ~= ent.FACTION then
                        isValid = true
                    end
                elseif ent.LVS then
                    if ent:GetAI() == true then
                        if self.Ship.FACTION ~= ent:GetAITEAM() then
                            isValid = true
                            print("test")
                        end
                    elseif ent:GetDriver():IsPlayer() then
                        if self.Ship.FACTION ~= ent:GetDriver():lvsGetAITeam() then
                            isValid = true
                        end
                    end
                end
                
                if isValid then
                    local dist = self:GetPos():Distance(ent:GetPos())
                    if dist < nearestDist then
                        -- Check line of sight
                        local tr = util.TraceLine({
                            start = self:GetPos(),
                            endpos = ent:WorldSpaceCenter(),
                            filter = self
                        })
                        
                        if tr.Entity == ent or tr.Fraction > 0.95 then
                            nearestDist = dist
                            target = ent
                        end
                    end
                end
            end
        end
        
        return target
    end

    function ENT:Aim()
        if !IsValid(self:FindTarget()) then return end

        local direction = (self:GetPos() - self:FindTarget():GetPos()):GetNormalized():Angle()

		self.SmoothAngles = LerpAngle(0.5,self.SmoothAngles,direction)
        -- self.SmoothAngles = Angle(
        --     math.max(self.SmoothAngles.x,0),self.SmoothAngles.y,0
        -- )
        self:SetAngles(self.SmoothAngles)
    end

    local FireRate = 0
    function ENT:FireTurret()
        if CurTime() < FireRate then return end
        if !IsValid(self:FindTarget()) then return end

        local Tracer = "lvs_laser_blue"

        local bullet = {}
        bullet.Src 	= self:LocalToWorld(Vector(-300,0,0))
        bullet.Dir 	= -self:GetForward()
        bullet.Spread 	= vector_zero
        bullet.TracerName = Tracer
        bullet.Force	= 100 * 100
        bullet.HullSize 	= 100
        bullet.Damage	= 15
        bullet.Velocity = self:GetVelocity():Length() + 30000

        -- if IsCannon[ Tracer ] then
        --     self:SetShootDelay( math.max( self:GetShootDelay(), IsCannon[ Tracer ] ) )
        -- end

        -- local SplashDamage = self:GetSplashDamage()
        -- local SplashDamageRadius = self:GetSplashDamageRadius()

        -- if SplashDamage ~= 0 and SplashDamageRadius ~= 0 then
        --     bullet.SplashDamage = SplashDamage
        --     bullet.SplashDamageRadius = SplashDamageRadius

        --     local SplashEffect = self:GetSplashDamageType()
        --     local BlastDamage = SplashEffect == "lvs_bullet_impact_explosive"

        --     bullet.SplashDamageEffect = SplashEffect
        --     bullet.SplashDamageType = BlastDamage and DMG_BLAST or DMG_SONIC

        --     if BlastDamage then
        --         self:SetShootDelay( math.max( self:GetShootDelay(), 0.5 ) )
        --     end
        -- end

        bullet.Attacker = self.Ship

        bullet.Entity = self.Ship
        bullet.SrcEntity = vector_origin

        LVS:FireBullet( bullet )
        self:EmitSound( Sound( "lvs/vehicles/arc170/fire.mp3" ), 100, 100, 1, CHAN_AUTO )

        FireRate = CurTime() +.5
    end


    
end

if CLIENT then
    function ENT:Initialize()
        self.Base = ClientsideModel("models/megarex/bfhangergun_lr.mdl")
        self.Base:SetNoDraw(true)
        self.StartAngle = self:GetAngles()
        self.Parent = self:GetParent()
    end
	function ENT:Draw()
        self:DrawModel()
        self.Base:SetPos(self:GetPos() - self:GetUp() * 20)
        local fixedang = Angle(self.StartAngle.x,self:GetAngles().y,self.StartAngle.z)
        self.Base:SetAngles(fixedang)
        self.Base:DrawModel()
	end

end


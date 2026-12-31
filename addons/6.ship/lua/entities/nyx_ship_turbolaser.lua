AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "nyx_ship_baseclass"

ENT.PrintName = "Turbolaser"

ENT.Spawnable = true
ENT.Category = "NYX: Venator"

ENT.Health = 100
ENT.Model = "models/kingpommes/starwars/venator/turbolaser_base.mdl"

ENT.Gunner = nil

if SERVER then
    function ENT:Initialize()
        self.Barrel = ents.Create("nyx_ship_turbolaser_barrel")
        self.Barrel:SetParent(self)
        self.Barrel:SetPos(self:LocalToWorld(Vector(0,0,78)))
        self.Barrel:SetAngles(self:GetAngles())
        self.Barrel:Spawn()

        self.BaseClass.Initialize(self)

        self.Camera = ents.Create( "point_camera" )
        self.Camera:SetParent(self.Barrel)
        self.Camera:SetPos(self:LocalToWorld(Vector(0,0,78)))
		self.Camera:SetKeyValue( "GlobalOverride", 1 )
		self.Camera:Spawn()
		self.Camera:Activate()
		self.Camera:Fire( "SetOff", "", 0.0 )

    end

    function ENT:Destroy(dmginfo) 
        local effectdata = EffectData()
        effectdata:SetOrigin(self:GetPos())
        effectdata:SetScale(100)
        util.Effect( "lvs_explosion", effectdata, true, true )
    end

    function ENT:SetGunner(ply)
        self.Gunner = ply
    end

    local TurnRate = 1
    function ENT:Think()
        if self.Gunner ~= nil then
            local MoveX = (self.Gunner:KeyDown(IN_MOVERIGHT) and -1 or 0) + (self.Gunner:KeyDown(IN_MOVELEFT) and 1 or 0)
            local MoveY = (self.Gunner:KeyDown(IN_FORWARD) and -1 or 0) + (self.Gunner:KeyDown(IN_BACK) and 1 or 0)

            if MoveX ~= 0 then
                local CurrentAng = self:GetAngles()
                self:SetAngles(Angle(0,CurrentAng.y+(MoveX),0))
            end

            if MoveY ~= 0 then
                local CurrentAng = self.Barrel:GetAngles()
                local NewDir = math.Clamp(CurrentAng.x+(MoveY),-68,1)
                self.Barrel:SetAngles(Angle(NewDir,CurrentAng.y,0))
            end

            if self.Gunner:KeyDown(IN_ATTACK) then
                self:Shoot()
            end

            self:NextThink( CurTime() )
            return true
        end
    end

    local delay = 0
    local Barrel = 1
    local ShootPos = {
        [1] = Vector(0,140,0),
        [2] = Vector(0,-140,0),
    }

    function ENT:Shoot()
        if delay > CurTime() then return end

        if Barrel == 1 then
            self.Barrel:ResetSequence("shoot_1")
            self.Barrel:SetPlaybackRate(1)
            Barrel = 2
        else
            self.Barrel:ResetSequence("shoot_2")
            self.Barrel:SetPlaybackRate(1)
            Barrel = 1
        end
        
        local projectile = ents.Create( "nyx_ship_turbolaser_projectile" )
            projectile:SetPos( self.Barrel:LocalToWorld(ShootPos[Barrel]))
            projectile:SetAngles( self.Barrel:GetAngles() )
            projectile:Spawn()
            projectile:Activate()

        delay = CurTime() +1
    end
end

if CLIENT then
end


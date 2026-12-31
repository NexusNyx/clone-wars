AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "Test"
ENT.Spawnable = false
ENT.Category = "NYX: Ships"
ENT.Model = "models/megarex/repubublicacclamator.mdl"

ENT.CAPITAL_SHIP = true

ENT.TURRETS = {
}

ENT.DEATH_TIMER = 10
ENT.FACTION = 2
ENT.FORWARD = Vector(0,0,0) --This differs with some entities
ENT.ANGLE_OFFSET = Angle(0,0,0) --This differs with some entities


ENT.FIGHTERS = {}
ENT.FIGHTER_COOLDOWN = 10
ENT.FIGHTER_CAP = 3
ENT.ANTENNA_POS = Vector(0,0,0)
ENT.FIGHTER_SPAWN_POS = Vector(0,0,-1100)
ENT.AllowSpawning = true
ENT.SpawnDelay = 0
ENT.FighterStorage = 0
ENT.FightersDeployed = 0

ENT.MAX_HEALTH = 1000
ENT.MAX_SHIELD = 1000
ENT.SHIELD_REGEN_RATE = 1
ENT.SHIELD_REGEN_DELAY = 0

ENT.Aggro = false


if SERVER then
	--[[------------------------------------
	initialisation
	]]--------------------------------------
	function ENT:SpawnFunction( ply, tr, ClassName )
		local ent = ents.Create( ClassName )
		ent:SetPos( tr.HitPos + ent:GetUp() * 800 )
		ent:Spawn()
		ent:Activate()
		ent:SetAngles(ply:EyeAngles() + Angle(-ply:EyeAngles().x,180,-ply:EyeAngles().z) + ent.ANGLE_OFFSET)

		return ent
	end

    function ENT:Initialize()
		self:SetModel(self.Model) 
		self:PhysicsInit( SOLID_VPHYSICS )
		self:SetMoveType( MOVETYPE_VPHYSICS ) -- Sets how the Entity moves, using physics.
		-- self:SetSolid( SOLID_VPHYSICS ) -- Wiki says physicsinit auto-sets this, we shall see.

		local phys = self:GetPhysicsObject()
		if phys:IsValid() then
			phys:EnableMotion(false)
			phys:Wake()
		end

		self:SetHealth(self.MAX_HEALTH) --health
		self.Shield = self.MAX_SHIELD --shield

		NYX.Fleet.AddShip(self)

		timer.Simple(2, function()
			self:LoadComponents()
		end)

    end

	function ENT:LoadComponents()
		--Small turrets
		for i=1, #self.TURRETS do
			local turret = ents.Create("part_turret_small")
			turret:SetParent(self)
			turret:SetPos(self:LocalToWorld(self.TURRETS[i].pos))
			turret:SetAngles(self:LocalToWorldAngles((self.TURRETS[i].ang)))
			turret:Spawn()
		end
	end

	--[[------------------------------------
	Think
	]]--------------------------------------

	function ENT:Think()
		self:HandleMovement()
		self:HandleDestruction()
		if self:EnemyShipDetected() then
			--if !ceasefire then
				self:DeployFighters()
				--self:HandleTurrets
			-- end
		end
	end

	--[[------------------------------------
	AI
	]]--------------------------------------
	function ENT:EnemyShipDetected()
		for ent, _ in pairs(NYX.Fleet.ActiveShips) do
			if ent.FACTION == self.FACTION then continue end
			return true 
		end
		return false
	end

	--[[------------------------------------
	Fighter management
	]]--------------------------------------
	function ENT:DeployFighters()
		if self.IsDying then return end
		if !self.AllowSpawning then return end
		if self.FighterStorage == 0 then return end
		if self.FightersDeployed >= self.FIGHTER_CAP then return end
		if CurTime() < self.SpawnDelay then return end

		local fighter = ents.Create(self.FIGHTERS[math.random(1,#self.FIGHTERS)])
		fighter:SetPos(self:LocalToWorld(self.FIGHTER_SPAWN_POS))
		fighter:SetAngles(self:GetAngles())
		fighter:Spawn()
		fighter:SetAI(true)
		fighter.HostShip = self
		self.FighterStorage = self.FighterStorage - 1
		self.FightersDeployed = self.FightersDeployed + 1
		function fighter:OnRemove()
			self.HostShip.FightersDeployed = fighter.HostShip.FightersDeployed - 1
		end

		self.SpawnDelay = CurTime() + self.FIGHTER_COOLDOWN
	end

	--[[------------------------------------
	movement
	]]--------------------------------------
	function ENT:AimAt(vector)
	end

	function ENT:HandleMovement()

	end


	--[[------------------------------------
	damage
	]]--------------------------------------

	function ENT:OnTakeDamage(dmginfo)
		if self.Shield > 0 then
			local effectdata = EffectData()
				effectdata:SetOrigin( dmginfo:GetDamagePosition() )
				effectdata:SetEntity( self )
			util.Effect( "lvs_shield_impact", effectdata )
			self.Shield = math.Max(self.Shield - dmginfo:GetDamage(),0)
			return
		end
		self:SetHealth(math.Max(self:Health() - dmginfo:GetDamage(),0))

		--Retreat
		if self:Health() <= (self.MAX_HEALTH*0.2) then
			print(self:GetClass().." has taken too much damage, emergency warp activated")
			self:JumpOut(30)
		end

		--Death
		if self:Health() == 0 then
			self:Destroy(dmginfo)
		end
	end

	--[[------------------------------------
	death
	]]--------------------------------------

	function ENT:Destroy(dmginfo)
		if self.IsDying then return end
		self.IsDying = true    
		self.HitDir = dmginfo:GetDamageForce():GetNormalized()
		local phys = self:GetPhysicsObject()
		if phys:IsValid() then
			phys:EnableMotion(true)
			phys:EnableGravity(true)
			phys:Wake()
		end
		for i = 1,#self.TURRETS do
			self:GetChildren()[i]:Destroy()
		end

		self.RotationForce = -1
	end

	function ENT:HandleDestruction()
		if self.IsDying ~= nil and self.IsDying == true then
			local phys = self:GetPhysicsObject()
			if phys:IsValid() then
				local tiltAxis = Vector(0, 0, self.RotationForce):Cross(self.HitDir)
				phys:SetAngleVelocity(tiltAxis)
				self.RotationForce = math.Clamp(self.RotationForce + 0.001,-1,0) --Can't get it to stop or end exactly where I want it using just set, add, and apply.
			
				phys:AddVelocity(self.HitDir * 150)
			end
		end
	end

	--[[------------------------------------
	Hyperspace!
	]]--------------------------------------
	util.AddNetworkString("NYX.Fleet.Hyperspace")

	function ENT:JumpOut(delay)
		self.HyperdriveCharging = true

		timer.Simple(delay or 0, function()
			for i = 1,#self.TURRETS do
				self:GetChildren()[i]:Remove()
			end
			--despawn children entities
			net.Start("NYX.Fleet.Hyperspace")
				net.WriteEntity(self)
			net.Broadcast()
			
			timer.Simple(.1,function() self:Remove() end)
		end)
	end

	--[[------------------------------------
	Cleanup
	]]--------------------------------------
	function ENT:OnRemove()
		NYX.Fleet.RemoveShip(self)
	end
end

if CLIENT then
	function ENT:Initialize()
		self.ShowLerp = true
		self.CSModel = ClientsideModel(self.Model)
		self.CSModel:SetNoDraw( true )
		self.LerpPos = self:LocalToWorld(self.FORWARD * 100000)
		self.LerpAngles = self:GetAngles()
		self.max, self.min = self:GetHitBoxBounds( 0, 0 )
		surface.PlaySound("hyperspace/vanilla_hyperspace_02.wav")
        util.ScreenShake( Vector(0, 0, 0), 5, 40, 2, 5000 )

		timer.Simple(2, function()
			self.ShowLerp = false
		end)
	end

	--[[------------------------------------
	animation
	]]--------------------------------------

	function ENT:Draw()
		if self.ShowLerp then
			self:DrawLerpModel()
		else
			self:DrawModel()
		end
		if self:Health() <= 0 then
			self:DrawDeathExplosions()
		end
	end

	function ENT:DrawLerpModel()
		if self.ExitAnim then
			self.TargetPos = self:LocalToWorld(self.FORWARD * 100000)
		else
			self.TargetPos = self:GetPos()
		end
		self.LerpPos = LerpVector(0.1,self.LerpPos,self.TargetPos)
		self.LerpAngles = LerpAngle(0.1,self.LerpAngles,self:GetAngles())
		self.CSModel:SetPos( self.LerpPos )
		self.CSModel:SetAngles( self.LerpAngles )
		self.CSModel:DrawModel()
	end

	local explosiondelay = CurTime()
	function ENT:DrawDeathExplosions()
		if CurTime() > explosiondelay then
			local effectdata = EffectData()
			effectdata:SetOrigin( self:LocalToWorld(LerpVector(math.Rand(0.4,0.8),-self.max,-self.min)) )
			effectdata:SetScale(math.random(1,100))
			util.Effect( "lvs_explosion", effectdata, true, true )

			explosiondelay = CurTime() + math.random(.2,5)
		end
	end

	--[[------------------------------------
	Hyperspace
	]]--------------------------------------

	net.Receive("NYX.Fleet.Hyperspace",function()
		surface.PlaySound("hyperspace/vanilla_hyperspace_01.wav")
        util.ScreenShake( Vector(0, 0, 0), 5, 40, 2, 5000 )
		local ent = net.ReadEntity()
		ent.ShowLerp = true
		ent.ExitAnim = true
	end)
end

if CLIENT then
end
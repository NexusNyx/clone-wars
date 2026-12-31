AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "nyx_ship_baseclass"

ENT.PrintName = "Radar"

ENT.Spawnable = true
ENT.Category = "NYX: Venator"

ENT.Health = 100
ENT.Model = "models/megarex/bfsensorbase.mdl"
ENT.SHIELD = true

if SERVER then
    function ENT:Initialize()
        self:SetMaterial("models/megarex/battlefront/republic/rep_bldg_boxturret")
        self.BaseClass.Initialize(self)
    end
    function ENT:Destroy() 
        self:SetBodygroup(0,1)
        local effectdata = EffectData()
        effectdata:SetOrigin(self:GetPos())
        effectdata:SetScale(100)
        util.Effect( "lvs_explosion", effectdata, true, true )
    end
end

if CLIENT then
    function ENT:Initialize()
        self.Spinny = ClientsideModel("models/megarex/bfsensor.mdl")
        self.Spinny:SetMaterial("models/megarex/battlefront/republic/rep_bldg_boxturret")
        self.Spinny:SetNoDraw(true)
    end
	function ENT:Draw()
		self:DrawModel()

        local angle = (CurTime()*90) % 360
        self.Spinny:SetPos(self:GetPos())
        self.Spinny:SetBodygroup(0,self:GetBodygroup(0))
        if self:GetBodygroup(0) == 1 then
            self.Spinny:SetAngles(self:GetAngles())
        else
            self.Spinny:SetAngles(Angle(0,angle,0))
        end
        self.Spinny:DrawModel()
	end

    function ENT:OnRemove()
        self.Spinny:Remove()
    end
end



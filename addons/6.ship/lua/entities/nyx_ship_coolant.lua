AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "nyx_ship_baseclass"

ENT.PrintName = "Coolant"

ENT.Spawnable = true
ENT.Category = "NYX: Venator"

ENT.Health = 100
ENT.Model = "models/bananakin/rp_venator_roadside_v1_3_3/water_pipe_thing.mdl"

ENT.Coolant = true

if SERVER then
    function ENT:Destroy(dmginfo) 
        local effectdata = EffectData()
        effectdata:SetOrigin(dmginfo:GetDamagePosition())
        effectdata:SetNormal(Vector(0,0,1))
        util.Effect( "GlassImpact", effectdata, true, true )

        self:SetSubMaterial(4,"models/bananakin/rp_venator_roadside_v1_3_3/lordtrilobite/glass_clear")
    end
end

if CLIENT then
end


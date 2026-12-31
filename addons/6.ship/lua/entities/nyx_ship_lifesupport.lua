AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "nyx_ship_baseclass"

ENT.PrintName = "Life Support"

ENT.Spawnable = true
ENT.Category = "NYX: Venator"

ENT.Health = 100
ENT.Model = "models/megarex/bflifesupport.mdl"
ENT.SHIELD = true

if SERVER then
    function ENT:Destroy() 
        self:SetBodygroup(0,1)
        local effectdata = EffectData()
        effectdata:SetOrigin(self:GetPos())
        effectdata:SetScale(100)
        util.Effect( "lvs_explosion", effectdata, true, true )
    end
end

if CLIENT then
end


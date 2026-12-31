AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "nyx_ship_baseclass"

ENT.PrintName = "Reactor Control Panel"

ENT.Spawnable = true
ENT.Category = "NYX: Venator"

ENT.Health = 100
ENT.Model = "models/megarex/bflifecontrols.mdl"

if SERVER then
    function ENT:Destroy(dmginfo) 
        self:SetBodygroup(0,1)
        local effectdata = EffectData()
        effectdata:SetOrigin(dmginfo:GetDamagePosition())
        effectdata:SetMagnitude(10)
        effectdata:SetScale(5)
        effectdata:SetNormal(Vector(0.1,0,1))
        util.Effect( "ElectricSpark", effectdata, true, true )
    end
end

if CLIENT then
end



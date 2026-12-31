AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "nyx_ship_baseclass"

ENT.PrintName = "Antenna"

ENT.Spawnable = true
ENT.Category = "NYX: Venator"

ENT.Health = 100
ENT.Model = "models/megarex/bfatenna.mdl"
ENT.SHIELD = true

if SERVER then
    function ENT:Initialize()
        self:SetMaterial("models/megarex/battlefront/republic/rep_assultship_destruct_commarray")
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
    local soundlist = {
        "nyx/ambience/radio/RV1EP001.wav",
        "nyx/ambience/radio/RV2EP001.wav",
        "nyx/ambience/radio/RV3EP001.wav",
        "nyx/ambience/radio/RV4EP001.wav",
        "nyx/ambience/radio/int_GEN_ambVoice_05.wav",
        "nyx/ambience/radio/int_GEN_ambVoice_11.wav",
        "nyx/ambience/radio/int_GEN_ambVoice_13.wav"
    }

    function ENT:Think()
        self:EmitSound(soundlist[math.random(1,#soundlist)],50)

        self:SetNextClientThink( CurTime() +10)

        return true -- Apply NextThink call
    end
end

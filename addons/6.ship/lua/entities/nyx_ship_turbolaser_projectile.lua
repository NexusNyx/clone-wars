AddCSLuaFile()

ENT.Type = "anim";
ENT.Base = "base_anim";
ENT.PrintName = "heart_turbolaser";

ENT.Spawnable = true;
ENT.Category = "NYX: Venator"

if SERVER then
    function ENT:Initialize()
        self:SetModel("models/kingpommes/starwars/misc/laserbolt_blue_big.mdl");
        self:EmitSound("kingpommes/venator/turbolaser_1.wav", 2722, math.random(95,125));

        self:PhysicsInit(SOLID_VPHYSICS);
        self:SetMoveType(MOVETYPE_VPHYSICS);
        self:SetSolid(SOLID_VPHYSICS);

        local phys = self:GetPhysicsObject();

        if (phys:IsValid()) then
            phys:EnableGravity(false);
            phys:EnableDrag(false);
            phys:EnableCollisions(true);

            phys:Wake();
        end
    end

    function ENT:PhysicsUpdate()
        self:GetPhysicsObject():SetVelocity(self:GetForward() * self:GetVar("speed", 3000));
    end

    function ENT:PhysicsCollide()
        local pos = self:GetPos();
        local radius = self:GetVar("radius", 150) * 500;

        local effect = EffectData();
        effect:SetStart(pos);
        effect:SetOrigin(pos);
        effect:SetScale(radius);

        util.Effect("Explosion", effect);
        util.Effect("HelicopterMegaBomb", effect);

        util.BlastDamage( self, self, pos, self:GetVar("radius", 150), self:GetVar("damage", 1000));
        self:EmitSound("weapons/explode" .. math.random(3,5) .. ".wav", 400, 100);

        self:Remove();
    end
end

if CLIENT then
    function ENT:Draw()
        self:DrawModel()
    end
end
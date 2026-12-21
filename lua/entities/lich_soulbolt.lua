AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Soul Bolt"
ENT.Spawnable = false

function ENT:Initialize()
    if SERVER then
        self:SetModel("models/weapons/w_bugbait.mdl")
        self:SetModelScale(2, 0)

        self:SetColor(Color(0, 255, 0)) 

        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)
			 --      self:SetMaterial("phoenix_storms/wire/pcb_green")

        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()

            phys:SetMass(1)
            phys:EnableGravity(false)
        end

        self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)

        util.SpriteTrail(self, 0, Color(100,255,100), false, 8, 0, 0.5, 1/(8+0)*0.5, "trails/smoke")

        self.DieTime = CurTime() + 5
    end
end

function ENT:Think()
    if SERVER and CurTime() > self.DieTime then
        self:Remove()
    end
end

function ENT:PhysicsCollide(data, phys)
    if not SERVER then return end

    self:Explode()
end

function ENT:Explode()
    if self.Exploded then return end
    self.Exploded = true

    local pos = self:GetPos()
    local owner = self:GetOwner()

    for _, ent in ipairs(ents.FindInSphere(pos, 120)) do
        if not IsValid(ent) then continue end
        if ent == owner then continue end
        if not (ent:IsPlayer() or ent:IsNPC()) then continue end

        local dmg = DamageInfo()
        dmg:SetDamage(24)
        dmg:SetAttacker(IsValid(owner) and owner or self)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_DISSOLVE)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end

        ent:TakeDamageInfo(dmg)
    end

    local effect = EffectData()
    effect:SetOrigin(pos)
    util.Effect("StriderBlood", effect)

    self:EmitSound("npc/roller/mine/rmine_explode_shock1.wav", 75, 120)

    self:Remove()
end
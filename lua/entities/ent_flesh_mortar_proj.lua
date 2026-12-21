AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Flesh Mortar Projectile"
ENT.Spawnable = false

if SERVER then

function ENT:Initialize()
    self:SetModel("models/props_junk/watermelon01.mdl") 
    self:SetMaterial("models/flesh")
    self:SetColor(Color(150,50,50))

    self:SetModelScale(1.5, 0) 

    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)

    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
        phys:Wake()
        phys:SetMass(10)
    end

    self.SpawnTime = CurTime()
    self.LifeTime = 6

    util.SpriteTrail(self, 0, Color(150,0,0), false, 12, 0, 0.5, 1/(12)*0.5, "trails/blood")
end

function ENT:Think()
    if CurTime() > self.SpawnTime + self.LifeTime then
        self:Explode()
    end
end

function ENT:PhysicsCollide(data, phys)
    self:Explode()
end

function ENT:Explode()
    if self.Exploded then return end
    self.Exploded = true

    local pos = self:GetPos()
	local owner = self.RealOwner or self:GetOwner()
    for _, ent in ipairs(ents.FindInSphere(pos, 200)) do
        if (ent:IsPlayer() or ent:IsNPC()) and ent:Health() > 0 then
            local dmg = DamageInfo()
            dmg:SetDamage(40)
            dmg:SetAttacker(IsValid(owner) and owner or self)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_BLAST)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end

            ent:TakeDamageInfo(dmg)
        end
    end

    local effect = EffectData()
    effect:SetOrigin(pos)
    util.Effect("Explosion", effect, true, true)

    self:EmitSound("BaseExplosionEffect.Sound", 80, 90)

    self:Remove()
end

end
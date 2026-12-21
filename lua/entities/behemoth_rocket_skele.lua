AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Behemoth's Skeleton Rocket"
ENT.Spawnable = false


ENT.Model = "models/props_junk/watermelon01.mdl"
ENT.ExplosionDamage = 40
ENT.ExplosionRadius = 200
ENT.KnockbackForce = 550

function ENT:Initialize()
    if SERVER then
        self:SetModel(self.Model)
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)
		self:SetMaterial("models/flesh")
		self:SetColor(Color(120,0,0))
		self:PrecacheGibs()
        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
            phys:EnableGravity(false)

    phys:AddGameFlag(FVPHYSICS_NO_IMPACT_DMG)
        end

        self.Trail = util.SpriteTrail(
            self,
            0,
            Color(100,20,20,255),
            false,
            25,
            10,
            0.5,
            1 / (15+5) * 0.5,
            "trails/smoke.vmt"
        )
    end
end

function ENT:Think()
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
        phys:SetVelocity(self:GetAngles():Forward() * 3500)
    end
    self:NextThink(CurTime())
    return true
end

function ENT:PhysicsCollide(data, phys)
    if self.Exploded then return end
    self:Explode()
end

function ENT:Explode()
    if self.Exploded then return end
    self.Exploded = true

    local pos = self:GetPos()
    local owner = self.Owner

    local effect = EffectData()
    effect:SetOrigin(pos)
    util.Effect("Explosion", effect)

    self:EmitSound("physics/flesh/flesh_bloody_break.wav",275, 50) 

    local entities = ents.FindInSphere(pos, self.ExplosionRadius)

    for _, ent in ipairs(entities) do
        if not IsValid(ent) then continue end

        local dmg = DamageInfo()
        dmg:SetAttacker(IsValid(owner) and owner or self)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_BLAST)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
        dmg:SetDamage(ent == owner and self.ExplosionDamage * 0.4 or self.ExplosionDamage)
        ent:TakeDamageInfo(dmg)

        local dir = (ent:GetPos() - pos):GetNormalized()

        if ent:IsPlayer() or ent:IsNPC() then
            local force = dir * self.KnockbackForce
            force.z = force.z + self.KnockbackForce * 0.5
            ent:SetVelocity(force)

            local blood = EffectData()
            blood:SetOrigin(ent:GetPos() + Vector(0,0,20))
            blood:SetEntity(ent)
            blood:SetMagnitude(10)
            blood:SetScale(1)
            blood:SetColor(0)
            util.Effect("BloodImpact", blood)

            local pool = EffectData()
            pool:SetOrigin(ent:GetPos())
            pool:SetScale(1)
            util.Effect("BloodPool", pool)

            local fleshSounds = {
                "physics/flesh/flesh_bloody_break.wav",
                "physics/flesh/flesh_bloody_break.wav",
                "physics/flesh/flesh_bloody_break.wav"
            }
            ent:EmitSound(fleshSounds[math.random(1,#fleshSounds)], 275, 50)
        elseif ent:GetPhysicsObject():IsValid() then
            ent:GetPhysicsObject():ApplyForceCenter(dir * self.KnockbackForce * 50)
        end
    end
	local tr = owner:GetEyeTrace()
	self:GibBreakServer(tr.HitNormal * 1000)
	self:GibBreakClient(tr.HitNormal * 1000, Color(120,0,0))
    self:Remove()
end
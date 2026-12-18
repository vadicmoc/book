AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Behemoth Rocket"
ENT.Spawnable = false

ENT.Model = "models/props_junk/watermelon01.mdl"

ENT.ExplosionDamage = 7
ENT.ExplosionRadius = 220
ENT.KnockbackForce  = 570




function ENT:Initialize()
    if SERVER then
        self:SetModel(self.Model)
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)
		self.IsBehemothRocket = true
        self:SetMaterial("models/flesh")
        self:SetColor(Color(120, 0, 0))
		self:SetOwner(self.Owner or self:GetOwner())
        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
            phys:EnableGravity(false)
            phys:AddGameFlag(FVPHYSICS_NO_IMPACT_DMG)
        end

        self.Trail = util.SpriteTrail(
            self,
            0,
            Color(100, 20, 20),
            false,
            25,
            10,
            0.5,
            1 / 20,
            "trails/smoke.vmt"
        )
    end
end



function ENT:Think()
    if SERVER then
        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:SetVelocity(self:GetAngles():Forward() * 2000)
        end
    end

    self:NextThink(CurTime())
    return true
end



function ENT:PhysicsCollide()
    if self.Exploded then return end
    self:Explode()
end



function ENT:Explode()
    if self.Exploded then return end
    self.Exploded = true

    local pos   = self:GetPos()
    local owner = self.Owner


    self:EmitSound("physics/flesh/flesh_bloody_break.wav", 120, 60)


    local fx = EffectData()
    fx:SetOrigin(pos)
    util.Effect("Explosion", fx, true, true)


local damageMultiplier = self.BehemothEmpowered and 2.75 or 1

    for _, ent in ipairs(ents.FindInSphere(pos, self.ExplosionRadius)) do
        if not IsValid(ent) then continue end

        local dir = (ent:GetPos() - pos):GetNormalized()

        if ent:IsPlayer() or ent:IsNPC() then
            local dmg = DamageInfo()
            dmg:SetAttacker(IsValid(owner) and owner or self)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_BLAST)
            local damage = self.ExplosionDamage * damageMultiplier

if ent == owner then
    damage = damage * 0.4
end

dmg:SetDamage(damage)

            ent:TakeDamageInfo(dmg)

            local push = dir * self.KnockbackForce
            push.z = push.z + self.KnockbackForce * 0.5
            ent:SetVelocity(push)

       
            local blood = EffectData()
            blood:SetOrigin(ent:WorldSpaceCenter())
            util.Effect("BloodImpact", blood)
        elseif IsValid(ent:GetPhysicsObject()) then
            ent:GetPhysicsObject():ApplyForceCenter(dir * self.KnockbackForce * 40)
        end
    end
	self:SpawnChunks()
    SafeRemoveEntityDelayed(self, 0)
end



local CHUNK_MODELS = {
    "models/props_junk/watermelon01_chunk01a.mdl",
    "models/props_junk/watermelon01_chunk01b.mdl",
    "models/props_junk/watermelon01_chunk01c.mdl",
    "models/props_junk/watermelon01_chunk02a.mdl",
    "models/props_junk/watermelon01_chunk02b.mdl",
    "models/props_junk/watermelon01_chunk02c.mdl"
}

function ENT:SpawnChunks()
    local pos = self:GetPos()

    for i = 1, math.random(6, 9) do
        local chunk = ents.Create("prop_physics")
        if not IsValid(chunk) then continue end

        chunk:SetModel(table.Random(CHUNK_MODELS))
        chunk:SetPos(pos)
        chunk:SetAngles(AngleRand())
        chunk:Spawn()
        chunk:Activate()
		chunk:SetMaterial("models/flesh")
        chunk:SetColor(Color(120, 0, 0))

       chunk:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
        chunk:SetSolid(SOLID_VPHYSICS)

     
        chunk:SetMoveType(MOVETYPE_VPHYSICS)

        local phys = chunk:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
            phys:SetMass(1)
            phys:EnableGravity(true)

            local dir = VectorRand():GetNormalized()
            phys:SetVelocity(dir * math.random(300, 700))
            phys:AddAngleVelocity(VectorRand() * 600)
        end

    
        util.SpriteTrail(
            chunk,
            0,
            Color(120, 20, 20, 200),
            false,
            12,  
            4,   
            0.4, 
            1 / 24,
            "trails/smoke.vmt"
        )

        timer.Simple(3, function()
            if IsValid(chunk) then
                chunk:Remove()
            end
        end)
    end
end
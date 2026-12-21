AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Flesh Mine"
ENT.Spawnable = true
ENT.Author = "Library of the Banished"
ENT.Category = "Library of the Banished"
ENT.AdminOnly = false
ENT.SubCategory = "Fleshcraft"

if SERVER then

function ENT:Initialize()
    self:SetModel("models/props_phx/gears/bevel36.mdl")
    self:SetMaterial("models/flesh")
    self:SetColor(Color(120, 40, 40))

        self:PhysicsInit(SOLID_VPHYSICS)
self:SetMoveType(MOVETYPE_NONE)
self:SetSolid(SOLID_VPHYSICS)
self:SetCollisionGroup(COLLISION_GROUP_NONE)


    self:SetHealth(100)

    self.SpawnTime = CurTime()
    self.LifeTime = 120

    self.TriggerRange = 100
    self.ExplodeRadius = 150
    self.Damage = 30

    self.FloatOffset = math.Rand(0, 100)
    self.FloatSpeed = 2
    self.FloatHeight = 6
    self.BaseTopPos = Vector(0,0,40)
if not IsValid(self:GetOwner()) then
    self:SetOwner(self) 
end
    self.TopPart = ents.Create("prop_dynamic")
    if IsValid(self.TopPart) then
        self.TopPart:SetModel("models/Gibs/HGIBS.mdl")
        self.TopPart:SetColor(Color(180, 60, 60))
        self.TopPart:SetPos(self:GetPos() + Vector(0,0,40))
        self.TopPart:SetAngles(self:GetAngles())
        self.TopPart:Spawn()

        self.TopPart:SetParent(self)
        self.TopPart:SetMoveType(MOVETYPE_NONE)
        self.TopPart:SetSolid(SOLID_NONE)
    end
end

function ENT:OnRemove()
    if IsValid(self.TopPart) then
        self.TopPart:Remove()
    end
end

function ENT:OnTakeDamage(dmg)
    self:SetHealth(self:Health() - dmg:GetDamage())

    if self:Health() <= 0 then
        self:Explode()
    end
end

function ENT:Think()
    if CurTime() > self.SpawnTime + self.LifeTime then
        self:Remove()
        return
    end

    if IsValid(self.TopPart) then
        local floatZ = math.sin(CurTime() * self.FloatSpeed + self.FloatOffset) * self.FloatHeight
        local newPos = self:GetPos() + self.BaseTopPos + Vector(0,0,floatZ)

        self.TopPart:SetPos(newPos)

        local scale = 2 + math.sin(CurTime()*4) * 1
        self.TopPart:SetModelScale(scale, 0)
    end

    for _, ent in ipairs(ents.FindInSphere(self:GetPos(), self.TriggerRange)) do
        if (ent:IsPlayer() or ent:IsNPC()) and ent:Health() > 0 then
            if ent == self:GetOwner() then continue end

            self:Explode()
            return
        end
    end

    self:NextThink(CurTime())
    return true
end

function ENT:Explode()
    if self.Exploded then return end
    self.Exploded = true

    local pos = self:GetPos()
	    self:EmitSound("garrysmod/balloon_pop_cute.wav", 100, 50)

 timer.Simple(0.8,function()
    for _, ent in ipairs(ents.FindInSphere(pos, self.ExplodeRadius)) do
        if (ent:IsPlayer() or ent:IsNPC()) and ent:Health() > 0 then
            if ent == self:GetOwner() then continue end

            local dmg = DamageInfo()
            dmg:SetDamage(self.Damage)
            dmg:SetAttacker(self:GetOwner() or self)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_BLAST)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end

            ent:TakeDamageInfo(dmg)
        end
    end

    local effect = EffectData()
    effect:SetOrigin(pos)
    util.Effect("Explosion", effect, true, true)

	    self:EmitSound("physics/flesh/flesh_bloody_break.wav", 100, 50)
		
    self:Remove()
	end)
end

end
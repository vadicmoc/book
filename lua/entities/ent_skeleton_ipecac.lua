AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Skeleton Ipecac Projectile"
ENT.Spawnable = false

ENT.Speed = 600
ENT.Damage = 25
ENT.Radius = 256
ENT.Lifetime = 25
ENT.Gravity = -500

function ENT:Initialize()
    if SERVER then
        self:SetModel("models/hunter/misc/sphere025x025.mdl")
        self:SetMaterial("models/flesh")
        self:SetColor(Color(0, 200, 0))
        self:SetModelScale(0.8, 0)

        self:PhysicsInitSphere(8, "metal", true)
        self:SetMoveType(MOVETYPE_FLY)
        self:SetSolid(SOLID_BBOX)
        self:SetSolidFlags(FSOLID_NOT_STANDABLE)
        self:SetCollisionGroup(COLLISION_GROUP_NONE)

        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
            phys:EnableGravity(false)
        end

        self.LifeTime = CurTime() + self.Lifetime
        self:EmitSound("npc/antlion_grub/agrub_squish3.wav", 75, 100)
    end
end

function ENT:Think()
    if SERVER then
        local pos = self:GetPos()
        local dt = FrameTime()

        if CurTime() - (self.SpawnTime or 0) > 0.45 then
            self.VertVel = (self.VertVel or 0) + self.Gravity * dt
        end

        local forward = self:GetForward()
        local nextPos = pos + forward * self.Speed * dt + Vector(0, 0, (self.VertVel or 0) * dt)

        local tr = util.TraceLine({
            start = pos,
            endpos = nextPos,
            filter = function(ent)
                if ent == self then return false end
                if IsValid(self.Owner) and ent == self.Owner then return false end
                return true
            end,
            mask = MASK_SOLID
        })

        if tr.Hit and (CurTime() - (self.SpawnTime or 0) >= 0.45) then
            self:Explode(tr)
            return
        end

        self:SetPos(nextPos)

        if CurTime() > self.LifeTime then
            self:Explode()
        end
    end

    self:NextThink(CurTime())
    return true
end


function ENT:Explode(tr)
    if self._exploded then return end
    self._exploded = true

    local pos = self:GetPos()
    local owner = IsValid(self.Owner) and self.Owner or self


    local effectdata = EffectData()
    effectdata:SetOrigin(pos)
    effectdata:SetScale(1)
    util.Effect("Explosion", effectdata, true, true)
    sound.Play("ambient/explosions/explode_4.wav", pos, 80, 120)


    local dmginfo = DamageInfo()
    dmginfo:SetAttacker(owner)
    dmginfo:SetInflictor(self)
    dmginfo:SetDamage(self.Damage)
    dmginfo:SetDamageType(DMG_BLAST)
    if LOTB_SetDamageType then LOTB_SetDamageType(dmginfo, LOTB_DAMAGE_TYPES.MAGICAL) end

    for _, ent in ipairs(ents.FindInSphere(pos, self.Radius)) do
        if IsValid(ent) and ent:Health() > 0 then
            if IsValid(ent) and (ent:IsNPC() or ent:IsPlayer()) and ent ~= self.Owner then 
                local distSqr = ent:WorldSpaceCenter():DistToSqr(pos)
                if distSqr <= self.Radius * self.Radius then
                    ent:TakeDamageInfo(dmginfo)
                end
            end
        end
    end

    self:Remove()
end

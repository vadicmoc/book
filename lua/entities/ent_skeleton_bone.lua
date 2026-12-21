AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Skeleton Bone Projectile"
ENT.Spawnable = false

ENT.BoneModels = {
    "models/gibs/hgibs.mdl",
    "models/gibs/hgibs_rib.mdl",
    "models/gibs/hgibs_scapula.mdl",
    "models/gibs/hgibs_spine.mdl"
}

ENT.Speed = 750
ENT.Damage = 20
ENT.Lifetime = 5

function ENT:Initialize()
    if SERVER then
        local mdl = table.Random(self.BoneModels)
        self:SetModel(mdl)
        self:SetModelScale(2, 0)

        self:PhysicsInitSphere(8, "metal", true)
        self:SetMoveType(MOVETYPE_FLY)
        self:SetSolid(SOLID_BBOX)
        self:SetSolidFlags(FSOLID_NOT_STANDABLE)
        self:SetCollisionGroup(COLLISION_GROUP_NONE)
        
        self.Speed = 1200
        self.LifeTime = CurTime() + self.Lifetime
        
        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
            phys:EnableGravity(false)
			phys:AddGameFlag(FVPHYSICS_NO_IMPACT_DMG)
        end
        
        self:EmitSound("phx/eggcrack.wav", 60, 120)
    end
end

function ENT:Think()
    if SERVER then
        local pos = self:GetPos()
        local newPos = pos + self:GetForward() * FrameTime() * self.Speed

        local tr = util.TraceHull({
            start = pos,
            endpos = newPos,
            mins = Vector(-4, -4, -4),
            maxs = Vector(4, 4, 4),
            filter = function(ent)
                if ent == self then return false end
                if IsValid(self.Owner) and ent == self.Owner then return false end
                if ent:GetClass() == "ent_skeleton_bone" then return false end
                return true
            end
        })

        if tr.Hit then
            self:Explode(tr)
            return true
        end

        self:SetPos(newPos)


        for _, ent in ipairs(ents.FindInSphere(self:GetPos(), 18)) do
            if (ent:IsNPC() or ent:IsPlayer()) and ent ~= self.Owner then
                self:Explode()
                return true
            end
        end

        if CurTime() > self.LifeTime then
            self:Remove()
        end
    end

    self:NextThink(CurTime())
    return true
end

function ENT:Explode(tr)
    if self._exploded then return end
    self._exploded = true

    self:EmitSound("phx/eggcrack.wav", 75, 100)

    local origin = self:GetPos()
    

    for _, found in ipairs(ents.FindInSphere(origin, 25)) do
        if found ~= self then
            if found:IsNPC() or found:IsPlayer() then
                local dmg = DamageInfo()
                dmg:SetDamage(self.Damage)
                dmg:SetAttacker(IsValid(self.Owner) and self.Owner or self)
                dmg:SetInflictor(self)
                dmg:SetDamageType(DMG_CLUB)
                if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
                found:TakeDamageInfo(dmg)
            end
        end
    end

    self:Remove()
end

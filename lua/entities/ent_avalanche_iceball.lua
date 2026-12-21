AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Avalanche Ice Ball"
ENT.Category = "Library of the Banished"

ENT.Spawnable = false
ENT.AdminOnly = false

-- =========================
-- НАСТРОЙКИ СНАРЯДА
-- =========================

ENT.Model = "models/props_junk/watermelon01_chunk02b.mdl"

ENT.Damage = 6
ENT.Speed = 650
ENT.LifeTime = 3

ENT.ModelScale = 1.5

ENT.TrailColor = Color(120, 220, 255)

-- =========================


function ENT:Initialize()

    self:SetModel(self.Model)

    self:SetModelScale(self.ModelScale, 0)

    self:SetMoveType(MOVETYPE_FLYGRAVITY)
    self:SetMoveCollide(MOVECOLLIDE_FLY_CUSTOM)

    self:SetSolid(SOLID_BBOX)
    self:SetCollisionBounds(
        Vector(-5, -5, -5),
        Vector(5, 5, 5)
    )

    self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)

 --   self:SetTrigger(true)

    self:SetColor(Color(180, 240, 255))
	self:SetMaterial("models/shiny")
    self:SetGravity(0.45)

    -- Небольшое вращение
    self:SetAngles(AngleRand())
 
if SERVER then
    local trail = ents.Create("env_spritetrail")

    if IsValid(trail) then
        trail:SetParent(self)
        trail:SetPos(self:GetPos())

        trail:SetKeyValue("spritename", "trails/smoke.vmt")
        trail:SetKeyValue("startwidth", "8")
        trail:SetKeyValue("endwidth", "0")
        trail:SetKeyValue("lifetime", "0.5")
        trail:SetKeyValue("renderamt", "255")

        trail:SetKeyValue(
            "rendercolor",
            string.format(
                "%d %d %d",
                self.TrailColor.r,
                self.TrailColor.g,
                self.TrailColor.b
            )
        )

        trail:Spawn()
        trail:Activate()

        self.IceTrail = trail
    end
end

end


function ENT:StartTouch(ent)
    if not IsValid(ent) then return end

    local owner = self:GetOwner()
    if ent == owner then return end
    if ent:IsWorld() then self:Remove() return end

    local damageable =
        ent:IsPlayer()
        or ent:IsNPC()
        or (ent.IsNextBot and ent:IsNextBot())
        or ent.TeamIdAssign ~= nil
        or (ent.GetTeamId and ent:GetTeamId())
        or (ent.Health and ent:Health() > 0)

    if damageable then
        local attacker = IsValid(owner) and owner or self
        local hpBefore = ent.Health and ent:Health() or 0

        local dmg = DamageInfo()
        dmg:SetDamage(self.Damage)
        dmg:SetAttacker(attacker)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_DIRECT)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
        dmg:SetDamagePosition(ent:WorldSpaceCenter())

        local velocity = self:GetVelocity()
        if velocity:LengthSqr() > 0 then
            dmg:SetDamageForce(velocity:GetNormalized() * 500)
        end

        ent:TakeDamageInfo(dmg)

        if AddIceDamageFromDamageInfo then
            AddIceDamageFromDamageInfo(ent, dmg)
        end

        if (ent:IsPlayer() or ent:IsNPC() or (ent.IsNextBot and ent:IsNextBot()))
           and hpBefore > 0 and IsValid(ent) and ent.Health and ent:Health() <= 0
        then
            self:CreateIceStatue(ent, attacker)
        end

        ent:EmitSound("weapons/SPELL_DK_Obliterate_Cast_01.ogg", 75, 150)
    end

    self:Remove()
end

function ENT:CreateIceStatue(victim, owner)

    if not IsValid(victim) then return end

    local statue = ents.Create("ice_statue")
    if not IsValid(statue) then return end

    statue:SetPos(victim:GetPos())
    statue:SetAngles(victim:GetAngles())
    statue:SetOwner(owner)

    statue.ModelToCopy = victim:GetModel()
    statue:Spawn()

    if victim:GetSequence() then
        statue:SetSequence(victim:GetSequence())
        statue:SetCycle(victim:GetCycle())
    end

end

function ENT:PhysicsCollide(data, phys)
    if data.HitWorld then
        self:Remove()
        return
    end

    if not IsValid(data.HitEntity) then
        self:Remove()
        return
    end

    if data.HitEntity == self:GetOwner() then
        return
    end

    -- Передаём в StartTouch — там вся логика "можно ли бить"
    self:StartTouch(data.HitEntity)
end

function ENT:OnRemove()
    if IsValid(self.IceTrail) then
        self.IceTrail:Remove()
    end
end
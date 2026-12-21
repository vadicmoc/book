AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Falling Ice Shard"
ENT.Spawnable = false
ENT.AdminOnly = false

if SERVER then
    function ENT:Initialize()
        self:SetModel("models/Gibs/wood_gib01d.mdl")
        self:SetMaterial("models/shiny")
        self:SetColor(Color(180, 220, 255))
        self:SetModelScale(0.8, 0)

        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)
        self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)

        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
            phys:SetVelocity(Vector(math.Rand(-30, 30), math.Rand(-30, 30), -1400))
            phys:AddAngleVelocity(VectorRand() * 600)
        end

        self.DieTime = CurTime() + 2
        self.Damage  = 6
    end

    function ENT:Think()
        if CurTime() > self.DieTime then
            self:Remove()
            return
        end
        self:NextThink(CurTime())
        return true
    end

function ENT:PhysicsCollide(data, phys)
    local hit = data.HitEntity
    local owner = self:GetOwner()

    if not IsValid(hit) or hit == owner then
        self:Remove()
        return
    end
    if hit:IsWorld() then
        self:Remove()
        return
    end

    local damageable =
        hit:IsPlayer()
        or hit:IsNPC()
        or (hit.IsNextBot and hit:IsNextBot())
        or hit.TeamIdAssign ~= nil
        or (hit.GetTeamId and hit:GetTeamId())
        or (hit.Health and hit:Health() > 0)

    if damageable then
        local attacker = IsValid(owner) and owner or self

        local dmg = DamageInfo()
        dmg:SetDamage(self.Damage)
        dmg:SetAttacker(attacker)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_GENERIC)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
        dmg:SetDamagePosition(hit:WorldSpaceCenter())
        dmg:SetDamageForce((data.HitNormal or Vector(0, 0, 1)) * 300)

        local hpBefore = hit.Health and hit:Health() or 0
        hit:TakeDamageInfo(dmg)

        if AddIceDamageFromDamageInfo then
            AddIceDamageFromDamageInfo(hit, dmg)
        elseif AddDirectFrostStack then
            AddDirectFrostStack(hit, 3)
        end

        -- Статуя только для живых
        if (hit:IsPlayer() or hit:IsNPC() or (hit.IsNextBot and hit:IsNextBot()))
           and hpBefore > 0 and IsValid(hit) and hit.Health and hit:Health() <= 0
           and CreateIceStatue
        then
            CreateIceStatue(hit, attacker)
        end
    end

    self:Remove()
end
end
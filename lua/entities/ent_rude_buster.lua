AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Rude Buster"
ENT.Spawnable = false

function ENT:Initialize()
    if SERVER then
        self:SetModel("models/hunter/misc/sphere075x075.mdl")
        self:SetNoDraw(false)
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)
        self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
        self:SetMaterial("models/effects/slimebubble_sheet")
        self:SetColor(Color(220, 0, 255))
        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
            phys:EnableGravity(false)
            phys:EnableDrag(false)
            phys:SetMaterial("gmod_bouncy")
            phys:SetMass(1)
            phys:EnableMotion(true)
            phys:AddGameFlag(FVPHYSICS_NO_IMPACT_DMG)
        end
        util.SpriteTrail(
            self,
            0,
            Color(220, 0, 255),
            false,
            80,
            20,
            0.25,
            1 / (10 + 1) * 0.5,
            "trails/plasma"
        )
        self.DieTime = CurTime() + 6
    end

    self.Hit = false
end

function ENT:PhysicsCollide(data, phys)
    if self.Hit then return end
    self.Hit = true
    self:Explode()
end

function ENT:StartTouch(ent)
    if self.Hit then return end
    if ent == self.Owner then return end

    -- Игнорируем мир, браши, и всё, что нельзя повредить
    if not IsValid(ent) then return end
    if ent:IsWorld() then return end
    if not ent:IsPlayer() and not ent:IsNPC() and not ent:IsNextBot()
        and not (ent.GetTeamId and ent:GetTeamId()) then
        return
    end

    self.Hit = true
    self:Explode()
end

function ENT:Think()
    if SERVER and self.DieTime < CurTime() then
        self:Remove()
        return
    end

    if CLIENT then
        local dlight = DynamicLight(self:EntIndex())
        if dlight then
            dlight.pos = self:GetPos()
            dlight.r = 120
            dlight.g = 80
            dlight.b = 255
            dlight.brightness = 3
            dlight.decay = 1000
            dlight.size = 256
            dlight.die = CurTime() + 0.1
        end
    end
end

function ENT:Explode()
    if CLIENT then return end

    local pos = self:GetPos()
    local owner = self.Owner
    local wep = IsValid(owner) and owner:GetActiveWeapon() or nil

    self:EmitSound("weapons/buster/snd_rudebuster_hit.ogg", 150, 100)

    for _, ent in ipairs(ents.FindInSphere(pos, 150)) do
        if not IsValid(ent) or ent == owner then continue end

        -- Проверка: игрок / NPC / NextBot / турель / фонтан
        local damageable =
            ent:IsPlayer()
            or ent:IsNPC()
            or ent:IsNextBot()
            or (ent.GetTeamId and ent:GetTeamId())

        if not damageable then continue end
        if ent.Health and ent:Health() <= 0 then continue end

        local dmg = DamageInfo()
        dmg:SetDamage(36)
        dmg:SetAttacker(IsValid(owner) and owner or self)
        dmg:SetInflictor(IsValid(wep) and wep or self)
        dmg:SetDamageType(DMG_SLASH)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
        dmg:SetDamagePosition(pos)
        dmg:SetDamageForce((ent:GetPos() - pos):GetNormalized() * 400)
        ent:TakeDamageInfo(dmg)

        -- Эффекты: кровь для живых, искры для структур
        if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
            for c = 1, 6 do
                timer.Simple(c * 0.02, function()
                    if not IsValid(ent) then return end
                    local eff = EffectData()
                    eff:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                    eff:SetNormal(VectorRand():GetNormalized())
                    eff:SetScale(12)
                    util.Effect("BloodImpact", eff, true, true)
                end)
            end
        else
            local eff = EffectData()
            eff:SetOrigin(ent:WorldSpaceCenter())
            eff:SetScale(1)
            util.Effect("cball_explode", eff, true, true)
        end
    end

    local ed = EffectData()
    ed:SetOrigin(self:GetPos())
    util.Effect("rudebuster_explode", ed, true, true)

    self:Remove()
end
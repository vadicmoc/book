AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Frost Nova"
ENT.Spawnable = false
ENT.AdminOnly = false

local ORB_MODEL = "models/hunter/misc/sphere075x075.mdl"

local function IsNovaEnemy(ent, owner)
    if not IsValid(ent) or ent == owner or not IsValid(owner) then return false end

    if ent:IsPlayer() then
        if not ent:Alive() then return false end

        if engine.ActiveGamemode() == "sandbox" then return true end

        local ownerTeam = owner:Team()
        local targetTeam = ent:Team()
        return ownerTeam == 0 or targetTeam == 0 or targetTeam ~= ownerTeam
    end

    if ent.CreepClass ~= nil then
        local creepTeam = tonumber(ent.TeamIdAssign) or 0
        return ent:Health() > 0 and (creepTeam == 0 or creepTeam ~= owner:Team())
    end

    if ent:IsNPC() then
        return ent:Health() > 0
    end

    return false
end

if SERVER then
    function ENT:Initialize()
        self:SetModel(ORB_MODEL)
        self:SetModelScale(1.5, 0)
        self:SetMaterial("models/debug/debugwhite")
        self:SetColor(Color(155, 225, 255, 255))
        self:SetRenderMode(RENDERMODE_TRANSCOLOR)

        self:SetMoveType(MOVETYPE_NONE)
        self:SetSolid(SOLID_BBOX)
        self:SetCollisionBounds(Vector(-54, -54, -54), Vector(54, 54, 54))
        self:SetCollisionGroup(COLLISION_GROUP_WEAPON)
        self:SetSaveValue("m_takedamage", 2)

        self.NovaRadius = self.NovaRadius or 800
        self.NovaDamage = self.NovaDamage or 12
        self.NovaInterval = self.NovaInterval or 1.25
        self.NovaDuration = self.NovaDuration or 15
        self.NovaHealth = self.NovaHealth or 200
        self.NovaPullForce = self.NovaPullForce or 360
        self.NovaBreakRadius = self.NovaBreakRadius or 150
        self.NovaBreakForce = self.NovaBreakForce or 650

        self.NovaBasePos = self:GetPos()
        self.NovaEndTime = CurTime() + self.NovaDuration
        self.NovaNextTick = CurTime() + self.NovaInterval
        self:SetNWFloat("NovaFlashUntil", 0)
        self:SetHealth(self.NovaHealth)
        self:SetMaxHealth(self.NovaHealth)
        self:EmitSound("weapons/physcannon/energy_sing_explosion2.wav", 85, 115)
    end

    function ENT:DealDamage(target, amount)
        local owner = self.NovaOwner
        if not IsNovaEnemy(target, owner) then return end

        local weapon = self.NovaWeapon
        local dmg = DamageInfo()
        dmg:SetDamage(amount)
        dmg:SetDamageType(DMG_SLASH)
        dmg:SetAttacker(IsValid(owner) and owner or game.GetWorld())
        dmg:SetInflictor(IsValid(weapon) and weapon or (IsValid(owner) and owner or game.GetWorld()))
        dmg:SetDamagePosition(target:WorldSpaceCenter())

        if LOTB_SetDamageType and LOTB_DAMAGE_TYPES then
            LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL)
        end

        target:TakeDamageInfo(dmg)

        if IsValid(target) and AddIceDamage then
            AddIceDamage(target, amount)
        end
    end

    function ENT:Burst()
        if self.NovaBurstDone then return end
        self.NovaBurstDone = true

        local owner = self.NovaOwner
        local origin = self:GetPos()
        local effect = EffectData()
        effect:SetOrigin(origin)
        effect:SetScale(1.5)
        util.Effect("GlassImpact", effect, true, true)
        util.Effect("cball_explode", effect, true, true)
        self:EmitSound("physics/glass/glass_impact_bullet4.wav", 85, 75)

        for _, ent in ipairs(ents.FindInSphere(origin, self.NovaBreakRadius)) do
            if not IsNovaEnemy(ent, owner) then continue end

            self:DealDamage(ent, self.NovaDamage)
            if not IsValid(ent) then continue end

            local direction = (ent:WorldSpaceCenter() - origin):GetNormalized()
            if direction:LengthSqr() == 0 then direction = Vector(0, 0, 1) end
            if ent.SetVelocity then
                ent:SetVelocity(direction * self.NovaBreakForce + Vector(0, 0, 180))
            end
        end

        self:Remove()
    end

    function ENT:OnTakeDamage(dmg)
        if self.NovaBurstDone then return end

        self.NovaHealth = self.NovaHealth - math.max(dmg:GetDamage(), 0)
        self:SetHealth(math.max(self.NovaHealth, 0))

        if self.NovaHealth <= 0 then
            self:Burst()
        end
    end

    function ENT:Think()
        local now = CurTime()

        -- Keep the entity safe if initialization was interrupted by an addon reload.
        self.NovaDuration = self.NovaDuration or 15
        self.NovaInterval = self.NovaInterval or 1.25
        self.NovaEndTime = self.NovaEndTime or (now + self.NovaDuration)
        self.NovaNextTick = self.NovaNextTick or (now + self.NovaInterval)
        self.NovaRadius = self.NovaRadius or 800
        self.NovaDamage = self.NovaDamage or 12
        self.NovaPullForce = self.NovaPullForce or 360

        if now >= self.NovaEndTime then
            self:Remove()
            return
        end

        self.NovaBasePos = self.NovaBasePos or self:GetPos()
        self:SetPos(self.NovaBasePos + Vector(0, 0, math.sin(now * 2.2) * 14))

        if now >= self.NovaNextTick then
            self.NovaNextTick = now + self.NovaInterval
            self:SetNWFloat("NovaFlashUntil", now + 0.35)
            self:EmitSound("weapons/physcannon/superphys_small_zap1.wav", 75, 125)

            local effect = EffectData()
            effect:SetOrigin(self:GetPos())
            effect:SetScale(1.1)
            util.Effect("GlassImpact", effect, true, true)

            for _, target in ipairs(ents.FindInSphere(self:GetPos(), self.NovaRadius)) do
                if not IsNovaEnemy(target, self.NovaOwner) then continue end

                self:DealDamage(target, self.NovaDamage)
                if not IsValid(target) then continue end

                local pull = self:GetPos() - target:WorldSpaceCenter()
                pull.z = 0
                if pull:LengthSqr() > 1 and target.SetVelocity then
                    target:SetVelocity(pull:GetNormalized() * self.NovaPullForce)
                end
            end
        end

        self:NextThink(now + 0.05)
        return true
    end
end

if CLIENT then
    local function CreateNovaFlash(position)
        local emitter = ParticleEmitter(position)
        if not emitter then return end

        for i = 1, 32 do
            local angle = math.rad((i / 32) * 360)
            local direction = Vector(math.cos(angle), math.sin(angle), 0)
            local particle = emitter:Add("effects/blueflare1", position + direction * 18)
            if particle then
                particle:SetVelocity(direction * math.Rand(260, 420) + Vector(0, 0, math.Rand(70, 180)))
                particle:SetDieTime(math.Rand(0.35, 0.6))
                particle:SetStartAlpha(245)
                particle:SetEndAlpha(0)
                particle:SetStartSize(math.Rand(10, 17))
                particle:SetEndSize(0)
                particle:SetRoll(math.Rand(0, 360))
                particle:SetRollDelta(math.Rand(-4, 4))
                particle:SetColor(175, 235, 255)
                particle:SetAirResistance(90)
                particle:SetGravity(Vector(0, 0, 90))
                particle:SetLighting(false)
            end
        end

        for i = 1, 18 do
            local direction = VectorRand():GetNormalized()
            local particle = emitter:Add("sprites/light_glow02_add", position + direction * 12)
            if particle then
                particle:SetVelocity(direction * math.Rand(100, 260))
                particle:SetDieTime(math.Rand(0.25, 0.45))
                particle:SetStartAlpha(255)
                particle:SetEndAlpha(0)
                particle:SetStartSize(math.Rand(14, 24))
                particle:SetEndSize(0)
                particle:SetColor(210, 245, 255)
                particle:SetAirResistance(120)
                particle:SetLighting(false)
            end
        end

        emitter:Finish()
    end

    function ENT:Think()
        local now = CurTime()
        self:SetRenderAngles(Angle(now * 25 % 360, now * 35 % 360, now * 20 % 360))

        local flashUntil = self:GetNWFloat("NovaFlashUntil", 0)
        if flashUntil > (self.NovaLastFlashUntil or 0) then
            self.NovaLastFlashUntil = flashUntil
            CreateNovaFlash(self:GetPos())
        end

        local light = DynamicLight(self:EntIndex())
        if light then
            light.pos = self:GetPos()
            light.r = 155
            light.g = 225
            light.b = 255
            local flash = math.Clamp((self:GetNWFloat("NovaFlashUntil", 0) - now) / 0.35, 0, 1)
            light.brightness = 1.2 + flash * 3
            light.Size = 170 + flash * 180
            light.Decay = 650
            light.DieTime = now + 0.1
        end

        self:NextThink(now)
        return true
    end

    function ENT:Draw()
        self:DrawModel()
    end
end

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
        self:SetNoDraw(true)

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
        self:EmitSound("weapons/frostnova_spawn.ogg", 85, 115)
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
        self:EmitSound("weapons/frostnova_destroy.ogg", 85, 75)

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

    function ENT:OnRemove()
        self:EmitSound("weapons/frostnova_destroy.ogg", 85, 100)
        local owner = self.NovaOwner
        if IsValid(owner) and owner:IsPlayer() then
            RemoveBookEffect(owner, "frost_nova_duration")
        end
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
            self:EmitSound("weapons/frostnova_interval.ogg", 75, 125)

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
        local pos = self:GetPos()
        self:SetRenderAngles(Angle(now * 25 % 360, now * 35 % 360, now * 20 % 360))

        local flashUntil = self:GetNWFloat("NovaFlashUntil", 0)
        if flashUntil > (self.NovaLastFlashUntil or 0) then
            self.NovaLastFlashUntil = flashUntil
            CreateNovaFlash(pos)
        end

        -- Continuous frost shell: glowing core, drifting ice motes and
        -- rotating streaks around the whole Nova sphere.
        if now >= (self.NovaNextVisual or 0) then
            self.NovaNextVisual = now + 0.035

            local emitter = ParticleEmitter(pos)
            if emitter then
                local pulse = 0.85 + math.sin(now * 3.5) * 0.15

                local core = emitter:Add("sprites/light_glow02_add", pos)
                if core then
                    core:SetVelocity(VectorRand() * 5)
                    core:SetDieTime(0.12)
                    core:SetStartAlpha(125)
                    core:SetEndAlpha(0)
                    core:SetStartSize(105 * pulse)
                    core:SetEndSize(125 * pulse)
                    core:SetColor(165, 225, 255)
                    core:SetLighting(false)
                end

                for i = 1, 8 do
                    local angle = now * 1.8 + i * (math.pi * 2 / 8)
                    local height = math.sin(now * 2.4 + i * 1.7) * 43
                    local radial = Vector(math.cos(angle), math.sin(angle), 0)
                    local spawnPos = pos + radial * math.Rand(52, 68) + Vector(0, 0, height)
                    local particle = emitter:Add("effects/blueflare1", spawnPos)
                    if particle then
                        particle:SetVelocity(radial * math.Rand(12, 35) + Vector(0, 0, math.Rand(-12, 28)))
                        particle:SetDieTime(math.Rand(0.22, 0.42))
                        particle:SetStartAlpha(math.Rand(150, 225))
                        particle:SetEndAlpha(0)
                        particle:SetStartSize(math.Rand(7, 13))
                        particle:SetEndSize(0)
                        particle:SetRoll(math.Rand(0, 360))
                        particle:SetRollDelta(math.Rand(-3, 3))
                        particle:SetColor(150, 220, 255)
                        particle:SetAirResistance(65)
                        particle:SetGravity(Vector(0, 0, 8))
                        particle:SetLighting(false)
                    end
                end

                for i = 1, 3 do
                    local phase = now * 2.8 + i * (math.pi * 2 / 3)
                    local radial = Vector(math.cos(phase), math.sin(phase), math.sin(phase * 1.4) * 0.45)
                    local particle = emitter:Add("sprites/light_glow02_add", pos + radial * 62)
                    if particle then
                        particle:SetVelocity(Vector(-radial.y, radial.x, 0) * 48)
                        particle:SetDieTime(0.18)
                        particle:SetStartAlpha(220)
                        particle:SetEndAlpha(0)
                        particle:SetStartSize(15)
                        particle:SetEndSize(2)
                        particle:SetColor(205, 245, 255)
                        particle:SetLighting(false)
                    end
                end

                emitter:Finish()
            end
        end

        local light = DynamicLight(self:EntIndex())
        if light then
            light.pos = pos
            light.r = 145
            light.g = 220
            light.b = 255
            local flash = math.Clamp((flashUntil - now) / 0.35, 0, 1)
            local pulse = 0.9 + math.sin(now * 3.5) * 0.1
            light.brightness = (1.8 + flash * 3) * pulse
            light.Size = 230 + flash * 180
            light.Decay = 700
            light.DieTime = now + 0.1
        end

        self:NextThink(now)
        return true
    end

    function ENT:Draw()
        self:DrawModel()
    end
end

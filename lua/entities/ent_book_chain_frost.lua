AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Chain Frost"
ENT.Spawnable = false
ENT.AdminOnly = false

local MODEL = "models/hunter/misc/sphere025x025.mdl"

local function IsDotaMode()
    return engine.ActiveGamemode() == "dota"
end

local function IsCreep(ent)
    return IsValid(ent) and ent.CreepClass ~= nil
end

local function IsLivingTarget(ent)
    if not IsValid(ent) then return false end
    if ent:IsPlayer() then return ent:Alive() end
    if ent:IsNPC() or IsCreep(ent) then return ent:Health() > 0 end
    return false
end

local function IsEnemy(ent, owner)
    if not IsLivingTarget(ent) or ent == owner then return false end

    if ent:IsPlayer() then
        if engine.ActiveGamemode() == "sandbox" then return true end
        return owner:Team() == 0 or ent:Team() == 0 or ent:Team() ~= owner:Team()
    end

    if IsCreep(ent) then
        local team = tonumber(ent.TeamIdAssign) or 0
        return not IsDotaMode() or team == 0 or team ~= owner:Team()
    end

    return ent:IsNPC()
end

local function Priority(ent)
    if ent:IsPlayer() then return 1 end
    if IsCreep(ent) then return IsDotaMode() and 2 or 4 end
    if ent:IsNPC() then return 3 end
    if ent:GetClass() == "ice_frost_nova" then return 4 end
    return 5
end

function ENT:Initialize()
    self:SetModel(MODEL)
    self:SetModelScale(1.15, 0)
    self:SetMaterial("models/shiny")
    self:SetColor(Color(150, 225, 255))
    self:SetNoDraw(true)
    self:SetMoveType(MOVETYPE_NONE)
    self:SetSolid(SOLID_BBOX)
    self:SetCollisionBounds(Vector(-7, -7, -7), Vector(7, 7, 7))
    self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)

    self.ChainRadius = self.ChainRadius or 450
    self.ChainSpeed = self.ChainSpeed or 300
    self.ChainDamage = self.ChainDamage or 24
    self.DamagePerBounce = self.DamagePerBounce or 12
    self.NovaDamage = self.NovaDamage or 40
    self.OrbitDuration = self.OrbitDuration or 1.5
    self.BounceCount = 0
    self.NextSearch = 0
    self.NextParticle = 0
    self.BounceDelay = 0.1
    self.DieTime = CurTime() + 45
    self:EmitSound("weapons/physcannon/energy_sing_explosion2.wav", 70, 145)
end

function ENT:FindNextTarget(origin, excludeTarget)
    local owner = self.ChainOwner
    local best, bestPriority, bestDistance

    local radiusSqr = self.ChainRadius * self.ChainRadius

    -- Scan all entities and measure from WorldSpaceCenter. FindInSphere checks
    -- entity origins, which can miss large NPCs whose center is inside the chain radius.
    for _, ent in ipairs(ents.GetAll()) do
        if ent == excludeTarget then continue end
        if not IsValid(ent) then continue end

        local isNova = ent:GetClass() == "ice_frost_nova"
        local valid = isNova and ent:Health() > 0 or IsEnemy(ent, owner)
        if not valid then continue end

        local distance = origin:DistToSqr(ent:WorldSpaceCenter())
        if distance > radiusSqr then continue end

        local priority = Priority(ent)
        if not best or priority < bestPriority or (priority == bestPriority and distance < bestDistance) then
            best = ent
            bestPriority = priority
            bestDistance = distance
        end
    end

    return best
end

function ENT:HitTarget(target)
    if not IsValid(target) then self:Remove() return end

    local impactPos = target:WorldSpaceCenter()
    local isNova = target:GetClass() == "ice_frost_nova"
    local damage = isNova and self.NovaDamage or (self.ChainDamage + self.BounceCount * self.DamagePerBounce)

    local dmg = DamageInfo()
    dmg:SetDamage(damage)
    dmg:SetDamageType(DMG_DIRECT)
    dmg:SetAttacker(IsValid(self.ChainOwner) and self.ChainOwner or self)
    dmg:SetInflictor(IsValid(self.ChainWeapon) and self.ChainWeapon or self)
    dmg:SetDamagePosition(impactPos)
    if LOTB_SetDamageType and LOTB_DAMAGE_TYPES then
        LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL)
    end

    target:TakeDamageInfo(dmg)
    if not isNova and IsValid(target) and AddIceDamage then
        AddIceDamage(target, damage)
    end

    self:EmitSound("physics/glass/glass_impact_bullet4.wav", 78, math.random(115, 135))
    self:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 65, 145)
    local effect = EffectData()
    effect:SetOrigin(impactPos)
    effect:SetScale(0.7)
    util.Effect("GlassImpact", effect, true, true)

    self.BounceCount = self.BounceCount + 1

    -- Search immediately on impact. Only the current target is excluded;
    -- targets hit earlier remain valid for later bounces.
    local nextTarget = self:FindNextTarget(impactPos, target)
    if IsValid(nextTarget) then
        self.ChainTarget = nextTarget
        self.OrbitUntil = nil
        self.NextSearch = 0
        self.NextBounce = CurTime() + self.BounceDelay
        return
    end

    -- Orbit only when there was no eligible target at the exact moment of impact.
    if IsValid(target) and (isNova or IsLivingTarget(target)) then
        self.ChainTarget = target
        self.OrbitUntil = CurTime() + self.OrbitDuration
        self.OrbitAngle = math.Rand(0, math.pi * 2)
        self.NextSearch = CurTime() + 0.1
        self.NextBounce = nil
    else
        self:Remove()
    end
end


function ENT:OnRemove()
    if SERVER then
        self:EmitSound("weapons/physcannon/energy_sing_explosion2.wav", 75, 130)
    end
end

function ENT:Think()
    if not SERVER then return end

    local now = CurTime()
    if now >= self.DieTime then self:Remove() return end

    local target = self.ChainTarget
    if not IsValid(target) then self:Remove() return end

    if self.OrbitUntil and now >= self.OrbitUntil then
        self:Remove()
        return
    end

    if self.OrbitUntil and now >= self.NextSearch then
        self.NextSearch = now + 0.1
        local nextTarget = self:FindNextTarget(target:WorldSpaceCenter(), target)
        if IsValid(nextTarget) then
            self.ChainTarget = nextTarget
            self.OrbitUntil = nil
            self.NextBounce = now + self.BounceDelay
            target = nextTarget
        end
    end

    -- Pause briefly after each hit before travelling to the next target.
    if self.NextBounce then
        if now < self.NextBounce then
            self:NextThink(self.NextBounce)
            return true
        end
        self.NextBounce = nil
    end

    local destination
    if self.OrbitUntil then
        self.OrbitAngle = self.OrbitAngle + FrameTime() * 5
        destination = target:WorldSpaceCenter() + Vector(math.cos(self.OrbitAngle) * 38, math.sin(self.OrbitAngle) * 38, 22 + math.sin(now * 5) * 8)
    else
        destination = target:WorldSpaceCenter()
    end

    local delta = destination - self:GetPos()
    local distance = delta:Length()
    if not self.OrbitUntil and distance <= 24 then
        self:HitTarget(target)
    else
        local step = math.min(distance, self.ChainSpeed * FrameTime())
        if distance > 0 then
            self:SetPos(self:GetPos() + delta:GetNormalized() * step)
            self:SetAngles(delta:Angle())
        end
    end

    self:NextThink(now)
    return true
end

if CLIENT then
    function ENT:Think()
        local now = CurTime()
        local pos = self:GetPos()
        local emitter = ParticleEmitter(pos)

        if emitter then
            local forward = self:GetVelocity()
            if forward:LengthSqr() < 1 then
                forward = self:GetForward()
            else
                forward:Normalize()
            end

            local right = forward:Angle():Right()
            local up = forward:Angle():Up()

            -- Bright, compact core glow.
            local core = emitter:Add("sprites/light_glow02_add", pos)
            if core then
                core:SetVelocity(VectorRand() * 8)
                core:SetDieTime(0.09)
                core:SetStartAlpha(255)
                core:SetEndAlpha(180)
                core:SetStartSize(25)
                core:SetEndSize(19)
                core:SetColor(185, 235, 255)
                core:SetLighting(false)
            end

            -- Small icy motes stream behind the projectile.
            for i = 1, 4 do
                local offset = -forward * math.Rand(3, 15) + VectorRand() * 5
                local particle = emitter:Add("effects/blueflare1", pos + offset)
                if particle then
                    particle:SetVelocity(-forward * math.Rand(25, 85) + VectorRand() * 22)
                    particle:SetDieTime(math.Rand(0.18, 0.34))
                    particle:SetStartAlpha(math.Rand(180, 240))
                    particle:SetEndAlpha(0)
                    particle:SetStartSize(math.Rand(5, 10))
                    particle:SetEndSize(0)
                    particle:SetRoll(math.Rand(0, 360))
                    particle:SetRollDelta(math.Rand(-5, 5))
                    particle:SetColor(145, 215, 255)
                    particle:SetAirResistance(80)
                    particle:SetGravity(Vector(0, 0, 12))
                    particle:SetLighting(false)
                end
            end

            -- Three orbiting streaks give the orb a swirling frost shell.
            for i = 1, 3 do
                local phase = now * 9 + i * (math.pi * 2 / 3)
                local radial = right * math.cos(phase) + up * math.sin(phase)
                local particle = emitter:Add("sprites/light_glow02_add", pos + radial * 12)
                if particle then
                    particle:SetVelocity(radial * 18 - forward * 20)
                    particle:SetDieTime(0.16)
                    particle:SetStartAlpha(220)
                    particle:SetEndAlpha(0)
                    particle:SetStartSize(8)
                    particle:SetEndSize(1)
                    particle:SetColor(205, 245, 255)
                    particle:SetLighting(false)
                end
            end

            emitter:Finish()
        end

        local light = DynamicLight(self:EntIndex())
        if light then
            light.pos = pos
            light.r = 115
            light.g = 205
            light.b = 255
            light.brightness = 2.2
            light.Size = 145
            light.Decay = 900
            light.DieTime = now + 0.1
        end

        self:NextThink(now)
        return true
    end

    function ENT:Draw()
        self:DrawModel()
    end
end

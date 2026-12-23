if SERVER then
    AddCSLuaFile()
    util.AddNetworkString("LOTB_LifeDrainStart")
    util.AddNetworkString("LOTB_LifeDrainStop")
end

SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Life Drain"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Support"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Purpose = "Create a life-draining tether to a player or NPC. The tether drains health over time and shares the stolen vitality with its caster."
SWEP.Instructions = "LMB - Link the target in your crosshair. Tether range: 400. Duration: 10 seconds. Cooldown: 3 seconds."

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.HoldType = "slam"
SWEP.VElements = {}
SWEP.WElements = {}
SWEP.ViewModelBoneMods = {}


SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true

SWEP.DrainRate = 12
SWEP.DrainRange = 375
SWEP.DrainDuration = 12

SWEP.DrainCooldown = 3

SWEP.DrainHealFraction = 0.5
SWEP.DrainLeechFraction = 0.5

SWEP.ManaCost = 10
SWEP.Primary.DefaultClip = 10

local function IsDrainTarget(ent, owner)
    if not IsValid(ent) or ent == owner then return false end
    return ent:IsPlayer() or ent:IsNPC()
end

if SERVER then
    LOTB_LifeDrainLinks = LOTB_LifeDrainLinks or {}
    LOTB_LifeDrainNextID = LOTB_LifeDrainNextID or 0

    local function StopLifeDrainLink(id)
        local link = LOTB_LifeDrainLinks[id]
        if not link then return end

        LOTB_LifeDrainLinks[id] = nil

        local owner = link.Owner
        local target = link.Target
        if IsValid(owner) and RemoveBookEffect then
            RemoveBookEffect(owner, "life_drain_owner_" .. id)
        end
        if IsValid(target) and target:IsPlayer() and RemoveBookEffect then
            RemoveBookEffect(target, "life_drain_target_" .. id)
        end

        net.Start("LOTB_LifeDrainStop")
        net.WriteUInt(id, 32)
        net.Broadcast()
    end

    function LOTB_StartLifeDrainLink(owner, target, weapon)
        LOTB_LifeDrainNextID = LOTB_LifeDrainNextID + 1
        local id = LOTB_LifeDrainNextID

        local duration = weapon.DrainDuration or 10
        LOTB_LifeDrainLinks[id] = {
            ID = id,
            Owner = owner,
            Target = target,
            Weapon = weapon,
            StartTime = CurTime(),
            EndTime = CurTime() + duration,
            LastThink = CurTime(),
            PendingHealing = 0
        }

        -- Each link gets unique effect IDs so several simultaneous links do not overwrite each other.
        if ApplyBookEffect then
            ApplyBookEffect(owner, "life_drain_owner_" .. id,
                "Life Drain: draining a target", duration, Color(190, 25, 55))
            if target:IsPlayer() then
                ApplyBookEffect(target, "life_drain_target_" .. id,
                    "Life Drain: being drained", duration, Color(255, 70, 90))
            end
        end

        net.Start("LOTB_LifeDrainStart")
        net.WriteUInt(id, 32)
        net.WriteEntity(owner)
        net.WriteEntity(target)
        net.Broadcast()

        return id
    end

    hook.Add("Think", "LOTB_LifeDrain_ProcessLinks", function()
        local now = CurTime()

        for id, link in pairs(LOTB_LifeDrainLinks) do
            local owner = link.Owner
            local target = link.Target
            local weapon = link.Weapon

            if not IsValid(owner) or not owner:IsPlayer() or not owner:Alive()
                or not IsDrainTarget(target, owner) then
                StopLifeDrainLink(id)
                continue
            end

            if target:IsPlayer() and not target:Alive() then
                StopLifeDrainLink(id)
                continue
            end

            if target:Health() <= 0
                or owner:GetPos():DistToSqr(target:GetPos()) > (400 * 400)
                or now >= link.EndTime then
                StopLifeDrainLink(id)
                continue
            end

            local dt = math.max(now - link.LastThink, 0)
            link.LastThink = now
            if dt <= 0 then continue end

            local rate = IsValid(weapon) and weapon.DrainRate or 12
            local remaining = math.max(link.EndTime - now + dt, 0)
            local drain = math.min(rate * dt, rate * remaining)

            if drain <= 0 then
                StopLifeDrainLink(id)
                continue
            end

            local healthBefore = target:Health()
            local damage = DamageInfo()
            damage:SetDamage(math.min(drain, healthBefore))
            damage:SetDamageType(DMG_DIRECT)
            if LOTB_SetDamageType and LOTB_DAMAGE_TYPES then
                LOTB_SetDamageType(damage, LOTB_DAMAGE_TYPES.MAGICAL)
            end
            damage:SetAttacker(owner)
            damage:SetInflictor(IsValid(weapon) and weapon or owner)
            damage:SetDamagePosition(target:WorldSpaceCenter())
            target:TakeDamageInfo(damage)

            local healthAfter = IsValid(target) and target:Health() or 0
            local actuallyDrained = math.max(healthBefore - healthAfter, 0)

            if actuallyDrained > 0 and IsValid(owner) then
                local healFraction = IsValid(weapon) and weapon.DrainHealFraction or 0.5
                local leechFraction = IsValid(weapon) and weapon.DrainLeechFraction or 0.5

                -- Player/NPC health is effectively applied in whole HP steps.
                -- Accumulate fractional healing between Think ticks instead of
                -- passing values like 0.1 to SetHealth and losing them to rounding.
                link.PendingHealing = (link.PendingHealing or 0) + actuallyDrained * healFraction
                local wholeHealing = math.floor(link.PendingHealing)

                if wholeHealing > 0 then
                    local missingHealth = math.max(owner:GetMaxHealth() - owner:Health(), 0)
                    local appliedHealing = math.min(wholeHealing, missingHealth)

                    if appliedHealing > 0 then
                        owner:SetHealth(owner:Health() + appliedHealing)
                    end

                    if appliedHealing < wholeHealing or owner:Health() >= owner:GetMaxHealth() then
                        link.PendingHealing = 0
                    else
                        link.PendingHealing = link.PendingHealing - wholeHealing
                    end
                end

                local leech = actuallyDrained * leechFraction
                if leech > 0 then
                    if AddBloodLeech then
                        AddBloodLeech(owner, leech)
                    else
                        local current = owner:GetNWFloat("BloodLeech", 0)
                        local maximum = BLOOD_LEECH_MAX or 50
                        owner:SetNWFloat("BloodLeech", math.min(current + leech, maximum))
                    end
                end
            end

            if not IsValid(target) or target:Health() <= 0
                or (target:IsPlayer() and not target:Alive()) then
                StopLifeDrainLink(id)
            end
        end
    end)

    hook.Add("PlayerDeath", "LOTB_LifeDrain_StopOnDeath", function(ply)
        for id, link in pairs(LOTB_LifeDrainLinks) do
            if link.Owner == ply or link.Target == ply then
                StopLifeDrainLink(id)
            end
        end
    end)

    hook.Add("PlayerDisconnected", "LOTB_LifeDrain_StopOnDisconnect", function(ply)
        for id, link in pairs(LOTB_LifeDrainLinks) do
            if link.Owner == ply or link.Target == ply then
                StopLifeDrainLink(id)
            end
        end
    end)
end

function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end

    local owner = self:GetOwner()
    if not IsValid(owner) or not owner:IsPlayer() or owner.GhostActive then return end
    if CurTime() < (owner.LifeDrainNextUse or 0) then return end

    local trace = owner:GetEyeTrace()
    local target = trace.Entity

    if not IsDrainTarget(target, owner)
        or owner:GetPos():DistToSqr(target:GetPos()) > (self.DrainRange * self.DrainRange)
        or trace.HitPos:DistToSqr(owner:GetShootPos()) > (self.DrainRange * self.DrainRange) then
        owner:EmitSound("buttons/button10.wav", 70, 110)
        self:SetNextPrimaryFire(CurTime() + 0.2)
        return
    end

    if owner:GetAmmoCount("book_mana") < self.ManaCost then
        if SERVER then owner:EmitSound("buttons/button10.wav", 70, 90) end
        self:SetNextPrimaryFire(CurTime() + 0.2)
        return
    end

    if SERVER then
        owner:RemoveAmmo(self.ManaCost, "book_mana")
        LOTB_StartLifeDrainLink(owner, target, self)
        owner.LifeDrainNextUse = CurTime() + self.DrainCooldown
        owner:EmitSound("ambient/levels/citadel/portal_beam_shoot5.wav", 75, 90)
    end

    self:SetNextPrimaryFire(CurTime() + self.DrainCooldown)
end

if CLIENT then
    local activeLinks = {}
    local beamMaterial = Material("effects/laser1")
    local coreMaterial = Material("sprites/physbeam")
    local glowMaterial = Material("sprites/light_glow02_add")

    net.Receive("LOTB_LifeDrainStart", function()
        local id = net.ReadUInt(32)
        local owner = net.ReadEntity()
        local target = net.ReadEntity()

        activeLinks[id] = {
            Owner = owner,
            Target = target,
            StartTime = CurTime()
        }
    end)

    net.Receive("LOTB_LifeDrainStop", function()
        activeLinks[net.ReadUInt(32)] = nil
    end)

    hook.Add("PostDrawTranslucentRenderables", "LOTB_LifeDrain_DrawLinks", function(depth, skybox)
        if skybox then return end

        local now = CurTime()
        for id, link in pairs(activeLinks) do
            local owner = link.Owner
            local target = link.Target

            if not IsValid(owner) or not IsValid(target) then continue end
            if (owner:IsPlayer() and not owner:Alive())
                or (target:IsPlayer() and not target:Alive()) then continue end

            -- Keep the tether attached to the entities, not to their positions at cast time.
            local startPos = owner:IsPlayer() and owner:GetShootPos()
                or (owner:WorldSpaceCenter() + Vector(0, 0, 20))
            local endPos = target:WorldSpaceCenter()
            local direction = endPos - startPos
            local length = direction:Length()
            if length <= 1 then continue end

            local normal = direction:GetNormalized()
            local right = normal:Cross(Vector(0, 0, 1))
            if right:LengthSqr() < 0.01 then right = normal:Cross(Vector(0, 1, 0)) end
            right:Normalize()

            local pulse = 0.85 + math.sin(now * 9 + id) * 0.15
            local wave = math.sin(now * 5 + id) * 2.5
            local color = Color(255, 15, 45, 255)

            -- Bright, thick outer cable and a hot inner core, visible even against dark maps.
            render.SetMaterial(beamMaterial)
            render.DrawBeam(startPos, endPos, 13 * pulse, now * 1.8, now * 1.8 + length / 80, Color(170, 0, 25, 245))
            render.DrawBeam(startPos + right * wave, endPos + right * wave, 7 * pulse, now * 2, now * 2 + length / 65, color)

            render.SetMaterial(coreMaterial)
            render.DrawBeam(startPos - right * wave * 0.45, endPos - right * wave * 0.45, 3.5 * pulse, now * 2.5, now * 2.5 + length / 55, Color(255, 175, 185, 255))

            render.SetMaterial(glowMaterial)
            render.DrawSprite(startPos, 18, 18, Color(255, 35, 65, 245))
            render.DrawSprite(endPos, 24, 24, Color(255, 20, 50, 255))

            -- Moving bright pulses make the drain direction and active connection easy to read.
            for i = 0, 3 do
                local fraction = (now * 0.75 + i * 0.25 + id * 0.07) % 1
                local pulsePos = LerpVector(fraction, startPos, endPos)
                    + right * math.sin(now * 7 + i + id) * 3
                render.DrawSprite(pulsePos, 10, 10, Color(255, 115, 135, 255))
            end
        end
    end)
end

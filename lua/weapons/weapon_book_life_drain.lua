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

SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "none"
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true

SWEP.DrainRate = 12
SWEP.DrainRange = 400
SWEP.DrainDuration = 10
SWEP.DrainCooldown = 3
SWEP.DrainHealFraction = 0.5
SWEP.DrainLeechFraction = 0.5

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

        net.Start("LOTB_LifeDrainStop")
        net.WriteUInt(id, 32)
        net.Broadcast()
    end

    function LOTB_StartLifeDrainLink(owner, target, weapon)
        LOTB_LifeDrainNextID = LOTB_LifeDrainNextID + 1
        local id = LOTB_LifeDrainNextID

        LOTB_LifeDrainLinks[id] = {
            ID = id,
            Owner = owner,
            Target = target,
            Weapon = weapon,
            StartTime = CurTime(),
            EndTime = CurTime() + (weapon.DrainDuration or 10),
            LastThink = CurTime()
        }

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
            damage:SetAttacker(owner)
            damage:SetInflictor(IsValid(weapon) and weapon or owner)
            damage:SetDamagePosition(target:WorldSpaceCenter())
            target:TakeDamageInfo(damage)

            local healthAfter = IsValid(target) and target:Health() or 0
            local actuallyDrained = math.max(healthBefore - healthAfter, 0)

            if actuallyDrained > 0 and IsValid(owner) then
                local healFraction = IsValid(weapon) and weapon.DrainHealFraction or 0.5
                local leechFraction = IsValid(weapon) and weapon.DrainLeechFraction or 0.5

                local healing = actuallyDrained * healFraction
                owner:SetHealth(math.min(owner:GetMaxHealth(), owner:Health() + healing))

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

    if SERVER then
        LOTB_StartLifeDrainLink(owner, target, self)
        owner.LifeDrainNextUse = CurTime() + self.DrainCooldown
        owner:EmitSound("ambient/levels/citadel/portal_beam_shoot5.wav", 75, 90)
    end

    self:SetNextPrimaryFire(CurTime() + self.DrainCooldown)
end

if CLIENT then
    local activeLinks = {}
    local beamMaterial = Material("cable/redlaser")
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
        local id = net.ReadUInt(32)
        activeLinks[id] = nil
    end)

    hook.Add("PostDrawTranslucentRenderables", "LOTB_LifeDrain_DrawLinks", function(depth, skybox)
        if skybox then return end

        local now = CurTime()
        for id, link in pairs(activeLinks) do
            local owner = link.Owner
            local target = link.Target

            if not IsValid(owner) or not IsValid(target) then
                continue
            end

            if (owner:IsPlayer() and not owner:Alive())
                or (target:IsPlayer() and not target:Alive()) then
                continue
            end

            local startPos = owner:IsPlayer() and owner:GetShootPos()
                or (owner:WorldSpaceCenter() + Vector(0, 0, 20))
            local endPos = target:WorldSpaceCenter()

            local pulse = 0.75 + math.sin(now * 8 + id) * 0.2
            local color = Color(190, 25, 55, 220)

            render.SetMaterial(beamMaterial)
            render.DrawBeam(startPos, endPos, 3.5 * pulse, now * 0.8, now * 0.8 + 1, color)
            render.DrawBeam(startPos, endPos, 1.25, 0, 1, Color(255, 115, 135, 235))

            render.SetMaterial(glowMaterial)
            render.DrawSprite(startPos, 9, 9, Color(255, 70, 90, 180))
            render.DrawSprite(endPos, 13, 13, Color(255, 35, 65, 210))
        end
    end)
end

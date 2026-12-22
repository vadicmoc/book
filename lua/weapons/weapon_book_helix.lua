if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
    util.AddNetworkString("Helix_SpinFX")
    util.AddNetworkString("Helix_CycloneFX")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Helix' Whirlblade"
SWEP.CustomDrawSound = "weapons/book_sword_draw.wav"

SWEP.Purpose = "A blade carried by the winds of war — every strike feeds the storm. Its bearer is never truly still; even the air remembers each swing."
SWEP.Instructions = "LMB - Slash; RMB - Helix; R - Razor Cyclone; Passive - Counter Helix: 15% chance on > 5 damage to proc Helix"

SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"

SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"

SWEP.HoldType = "knife"
SWEP.ViewModelFOV = 50
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true

SWEP.ViewModelBoneMods = {
    ["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(1.437, 0.359, 0), angle = Angle(-2.156, 15.09, -6.467) },
    ["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 2.156, -2.515), angle = Angle(-4.311, 8.623, 17.246) },
    ["ValveBiped.Bip01_Spine4"] = { scale = Vector(1, 1, 1), pos = Vector(5.03, -0.719, -3.952), angle = Angle(-36.647, 0, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(4.04, 0, -1.6)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
    ["element_name"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Finger11", rel = "", pos = Vector(0.619, 0.345, 0.384), angle = Angle(27.17, -95.094, -18.113), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
    ["element_name1"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name", pos = Vector(-0.343, 0.009, -2.58), angle = Angle(-135.849, 180, 0), size = Vector(0.35, 0.35, 0.35), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
    ["element_name11"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0.834, -0.636, 0.222), angle = Angle(-86.038, -20.377, 52.075), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
    ["element_name11+"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0.956, 0.636, 0.237), angle = Angle(-83.774, -79.245, 52.075), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
    ["element_name111"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name", pos = Vector(-0.844, 0.769, 3.35), angle = Angle(-99.623, 180, 0), size = Vector(0.1, 0.3, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/top", skin = 0, bodygroup = {} },
    ["element_name111+"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name", pos = Vector(0.451, 0.848, 3.538), angle = Angle(-79.245, 0, 0), size = Vector(0.1, 0.3, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/top", skin = 0, bodygroup = {} },
    ["element_name1111"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name", pos = Vector(0.709, 0.198, 3.779), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/tprings_globe", skin = 0, bodygroup = {} },
    ["element_name11111"] = { type = "Model", model = "models/hunter/plates/plate1x3x1trap.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name", pos = Vector(-0.615, 1.66, 4.962), angle = Angle(-90, 0, 0), size = Vector(0.2, 0.05, 0.03), color = Color(255, 176, 176, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
    ["element_name11111+"] = { type = "Model", model = "models/hunter/plates/plate1x3x1trap.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name", pos = Vector(-0.515, -0.09, 4.962), angle = Angle(-90, 180, 0), size = Vector(0.2, 0.05, 0.03), color = Color(255, 178, 178, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
    ["element_name1111111111"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name", pos = Vector(-0.557, 0.845, 4.854), angle = Angle(-90, 180, 0), size = Vector(3, 0.1, 0.035), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
    ["element_name22626"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_Spine4", rel = "element_name", pos = Vector(1.45, -0.311, 3.507), size = { x = 2.5, y = 2.5 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false}
}

SWEP.WElements = {
    ["5151element_name"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.597, 2, 35.8), angle = Angle(-90, 0, 0), size = Vector(0.7, 0.3, 0.035), color = Color(255, 182, 182, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
    ["5151element_name+"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.547, 8, 9.7), angle = Angle(-90, 180, 0), size = Vector(1.8, 0.3, 0.035), color = Color(255, 182, 182, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
    ["5151element_name1111111111"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.661, 2.934, -2.078), size = { x = 15, y = 15 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = true},
    ["element_name"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.256, 0.102, -0.321), angle = Angle(-178.868, 58.868, -126.792), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
    ["element_name1"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.654, -0.333, -3.88), angle = Angle(-135.849, 180, 0), size = Vector(0.45, 0.45, 0.45), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
    ["element_name11"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0.834, -0.636, 0.222), angle = Angle(-86.038, -20.377, 52.075), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
    ["element_name11+"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0.956, 0.636, 0.237), angle = Angle(-83.774, -79.245, 52.075), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
    ["element_name111"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.844, 0.769, 3.35), angle = Angle(-99.623, 180, 0), size = Vector(0.2, 0.3, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/top", skin = 0, bodygroup = {} },
    ["element_name111+"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.451, 0.848, 3.538), angle = Angle(-79.245, 0, 0), size = Vector(0.2, 0.3, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/top", skin = 0, bodygroup = {} },
    ["element_name1111"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.738, 0.205, 3.689), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shadertest/shader4", skin = 0, bodygroup = {} },
    ["element_name11111"] = { type = "Model", model = "models/hunter/plates/plate1x3x1trap.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.616, 1.487, 4.95), angle = Angle(-90, 0, 0), size = Vector(0.25, 0.05, 0.03), color = Color(255, 176, 176, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
    ["element_name11111+"] = { type = "Model", model = "models/hunter/plates/plate1x3x1trap.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.515, -0.09, 4.962), angle = Angle(-90, 180, 0), size = Vector(0.25, 0.05, 0.03), color = Color(255, 178, 178, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
    ["element_name1111111111"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.561, 0.733, 4.878), angle = Angle(-90, 180, 0), size = Vector(4, 0.1, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
}
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = false

-- =========================================================
-- LMB: заряд → тап (конус) или рывок (dash)
-- =========================================================
SWEP.Primary.Delay         = 1.2
SWEP.Primary.Damage        = 24
SWEP.Primary.Range         = 70
SWEP.Primary.ConeDot       = 0.9

SWEP.Primary.TapTime         = 0.33
SWEP.Primary.DashMaxCharge   = 1.5

-- Убираем единый DashSpeed/DashDuration, ставим min/max:
SWEP.Primary.DashSpeedMin    = 1400
SWEP.Primary.DashSpeedMax    = 2000
SWEP.Primary.DashDurationMin = 0.15
SWEP.Primary.DashDurationMax = 0.4

SWEP.Primary.DashRadius      = 75
SWEP.Primary.DashDamage      = 28
SWEP.Primary.DashTick        = 0.05

-- =========================================================
-- ПКМ: Counter Helix
-- =========================================================
SWEP.HelixCooldown    = 12
SWEP.HelixRadius      = 125
SWEP.HelixDamage      = 36
SWEP.HelixMaxTargets  = 12

-- =========================================================
-- ПАССИВКА
-- =========================================================
SWEP.HelixPassiveChance = 0.15
SWEP.HelixPassiveMinDmg = 5

-- =========================================================
-- R: RAZOR CYCLONE
-- =========================================================
SWEP.UltCooldown      = 35
SWEP.UltDuration      = 6.0
SWEP.UltRadius        = 150
SWEP.UltDamage        = 12
SWEP.UltTickInterval  = 0.35
SWEP.UltPullForce     = 1200
SWEP.UltBleedDmg      = 4
SWEP.UltBleedDur      = 4
SWEP.UltMaxTargets    = 16
SWEP.ViewModelFOV         = 50   -- стартовый (как у Maw)
SWEP.ViewModelFOV_Default = 50
SWEP.ViewModelFOV_Charged = 30
-- =========================================================
-- Deploy / Initialize
-- =========================================================
function SWEP:Deploy()
    self:PlayCustomDrawSound()
    self:SetWeaponHoldType(self.HoldType)
    self.Weapon:SendWeaponAnim(ACT_VM_DRAW)
    self.Idle = 0
    local vm = self.Owner and self.Owner:GetViewModel()
    if IsValid(vm) then
        self.IdleTimer = CurTime() + vm:SequenceDuration()
    end
    return true
end

function SWEP:Initialize()
    self:SetHoldType(self.HoldType or "knife")
    self.LMB_HoldStart    = nil
    self.IsCharging       = false
    self.NextAbility      = 0
    self.NextUltimate     = 0
    self._nextReloadCheck = 0

    if CLIENT then
        self.VElements = table.FullCopy(self.VElements)
        self.WElements = table.FullCopy(self.WElements)
        self.ViewModelBoneMods = table.FullCopy(self.ViewModelBoneMods)
        self:CreateModels(self.VElements)
        self:CreateModels(self.WElements)
    end
end

-- =========================================================
-- Вспомогательная: «крутит» игрока визуально (спин-фантом)
-- =========================================================
function SWEP:PlaySpinAnimation(ply)
    if not IsValid(ply) then return end

    ply:SetAnimation(PLAYER_ATTACK1)
    ply:ViewPunch(Angle(0, 0, math.Rand(-6, 6)))
    self:SendWeaponAnim(ACT_VM_DRAW)
    ply:EmitSound("weapons/Axe_Counter_Helix.ogg", 100, 100)

    if not SERVER then return end

    if IsValid(ply._HelixGhost) then
        ply._HelixGhost:Remove()
        ply._HelixGhost = nil
    end
    if IsValid(ply._HelixWepGhost) then
        ply._HelixWepGhost:Remove()
        ply._HelixWepGhost = nil
    end
    timer.Remove("Helix_SpinGhost_" .. ply:EntIndex())

    net.Start("Helix_SpinFX")
        net.WriteEntity(ply)
        net.WriteVector(ply:GetPos())
    net.Broadcast()

    ply:SetRenderMode(RENDERMODE_NONE)
    ply:SetColor(Color(255, 255, 255, 0))
    ply:SetNWBool("HelixSpinning", true)

    local ghost = ents.Create("prop_dynamic")
    if not IsValid(ghost) then
        ply:SetRenderMode(RENDERMODE_NORMAL)
        ply:SetColor(Color(255, 255, 255, 255))
        ply:SetNWBool("HelixSpinning", false)
        return
    end

    ghost:SetModel(ply:GetModel())
    ghost:SetPos(ply:GetPos())
    ghost:SetAngles(ply:GetAngles())
    ghost:SetSolid(SOLID_NONE)
    ghost:SetMoveType(MOVETYPE_NONE)
    ghost:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
    ghost:SetColor(ply:GetColor())
    ghost:Spawn()
    ghost:Activate()

    ply._HelixGhost = ghost
    ghost:CallOnRemove("Helix_GhostCleanup", function()
        if IsValid(ply) then ply._HelixGhost = nil end
    end)

    local wep = ply:GetActiveWeapon()
    local wepGhost = nil
    if IsValid(wep) and wep.WorldModel and wep.WorldModel ~= "" then
        wepGhost = ents.Create("prop_dynamic")
        if IsValid(wepGhost) then
            wepGhost:SetModel(wep.WorldModel)
            wepGhost:SetParent(ghost)
            wepGhost:SetLocalPos(Vector(8, 4, 52))
            wepGhost:SetLocalAngles(Angle(0, 0, 0))
            wepGhost:SetSolid(SOLID_NONE)
            wepGhost:SetMoveType(MOVETYPE_NONE)
            wepGhost:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
            wepGhost:Spawn()
            wepGhost:Activate()

            ply._HelixWepGhost = wepGhost
            wepGhost:CallOnRemove("Helix_WepGhostCleanup", function()
                if IsValid(ply) then ply._HelixWepGhost = nil end
            end)
        end
    end

    local startTime = CurTime()
    local duration  = 0.4
    local startAng  = ply:GetAngles()

    timer.Create("Helix_SpinGhost_" .. ply:EntIndex(), 0.02, 0, function()
        if not IsValid(ply) or not IsValid(ghost) then
            if IsValid(ghost) then ghost:Remove() end
            if IsValid(wepGhost) then wepGhost:Remove() end
            timer.Remove("Helix_SpinGhost_" .. ply:EntIndex())
            return
        end

        local t = math.min((CurTime() - startTime) / duration, 1)
        local ang = startAng
        ang.y = startAng.y + 360 * t
        ghost:SetAngles(ang)

        if t >= 1 then
            ply:SetRenderMode(RENDERMODE_NORMAL)
            ply:SetColor(Color(255, 255, 255, 255))
            ply:SetNWBool("HelixSpinning", false)

            if IsValid(wepGhost) then wepGhost:Remove() end
            if IsValid(ghost) then ghost:Remove() end
            timer.Remove("Helix_SpinGhost_" .. ply:EntIndex())
        end
    end)
end

-- =========================================================
-- Counter Helix (ПКМ и пассивка)
-- =========================================================
function SWEP:PerformHelix(ignoreCooldown)
    if not SERVER then return end
    local ply = self:GetOwner()
    if not IsValid(ply) or not ply:Alive() then return end

    if ply._HelixInProgress then return end
    ply._HelixInProgress = true

    self:PlaySpinAnimation(ply)

    local center = ply:GetPos() + Vector(0, 0, 40)
    local r2 = self.HelixRadius * self.HelixRadius
    local hitCount = 0

    local eff = EffectData()
    eff:SetOrigin(center)
    eff:SetScale(4)
    eff:SetColor(255)
    util.Effect("cball_explode", eff, true, true)

    local victims = {}
    for _, ent in ipairs(ents.FindInSphere(center, self.HelixRadius)) do
        if not IsValid(ent) then continue end
        if ent == ply then continue end
        if not self:IsDamageableEntity(ent) then continue end
        if ent:GetPos():DistToSqr(center) > r2 then continue end

        local tgtTeam = nil
        if ent:IsPlayer() then tgtTeam = ent:Team()
        elseif ent.GetTeamId then tgtTeam = ent:GetTeamId() end
        if tgtTeam and tgtTeam == ply:Team() then continue end

        victims[#victims + 1] = ent
    end

    for i, ent in ipairs(victims) do
        if i > self.HelixMaxTargets then break end

        local dmg = DamageInfo()
        dmg:SetDamage(self.HelixDamage)
        dmg:SetAttacker(ply)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_SLASH)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
        dmg:SetDamagePosition(ent:WorldSpaceCenter())
        local dir = (ent:GetPos() - ply:GetPos())
        dir.z = 0
        if dir:LengthSqr() < 1 then dir = ply:GetForward() end
        dmg:SetDamageForce(dir:GetNormalized() * 600)
        ent:TakeDamageInfo(dmg)

        if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
            for c = 1, 6 do
                timer.Simple(c * 0.02, function()
                    if not IsValid(ent) then return end
                    local e = EffectData()
                    e:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                    e:SetNormal(VectorRand():GetNormalized())
                    e:SetScale(12)
                    util.Effect("BloodImpact", e, true, true)
                end)
            end
            if ent:IsPlayer() then
                ent:ViewPunch(Angle(math.Rand(-20, 20), math.Rand(-20, 20), math.Rand(-20, 20)))
            end
        end

        hitCount = hitCount + 1
    end

    ply._HelixInProgress = false

    if hitCount > 0 then
        ply:EmitSound("weapons/Axe_Counter_Helix.ogg", 100, 100)
    end

    if not ignoreCooldown then
        self.NextAbility = CurTime() + self.HelixCooldown
        ApplyBookEffect(ply, "helix_rmb_cd", "Counter Helix Cooldown",
            self.HelixCooldown, Color(120, 60, 60))

        timer.Simple(self.HelixCooldown, function()
            if IsValid(ply) then
                RemoveBookEffect(ply, "helix_rmb_cd")
            end
        end)
    end

    return hitCount
end

-- =========================================================
-- LMB: TAP → конусный удар
-- =========================================================
function SWEP:DoTapHit()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_MISSCENTER)
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 100, 75)
    ply:ViewPunch(Angle(math.Rand(-25, 5), math.Rand(-5, 30), math.Rand(-10, 10)))

    self.Idle = 0
    if IsValid(self.Owner) and IsValid(self.Owner:GetViewModel()) then
        self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    end

    if not SERVER then return end

    -- Ульта блокирует урон тапа, но рывок разрешён отдельно
    if ply._HelixUltActive then return end

    local anyHit = self:ApplyHullHit(
        self.Primary.Range,
        self.Primary.ConeDot,
        self.Primary.Damage,
        900,
        nil,
        true
    )

    if anyHit then
        sound.Play("weapons/knife/knife_hit1.wav", ply:GetPos(), 100, 70)
    end
end

-- =========================================================
-- LMB: DASH → рывок с уроном в радиусе 75
-- =========================================================
function SWEP:DoDash(chargeTime)
    if not SERVER then return end
    local ply = self:GetOwner()
    if not IsValid(ply) or not ply:Alive() then return end
    if ply._HelixDashActive then return end
    ply._HelixDashActive = true

    -- доля заряда от TapTime до DashMaxCharge
    local frac = math.Clamp(
        (chargeTime - self.Primary.TapTime) /
        math.max(0.001, self.Primary.DashMaxCharge - self.Primary.TapTime),
        0, 1
    )

    local dashSpeed = self.Primary.DashSpeedMin
        + (self.Primary.DashSpeedMax - self.Primary.DashSpeedMin) * frac
    local dashDuration = self.Primary.DashDurationMin
        + (self.Primary.DashDurationMax - self.Primary.DashDurationMin) * frac

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 100, 75)


    local ang = ply:EyeAngles()
    local forward = ang:Forward()

    local moveDir = Vector(forward.x, forward.y, 0)
    if moveDir:LengthSqr() < 1e-3 then moveDir = ply:GetForward() end
    moveDir:Normalize()

    if ply:KeyDown(IN_FORWARD)  then moveDir = moveDir + forward end
    if ply:KeyDown(IN_BACK)     then moveDir = moveDir - forward end
    if ply:KeyDown(IN_MOVELEFT) then moveDir = moveDir - ang:Right() end
    if ply:KeyDown(IN_MOVERIGHT) then moveDir = moveDir + ang:Right() end
    moveDir = Vector(moveDir.x, moveDir.y, 0)
    if moveDir:LengthSqr() < 1e-3 then moveDir = forward * 1 end
    moveDir:Normalize()

    ply:SetVelocity(Vector(0, 0, 0))
    ply:SetLocalVelocity(moveDir * dashSpeed + Vector(0, 0, 15))

    local endTime = CurTime() + dashDuration
    local tickInterval = self.Primary.DashTick
    local radius = self.Primary.DashRadius
    local damage = self.Primary.DashDamage

    -- Урон масштабируется от заряда: короткий = 0.7x, полный = 1.3x
    local dmgMult = 0.7 + 0.6 * frac

    for _, e in ipairs(ents.GetAll()) do
        if IsValid(e) and e._HelixDashHit then
            e._HelixDashHit = nil
        end
    end

    local timerName = "Helix_Dash_" .. ply:EntIndex()
    timer.Create(timerName, tickInterval, 0, function()
        if not IsValid(ply) or not ply:Alive() then
            ply._HelixDashActive = nil
            timer.Remove(timerName)
            return
        end

        local center = ply:GetPos() + Vector(0, 0, 40)

        local eff = EffectData()
        eff:SetOrigin(center)
        eff:SetScale(2 + 2 * frac)  -- эффект крупнее при сильном заряде
        util.Effect("cball_explode", eff, true, true)

        for _, ent in ipairs(ents.FindInSphere(center, radius)) do
            if not IsValid(ent) or ent == ply then continue end
            if not self:IsDamageableEntity(ent) then continue end
            if ent._HelixDashHit then continue end

            local tgtTeam = nil
            if ent:IsPlayer() then tgtTeam = ent:Team()
            elseif ent.GetTeamId then tgtTeam = ent:GetTeamId() end
            if tgtTeam and tgtTeam == ply:Team() then continue end

            ent._HelixDashHit = true

            local finalDmg = math.floor(damage * dmgMult)

            local dmg = DamageInfo()
            dmg:SetDamage(finalDmg)
            dmg:SetAttacker(ply)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_SLASH)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
            dmg:SetDamagePosition(ent:WorldSpaceCenter())
            dmg:SetDamageForce((ent:GetPos() - ply:GetPos()):GetNormalized() * 600)
            ent:TakeDamageInfo(dmg)

            if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
                for c = 1, 3 do
                    timer.Simple(c * 0.02, function()
                        if not IsValid(ent) then return end
                        local e = EffectData()
                        e:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                        e:SetNormal(VectorRand():GetNormalized())
                        e:SetScale(12)
                        util.Effect("BloodImpact", e, true, true)
                    end)
                end
            end
        end

        if CurTime() >= endTime then
            ply:SetVelocity(-ply:GetVelocity())
            ply._HelixDashActive = nil
            timer.Remove(timerName)

            timer.Simple(0.33, function()
                for _, e in ipairs(ents.GetAll()) do
                    if IsValid(e) then e._HelixDashHit = nil end
                end
            end)
        end
    end)
end
-- =========================================================
-- LMB: нажатие — начинаем заряд
-- =========================================================
function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if self:GetNextPrimaryFire() > CurTime() then return end
    if ply._HelixDashActive then return end

    if not self.LMB_HoldStart then
        self.LMB_HoldStart = CurTime()
        ply:EmitSound("physics/plaster/drywall_impact_soft3.wav", 80, 80)
    end
end



-- =========================================================
-- Think: заряд LMB, FOV, отпускание
-- =========================================================
function SWEP:Think()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if ply:KeyDown(IN_ATTACK) and CurTime() >= self:GetNextPrimaryFire() then
        if not self.LMB_HoldStart then
            self.LMB_HoldStart = CurTime()
        end

        local held = CurTime() - self.LMB_HoldStart
        local maxCharge = self.Primary.DashMaxCharge or 1.5
        local t = math.Clamp(held / maxCharge, 0, 1)

        local targetFOV = self.ViewModelFOV_Default -
            (self.ViewModelFOV_Default - self.ViewModelFOV_Charged) * t
        self.ViewModelFOV = targetFOV

    elseif self.LMB_HoldStart then
        local held = CurTime() - self.LMB_HoldStart
        self.ViewModelFOV = self.ViewModelFOV_Default

        self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)

        if held < self.Primary.TapTime then
            self:DoTapHit()
        else
            self:DoDash(math.min(held, self.Primary.DashMaxCharge))
        end

        self.LMB_HoldStart = nil
    end

    if self.IdleTimer and self.IdleTimer <= CurTime() then
        if self.Idle == 0 then self.Idle = 1 end
        if SERVER and self.Idle == 1 then
            self.Weapon:SendWeaponAnim(ACT_VM_IDLE)
        end
        local vm = self.Owner and self.Owner:GetViewModel()
        if IsValid(vm) then
            self.IdleTimer = CurTime() + vm:SequenceDuration()
        end
    end
end
-- =========================================================
-- ПКМ: Counter Helix
-- =========================================================
function SWEP:SecondaryAttack()
    if not IsFirstTimePredicted() then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if ply._HelixUltActive then return end
  --  if ply._HelixDashActive then return end
    if CurTime() < (self.NextAbility or 0) then return end

    self:SetNextSecondaryFire(CurTime() + 0.4)

    if SERVER then
        self:PerformHelix(false)
    end
end

-- =========================================================
-- R: RAZOR CYCLONE (не блокирует LMB)
-- =========================================================
function SWEP:Ultimate()
    if not SERVER then return end
    local ply = self:GetOwner()
    if not IsValid(ply) or not ply:Alive() then return end
    if CurTime() < (self.NextUltimate or 0) then return end
    if ply._HelixUltActive then return end

    self.NextUltimate = CurTime() + self.UltCooldown
    ply._HelixUltActive = true
    ply._HelixUltEnd = CurTime() + self.UltDuration
    ply._HelixUltImmune = true

    ApplyBookEffect(ply, "helix_ult_active", "Razor Cyclone",
        self.UltDuration, Color(255, 100, 100))
    timer.Simple(self.UltDuration, function()
        if IsValid(ply) then RemoveBookEffect(ply, "helix_ult_active") end
    end)

    ApplyBookEffect(ply, "helix_ult_cd", "Razor Cyclone Cooldown",
        self.UltCooldown, Color(120, 40, 40))
    timer.Simple(self.UltCooldown, function()
        if IsValid(ply) then RemoveBookEffect(ply, "helix_ult_cd") end
    end)

    ply:EmitSound("weapons/Juggernaut_Blade_Fury_1.ogg", 100, 100)

    net.Start("Helix_CycloneFX")
        net.WriteEntity(ply)
        net.WriteFloat(self.UltDuration)
        net.WriteFloat(self.UltRadius)
    net.Broadcast()

    local tickFn = function()
        if not IsValid(ply) or not ply:Alive() then
            ply._HelixUltActive = nil
            ply._HelixUltImmune = nil
            return
        end
        if CurTime() >= ply._HelixUltEnd then
            ply._HelixUltActive = nil
            ply._HelixUltImmune = nil
            return
        end

        local center = ply:GetPos() + Vector(0, 0, 40)
        local r2 = self.UltRadius * self.UltRadius

        local eff = EffectData()
        eff:SetOrigin(center)
        eff:SetScale(6)
        util.Effect("cball_explode", eff, true, true)

        local victims = {}
        for _, ent in ipairs(ents.FindInSphere(center, self.UltRadius)) do
            if not IsValid(ent) then continue end
            if ent == ply then continue end
            if not self:IsDamageableEntity(ent) then continue end
            if ent:GetPos():DistToSqr(center) > r2 then continue end

            local tgtTeam = nil
            if ent:IsPlayer() then tgtTeam = ent:Team()
            elseif ent.GetTeamId then tgtTeam = ent:GetTeamId() end
            if tgtTeam and tgtTeam == ply:Team() then continue end

            victims[#victims + 1] = ent
        end

        for i, ent in ipairs(victims) do
            if i > self.UltMaxTargets then break end

            local dmg = DamageInfo()
            dmg:SetDamage(self.UltDamage)
            dmg:SetAttacker(ply)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_SLASH)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
            dmg:SetDamagePosition(ent:WorldSpaceCenter())
            ent:TakeDamageInfo(dmg)

            local toCenter = center - ent:GetPos()
            toCenter.z = 0
            if toCenter:LengthSqr() > 1 then
                toCenter:Normalize()
                if ent:IsPlayer() then
                    local step = toCenter * self.UltPullForce * 0.02
                    local newPos = ent:GetPos() + step
                    local tr = util.TraceHull({
                        start  = ent:GetPos(),
                        endpos = newPos,
                        mins   = Vector(-16, -16, 0),
                        maxs   = Vector(16, 16, 72),
                        filter = ent,
                    })
                    if not tr.Hit then
                        ent:SetPos(newPos)
                    end
                else
                    ent:SetVelocity(toCenter * self.UltPullForce)
                end
            end

            if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
                for c = 1, 3 do
                    timer.Simple(c * 0.02, function()
                        if not IsValid(ent) then return end
                        local e = EffectData()
                        e:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                        e:SetNormal(VectorRand():GetNormalized())
                        e:SetScale(12)
                        util.Effect("BloodImpact", e, true, true)
                    end)
                end
            end

            ent._HelixWasInCyclone = true
        end

        for _, other in ipairs(player.GetAll()) do
            if not IsValid(other) or other == ply then continue end
            if not other:Alive() then continue end
            if other._HelixWasInCyclone and other:GetPos():DistToSqr(center) > r2 then
                other._HelixWasInCyclone = nil
                self:ApplyBleed(other, ply, self.UltBleedDmg, self.UltBleedDur)
            end
        end
    end

    timer.Create("Helix_Cyclone_" .. ply:EntIndex(), self.UltTickInterval, 0, tickFn)

    timer.Simple(self.UltDuration + 0.05, function()
        timer.Remove("Helix_Cyclone_" .. ply:EntIndex())
        if IsValid(ply) and ply._HelixUltActive then
            ply._HelixUltActive = nil
            ply._HelixUltImmune = nil
        end
    end)
end

-- =========================================================
-- Bleed
-- =========================================================
function SWEP:ApplyBleed(target, attacker, dps, duration)
    if not SERVER or not IsValid(target) then return end

    local timerName = "Helix_Bleed_" .. target:EntIndex()
    timer.Remove(timerName)

    local ticks = math.floor(duration)
    timer.Create(timerName, 1, ticks, function()
        if not IsValid(target) or not target:Alive() then
            timer.Remove(timerName)
            return
        end
        local dmg = DamageInfo()
        dmg:SetDamage(dps)
        dmg:SetAttacker(IsValid(attacker) and attacker or target)
        dmg:SetInflictor(IsValid(attacker) and attacker or target)
        dmg:SetDamageType(DMG_SLASH)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
        target:TakeDamageInfo(dmg)

        local e = EffectData()
        e:SetOrigin(target:WorldSpaceCenter() + VectorRand() * 10)
        e:SetNormal(VectorRand():GetNormalized())
        e:SetScale(8)
        util.Effect("BloodImpact", e, true, true)
    end)
end

-- =========================================================
-- Серверные хуки
-- =========================================================
if SERVER then
    hook.Add("EntityTakeDamage", "Helix_PassiveCounter", function(target, dmg)
        if not IsValid(target) or not target:IsPlayer() then return end
        if not target:Alive() then return end

        local wep = target:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_helix" then
            local found = nil
            for _, w in ipairs(target:GetWeapons()) do
                if IsValid(w) and w:GetClass() == "weapon_book_helix" then
                    found = w
                    break
                end
            end
            if not found then return end
            wep = found
        end

        local raw = dmg:GetDamage()
        if raw <= wep.HelixPassiveMinDmg then return end
        if target._HelixInProgress then return end

        local attacker = dmg:GetAttacker()
        if attacker == target then return end

        if math.Rand(0, 1) > wep.HelixPassiveChance then return end

        wep:PerformHelix(true)
        ApplyBookEffect(target, "helix_passive", "Counter Helix!",
            0.5, Color(200, 50, 50))
        timer.Simple(0.5, function()
            if IsValid(target) then
                RemoveBookEffect(target, "helix_passive")
            end
        end)
    end)

    hook.Add("PlayerDeath", "Helix_CleanupOnDeath", function(ply)
        if not IsValid(ply) then return end
        timer.Remove("Helix_SpinGhost_" .. ply:EntIndex())
        timer.Remove("Helix_Cyclone_"   .. ply:EntIndex())
        timer.Remove("Helix_Bleed_"     .. ply:EntIndex())
        timer.Remove("Helix_Dash_"      .. ply:EntIndex())
        ply:SetRenderMode(RENDERMODE_NORMAL)
        ply:SetColor(Color(255, 255, 255, 255))
        ply:SetNWBool("HelixSpinning", false)

        if IsValid(ply._HelixGhost) then
            ply._HelixGhost:Remove()
            ply._HelixGhost = nil
        end
        if IsValid(ply._HelixWepGhost) then
            ply._HelixWepGhost:Remove()
            ply._HelixWepGhost = nil
        end

        ply._HelixUltActive  = nil
        ply._HelixUltImmune  = nil
        ply._HelixWasInCyclone = nil
        ply._HelixDashActive = nil

        for _, e in ipairs(ents.GetAll()) do
            if IsValid(e) then e._HelixDashHit = nil end
        end
    end)
end

-- =========================================================
-- R: Reload → Ultimate
-- =========================================================
function SWEP:Reload()
    if not IsFirstTimePredicted() then return end
    if not SERVER then return end

    if CurTime() < (self._nextReloadCheck or 0) then return end
    self._nextReloadCheck = CurTime() + 0.1

    self:Ultimate()
end

-- =========================================================
-- CLIENT визуал
-- =========================================================
if CLIENT then
    net.Receive("Helix_SpinFX", function()
        local ply = net.ReadEntity()
        local pos = net.ReadVector()
        if not IsValid(ply) then return end

        local emitter = ParticleEmitter(pos)
        if not emitter then return end

        for i = 1, 36 do
            local ang = (i / 36) * math.pi * 2
            local dir = Vector(math.cos(ang), math.sin(ang), 0.15)
            local p = emitter:Add("effects/spark", pos + Vector(0, 0, 40))
            if p then
                p:SetVelocity(dir * 320)
                p:SetDieTime(0.5)
                p:SetStartAlpha(255)
                p:SetEndAlpha(0)
                p:SetStartSize(4)
                p:SetEndSize(0)
                p:SetColor(255, 60, 60)
            end
        end

        for i = 1, 10 do
            local p = emitter:Add("particle/particle_smokegrenade", pos + Vector(0, 0, 40) + VectorRand() * 20)
            if p then
                p:SetVelocity(VectorRand() * 80 + Vector(0, 0, 30))
                p:SetDieTime(0.6)
                p:SetStartAlpha(150)
                p:SetEndAlpha(0)
                p:SetStartSize(20)
                p:SetEndSize(80)
                p:SetColor(255, 20, 20)
            end
        end

        emitter:Finish()
    end)

    net.Receive("Helix_CycloneFX", function()
        local ply = net.ReadEntity()
        local duration = net.ReadFloat()
        local radius = net.ReadFloat()
        if not IsValid(ply) then return end

        local endTime = CurTime() + duration
        local hookName = "Helix_CycloneVisual_" .. ply:EntIndex()

        hook.Add("Think", hookName, function()
            if not IsValid(ply) or CurTime() > endTime then
                hook.Remove("Think", hookName)
                return
            end

            local center = ply:GetPos() + Vector(0, 0, 40)
            local emitter = ParticleEmitter(center)
            if not emitter then return end

            for i = 1, 6 do
                local ang = math.Rand(0, math.pi * 2)
                local dir = Vector(math.cos(ang), math.sin(ang), 0.1)
                local p = emitter:Add("effects/spark", center + dir * radius * 0.9)
                if p then
                    p:SetVelocity(-dir * 200 + Vector(0, 0, 50))
                    p:SetDieTime(0.4)
                    p:SetStartAlpha(255)
                    p:SetEndAlpha(0)
                    p:SetStartSize(5)
                    p:SetEndSize(0)
                    p:SetColor(255, 40, 40)
                end
            end

            emitter:Finish()
        end)
    end)
end

if CLIENT then
    -- Динамический FOV при заряде LMB (аналог Maw of the Damned)
    hook.Add("CalcView", "Helix_ChargeFOV", function(ply, pos, angles, fov)
        if not IsValid(ply) then return end
        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_helix" then return end
        if not wep.IsCharging then return end

        local held = CurTime() - (wep.ChargeStart or CurTime())
        local t = math.Clamp(held / (wep.Primary.DashMaxCharge or 1.5), 0, 1)

        local fovDefault = fov or 90  -- стандартный FOV камеры
        local fovMin     = 72         -- до какого сжимаем
        local targetFov  = fovDefault - (fovDefault - fovMin) * t

        return {
            origin = pos,
            angles = angles,
            fov    = targetFov,
        }
    end)
end
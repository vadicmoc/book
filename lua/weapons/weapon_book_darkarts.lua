if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Dark Arts' Ritual Sword"
SWEP.CustomDrawSound = "weapons/book_sword_draw.ogg"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "melee2"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(8.263, 1.078, 0), angle = Angle(17.246, -4.311, -38.802) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(2.156, 51.737, 45.269) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-2.156, 0, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.28, 0, -0.6)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.MaxCrossHits = 5 -- Количество целей для 100% заполнения креста и максимального бонусного урона (+5)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props_canal/bridge_pillar02.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.753, 0.302, -4.581), angle = Angle(-2.264, -38.491, 22.642), size = Vector(0.03, 0.03, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1, 0, 1), angle = Angle(0, 0, 0), size = Vector(0.02, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1, 0, 1), angle = Angle(0, 180, 0), size = Vector(0.02, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_c17/gravestone_cross001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -11), angle = Angle(180, 90, 0), size = Vector(0.05, 0.05, 0.125), color = Color(0, 255, 17, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -11), angle = Angle(-90, 0, 0), size = Vector(3, 0.2, 0.1), color = Color(8, 44, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/tree_deciduous_01a_trunk", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade002a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -16), angle = Angle(90, 180, 0), size = Vector(0.04, 0.04, 0.04), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/dome", skin = 0, bodygroup = {} },
	["element_name11111"] = { type = "Model", model = "models/props_junk/garbage_bag001a.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(5.078, 2.276, 3.012), angle = Angle(-56.604, -92.83, 33.962), size = Vector(0.5, 0.5, 0.5), color = Color(48, 0, 48, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111", pos = Vector(-1.489, 3.215, -0.404), angle = Angle(36.226, 18.113, -2.264), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111", pos = Vector(-2.856, 0.988, -0.221), angle = Angle(61.132, 40.755, -2.264), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111+++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111", pos = Vector(-3.169, -1.283, -0.682), angle = Angle(24.906, 70.189, -56.604), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props_canal/bridge_pillar02.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.335, 1.104, -4.511), angle = Angle(0, 0, 0), size = Vector(0.03, 0.03, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1, 0, 1), angle = Angle(0, 0, 0), size = Vector(0.02, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1, 0, 1), angle = Angle(0, 180, 0), size = Vector(0.02, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_c17/gravestone_cross001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -11), angle = Angle(180, 90, 0), size = Vector(0.05, 0.05, 0.125), color = Color(0, 255, 17, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -11), angle = Angle(-90, 0, 0), size = Vector(3, 0.2, 0.1), color = Color(8, 44, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/tree_deciduous_01a_trunk", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade002a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -16), angle = Angle(90, 180, 0), size = Vector(0.04, 0.04, 0.04), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/dome", skin = 0, bodygroup = {} },
	["element_name11111"] = { type = "Model", model = "models/props_junk/garbage_bag001a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(10.002, -0.058, 1.475), angle = Angle(-2.264, -79.245, -63.396), size = Vector(0.5, 0.5, 0.5), color = Color(48, 0, 48, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "element_name11111", pos = Vector(-1.489, 3.215, -0.404), angle = Angle(36.226, 18.113, -2.264), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "element_name11111", pos = Vector(-2.856, 0.988, -0.221), angle = Angle(61.132, 40.755, -2.264), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111+++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "element_name11111", pos = Vector(-3.169, -1.283, -0.682), angle = Angle(24.906, 70.189, -56.604), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111++++"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "element_name11111", pos = Vector(0.861, 8.13, -18.189), angle = Angle(24.906, 38.491, -29.434), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111+++++"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "element_name11111", pos = Vector(1.338, 6.842, -18.262), angle = Angle(36.226, 63.396, -29.434), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111++++++"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "element_name11111", pos = Vector(1.369, 8.673, -18.33), angle = Angle(18.113, 56.604, -43.019), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = false

SWEP.LMB_Damage   = 24
SWEP.LMB_Range    = 75
SWEP.LMB_Angle    = math.cos(math.rad(20))
SWEP.LMB_Cooldown = 0.8
SWEP.DirectionalSwingRange = 75
SWEP.DirectionalSwingHull = 14
SWEP.DirectionalSwingDamage = 24
SWEP.DirectionalSwingForce = 600
SWEP.DirectionalSwingDamageCustom = 666000
SWEP.DirectionalSwingColor = Color(105, 35, 155, 235)
SWEP.MarkMultiplier = 1.5
SWEP.RMB_DashPower    = 1500
SWEP.RMB_Cooldown     = 2
SWEP.RMB_UpBoost      = 10
SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"
SWEP.Purpose      = "Cursed blade that was used by cultists to summon eldritch evils. It's core whispers curses on unknown language. Wielder of this sword can pass throught layers of shadow realm."
SWEP.Instructions = "LMB - Slash, RMB - Dodge/End Shadow Form and return, R - Shadow Form/End Shadow Form without returning; Passive - Victims of Shadow Form receive 25% more DMG from melee Dark Art attacks. Each Shadow Form hit target(up to 5) increases sword base damage by 1 for 8 seconds."

-- Функция получения бонусного урона за задетые цели во время способности (макс. +5)
function SWEP:GetBonusDamage()
    local fillTime = self:GetNWFloat("DarkArtsFillTime", 0)
    local elapsed = CurTime() - fillTime

    if elapsed >= 0 and elapsed < 8 then
        local hits = self:GetNWInt("DarkArtsHits", 0)
        return math.Clamp(hits, 0, self.MaxCrossHits or 5)
    end

    return 0
end

function SWEP:DoSimpleSlash()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local startPos = ply:GetShootPos()
    local forward = ply:GetAimVector()
    local range = self.LMB_Range
    local hitEnts = {}

    -- Расчёт базового урона с учётом активного бонуса от задетых целей
    local baseDamage = self.LMB_Damage + self:GetBonusDamage()

    ply:LagCompensation(true)

    for i = 1, 5 do
        local tr = util.TraceHull({
            start  = startPos,
            endpos = startPos + forward * range,
            filter = function(ent)
                return ent ~= ply and not hitEnts[ent]
            end,
            mins   = Vector(-12, -12, -12),
            maxs   = Vector(12, 12, 12),
            mask   = MASK_SHOT_HULL
        })

        local ent = tr.Entity
        if not self:IsDamageableEntity(ent) then
            break
        end

        hitEnts[ent] = true
        local dir = forward

        if SERVER then
            local dmg = DamageInfo()
            dmg:SetDamage(baseDamage * (1 - (i - 1) * 0.2))
            dmg:SetAttacker(ply)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_SLASH)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
            dmg:SetDamageForce(dir * 600)
            dmg:SetDamagePosition(tr.HitPos)
            dmg:SetDamageCustom(666000)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end   -- метка для GhostMark_DamageBoost
            ent:TakeDamageInfo(dmg)
        end

        -- Эффекты
        if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
            for c = 1, 8 do
                timer.Simple(c * 0.02, function()
                    if not IsValid(ent) then return end
                    local eff = EffectData()
                    eff:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                    eff:SetNormal(VectorRand():GetNormalized())
                    eff:SetScale(12)
                    util.Effect("BloodImpact", eff, true, true)
                end)
            end

            if ent:IsPlayer() then
                ent:ViewPunch(Angle(
                    math.Rand(-15, 15),
                    math.Rand(-15, 15),
                    math.Rand(-15, 15)
                ))
            end
        else
            local eff = EffectData()
            eff:SetOrigin(tr.HitPos)
            eff:SetNormal(tr.HitNormal)
            util.Effect("cball_explode", eff, true, true)
        end

        ent:EmitSound("weapons/knife/knife_hit1.wav", 90, 70)

        startPos = tr.HitPos + forward * 10
        range = self.LMB_Range - (startPos - ply:GetShootPos()):Length()

        if range <= 0 then break end
    end

    ply:LagCompensation(false)

    self.Idle = 0
    if IsValid(ply:GetViewModel()) then
        self.IdleTimer = CurTime() + ply:GetViewModel():SequenceDuration()
    end
end

SWEP.DirectionalSwingAnimationDelay = 0.2
SWEP.DirectionalSwingMaxHoldTime = 0.8

function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end
    if CurTime() < self:GetNextPrimaryFire() then return end
    if self.DirectionalSwingActive then return end

    local ply = self:GetOwner()
    if not IsValid(ply) or ply.GhostActive then return end

    if not self:StartDirectionalSwing() then return end

    -- Блокируем повторный запуск на всё время выбора направления.
    self:SetNextPrimaryFire(CurTime() + (self.DirectionalSwingMaxHoldTime or 0.8))
end

function SWEP:OnDirectionalSwingAnimation()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 90, 70)
    ply:ViewPunch(Angle(math.Rand(-3,3), math.Rand(-3,3), math.Rand(-3,3)))
end

function SWEP:SecondaryAttack()
    if not IsFirstTimePredicted() then return end
    if CurTime() < self:GetNextSecondaryFire() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self:SetNextSecondaryFire(CurTime() + 1)

    if ply.GhostActive then
        self:DeactivateGhost(true) 
        return
    end

    if self.NextDash and CurTime() < self.NextDash then return end
	if not ply:OnGround() then return end
    self.NextDash = CurTime() + 2 

    local backward = -ply:GetForward()
    backward.z = 0
    backward:Normalize()

    local dashPower = 1600
    ApplyBookEffect(ply, "DASHCD", "Dash Cooldown", 2, Color(52,44,22,255))
    timer.Simple(2, function()
        RemoveBookEffect(ply, "DASHCD")
    end)

    ply:SetVelocity(backward * dashPower)
    ply:ViewPunch(Angle(math.Rand(-40,10), math.Rand(-10,10), math.Rand(-10,10)))

    self:SendWeaponAnim(ACT_VM_DRAW)
    self.Idle = 0
    self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    ply:EmitSound("npc/fast_zombie/leap1.wav", 75, 180)
end

SWEP.GhostDuration  = 3
SWEP.GhostCooldown  = 9
SWEP.GhostSpeedMult = 2
SWEP.GhostDamageMul = 0.05
SWEP.GhostPassDamage = 18
SWEP.MarkDuration = 5

function SWEP:Reload()
    if not IsFirstTimePredicted() then return end
    
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    
    if CurTime() < (self.NextReload or 0) then return end
    self.NextReload = CurTime() + 0.5
    
    if ply.GhostActive then
        self:DeactivateGhost(false)
        return
    end
    
    if self.NextGhost and CurTime() < self.NextGhost then return end
    
    self:ActivateGhost()
end

function SWEP:ActivateGhost()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    ply:SetNWBool("GhostActive", true)
    ply.GhostActive = true 
    self.NextGhost = CurTime() + self.GhostCooldown
    ply.GhostStartPos = ply:GetPos()
    ply.GhostStartAng = ply:EyeAngles()
    ply:SetColor(Color(0,0,0,210))
    ply:SetRenderMode(RENDERMODE_TRANSCOLOR)
    if SERVER then
        -- Custom collision callbacks are required only on the server.
        ply:SetCustomCollisionCheck(true)
    end
    ply.GhostVictims = {}
    ply.GhostChainPoints = {}
    ply.GhostTrailPoints = {}
    if SERVER then
        if EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier then
            ply.GhostUsesDotaSpeed = true
            EQUIPMENT.SetExternalSpeedMultiplier(ply, "book_darkarts_ghost", self.GhostSpeedMult)
        else
            ply.GhostUsesDotaSpeed = false
            ply.GhostOldWalk = ply:GetWalkSpeed()
            ply.GhostOldRun  = ply:GetRunSpeed()
            ply:SetWalkSpeed(ply.GhostOldWalk * self.GhostSpeedMult)
            ply:SetRunSpeed(ply.GhostOldRun * self.GhostSpeedMult)
        end
    end

    ply:EmitSound("doors/drawbridge_stop1.wav", 100, 80)
    ApplyBookEffect(ply, "darkartscd", "Dark Arts Cooldown", self.GhostCooldown, Color(70,70,70,255))

    -- Сохраняем именно эту запись эффекта: старый таймер не должен
    -- удалить индикатор нового применения способности.
    local darkArtsCooldownEffect = ply.ActiveBookEffects
        and ply.ActiveBookEffects["darkartscd"]

    timer.Simple(self.GhostCooldown, function()
        if not IsValid(ply) or not ply.ActiveBookEffects then return end

        if ply.ActiveBookEffects["darkartscd"] == darkArtsCooldownEffect then
            RemoveBookEffect(ply, "darkartscd")
        end
    end)

    ApplyBookEffect(ply, "darkarts", "Dark Arts", 3, Color(30,30,30,255))

    timer.Simple(self.GhostDuration, function()
        if IsValid(self) and IsValid(ply) and ply.GhostActive then
            self:DeactivateGhost(true) 
        end
    end)

    ply.GhostTrailPoints = {}
    ply.GhostTrailEndTime = nil
end

if SERVER then
    util.AddNetworkString("DarkArts_GhostSmoke")
    util.AddNetworkString("DarkArts_GhostChains")
end

function SWEP:DeactivateGhost(returnToStart)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if not ply.GhostActive then return end

    -- Подсчет задетых целей во время способности
    if SERVER then
        local hitCount = 0
        if ply.GhostVictims then
            for ent, _ in pairs(ply.GhostVictims) do
                if IsValid(ent) then
                    hitCount = hitCount + 1
                end
            end
        end
        self:SetNWInt("DarkArtsHits", hitCount)
        self:SetNWFloat("DarkArtsFillTime", CurTime())
    end

    ply:SetNWBool("GhostActive", false)
    ply.GhostActive = false

    if SERVER then
        -- Stop custom collision processing before teleporting the player back.
        ply:SetCustomCollisionCheck(false)
    end

    if returnToStart and ply.GhostStartPos then
        ply:SetPos(ply.GhostStartPos)
        if ply.GhostStartAng then
            ply:SetEyeAngles(ply.GhostStartAng)
        end
    end
	
    ply:SetColor(Color(255,255,255))
    ply:SetMaterial("")
    RemoveBookEffect(ply,"darkarts")
    ply:EmitSound("ambient/levels/labs/teleport_postblast_thunder1.wav", 75, 200)
    if SERVER then
        if ply.GhostUsesDotaSpeed then
            if EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier then
                EQUIPMENT.SetExternalSpeedMultiplier(ply, "book_darkarts_ghost", nil)
            end
        else
            ply:SetWalkSpeed(ply:GetWalkSpeed() / 2)
            ply:SetRunSpeed(ply:GetRunSpeed() / 2)
        end
        ply.GhostUsesDotaSpeed = nil
    end

    if SERVER then
        local radius = 200
        local damage = 20
        local pos = ply:GetPos()

        for _, ent in ipairs(ents.FindInSphere(pos, radius)) do
            if not IsValid(ent) or ent == ply then continue end
            if not self:IsDamageableEntity(ent) then continue end

            local dmg = DamageInfo()
            dmg:SetDamage(damage)
            dmg:SetAttacker(ply)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_DISSOLVE)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
            dmg:SetDamagePosition(ent:GetPos())
            ent:TakeDamageInfo(dmg)

            -- Отбрасывание только для тех, у кого есть физика
            if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
                local dir = (ent:GetPos() - pos):GetNormalized()
                ent:SetVelocity(dir * 250)
            end
        end

        -- Send the final chain snapshot so clients can animate it breaking apart.
        local chainPoints = ply.GhostChainPoints or {}
        local chainCount = math.min(#chainPoints, 16)

        net.Start("DarkArts_GhostChains")
        net.WriteEntity(ply)
        net.WriteBool(true) -- breaking
        net.WriteUInt(chainCount, 5)

        for i = 1, chainCount do
            local chainPoint = chainPoints[i]
            local target = istable(chainPoint) and chainPoint.ent or nil
            local fallbackPos = istable(chainPoint) and chainPoint.pos or chainPoint

            -- Freeze the last known target positions for the break animation.
            if IsValid(target) then
                fallbackPos = target:WorldSpaceCenter()
            end

            net.WriteVector(fallbackPos)
        end

        net.Broadcast()

        net.Start("DarkArts_GhostSmoke")
        net.WriteEntity(ply)
        net.Broadcast()
    end

    ply.GhostChainPoints = nil
    ply.GhostStartPos = nil
    ply.GhostStartAng = nil
end

if CLIENT then
    local darkArtsChainBursts = {}
    local darkArtsActiveChains = {}

    net.Receive("DarkArts_GhostChains", function()
        local ply = net.ReadEntity()
        local breaking = net.ReadBool()
        local count = net.ReadUInt(5)
        if count > 16 then return end

        local points = {}
        if breaking then
            for i = 1, count do
                points[i] = net.ReadVector()
            end
        else
            for i = 1, count do
                points[i] = {
                    ent = net.ReadEntity(),
                    pos = net.ReadVector()
                }
            end
        end

        if not IsValid(ply) then return end

        if breaking then
            darkArtsActiveChains[ply] = nil

            if count >= 2 then
                darkArtsChainBursts[#darkArtsChainBursts + 1] = {
                    points = points,
                    startTime = CurTime(),
                    duration = 0.9
                }
            end

            -- The separate return chain also snaps when Shadow Form ends.
            if count >= 1 then
                darkArtsChainBursts[#darkArtsChainBursts + 1] = {
                    points = { points[count], ply:WorldSpaceCenter() },
                    startTime = CurTime(),
                    duration = 0.9
                }
            end
        else
            -- Replace the snapshot immediately: the visible chain grows as
            -- soon as another target is crossed during Shadow Form.
            darkArtsActiveChains[ply] = points
        end

        -- A few dark fragments mark the points where the chain was anchored.
        if breaking then
        for _, point in ipairs(points) do
            local emitter = ParticleEmitter(point)
            if emitter then
                for i = 1, 3 do
                    local particle = emitter:Add("particle/particle_smokegrenade", point)
                    if particle then
                        particle:SetVelocity(VectorRand() * math.Rand(35, 90) + Vector(0, 0, 25))
                        particle:SetDieTime(math.Rand(0.35, 0.7))
                        particle:SetStartAlpha(150)
                        particle:SetEndAlpha(0)
                        particle:SetStartSize(math.Rand(5, 9))
                        particle:SetEndSize(math.Rand(16, 24))
                        particle:SetColor(8, 6, 12)
                        particle:SetAirResistance(90)
                    end
                end
                emitter:Finish()
            end
        end
        end
    end)

    local chainMaterial = Material("cable/rope")

    local function DrawDarkArtsChainLink(center, axis, side, halfLength, radius, alpha)
        local points = {}
        local segments = 8

        for i = 0, segments do
            local angle = (i / segments) * math.pi * 2
            points[i + 1] = center
                + axis * (math.cos(angle) * halfLength)
                + side * (math.sin(angle) * radius)
        end

        for i = 1, segments do
            render.DrawBeam(points[i], points[i + 1], 2.8, 0, 1, Color(5, 4, 8, alpha))
        end
    end

    hook.Add("PostDrawTranslucentRenderables", "DarkArts_GhostChainsRender", function()
        if next(darkArtsActiveChains) == nil and #darkArtsChainBursts == 0 then return end

        render.SetMaterial(chainMaterial)

        -- Persistent chains remain visible for the entire Shadow Form.
        for ply, points in pairs(darkArtsActiveChains) do
            if not IsValid(ply) or not ply:GetNWBool("GhostActive", false) then
                darkArtsActiveChains[ply] = nil
                continue
            end

            local livePoints = {}
            for i = 1, #points do
                local point = points[i]
                if IsValid(point.ent) then
                    livePoints[i] = point.ent:WorldSpaceCenter()
                else
                    livePoints[i] = point.pos
                end
            end

            -- Original chain: connects every crossed target in sequence.
            for segmentIndex = 1, #livePoints - 1 do
                local startPos = livePoints[segmentIndex]
                local endPos = livePoints[segmentIndex + 1]
                local delta = endPos - startPos
                local length = delta:Length()
                if length < 2 then continue end

                local axis = delta / length
                local reference = math.abs(axis.z) > 0.92 and Vector(0, 1, 0) or Vector(0, 0, 1)
                local side = axis:Cross(reference):GetNormalized()
                local linkCount = math.Clamp(math.floor(length / 10), 2, 40)

                for linkIndex = 1, linkCount do
                    local fraction = (linkIndex - 0.5) / linkCount
                    local center = LerpVector(fraction, startPos, endPos)
                    local linkAxis = axis
                    local linkSide = side

                    if (linkIndex + segmentIndex) % 2 == 0 then
                        linkAxis = side
                        linkSide = axis
                    end

                    DrawDarkArtsChainLink(center, linkAxis, linkSide, 5, 2.5, 245)
                end
            end

            -- Additional live chain: always connects the newest target directly
            -- to the Shadow Form owner, independently of the target-to-target chain.
            local lastTargetPos = livePoints[#livePoints]
            if lastTargetPos then
                local ownerPos = ply:WorldSpaceCenter()
                local delta = ownerPos - lastTargetPos
                local length = delta:Length()

                if length >= 2 then
                    local axis = delta / length
                    local reference = math.abs(axis.z) > 0.92 and Vector(0, 1, 0) or Vector(0, 0, 1)
                    local side = axis:Cross(reference):GetNormalized()
                    local linkCount = math.Clamp(math.floor(length / 10), 2, 40)

                    for linkIndex = 1, linkCount do
                        local fraction = (linkIndex - 0.5) / linkCount
                        local center = LerpVector(fraction, lastTargetPos, ownerPos)
                        local linkAxis = axis
                        local linkSide = side

                        if linkIndex % 2 == 0 then
                            linkAxis = side
                            linkSide = axis
                        end

                        DrawDarkArtsChainLink(center, linkAxis, linkSide, 5, 2.5, 245)
                    end
                end
            end
        end

        for burstIndex = #darkArtsChainBursts, 1, -1 do
            local burst = darkArtsChainBursts[burstIndex]
            local progress = (CurTime() - burst.startTime) / burst.duration

            if progress >= 1 then
                table.remove(darkArtsChainBursts, burstIndex)
                continue
            end

            local fade = 1 - math.Clamp(progress, 0, 1)
            local spread = progress * progress * 24
            local alpha = math.floor(245 * fade)

            for segmentIndex = 1, #burst.points - 1 do
                local startPos = burst.points[segmentIndex]
                local endPos = burst.points[segmentIndex + 1]
                local delta = endPos - startPos
                local length = delta:Length()

                if length < 2 then continue end

                local axis = delta / length
                local reference = math.abs(axis.z) > 0.92 and Vector(0, 1, 0) or Vector(0, 0, 1)
                local side = axis:Cross(reference):GetNormalized()
                local up = axis:Cross(side):GetNormalized()
                local linkCount = math.Clamp(math.floor(length / 10), 2, 40)

                for linkIndex = 1, linkCount do
                    -- The links progressively separate and some disappear first,
                    -- giving the impression that the chain is snapping apart.
                    if progress > 0.48 and ((linkIndex + segmentIndex) % 4 == 0) then
                        continue
                    end

                    local fraction = (linkIndex - 0.5) / linkCount
                    local center = LerpVector(fraction, startPos, endPos)
                    local direction = ((linkIndex + segmentIndex) % 2 == 0) and 1 or -1
                    local wobble = math.sin(linkIndex * 1.7 + segmentIndex) * spread * 0.35

                    center = center
                        + side * (direction * spread)
                        + up * wobble

                    local linkAxis = axis
                    local linkSide = side
                    if (linkIndex + segmentIndex) % 2 == 0 then
                        linkAxis = side
                        linkSide = axis
                    end

                    DrawDarkArtsChainLink(
                        center,
                        linkAxis,
                        linkSide,
                        5 + progress * 3,
                        2.5 + progress * 7,
                        alpha
                    )
                end
            end
        end
    end)

    net.Receive("DarkArts_GhostSmoke", function()
        local ply = net.ReadEntity()
        if not IsValid(ply) then return end

        local emitter = ParticleEmitter(ply:GetPos())
        if not emitter then return end

        for i = 1, 32 do
            local particle = emitter:Add("particle/particle_smokegrenade", ply:GetPos())
            if particle then
                particle:SetVelocity(VectorRand() * math.Rand(80,150))
                particle:SetLifeTime(0)
                particle:SetDieTime(math.Rand(1, 1.2))
                particle:SetStartAlpha(255)
                particle:SetEndAlpha(5)
                particle:SetStartSize(math.Rand(25,30))
                particle:SetEndSize(math.Rand(30,45))
                particle:SetRoll(math.Rand(0,360))
                particle:SetRollDelta(math.Rand(-2,2))
                particle:SetColor(20,20,20) 
                particle:SetGravity(Vector(0,0,100))
                particle:SetAirResistance(100)
            end
        end
        emitter:Finish()
    end)
end

function SWEP:Think()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    -- Обновление направления и завершение взмаха при отпускании ЛКМ.
    self:UpdateDirectionalSwing()

    if not ply.GhostActive then return end

    local radius = 60

    for _, ent in ipairs(ents.FindInSphere(ply:GetPos(), radius)) do
        if not IsValid(ent) or ent == ply then continue end
        if not self:IsDamageableEntity(ent) then continue end

        ply.GhostVictims = ply.GhostVictims or {}

        if not ply.GhostVictims[ent] then
            ent.GhostMarked = true
            local ghostChainPoint = SERVER and ent:WorldSpaceCenter() or nil

            if SERVER then
                ent:SetNWBool("DarkArtsMarked", true)
            end

            if SERVER then
                local dmg = DamageInfo()
                dmg:SetDamage(20)
                dmg:SetAttacker(ply)
                dmg:SetInflictor(self)
                dmg:SetDamageType(DMG_SLASH)
                if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
                dmg:SetDamagePosition(ent:WorldSpaceCenter())
                ent:TakeDamageInfo(dmg)
            end

            ent:EmitSound("physics/metal/metal_sheet_impact_bullet2.wav", 100, 60)

            ply.GhostVictims[ent] = true

            if SERVER then
                ply.GhostChainPoints = ply.GhostChainPoints or {}
                local chainPoints = ply.GhostChainPoints
                local previousPoint = chainPoints[#chainPoints]
                local previousPos = istable(previousPoint) and previousPoint.pos or previousPoint

                -- Keep the target entity as an anchor so the chain follows it.
                -- The captured position is retained as a fallback if it is removed.
                if ghostChainPoint and #chainPoints < 16
                    and (not previousPos or previousPos:DistToSqr(ghostChainPoint) > 256) then
                    chainPoints[#chainPoints + 1] = {
                        ent = ent,
                        pos = ghostChainPoint
                    }

                    -- Stream the updated chain to every client immediately.
                    -- Clients draw it persistently until Shadow Form ends.
                    net.Start("DarkArts_GhostChains")
                    net.WriteEntity(ply)
                    net.WriteBool(false) -- active, not breaking
                    net.WriteUInt(#chainPoints, 5)

                    for i = 1, #chainPoints do
                        local chainPoint = chainPoints[i]
                        net.WriteEntity(IsValid(chainPoint.ent) and chainPoint.ent or NULL)
                        net.WriteVector(chainPoint.pos)
                    end

                    net.Broadcast()
                end
            end
        end

     
    end

    if self.IdleTimer <= CurTime() then
        if self.Idle == 0 then
            self.Idle = 1
        end
        if SERVER and self.Idle == 1 and IsValid(ply:GetViewModel()) then
            self.Weapon:SendWeaponAnim(ACT_VM_IDLE)
        end
        self.IdleTimer = CurTime() + ply:GetViewModel():SequenceDuration()
    end
end
if CLIENT then
    hook.Add("CalcView", "DarkArts_ThirdPersonView", function(ply, pos, angles, fov)
        if not ply:GetNWBool("GhostActive") then return end

        local view = {}
        local distance = 120
        local height = 40
        local offset = angles:Forward() * -distance + Vector(0, 0, height)

        local trace = util.TraceHull({
            start = pos,
            endpos = pos + offset,
            mins = Vector(-8,-8,-8),
            maxs = Vector(8,8,8),
            filter = ply
        })

        view.origin = trace.HitPos
        view.angles = angles
        view.fov = fov
        view.drawviewer = true

        return view
    end)
end

hook.Add("EntityTakeDamage", "GhostMark_DamageBoost", function(target, dmginfo)
    if not target.GhostMarked and not target:GetNWBool("DarkArtsMarked", false) then
        return
    end

    local attacker = dmginfo:GetAttacker()
    if not IsValid(attacker) or not attacker:IsPlayer() then
        return
    end

    local wep = attacker:GetActiveWeapon()
    if not IsValid(wep) or wep:GetClass() ~= "weapon_book_darkarts" then
        return
    end

    if bit.band(dmginfo:GetDamageCustom() or 0, bit.bnot(3)) ~= 666000 then
        return
    end

    dmginfo:SetDamage(dmginfo:GetDamage() * wep.MarkMultiplier)
end)

hook.Add("EntityTakeDamage", "GhostForm_DamageReduction", function(ent, dmg)
    if not ent:IsPlayer() then return end
    if not ent.GhostActive then return end

    dmg:SetDamage(dmg:GetDamage() * 0.1)
end)

hook.Add("ShouldCollide", "GhostForm_NoPlayerCollision", function(ent1, ent2)
    if not IsValid(ent1) or not IsValid(ent2) then return end

    -- Dota creeps are NextBots, not regular NPCs. Let Shadow Form pass
    -- through creeps explicitly, while keeping world and prop collisions intact.
    local function IsDotaCreep(ent)
        if not IsValid(ent) then return false end
        if ent.CreepClass ~= nil then return true end

        local class = ent:GetClass()
        return string.StartWith(class, "book_dota_creep_")
    end

    if ent1:IsPlayer() and ent1.GhostActive then
        if ent2:IsPlayer() or ent2:IsNPC() or IsDotaCreep(ent2) then
            return false
        end
    end

    if ent2:IsPlayer() and ent2.GhostActive then
        if ent1:IsPlayer() or ent1:IsNPC() or IsDotaCreep(ent1) then
            return false
        end
    end
end)

if CLIENT then
    local trailMat = Material("trails/smoke") 
    local TRAIL_LIFETIME = 1.5 

    local function AddGhostTrailPoint(ply)
        ply.GhostTrailPoints = ply.GhostTrailPoints or {}
        table.insert(ply.GhostTrailPoints, {
            pos = ply:GetPos() + Vector(0,0,40), 
            expire = CurTime() + TRAIL_LIFETIME
        })

        if #ply.GhostTrailPoints > 30 then
            table.remove(ply.GhostTrailPoints, 1)
        end
    end

        hook.Add("Think", "DarkArts_GhostTrailThink", function()
        for _, ply in ipairs(player.GetAll()) do
            if not IsValid(ply) then continue end
          
if not ply:GetNWBool("GhostActive") then
                -- сбросить трейл, когда форма выключена
                if ply.GhostTrailPoints then ply.GhostTrailPoints = nil end
                continue
            end
            AddGhostTrailPoint(ply)

            for i = #ply.GhostTrailPoints, 1, -1 do
                local p = ply.GhostTrailPoints[i]
                if type(p) ~= "table" or not p.expire or CurTime() > p.expire then
                    table.remove(ply.GhostTrailPoints, i)
                end
            end
        end
    end)

        hook.Add("PostDrawTranslucentRenderables", "DarkArts_GhostTrailRender", function()
        render.SetMaterial(trailMat)
        for _, ply in ipairs(player.GetAll()) do
            if not ply.GhostTrailPoints or #ply.GhostTrailPoints < 2 then continue end

            for i = 1, #ply.GhostTrailPoints - 1 do
                local a = ply.GhostTrailPoints[i]
                local b = ply.GhostTrailPoints[i + 1]

                -- защита: пропускаем всё, что не {pos, expire}
                if type(a) ~= "table" or type(b) ~= "table" then continue end
                if not a.pos or not b.pos or not a.expire then continue end

                local alpha = 255 * math.Clamp((a.expire - CurTime()) / TRAIL_LIFETIME, 0, 1)

                cam.IgnoreZ(true)
                render.DrawBeam(a.pos, b.pos, 10, 0, 1, Color(0, 0, 0, alpha))
                cam.IgnoreZ(false)
            end
        end
    end)

    -----------------------------------------------------
    -- HUD КРЕСТА С ЧЁРНОЙ МАТЕРИЕЙ
    -----------------------------------------------------
    local hudFillProgress = 0

    local function DrawCrossRects(cx, cy, armThick, totalLen)
        surface.DrawRect(cx - armThick / 2, cy - totalLen / 2, armThick, totalLen)
        surface.DrawRect(cx - totalLen / 2, cy - armThick / 2, totalLen, armThick)
    end

    local function DrawCrossOutline(cx, cy, armThick, totalLen, thickness, color)
        surface.SetDrawColor(color)
        -- Вертикальная плашка
        surface.DrawOutlinedRect(cx - armThick / 2 - thickness, cy - totalLen / 2 - thickness, armThick + thickness * 2, totalLen + thickness * 2, thickness)
        -- Горизонтальная плашка
        surface.DrawOutlinedRect(cx - totalLen / 2 - thickness, cy - armThick / 2 - thickness, totalLen + thickness * 2, armThick + thickness * 2, thickness)
    end

    function SWEP:DrawHUD()
        local ply = self:GetOwner()
        if not IsValid(ply) or ply ~= LocalPlayer() then return end

        local hits = self:GetNWInt("DarkArtsHits", 0)
        local fillTime = self:GetNWFloat("DarkArtsFillTime", 0)
        local elapsed = CurTime() - fillTime

        -- Рассчитываем целевой процент заполнения (0..1)
        local targetFill = 0
        if elapsed >= 0 and elapsed < 8 and hits > 0 then
            targetFill = math.Clamp(hits / (self.MaxCrossHits or 5), 0, 1)
        else
            targetFill = 0
        end

        -- Плавное заливание / опустошение креста
        hudFillProgress = Lerp(FrameTime() * 4, hudFillProgress, targetFill)

        -- Размеры и позиция (правый нижний угол экрана)
        local armThick = 18
        local totalLen = 64
        local cx = ScrW() - 100
        local cy = ScrH() - 100

        -- 1. Фон полого креста (темно-прозрачная подложка)
        surface.SetDrawColor(15, 15, 20, 180)
        DrawCrossRects(cx, cy, armThick, totalLen)

        -- 2. Внешняя рамка/контур полого креста
        DrawCrossOutline(cx, cy, armThick, totalLen, 2, Color(80, 80, 100, 220))
        DrawCrossOutline(cx, cy, armThick, totalLen, 1, Color(140, 140, 170, 255))

        -- 3. Заполнение тёмной материей (используем Stencil Buffer)
        if hudFillProgress > 0.005 then
            render.ClearStencil()
            render.SetStencilEnable(true)
            render.SetStencilWriteMask(255)
            render.SetStencilTestMask(255)
            render.SetStencilReferenceValue(1)

            -- Записываем форму креста в стэнсил
            render.SetStencilCompareFunction(STENCIL_ALWAYS)
            render.SetStencilPassOperation(STENCIL_REPLACE)
            render.SetStencilFailOperation(STENCIL_KEEP)
            render.SetStencilZFailOperation(STENCIL_KEEP)

            surface.SetDrawColor(255, 255, 255, 255)
            DrawCrossRects(cx, cy, armThick, totalLen)

            -- Настраиваем отрисовку только внутри записанной маски креста
            render.SetStencilCompareFunction(STENCIL_EQUAL)
            render.SetStencilPassOperation(STENCIL_KEEP)

            -- Высота затапливания материей
            local fillH = totalLen * hudFillProgress
            local fillY = (cy + totalLen / 2) - fillH

            -- Основной поток черной материи
            surface.SetDrawColor(10, 5, 18, 245)
            surface.DrawRect(cx - totalLen / 2 - 10, fillY, totalLen + 20, fillH + 10)

            -- Пульсирующая анимированная грань "тьмы"
            local wave = math.sin(CurTime() * 6) * 3
            local glowAlpha = 150 + math.sin(CurTime() * 8) * 60
            surface.SetDrawColor(90, 20, 120, glowAlpha)
            surface.DrawRect(cx - totalLen / 2 - 10, fillY - 2 + wave, totalLen + 20, 4)

            -- Тёмные фиолетовые прожилки в материи
            surface.SetDrawColor(40, 10, 60, 200)
            surface.DrawRect(cx - totalLen / 2 - 10, fillY + 6, totalLen + 20, 2)

            render.SetStencilEnable(false)
        end
    end
end
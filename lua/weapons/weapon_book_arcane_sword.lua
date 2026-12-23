if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.CustomDrawSound = "weapons/book_sword_draw.ogg"
SWEP.PrintName = "Arcane Blade"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Other"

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
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(7.545, 1.437, -1.437), angle = Angle(28.024, 30.18, -84.072) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(4.311, 17.246, 36.647) },
	["ValveBiped.Bip01_L_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0.719, -1.437, 8.982), angle = Angle(32.335, 6.467, 15.09) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-6.467, 51.737, 38.802) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-19.401, -8.623, 8.623) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-4.311, -10.778, 43.114) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.28, 0, -0.6)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props_canal/bridge_pillar02.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.335, 1.104, -4.511), angle = Angle(0, 0, 0), size = Vector(0.03, 0.03, 0.05), color = Color(223, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = true, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} },
	["element_name+"] = { type = "Model", model = "models/props_canal/bridge_pillar02.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.335, 1.104, -4.511), angle = Angle(0, 0, 0), size = Vector(0.03, 0.03, 0.05), color = Color(223, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1, 0, 1), angle = Angle(0, 0, 0), size = Vector(0.02, 0.1, 0.1), color = Color(222, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1, 0, 1), angle = Angle(0, 180, 0), size = Vector(0.02, 0.1, 0.1), color = Color(223, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = true, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} },
	["element_name1++"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1, 0, 1), angle = Angle(0, 180, 0), size = Vector(0.02, 0.1, 0.1), color = Color(223, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} },
	["element_name1+++"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1, 0, 1), angle = Angle(0, 0, 0), size = Vector(0.02, 0.1, 0.1), color = Color(222, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_c17/gravestone_cross001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -11), angle = Angle(180, 90, 0), size = Vector(0.05, 0.05, 0.125), color = Color(0, 255, 17, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -11), angle = Angle(-90, 0, 0), size = Vector(3, 0.2, 0.1), color = Color(248, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = true, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} },
	["element_name111+"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -11), angle = Angle(-90, 0, 0), size = Vector(3.1, 0.21, 0.11), color = Color(248, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props_canal/bridge_pillar02.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.335, 1.104, -4.511), angle = Angle(0, 0, 0), size = Vector(0.03, 0.03, 0.05), color = Color(223, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = true, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} },
	["element_name+"] = { type = "Model", model = "models/props_canal/bridge_pillar02.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.335, 1.104, -4.511), angle = Angle(0, 0, 0), size = Vector(0.03, 0.03, 0.05), color = Color(223, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1, 0, 1), angle = Angle(0, 0, 0), size = Vector(0.02, 0.1, 0.1), color = Color(222, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1, 0, 1), angle = Angle(0, 180, 0), size = Vector(0.02, 0.1, 0.1), color = Color(223, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = true, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} },
	["element_name1++"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1, 0, 1), angle = Angle(0, 180, 0), size = Vector(0.02, 0.1, 0.1), color = Color(223, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} },
	["element_name1+++"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1, 0, 1), angle = Angle(0, 0, 0), size = Vector(0.02, 0.1, 0.1), color = Color(222, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_c17/gravestone_cross001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -11), angle = Angle(180, 90, 0), size = Vector(0.05, 0.05, 0.125), color = Color(0, 255, 17, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -11), angle = Angle(-90, 0, 0), size = Vector(3, 0.2, 0.1), color = Color(248, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = true, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} },
	["element_name111+"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -11), angle = Angle(-90, 0, 0), size = Vector(3.1, 0.21, 0.11), color = Color(248, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} }
}

SWEP.DrawAmmo        = false
SWEP.DrawCrosshair   = true
SWEP.Primary.Automatic = false

SWEP.Primary.Ammo     = "none"
SWEP.Secondary.Ammo   = "none"
SWEP.Purpose          = "A blade that feeds on arcane energy — every hit restores mana."
SWEP.Instructions     = "LMB - Slash; RMB - Enchant"

-- =========================================================
-- Параметры удара
-- =========================================================
SWEP.LMB_Damage   = 24
SWEP.LMB_Range    = 75
SWEP.LMB_ConeDot  = 0.9
SWEP.LMB_Cooldown = 0.8

SWEP.ManaPerHitMin = 1
SWEP.ManaPerHitMax = 2

-- =========================================================
-- Параметры ПКМ (чары)
-- =========================================================
SWEP.RMB_ManaCost        = 8
SWEP.RMB_Cooldown        = 8
SWEP.RMB_DamageMult      = 1.5
SWEP.RMB_AoERadius       = 120
SWEP.RMB_AoEDamageFactor = 0.75

-- =========================================================
-- Deploy / Holster / Initialize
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

function SWEP:Holster()
    if CLIENT and IsValid(self:GetOwner()) then
        local vm = self:GetOwner():GetViewModel()
        if IsValid(vm) then
            self:ResetBonePositions(vm)
        end
    end
    self.Idle = 0
    self.IdleTimer = CurTime() + 1
    return true
end

function SWEP:Initialize()
    self:SetHoldType(self.HoldType)
    self.Idle = 0
    self.IdleTimer = CurTime() + 1
    self.NextRMB = 0
    self.Enchanted = false

    if CLIENT then
        self.VElements = table.FullCopy(self.VElements)
        self.WElements = table.FullCopy(self.WElements)
        self.ViewModelBoneMods = table.FullCopy(self.ViewModelBoneMods)
        self:CreateModels(self.VElements)
        self:CreateModels(self.WElements)
    end
end

-- =========================================================
-- Сколько врагов попало в конус (для маны)
-- =========================================================
local function CountConeHits(ply, range, coneDot)
    local hits = 0
    local eye = ply:GetShootPos()
    local aim = ply:GetAimVector()

    for _, ent in ipairs(ents.FindInSphere(eye, range)) do
        if not IsValid(ent) then continue end
        if ent == ply then continue end
        if not (ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot()) then continue end
        if ent.Health and ent:Health() <= 0 then continue end

        -- Своих не считаем
        if ent:IsPlayer() and ent:Team() == ply:Team() then continue end
        if ent.GetTeamId and ent:GetTeamId() == ply:Team() then continue end

        local dir = (ent:WorldSpaceCenter() - eye)
        if dir:LengthSqr() < 1 then continue end
        dir:Normalize()

        if dir:Dot(aim) >= coneDot then
            hits = hits + 1
        end
    end

    return hits
end

-- =========================================================
-- LMB: обычный замах
-- =========================================================
function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end
    if CurTime() < self:GetNextPrimaryFire() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self:SetNextPrimaryFire(CurTime() + self.LMB_Cooldown)

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 90, 70)
    ply:ViewPunch(Angle(math.Rand(-10, 10), math.Rand(-10, 10), math.Rand(-10, 10)))

    self.Idle = 0
    if IsValid(ply:GetViewModel()) then
        self.IdleTimer = CurTime() + ply:GetViewModel():SequenceDuration()
    end

    if not SERVER then return end

    local enchanted = self.Enchanted
    self.Enchanted = false

    local baseDmg = self.LMB_Damage * (enchanted and self.RMB_DamageMult or 1)

    -- 1) Секущий удар
    self:ApplyHullHit(
        self.LMB_Range,
        self.LMB_ConeDot,
        baseDmg,
        900,
        nil,
        true,
        "magical"
    )

    -- 2) Если зачарован — AoE
    if enchanted then
        local aim = ply:GetAimVector()
        local origin = ply:GetShootPos() + aim * self.LMB_Range
        local aoeDmg = baseDmg * self.RMB_AoEDamageFactor

        for _, victim in ipairs(ents.FindInSphere(origin, self.RMB_AoERadius)) do
            if IsValid(victim)
                and victim ~= ply
                and (victim:IsPlayer() or victim:IsNPC() or victim:IsNextBot())
                and victim:Health() > 0 then

                -- Своих не бьём
                if victim:IsPlayer() and victim:Team() == ply:Team() then continue end
                if victim.GetTeamId and victim:GetTeamId() == ply:Team() then continue end

                local dmg = DamageInfo()
                dmg:SetDamage(aoeDmg)
                dmg:SetAttacker(ply)
                dmg:SetInflictor(self)
                dmg:SetDamageType(DMG_ENERGYBEAM)
                if BOOK_DOTA and BOOK_DOTA.SetDamageType and BOOK_DOTA.DAMAGE_TYPES then
                    BOOK_DOTA.SetDamageType(dmg, BOOK_DOTA.DAMAGE_TYPES.MAGICAL)
                elseif LOTB_SetDamageType and LOTB_DAMAGE_TYPES then
                    LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL)
                end
                dmg:SetDamagePosition(victim:WorldSpaceCenter())
                victim:TakeDamageInfo(dmg)
            end
        end

        local ed = EffectData()
        ed:SetOrigin(origin)
        ed:SetScale(2)
        util.Effect("cball_explode", ed, true, true)

        local ed2 = EffectData()
        ed2:SetOrigin(origin)
        ed2:SetScale(3)
        util.Effect("ManhackSparks", ed2, true, true)

        ply:EmitSound("ambient/energy/zap" .. math.random(5, 9) .. ".wav", 90, 100)
    end

    -- 3) Мана — ТОЛЬКО за реальное попадание в конусе
    local hitCount = CountConeHits(ply, self.LMB_Range, self.LMB_ConeDot)
    if hitCount > 0 then
        local mana = math.random(self.ManaPerHitMin, self.ManaPerHitMax) * hitCount
        ply:GiveAmmo(mana, "book_mana", true)

        if APPLY_ARCANE_BLADE_EFFECT then
            APPLY_ARCANE_BLADE_EFFECT(ply)
        end
    end
end

-- =========================================================
-- ПКМ: чары
-- =========================================================
function SWEP:SecondaryAttack()
    if not IsFirstTimePredicted() then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if CurTime() < (self.NextRMB or 0) then return end

    if GetConVar("lotb_mana_system"):GetBool() then
        if ply:GetAmmoCount("book_mana") < self.RMB_ManaCost then
            return
        end
    end

    self.NextRMB = CurTime() + self.RMB_Cooldown

    if SERVER then
        if GetConVar("lotb_mana_system"):GetBool() then
            ply:RemoveAmmo(self.RMB_ManaCost, "book_mana")
        end

        self.Enchanted = true

        local ed = EffectData()
        ed:SetOrigin(ply:GetPos() + Vector(0, 0, 50))
        ed:SetScale(1.5)
        util.Effect("cball_explode", ed, true, true)
        ply:EmitSound("ambient/energy/zap" .. math.random(5, 9) .. ".wav", 75, 100)
    else
        local ed = EffectData()
        ed:SetOrigin(ply:GetPos() + Vector(0, 0, 50))
        ed:SetScale(1.5)
        util.Effect("cball_explode", ed, true, true)
    end
end

-- =========================================================
-- Think: idle-анимация
-- =========================================================
function SWEP:Think()
    if self.IdleTimer and self.IdleTimer <= CurTime() then
        if self.Idle == 0 then self.Idle = 1 end
        if SERVER and self.Idle == 1 and IsValid(self.Owner) then
            local vm = self.Owner:GetViewModel()
            if IsValid(vm) then
                self.Weapon:SendWeaponAnim(ACT_VM_IDLE)
                self.IdleTimer = CurTime() + vm:SequenceDuration()
            end
        end
    end
end
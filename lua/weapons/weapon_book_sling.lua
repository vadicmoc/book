if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")

end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Scav' Primordial Slingshot"
SWEP.CustomDrawSound = "weapons/book_sword_draw.ogg"

SWEP.Purpose      = "A primitive scavenger's slingshot. Gather various materials with the knife then fire powerful shots with unique effects."
SWEP.Instructions = "RMB — Knife stab (gathers ammo from trees/rocks/NPCs/players); Hold LMB — Charge attack; Release LMB - Fire; Reload - Apply Arcane projectile."

SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Ranged"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "knife"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_pistol.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(17.246, 15.09, 4.311) },
	["ValveBiped.Bip01_L_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -10.778, 4.311) },
	["ValveBiped.Bip01_L_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -8.623, 0) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -6.467, 23.713) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-56.048, 40.958, 12.934) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(-5.749, -3.593, 0), angle = Angle(32.335, 19.401, 60.359) }
}

SWEP.SCKMaterials = {}
SWEP.IronSightsPos = Vector(0.12, 0, -0.04)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props_docks/dock01_pole01a_128.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.888, 1.157, -0.685), angle = Angle(-4.528, -22.642, 0), size = Vector(0.1, 0.1, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_docks/dock01_pole01a_128.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.179, -2.183, -5.775), angle = Angle(0, 0, -135.321), size = Vector(0.1, 0.1, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/props_docks/dock01_pole01a_128.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.115, 2.238, -5.816), angle = Angle(0, 0, 135), size = Vector(0.1, 0.1, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name115"] = { type = "Model", model = "models/weapons/w_knife_t.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(4.761, 2.135, 2.919), angle = Angle(-36.226, -24.906, 180), size = Vector(1, 2, 0.7), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1151"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(-4.375, -1.911, -3.811), angle = Angle(0, 163.019, 0), size = Vector(0.5, 0.7, 0.7), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1151+"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(-2.924, -0.2, -0.024), angle = Angle(13.585, -92.83, 43.019), size = Vector(0.5, 0.7, 0.7), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11511"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1151+", pos = Vector(0.411, 4.343, -0.069), angle = Angle(-78.2, -61.874, -10.832), size = Vector(0.3, 0.3, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/woodgibs/woodgibs03", skin = 0, bodygroup = {} },
	["magic"] = { type = "Model", model = "models/hunter/misc/cone4x2mirrored.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11511", pos = Vector(-0.828, -1.14, -2.013), angle = Angle(14.684, 68.767, 177.114), size = Vector(0.021, 0.021, 0.021), color = Color(255, 0, 0, 0), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
	["magic+"] = { type = "Model", model = "models/hunter/misc/cone4x2mirrored.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11511", pos = Vector(-0.828, -1.14, -2.013), angle = Angle(14.684, 68.767, 177.114), size = Vector(0.02, 0.02, 0.02), color = Color(255, 255, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_lab/cornerunit_cloud", skin = 0, bodygroup = {} },
	["rock"] = { type = "Model", model = "models/props_mining/rock_caves01c.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11511", pos = Vector(-0.884, -0.154, -1.074), angle = Angle(14.684, 68.767, 177.114), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["skull"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11511", pos = Vector(-0.841, -0.303, -1.399), angle = Angle(-90.566, -4.528, 180), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["wood"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11511", pos = Vector(-0.841, -0.303, -1.399), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/tree_deciduous_01a_trunk", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props_docks/dock01_pole01a_128.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.888, 1.157, -0.685), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_docks/dock01_pole01a_128.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.179, -2.183, -5.775), angle = Angle(0, 0, -135.321), size = Vector(0.1, 0.1, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/props_docks/dock01_pole01a_128.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.115, 2.238, -5.816), angle = Angle(0, 0, 135), size = Vector(0.1, 0.1, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name115"] = { type = "Model", model = "models/weapons/w_knife_t.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(5.034, 1.706, 2.821), angle = Angle(-24.66, -5.597, 175.033), size = Vector(1, 2, 0.7), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1151"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(-4.375, -1.911, -3.811), angle = Angle(0, 163.019, 0), size = Vector(0.5, 0.7, 0.7), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1151+"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(-2.924, -0.2, -0.024), angle = Angle(13.585, -92.83, 43.019), size = Vector(0.5, 0.7, 0.7), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11511"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1151+", pos = Vector(0.411, 4.343, -0.069), angle = Angle(-78.2, -61.874, -10.832), size = Vector(0.3, 0.3, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/woodgibs/woodgibs03", skin = 0, bodygroup = {} }
}

-- =========================================================
-- НАСТРОЙКИ
-- =========================================================
SWEP.MaxAmmoTotal   = 9
SWEP.KnifeRange     = 75
SWEP.KnifeDamage    = 14
SWEP.KnifeCooldown  = 0.65

SWEP.MaxChargeTime  = 1.5   -- сек до полного заряда
SWEP.BaseSpeed      = 400
SWEP.MaxSpeed       = 3200
SWEP.MinDamage      = 4
SWEP.MaxDamage      = 64

SWEP.Primary.Ammo        = "none"
SWEP.Primary.Automatic   = false
SWEP.Secondary.Ammo      = "none"
SWEP.DrawHUD = false
-- =========================================================
-- УЛЬТА
-- =========================================================
SWEP.UltMaxCharge   = 250          -- урон для полного заряда
SWEP.UltAmmoType    = "arc"        -- тип магического снаряда
-- =========================================================
-- INIT
-- =========================================================
function SWEP:Initialize()
    self.BaseClass.Initialize(self)

    self._charging    = false
    self._chargeStart = 0
    self._knifeHits   = 0
    self._knifeThreshold = math.random(2, 3)

    if SERVER then
        self:SetNWInt("NutCount", 0)
        self:SetNWInt("StoneCount", 0)
        self:SetNWInt("SkullCount", 0)
        self:SetNWString("AmmoQueue", "")
        self:SetNWFloat("Charge", 0)
			        self:SetNWFloat("UltCharge", 0)
        self:SetNWBool("UltArmed", false)
    end
end

function SWEP:Holster()
    self._charging = false
    if SERVER then self:SetNWFloat("Charge", 0) end
    return self.BaseClass.Holster(self)
end

function SWEP:OnRemove()
    self._charging = false
    return self.BaseClass.OnRemove(self)
end

-- =========================================================
-- АММО API
-- =========================================================
function SWEP:GetTotalAmmo()
    return self:GetNWInt("NutCount", 0)
         + self:GetNWInt("StoneCount", 0)
         + self:GetNWInt("SkullCount", 0)
end

local AMMO_KEY = { nut = "NutCount", stone = "StoneCount", skull = "SkullCount" }
local AMMO_CHAR = { nut = "n", stone = "s", skull = "k" }
local AMMO_NAME = { nut = "Nut", stone = "Stone", skull = "Skull" }

function SWEP:GiveAmmo(ply, ammoType)
    if not IsValid(ply) then return end
    if not AMMO_KEY[ammoType] then return end

    if self:GetTotalAmmo() >= self.MaxAmmoTotal then
        return
    end

    local key = AMMO_KEY[ammoType]
    self:SetNWInt(key, self:GetNWInt(key, 0) + 1)

    local queue = self:GetNWString("AmmoQueue", "") or ""
    queue = queue .. AMMO_CHAR[ammoType]
    self:SetNWString("AmmoQueue", queue)


    ply:EmitSound("dota/ui_last_hit.ogg", 75, 100)
end

function SWEP:TakeNextAmmo()
    local queue = self:GetNWString("AmmoQueue", "") or ""
    if queue == "" then return nil end

    local char = string.sub(queue, 1, 1)
    self:SetNWString("AmmoQueue", string.sub(queue, 2))

    local ammoType = (char == "n" and "nut") or (char == "s" and "stone") or "skull"
    local key = AMMO_KEY[ammoType]
    self:SetNWInt(key, math.max(0, self:GetNWInt(key, 0) - 1))
    return ammoType
end
-- =========================================================
-- УЛЬТА API
-- =========================================================
function SWEP:GetUltCharge()
    return self:GetNWFloat("UltCharge", 0)
end

function SWEP:IsUltReady()
    return self:GetUltCharge() >= self.UltMaxCharge
end

function SWEP:IsUltArmed()
    return self:GetNWBool("UltArmed", false)
end

-- Вызывается из снарядов при нанесении урона
function SWEP:AddUltCharge(amount)
    if not SERVER then return end
    if amount <= 0 then return end

    -- Если ульта уже заряжена/взведена — не копим дальше
    if self:IsUltReady() or self:IsUltArmed() then return end

    local newVal = math.min(self:GetUltCharge() + amount, self.UltMaxCharge)
    self:SetNWFloat("UltCharge", newVal)

    if newVal >= self.UltMaxCharge then
        local ply = self:GetOwner()
        if IsValid(ply) then
            ply:EmitSound("dota/ui_last_hit.ogg", 80, 140)
        end
    end
end

function SWEP:ConsumeUlt()
    if not SERVER then return end
    self:SetNWFloat("UltCharge", 0)
    self:SetNWBool("UltArmed", true)
end

function SWEP:ResetUltArm()
    if not SERVER then return end
    self:SetNWBool("UltArmed", false)
end

function SWEP:Reload()
    if not SERVER then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    -- Уже взведена — нечего делать
    if self:IsUltArmed() then
        return
    end

    if not self:IsUltReady() then
        return
    end

    self:ConsumeUlt()
    ply:EmitSound("dota/ui_last_hit.ogg", 80, 160)
    ply:EmitSound("ambient/energy/force_field_impact1.wav", 80, 120)
end
-- =========================================================
-- ОПРЕДЕЛЕНИЕ ТИПА ЦЕЛИ
-- =========================================================
local WOOD_MATS  = { wood = true, wood_panel = true, wood_solid = true,
                     wood_plank = true, wood_crate = true, wood_light = true }
local STONE_MATS = { rock = true, stone = true, brick = true, concrete = true,
                     sand = true, gravel = true, dirt = true }

function SWEP:GetAmmoTypeFromTarget(ent, tr)
    if not IsValid(ent) then return nil end
    local class = ent:GetClass()

    -- Dota-специфика
    if class == "book_dota_tree" then return "nut" end
    if class == "book_dota_rock" then return "stone" end
    if string.find(class, "book_dota_creep_", 1, true) then return "skull" end

    -- Игроки — только враги
    if ent:IsPlayer() then
        local owner = self:GetOwner()
        if IsValid(owner) and ent:Team() ~= owner:Team() then return "skull" end
        return nil
    end

    -- NPC / NextBot
    if ent:IsNPC() or ent:IsNextBot() then return "skull" end

    -- Props: physics material
    local phys = ent:GetPhysicsObject()
    if IsValid(phys) then
        local mat = string.lower(phys:GetMaterial() or "")
        if WOOD_MATS[mat] then return "nut" end
        if STONE_MATS[mat] then return "stone" end
    end

    -- Fallback: имя материала
    local entMat = string.lower(ent:GetMaterial() or "")
    if entMat ~= "" then
        if string.find(entMat, "wood", 1, true) then return "nut" end
        if string.find(entMat, "stone", 1, true)
           or string.find(entMat, "rock", 1, true)
           or string.find(entMat, "brick", 1, true)
           or string.find(entMat, "concrete", 1, true) then
            return "stone"
        end
    end

    -- Surface prop из trace
    if tr and tr.Hit and tr.SurfaceProps then
        local sd = util.GetSurfaceData(tr.SurfaceProps)
        if sd and sd.name then
            local sn = string.lower(sd.name)
            if string.find(sn, "wood", 1, true) then return "nut" end
            if string.find(sn, "stone", 1, true)
               or string.find(sn, "rock", 1, true)
               or string.find(sn, "concrete", 1, true) then return "stone" end
        end
    end

    return nil
end

-- =========================================================
-- НОЖ (RMB)
-- =========================================================
function SWEP:SecondaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if not IsFirstTimePredicted() then return end
    self:SetNextSecondaryFire(CurTime() + self.KnifeCooldown)

    if SERVER then
        self:DoKnifeAttack(ply)
    end
end

function SWEP:DoKnifeAttack(ply)
    if not IsValid(ply) or not ply:Alive() then return end

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_MISSCENTER)
    ply:EmitSound("weapons/knife/knife_slash1.wav", 75, 100)
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    local tr = self:TraceMelee(self.KnifeRange)
    if not tr or not tr.Hit then return end

    local ent = tr.Entity
    if not IsValid(ent) then return end

    -- Урон
    local dmg = DamageInfo()
    dmg:SetDamage(self.KnifeDamage)
    dmg:SetAttacker(ply)
    dmg:SetInflictor(self)
    dmg:SetDamageType(DMG_SLASH)
    if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
    dmg:SetDamagePosition(tr.HitPos)
    dmg:SetDamageForce(ply:GetAimVector() * 200)

    if self:IsDamageableEntity(ent) then
        ent:TakeDamageInfo(dmg)

        -- =========================================================
        -- ВИЗУАЛЬНЫЙ ФИДБЕК ПОПАДАНИЯ
        -- Тот же набор эффектов, что в weapon_book_darkarts.lua
        -- (DoSimpleSlash): 8 кровавых партиклей + ViewPunch по игроку.
        -- Работает на СЕРВЕРЕ и реплицируется всем клиентам.
        -- =========================================================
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
            -- По постройкам / props — искры в точке попадания
            local eff = EffectData()
            eff:SetOrigin(tr.HitPos)
            eff:SetNormal(tr.HitNormal)
            eff:SetScale(1)
            util.Effect("cball_explode", eff, true, true)
        end
    end

    -- Кровь по звуку + звук удара
    if IsValid(ent) then
        ent:EmitSound("weapons/knife/knife_hit1.wav", 90, 70)
    end
    ply:EmitSound("weapons/knife/knife_hit1.wav", 75, 100)

    -- Тип аммо по цели
    local ammoType = self:GetAmmoTypeFromTarget(ent, tr)
    if not ammoType then return end

    -- Счётчик тычков: каждые 2-3 удара — 1 патрон
    self._knifeHits = (self._knifeHits or 0) + 1
    if self._knifeHits >= (self._knifeThreshold or 2) then
        self._knifeHits = 0
        self._knifeThreshold = math.random(2, 3)
        self:GiveAmmo(ply, ammoType)
    end
end

-- =========================================================
-- ВЫСТРЕЛ (LMB) — зарядка
-- =========================================================
function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if not IsFirstTimePredicted() then return end

    -- УЛЬТА ВЗВЕДЕНА — стреляем сразу шаром
    if self:IsUltArmed() then
        self:SetNextPrimaryFire(CurTime() + 0.5)
        if SERVER then
            self:FireUltOrb(ply)
        end
        return
    end

    if self._charging then return end

    if self:GetTotalAmmo() <= 0 then
        ply:EmitSound("buttons/button10.wav", 70, 70)
        return
    end

    self._charging    = true
    self._chargeStart = CurTime()
    self:SetNextPrimaryFire(CurTime() + 0.1)
end
function SWEP:FireUltOrb(ply)
    if not IsValid(ply) then return end
    self:ResetUltArm()

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
	self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    ply:EmitSound("ambient/energy/force_field_impact1.wav", 85, 100)
    ply:EmitSound("dota/Physics_damage_player_projectile0"
        .. math.random(1, 4) .. ".ogg", 80, 80)

    -- Ульта всегда на полном заряде
    local speed  = self.MaxSpeed
    local damage = self.MaxDamage

    self:SpawnProjectile(ply, "arc", speed, damage, 1.0)
end

function SWEP:Think()
    local ply = self:GetOwner()

    -- Безопасный вызов базового Think
    if IsValid(ply) and IsValid(ply:GetViewModel()) then
        self.BaseClass.Think(self)
    end

    if not self._charging then return end
    if not IsValid(ply) then
        self._charging = false
        if SERVER then self:SetNWFloat("Charge", 0) end
        return
    end

    -- Отслеживаем отпускание ЛКМ
    local holding = ply:KeyDown(IN_ATTACK)

    if not holding then
        self:FireCharged(ply)
        self._charging = false
        if SERVER then self:SetNWFloat("Charge", 0) end
        return
    end

    -- Обновляем индикатор заряда
    local charge = math.Clamp((CurTime() - self._chargeStart) / self.MaxChargeTime, 0, 1)
    if SERVER then self:SetNWFloat("Charge", charge) end
end

function SWEP:FireCharged(ply)
    local ammoType = self:TakeNextAmmo()
    if not ammoType then return end

    local charge = math.Clamp((CurTime() - self._chargeStart) / self.MaxChargeTime, 0, 1)
    local speed  = self.BaseSpeed + (self.MaxSpeed - self.BaseSpeed) * charge
    local damage = self.MinDamage + (self.MaxDamage - self.MinDamage) * charge

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
	self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    ply:EmitSound("dota/Physics_damage_player_projectile0"
        .. math.random(1, 4) .. ".ogg", 80, 100)

    if SERVER then
        self:SpawnProjectile(ply, ammoType, speed, damage, charge)
    end
end

function SWEP:SpawnProjectile(ply, ammoType, speed, damage, charge)
    local proj = ents.Create("ent_book_sling_projectile")
    if not IsValid(proj) then return end

    local startPos = ply:GetShootPos() + ply:GetAimVector() * 16
    proj:SetPos(startPos)
    proj:SetAngles(ply:EyeAngles())

    proj.AmmoType    = ammoType
    proj.OwnerPlayer = ply
    proj.Speed       = speed
    proj.Damage      = damage
    proj.Charge      = charge or 0
    proj.Direction   = ply:GetAimVector()
    proj.WeaponRef   = self              -- ← новое

    proj:Spawn()
    proj:Activate()
end

-- =========================================================
-- КЛИЕНТ: HUD
-- =========================================================
if CLIENT then
    surface.CreateFont("BookDota_Sling_Value", {
        font = "Segoe UI", size = 20, weight = 900, antialias = true
    })
    surface.CreateFont("BookDota_Sling_Label", {
        font = "Segoe UI", size = 13, weight = 800, antialias = true
    })
    surface.CreateFont("BookDota_Sling_Small", {
        font = "Segoe UI", size = 12, weight = 700, antialias = true
    })

    -- =========================================================
    -- ТЕМА (совпадает с cl_hud.lua)
    -- =========================================================
    local THEME = {
        shadow      = Color(0, 0, 0, 180),
        frameOuter  = Color(45, 50, 55, 255),
        frameInner  = Color(12, 14, 16, 245),
        cornerTop   = Color(110, 120, 130, 220),
        cornerBot   = Color(30, 35, 40, 255),
        cornerSide  = Color(70, 78, 86, 230),
        value       = Color(235, 235, 235, 255),
    }

    local AMMO_COLORS = {
        nut   = { base = Color(120, 80, 20, 245), top = Color(220, 170, 70, 180),
                  bot  = Color(50, 30, 5, 170),   label = Color(220, 170, 70, 255) },
        stone = { base = Color(60, 65, 75, 245),  top = Color(150, 155, 170, 180),
                  bot  = Color(25, 28, 35, 170),  label = Color(150, 155, 170, 255) },
        skull = { base = Color(120, 20, 20, 245), top = Color(220, 55, 55, 180),
                  bot  = Color(50, 0, 0, 170),    label = Color(220, 55, 55, 255) },
    }

    local QUEUE_COLORS = {
        nut   = Color(220, 170, 70, 255),
        stone = Color(150, 155, 170, 255),
        skull = Color(220, 55, 55, 255),
        arc   = Color(180, 100, 255, 255),
    }

    local QUEUE_NAMES = {
        nut   = "NUT",
        stone = "STONE",
        skull = "SKULL",
        arc   = "ARC",
    }

    -- =========================================================
    -- УТИЛИТЫ (стиль cl_hud.lua)
    -- =========================================================
    local function DrawBarFrame(x, y, w, h)
        draw.RoundedBox(3, x - 3, y - 3, w + 6, h + 6, THEME.shadow)
        draw.RoundedBox(2, x - 1, y - 1, w + 2, h + 2, THEME.frameOuter)
        draw.RoundedBox(1, x + 2, y + 2, w - 4, h - 4, THEME.frameInner)
    end

    local function DrawBarFill(x, y, w, h, frac, baseCol, topCol, bottomCol)
        if frac <= 0 then return end
        local fillW = (w - 4) * math.Clamp(frac, 0, 1)
        if fillW <= 0 then return end

        draw.RoundedBox(1, x + 2, y + 2, fillW, h - 4, baseCol)
        if fillW > 2 then
            draw.RoundedBox(1, x + 3, y + 3, math.max(fillW - 2, 0), 3, topCol)
            draw.RoundedBox(0, x + 3, y + h - 6, math.max(fillW - 2, 0), 2, bottomCol)
        end
    end

    local function DrawBarCorners(x, y, w, h)
        surface.SetDrawColor(THEME.cornerTop)
        surface.DrawRect(x, y, w, 1)
        surface.SetDrawColor(THEME.cornerBot)
        surface.DrawRect(x, y + h - 1, w, 1)
        surface.SetDrawColor(THEME.cornerSide)
        surface.DrawRect(x - 5, y + 4, 3, h - 8)
        surface.DrawRect(x + w + 2, y + 4, 3, h - 8)
    end

    local function DrawBarLabel(color, text, x, y, align)
        draw.SimpleTextOutlined(
            text, "BookDota_Sling_Label",
            x + 9, y - 9,
            color,
            align or TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER,
            1, Color(0, 0, 0, 255)
        )
    end

    local function DrawBarValue(text, x, y, w, h)
        draw.SimpleText(
            text, "BookDota_Sling_Value",
            x + w / 2, y + h / 2 + 1,
            THEME.value,
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
        )
    end

    -- =========================================================
    -- РАСКЛАДКА
    -- =========================================================
    local SLING_BAR_W   = 90    -- ширина одного столбика аммо
    local SLING_BAR_H   = 20    -- высота полоски
    local SLING_COL_GAP = 8     -- зазор между столбиками
    local SLING_ROW_GAP = 10    -- зазор между рядами
    local SLING_PAD     = 20    -- отступ от края экрана

    local CHARGE_BAR_W  = SLING_BAR_W * 3 + SLING_COL_GAP * 2
    local CHARGE_BAR_H  = 6

    local ULT_BAR_H     = 20
    local ULT_BAR_GAP   = 6

    local function GetSlingLayout()
        local scrW, scrH = ScrW(), ScrH()

        local totalW = CHARGE_BAR_W
        -- ульта + зазор + три столбика + итого + заряд
        local totalH = ULT_BAR_H
                     + ULT_BAR_GAP
                     + SLING_BAR_H
                     + SLING_ROW_GAP
                     + 16
                     + CHARGE_BAR_H
                     + 4

        local x = scrW - SLING_PAD - totalW
        local y = scrH - SLING_PAD - totalH 

        return {
            x = x, y = y,
            totalW = totalW, totalH = totalH,
        }
    end

    -- =========================================================
    -- HUD
    -- =========================================================
    hook.Add("HUDPaint", "BookDota_Sling_HUD", function()
        local ply = LocalPlayer()
        if not IsValid(ply) or not ply:Alive() then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_sling" then return end

        if ply:GetNWBool("InLobby", false) then return end

        local L = GetSlingLayout()

        local nut   = wep:GetNWInt("NutCount", 0)
        local stone = wep:GetNWInt("StoneCount", 0)
        local skull = wep:GetNWInt("SkullCount", 0)
        local total = nut + stone + skull
        local max   = wep.MaxAmmoTotal or 9

        -- =========================================================
        -- УЛЬТА (самый верхний блок)
        -- =========================================================
        local ultCharge = wep:GetNWFloat("UltCharge", 0)
        local ultMax    = wep.UltMaxCharge or 250
        local ultFrac   = math.Clamp(ultCharge / math.max(ultMax, 1), 0, 1)
        local ultReady  = ultFrac >= 1
        local ultArmed  = wep:GetNWBool("UltArmed", false)

        local ultY = L.y - 20

        DrawBarFrame(L.x, ultY, CHARGE_BAR_W, ULT_BAR_H)

        local ultCol, ultTop, ultBot
        if ultArmed then
            ultCol = Color(140, 60, 220, 245)
            ultTop = Color(200, 140, 255, 200)
            ultBot = Color(60, 20, 100, 190)
        elseif ultReady then
            ultCol = Color(160, 80, 240, 245)
            ultTop = Color(220, 160, 255, 200)
            ultBot = Color(70, 30, 110, 190)
        else
            ultCol = Color(70, 40, 110, 245)
            ultTop = Color(130, 80, 180, 170)
            ultBot = Color(30, 15, 50, 170)
        end

        DrawBarFill(L.x, ultY, CHARGE_BAR_W, ULT_BAR_H, ultFrac,
            ultCol, ultTop, ultBot)
        DrawBarCorners(L.x, ultY, CHARGE_BAR_W, ULT_BAR_H)

        local ultText
        if ultArmed then
            ultText = "ARCANE SHOT ARMED"
        elseif ultReady then
            ultText = "ARCANE SHOT READY"
        else
            ultText = string.format("ARCANE SHOT  %d / %d",
                math.floor(ultCharge), ultMax)
        end

        draw.SimpleText(
            ultText, "BookDota_Sling_Label",
            L.x + CHARGE_BAR_W / 2,
            ultY + ULT_BAR_H / 2 + 1,
            Color(235, 220, 255, 255),
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
        )

        -- Пульсирующая рамка, если готова/взведена
        if ultReady or ultArmed then
            local pulse = 0.6 + 0.4 * math.sin(CurTime() * 6)
            local frameCol
            if ultArmed then
                frameCol = Color(180, 80, 255, math.floor(220 * pulse))
            else
                frameCol = Color(200, 120, 255, math.floor(160 * pulse))
            end
            surface.SetDrawColor(frameCol)
            surface.DrawOutlinedRect(L.x - 2, ultY - 2,
                CHARGE_BAR_W + 4, ULT_BAR_H + 4, 2)
        end

        -- =========================================================
        -- ТРИ СТОЛБИКА АММО
        -- =========================================================
local colY = L.y + ULT_BAR_H + ULT_BAR_GAP

        local cols = {
            { key = "nut",   val = nut,   col = AMMO_COLORS.nut },
            { key = "stone", val = stone, col = AMMO_COLORS.stone },
            { key = "skull", val = skull, col = AMMO_COLORS.skull },
        }

        -- Очередь снарядов
        local queueStr = wep:GetNWString("AmmoQueue", "") or ""
        local nextChar = string.sub(queueStr, 1, 1)
        local nextType = (nextChar == "n" and "nut")
                      or (nextChar == "s" and "stone")
                      or (nextChar == "k" and "skull")
                      or nil

        -- Если ульта взведена — подсвечиваем не столбик, а ульту
        if ultArmed then
            nextType = nil
        end

        -- Общая подложка
        draw.RoundedBox(4, L.x - 3, colY - 3,
            CHARGE_BAR_W + 6, SLING_BAR_H + 6, THEME.shadow)

        for i, c in ipairs(cols) do
            local x = L.x + (i - 1) * (SLING_BAR_W + SLING_COL_GAP)
            local isNext = (c.key == nextType)

            DrawBarFrame(x, colY, SLING_BAR_W, SLING_BAR_H)

            local frac = math.Clamp(c.val / math.max(max, 1), 0, 1)
            DrawBarFill(x, colY, SLING_BAR_W, SLING_BAR_H, frac,
                c.col.base, c.col.top, c.col.bot)

            DrawBarCorners(x, colY, SLING_BAR_W, SLING_BAR_H)

            if isNext then
                local pulse = 0.6 + 0.4 * math.sin(CurTime() * 6)

                surface.SetDrawColor(
                    c.col.label.r, c.col.label.g, c.col.label.b,
                    math.floor(200 * pulse)
                )
                surface.DrawOutlinedRect(x - 2, colY - 2,
                    SLING_BAR_W + 4, SLING_BAR_H + 4, 2)

                draw.RoundedBox(1, x + 3, colY + 3,
                    math.max(SLING_BAR_W - 6, 0), 2,
                    Color(c.col.label.r, c.col.label.g, c.col.label.b,
                          math.floor(120 * pulse)))
            end

            DrawBarLabel(c.col.label, c.key:upper(), x, colY)
            DrawBarValue(tostring(c.val), x, colY, SLING_BAR_W, SLING_BAR_H)
        end

        -- =========================================================
        -- ИТОГО / MAX
        -- =========================================================
        local totalY = colY + SLING_BAR_H + SLING_ROW_GAP

        local totalText = string.format("%d / %d", total, max)
        local totalCol = (total >= max)
            and Color(220, 100, 100, 255)
            or  Color(200, 200, 200, 255)

        draw.SimpleText(
            totalText, "BookDota_Sling_Small",
            L.x + CHARGE_BAR_W / 2,
            totalY,
            totalCol,
            TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP
        )

        -- =========================================================
        -- ШКАЛА ЗАРЯДА
        -- =========================================================
        local charge = wep:GetNWFloat("Charge", 0)
        local chargeY = totalY + 16

        draw.RoundedBox(2, L.x - 1, chargeY - 1,
            CHARGE_BAR_W + 2, CHARGE_BAR_H + 2,
            Color(35, 40, 45, 255))

        draw.RoundedBox(1, L.x + 1, chargeY + 1,
            CHARGE_BAR_W - 2, CHARGE_BAR_H - 2,
            Color(18, 20, 22, 245))

        if charge > 0 then
            local fillW = (CHARGE_BAR_W - 4) * math.Clamp(charge, 0, 1)
            local chargeCol
            if charge >= 1 then
                chargeCol = Color(255, 220, 80, 255)
            elseif charge >= 0.5 then
                chargeCol = Color(255, 180, 60, 255)
            else
                chargeCol = Color(255, 140, 40, 255)
            end

            draw.RoundedBox(1, L.x + 2, chargeY + 2,
                fillW, CHARGE_BAR_H - 4, chargeCol)

            draw.RoundedBox(1, L.x + 3, chargeY + 3,
                math.max(fillW - 2, 0), 2,
                Color(255, 255, 255, 90))
        end

        DrawBarLabel(Color(255, 180, 60, 255), "CHARGE", L.x, chargeY, TEXT_ALIGN_LEFT)

        -- =========================================================
        -- МИНИ-ОЧЕРЕДЬ (точки под зарядом)
        -- =========================================================
        local dotRowY = chargeY + CHARGE_BAR_H + 8
        local dotSpacing = 12
        local dotRadius = 4
        local maxDots = 6

        local queueChars = {}
        for ch in string.gmatch(queueStr, ".") do
            queueChars[#queueChars + 1] = ch
        end

        if #queueChars > 0 then
            local dotCount = math.min(#queueChars, maxDots)
            local rowW = (dotCount - 1) * dotSpacing
            local dotX0 = L.x + CHARGE_BAR_W / 2 - rowW / 2

            for i = 1, dotCount do
                local ch = queueChars[i]
                local ammoKey = (ch == "n" and "nut")
                             or (ch == "s" and "stone")
                             or (ch == "k" and "skull")
                local col = ammoKey and QUEUE_COLORS[ammoKey]
                         or Color(100, 100, 100)

                local dx = dotX0 + (i - 1) * dotSpacing

                surface.SetDrawColor(col.r, col.g, col.b, 220)
                surface.DrawCircle(dx, dotRowY, dotRadius,
                    col.r, col.g, col.b, 220)

                if i == 1 then
                    local pulse = 0.6 + 0.4 * math.sin(CurTime() * 6)
                    surface.SetDrawColor(255, 255, 255,
                        math.floor(200 * pulse))
                    surface.DrawCircle(dx, dotRowY, dotRadius + 2,
                        255, 255, 255, math.floor(200 * pulse))
                    surface.SetDrawColor(col.r, col.g, col.b, 255)
                    surface.DrawCircle(dx, dotRowY, dotRadius,
                        col.r, col.g, col.b, 255)
                end
            end

            if #queueChars > maxDots then
                draw.SimpleTextOutlined(
                    "+" .. (#queueChars - maxDots),
                    "BookDota_Sling_Small",
                    dotX0 + rowW + 14, dotRowY,
                    Color(180, 180, 180, 220),
                    TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER,
                    1, Color(0, 0, 0, 255)
                )
            end
        end
    end)
	
	    -- =========================================================
    -- ПРОЗРАЧНОСТЬ ЭЛЕМЕНТОВ ПОД ТЕКУЩИЙ СНАРЯД
    -- =========================================================
    local ELEMENT_BY_AMMO = {
        nut   = { "wood" },
        stone = { "rock" },
        skull = { "skull" },
        arc   = { "magic", "magic+" },
    }

    -- Все аммо-элементы, которые нужно скрывать, если они не активны
    local ALL_AMMO_ELEMENTS = {
        "wood", "rock", "skull", "magic", "magic+",
    }

    local ELEMENT_ALPHA_ON  = 255
    local ELEMENT_ALPHA_OFF = 0

    -- Возвращает ключ следующего снаряда: "nut"/"stone"/"skull"/"arc" или nil
    function SWEP:GetNextAmmoKey()
        -- Если ульта взведена — следующий снаряд arc
        if self:IsUltArmed() then
            return "arc"
        end
        local queue = self:GetNWString("AmmoQueue", "") or ""
        local ch = string.sub(queue, 1, 1)
        if ch == "n" then return "nut" end
        if ch == "s" then return "stone" end
        if ch == "k" then return "skull" end
        return nil
    end

    -- Обновляет альфу VElements в зависимости от следующего снаряда.
    -- Если nextKey == nil — все элементы скрыты.
    function SWEP:UpdateAmmoElementAlpha(nextKey)
        if not self.VElements then return end

        local active = {}
        if nextKey and ELEMENT_BY_AMMO[nextKey] then
            for _, name in ipairs(ELEMENT_BY_AMMO[nextKey]) do
                active[name] = true
            end
        end

        for _, name in ipairs(ALL_AMMO_ELEMENTS) do
            local elem = self.VElements[name]
            if not elem or not elem.color then continue end

            local targetA = active[name] and ELEMENT_ALPHA_ON or ELEMENT_ALPHA_OFF

            -- Плавное затухание, чтобы не «мигало»
            local curA = elem.color.a or 0
            local newA = math.Approach(curA, targetA, FrameTime() * 1500)
            elem.color.a = math.Clamp(math.floor(newA), 0, 255)

            -- Для модели применяем цвет через render в ViewModelDrawn,
            -- но color уже используется базой. Дополнительно можно
            -- пометить элемент, чтобы база не перезаписала a.
        end
    end

    -- Хук на Think: обновляем альфу каждый кадр
    local baseThink = SWEP.Think
    function SWEP:Think()
        if baseThink then baseThink(self) end
        if not IsValid(self:GetOwner()) then return end
        self:UpdateAmmoElementAlpha(self:GetNextAmmoKey())
    end
	
	    -- =========================================================
    -- FOV ПРИ ЗАРЯДЕ (плавное сужение обзора)
    -- =========================================================
    local FOV_BASE      = 90      -- обычный FOV (совпадает с дефолтом GMod)
    local FOV_MAX_ZOOM  = 65      -- минимальный FOV при полном заряде
    local FOV_LERP      = 10      -- скорость интерполяции (чем больше, тем резче)

    -- Текущее сглаженное значение FOV (чтобы не дёргалось)
    local currentFovZoom = 0      -- 0..1, где 1 — полный заряд

    hook.Add("Think", "BookDota_Sling_FovThink", function()
        local ply = LocalPlayer()
        if not IsValid(ply) or not ply:Alive() then
            currentFovZoom = 0
            return
        end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_sling" then
            currentFovZoom = 0
            return
        end

        -- Цель: если идёт заряд — берём Charge (0..1), иначе 0
        local targetZoom = 0
        if wep._charging and wep:GetTotalAmmo() > 0 then
            local charge = math.Clamp((CurTime() - (wep._chargeStart or CurTime())) / (wep.MaxChargeTime or 1.5), 0, 1)
            targetZoom = charge
        end

        -- Плавно подходим к цели
        currentFovZoom = Lerp(FrameTime() * FOV_LERP, currentFovZoom, targetZoom)

        -- Применяем FOV только пока есть зум (чтобы не мешать другим эффектам)
        if currentFovZoom > 0.001 then
            local fov = Lerp(currentFovZoom, FOV_BASE, FOV_MAX_ZOOM)
            ply:SetFOV(fov, 0.1)
        else
            -- Возвращаем обычный FOV
            ply:SetFOV(FOV_BASE, 0.2)
        end
    end)
end
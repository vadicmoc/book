if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
	util.AddNetworkString("Flaskmaster_VisualUpdate")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Apothecary' Brewing Kit"

SWEP.Purpose      = "A wandering alchemist's kit: throw flasks that burst into lingering hazards."
SWEP.Instructions = "LMB — Charged throw; RMB — Drop flask at your feet; R — Rework current flask (refund 2.5s of brew timer)."

SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Ranged"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "melee"
SWEP.ViewModelFOV = 60
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/c_crowbar.mdl"
SWEP.WorldModel = "models/weapons/w_pistol.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_R_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(58.204, -28.024, 0) },
	["ValveBiped.Bip01_R_Finger01"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -38.802, 0) },
	["ValveBiped.Bip01_R_Finger02"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -25.868, 0) },
	["ValveBiped.Bip01_R_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 53.892, 0) },
	["ValveBiped.Bip01_R_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 51.737, 0) },
	["ValveBiped.Bip01_R_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 36.647, 0) },
	["ValveBiped.Bip01_R_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 38.802, 0) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(12.934, -23.713, 36.647) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(12.934, -19.401, 4.311) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.04, 0, -0.04)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["main"] = { type = "Model", model = "models/hunter/tubes/tube1x1x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.835, 1.863, -4.992), angle = Angle(0, 0, 0), size = Vector(0.075, 0.075, 0.1), color = Color(0, 255, 8, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["main1"] = { type = "Model", model = "models/hunter/tubes/tube4x4x2to2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "main", pos = Vector(0, 0, 10.566), angle = Angle(180, 0, 0), size = Vector(0.04, 0.04, 0.05), color = Color(2, 255, 0, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["main2"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "main1", pos = Vector(0, 0, -2.3), angle = Angle(0, 0, 0), size = Vector(0.08, 0.08, 0.08), color = Color(0, 255, 66, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["main3"] = { type = "Model", model = "models/hunter/tubes/tube4x4x2to2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "main", pos = Vector(0, 0, 10.566), angle = Angle(180, 0, 0), size = Vector(0.039, 0.039, 0.049), color = Color(2, 255, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = true, material = "models/shadertest/shader4", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["1element_name"] = { type = "Model", model = "models/props_c17/FurnitureWashingmachine001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.819, 0.129, -4.461), angle = Angle(0, -90, 0), size = Vector(0.5, 0.6, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name11"] = { type = "Model", model = "models/props_junk/glassjug01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.504, 0.282, 19.999), angle = Angle(180, 0, 0), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name11+"] = { type = "Model", model = "models/props_junk/garbage_glassbottle003a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(10.363, 0.189, -3.172), angle = Angle(90, 0, 0), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name11++"] = { type = "Model", model = "models/props_junk/garbage_glassbottle003a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(10.175, 0, -7.805), angle = Angle(90, 0, 0), size = Vector(1, 1, 1), color = Color(255, 0, 254, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name11+++"] = { type = "Model", model = "models/props_junk/garbage_glassbottle003a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(10.498, -3.951, -7.948), angle = Angle(90, 0, 0), size = Vector(1, 1, 1), color = Color(11, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name11++++"] = { type = "Model", model = "models/props_junk/garbage_glassbottle003a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(11.315, -3.809, -3.093), angle = Angle(90, 0, 0), size = Vector(1, 1, 1), color = Color(255, 234, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name11+++++"] = { type = "Model", model = "models/props_junk/garbage_glassbottle003a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(11.06, 3.986, -3.439), angle = Angle(90, 0, 0), size = Vector(1, 1, 1), color = Color(0, 255, 2, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name11++++++"] = { type = "Model", model = "models/props_junk/garbage_glassbottle003a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(10.532, 3.909, -7.629), angle = Angle(90, 0, 0), size = Vector(1, 1, 1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1falash+_c"] = { type = "Model", model = "models/hunter/tubes/tube4x4x2to2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "falash_c", pos = Vector(0, 0, 10.566), angle = Angle(180, 0, 0), size = Vector(0.039, 0.039, 0.049), color = Color(2, 255, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = true, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["1falash+_c_c"] = { type = "Model", model = "models/hunter/tubes/tube4x4x2to2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "falash_c_c", pos = Vector(0, 0, 10.566), angle = Angle(180, 0, 0), size = Vector(0.039, 0.039, 0.049), color = Color(2, 255, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = true, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["1falash+_c_c_c"] = { type = "Model", model = "models/hunter/tubes/tube4x4x2to2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "falash_c_c_c", pos = Vector(0, 0, 10.566), angle = Angle(180, 0, 0), size = Vector(0.039, 0.039, 0.049), color = Color(2, 255, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = true, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["1falash1_c"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1falash_c", pos = Vector(0, 0, -2.3), angle = Angle(0, 0, 0), size = Vector(0.08, 0.08, 0.08), color = Color(255, 0, 0, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["1falash1_c_c"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1falash_c_c", pos = Vector(0, 0, -2.3), angle = Angle(0, 0, 0), size = Vector(0.08, 0.08, 0.08), color = Color(207, 0, 255, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["1falash1_c_c_c"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1falash_c_c_c", pos = Vector(0, 0, -2.3), angle = Angle(0, 0, 0), size = Vector(0.08, 0.08, 0.08), color = Color(0, 255, 66, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["1falash_c"] = { type = "Model", model = "models/hunter/tubes/tube4x4x2to2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "falash_c", pos = Vector(0, 0, 10.566), angle = Angle(180, 0, 0), size = Vector(0.04, 0.04, 0.05), color = Color(255, 0, 0, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["1falash_c_c"] = { type = "Model", model = "models/hunter/tubes/tube4x4x2to2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "falash_c_c", pos = Vector(0, 0, 10.566), angle = Angle(180, 0, 0), size = Vector(0.04, 0.04, 0.05), color = Color(223, 0, 255, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["1falash_c_c_c"] = { type = "Model", model = "models/hunter/tubes/tube4x4x2to2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "falash_c_c_c", pos = Vector(0, 0, 10.566), angle = Angle(180, 0, 0), size = Vector(0.04, 0.04, 0.05), color = Color(2, 255, 0, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props_lab/crematorcase.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(0.091, 7.364, -1.578), angle = Angle(-92.363, -121.506, -116.541), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["falash_c"] = { type = "Model", model = "models/hunter/tubes/tube1x1x2.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(5.252, -3.524, 4.937), angle = Angle(-27.112, 40.6, 107.819), size = Vector(0.075, 0.075, 0.1), color = Color(255, 0, 0, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["falash_c_c"] = { type = "Model", model = "models/hunter/tubes/tube1x1x2.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(3.77, 2.211, -3.579), angle = Angle(-47.662, 24.366, 113.806), size = Vector(0.075, 0.075, 0.1), color = Color(248, 0, 255, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["falash_c_c_c"] = { type = "Model", model = "models/hunter/tubes/tube1x1x2.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(5.433, -0.54, -0.926), angle = Angle(-27.112, 40.6, 107.819), size = Vector(0.075, 0.075, 0.1), color = Color(0, 255, 8, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["main"] = { type = "Model", model = "models/hunter/tubes/tube1x1x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.835, 1.863, -4.992), angle = Angle(0, 0, 0), size = Vector(0.075, 0.075, 0.1), color = Color(0, 255, 8, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["main1"] = { type = "Model", model = "models/hunter/tubes/tube4x4x2to2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "main", pos = Vector(0, 0, 10.566), angle = Angle(180, 0, 0), size = Vector(0.04, 0.04, 0.05), color = Color(2, 255, 0, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["main2"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "main1", pos = Vector(0, 0, -2.3), angle = Angle(0, 0, 0), size = Vector(0.08, 0.08, 0.08), color = Color(0, 255, 66, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["main3"] = { type = "Model", model = "models/hunter/tubes/tube4x4x2to2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "main", pos = Vector(0, 0, 10.566), angle = Angle(180, 0, 0), size = Vector(0.039, 0.039, 0.049), color = Color(2, 255, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = true, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} }
}



SWEP.Primary.Ammo        = "none"
SWEP.Primary.Automatic   = false
SWEP.Secondary.Ammo      = "none"
SWEP.Secondary.Automatic = false
SWEP.DrawHUD = false

-- =========================================================
-- НАСТРОЙКИ
-- =========================================================
SWEP.MaxFlasks       = 5
SWEP.BrewTime        = 3.25
SWEP.ReworkRefund    = 2.75

SWEP.MaxChargeTime   = 1.5
SWEP.BaseSpeed       = 600
SWEP.MaxSpeed        = 2600
SWEP.BaseGravity     = 1.0
SWEP.MaxGravity      = 0.15

SWEP.BaseImpactDamage = 12

-- =========================================================
-- ХЕЛПЕРЫ (объявлены ДО использования)
-- =========================================================
local function PickRandomFlask(types)
    if not types or #types == 0 then return nil end
    return types[math.random(#types)]
end

-- =========================================================
-- СИСТЕМА ЭФФЕКТОВ A / B
-- =========================================================
local BURST_POWER_MULT    = 2.0
local BURST_DURATION_MULT = 2.0
local POOL_POWER_MULT     = 0.5
local POOL_DURATION_MULT  = 1.0
local POOL_REFRESH_TIME   = 0.5

-- =========================================================
-- A-эффекты
-- =========================================================
local EFFECT_A = {
    ["burn"] = {
        name = "Burn",
        color = Color(255, 120, 40),
        tickInterval = 0.25,
        tickDamage   = 2,
        duration     = 5.0,
        apply = function(ent, owner, powerMult, durMult)
            local dur = 5.0 * durMult
            local dmgPerTick = 2 * powerMult
            local timerName = "Flask_A_Burn_" .. ent:EntIndex() .. "_" .. tostring(math.random(1, 99999))
            local ticks = math.max(1, math.floor(dur / 0.25))
            timer.Create(timerName, 0.25, ticks, function()
                if not IsValid(ent) or not ent.Health or ent:Health() <= 0 then return end
                local d = DamageInfo()
                d:SetDamage(dmgPerTick)
                d:SetAttacker(IsValid(owner) and owner or game.GetWorld())
                d:SetInflictor(game.GetWorld())
                d:SetDamageType(DMG_BURN)
                if LOTB_SetDamageType then LOTB_SetDamageType(d, LOTB_DAMAGE_TYPES.MAGICAL) end
                d:SetDamagePosition(ent:WorldSpaceCenter())
                ent:TakeDamageInfo(d)
                local e = EffectData()
                e:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                e:SetNormal(VectorRand():GetNormalized())
                e:SetScale(8)
                util.Effect("Fireball", e, true, true)
            end)
        end,
    },
    ["poison"] = {
        name = "Poison",
        color = Color(120, 220, 90),
        tickInterval = 1.0,
        tickDamage   = 10,
        duration     = 10.0,
        apply = function(ent, owner, powerMult, durMult)
            local dur = 10.0 * durMult
            local dmgPerTick = 10 * powerMult
            local timerName = "Flask_A_Poison_" .. ent:EntIndex() .. "_" .. tostring(math.random(1, 99999))
            timer.Create(timerName, 1.0, math.max(1, math.floor(dur)), function()
                if not IsValid(ent) or not ent.Health or ent:Health() <= 0 then return end
                local d = DamageInfo()
                d:SetDamage(dmgPerTick)
                d:SetAttacker(IsValid(owner) and owner or game.GetWorld())
                d:SetInflictor(game.GetWorld())
                d:SetDamageType(DMG_POISON)
                if LOTB_SetDamageType then LOTB_SetDamageType(d, LOTB_DAMAGE_TYPES.MAGICAL) end
                ent:TakeDamageInfo(d)
            end)
        end,
    },
    ["lift"] = {
        name = "Lift",
        color = Color(200, 200, 255),
        duration = 0,
        apply = function(ent, owner, powerMult, durMult)
            if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
                local up = 400 * powerMult
                ent:SetVelocity(Vector(0, 0, up))
            end
        end,
    },
    ["disease"] = {
        name = "Disease",
        color = Color(150, 180, 60),
        duration = 12.0,
        apply = function(ent, owner, powerMult, durMult)
            local dur = 12.0 * durMult
            local selfDmg = 2 * powerMult
            local aoeDmg  = 10 * powerMult
            local timerName = "Flask_A_Disease_" .. ent:EntIndex() .. "_" .. tostring(math.random(1, 99999))
            timer.Create(timerName, 1.0, math.max(1, math.floor(dur)), function()
                if not IsValid(ent) or not ent.Health or ent:Health() <= 0 then return end

                local d = DamageInfo()
                d:SetDamage(selfDmg)
                d:SetAttacker(IsValid(owner) and owner or game.GetWorld())
                d:SetInflictor(game.GetWorld())
                d:SetDamageType(DMG_POISON)
                if LOTB_SetDamageType then LOTB_SetDamageType(d, LOTB_DAMAGE_TYPES.MAGICAL) end
                ent:TakeDamageInfo(d)

                for _, other in ipairs(ents.FindInSphere(ent:WorldSpaceCenter(), 150)) do
                    if other == ent then continue end
                    if not IsValid(other) then continue end
                    if not (other:IsPlayer() or other:IsNPC() or other:IsNextBot()) then continue end
                    if not other.Health or other:Health() <= 0 then continue end

                    local od = DamageInfo()
                    od:SetDamage(aoeDmg)
                    od:SetAttacker(IsValid(owner) and owner or game.GetWorld())
                    od:SetInflictor(game.GetWorld())
                    od:SetDamageType(DMG_POISON)
                    if LOTB_SetDamageType then LOTB_SetDamageType(od, LOTB_DAMAGE_TYPES.MAGICAL) end
                    other:TakeDamageInfo(od)
                end
            end)
        end,
    },
    ["delayed_poison"] = {
        name = "Delayed Poison",
        color = Color(90, 60, 120),
        duration = 8.0,
        apply = function(ent, owner, powerMult, durMult)
            local dur = 8.0 * durMult
            local dmg = 80 * powerMult
            local timerName = "Flask_A_DelayedPoison_" .. ent:EntIndex() .. "_" .. tostring(math.random(1, 99999))
            timer.Simple(dur, function()
                if not IsValid(ent) or not ent.Health or ent:Health() <= 0 then return end
                local d = DamageInfo()
                d:SetDamage(dmg)
                d:SetAttacker(IsValid(owner) and owner or game.GetWorld())
                d:SetInflictor(game.GetWorld())
                d:SetDamageType(DMG_POISON)
                if LOTB_SetDamageType then LOTB_SetDamageType(d, LOTB_DAMAGE_TYPES.MAGICAL) end
                ent:TakeDamageInfo(d)

                local e = EffectData()
                e:SetOrigin(ent:WorldSpaceCenter())
                e:SetScale(4)
                util.Effect("cball_explode", e, true, true)
            end)
        end,
    },
}

-- =========================================================
-- B-эффекты
-- =========================================================
local EFFECT_B = {
    ["blind"] = {
        name = "Blindness",
        color = Color(80, 80, 80),
        duration = 3.0,
        apply = function(ent, owner, powerMult, durMult)
            if not ent:IsPlayer() then return end
            local dur = 3.0 * durMult
            ent:SetNWFloat("Flask_BlindUntil", CurTime() + dur)
        end,
    },
    ["slow"] = {
        name = "Slow",
        color = Color(120, 160, 220),
        duration = 3.0,
        apply = function(ent, owner, powerMult, durMult)
            if not (ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot()) then return end
            local dur = 3.0 * durMult
            local factor = math.max(0.1, 1.0 - 0.5 * powerMult)
            if not ent._flaskOrigSpeed then
                if ent:IsPlayer() then
                    ent._flaskOrigSpeed = { walk = ent:GetWalkSpeed(), run = ent:GetRunSpeed() }
                end
            end
            if ent:IsPlayer() then
                ent:SetWalkSpeed(ent._flaskOrigSpeed.walk * factor)
                ent:SetRunSpeed(ent._flaskOrigSpeed.run * factor)
            end
            local timerName = "Flask_B_Slow_" .. ent:EntIndex()
            timer.Remove(timerName)
            timer.Create(timerName, dur, 1, function()
                if not IsValid(ent) then return end
                if ent:IsPlayer() and ent._flaskOrigSpeed then
                    ent:SetWalkSpeed(ent._flaskOrigSpeed.walk)
                    ent:SetRunSpeed(ent._flaskOrigSpeed.run)
                    ent._flaskOrigSpeed = nil
                end
            end)
        end,
    },
    ["mana_burn"] = {
        name = "Mana Drain",
        color = Color(160, 80, 220),
        duration = 4.0,
        apply = function(ent, owner, powerMult, durMult)
            if not ent:IsPlayer() then return end
            local dur = 4.0 * durMult
            local perSec = 4 * powerMult
            local timerName = "Flask_B_ManaDrain_" .. ent:EntIndex() .. "_" .. tostring(math.random(1, 99999))
            timer.Create(timerName, 1.0, math.max(1, math.floor(dur)), function()
                if not IsValid(ent) then return end
                local cur = ent:GetAmmoCount("book_mana")
                ent:SetAmmo(math.max(0, cur - perSec), "book_mana")
            end)
        end,
    },
    ["freeze"] = {
        name = "Freeze",
        color = Color(120, 200, 255),
        duration = 1.5,
        apply = function(ent, owner, powerMult, durMult)
            if not (ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot()) then return end
            local dur = 1.5 * durMult

            if AvalancheIce and AvalancheIce.Freeze then
                local oldDur = AvalancheIce.FreezeDuration
                AvalancheIce.FreezeDuration = dur
                AvalancheIce.Freeze(ent)
                AvalancheIce.FreezeDuration = oldDur
            elseif ent:IsPlayer() then
                ent:Freeze(true)
                ent:SetNWBool("Flask_Frozen", true)
                timer.Simple(dur, function()
                    if not IsValid(ent) then return end
                    ent:Freeze(false)
                    ent:SetNWBool("Flask_Frozen", false)
                end)
            end
        end,
    },
    ["ice_stack"] = {
        name = "Ice Stack",
        color = Color(180, 220, 255),
        duration = 0,
        apply = function(ent, owner, powerMult, durMult)
            if not AddDirectFrostStack then return end
            local stacks = 25 * powerMult
            AddDirectFrostStack(ent, stacks)
        end,
    },
    ["leech"] = {
        name = "Blood Leech",
        color = Color(220, 40, 60),
        duration = 0,
        apply = function(ent, owner, powerMult, durMult)
            if not IsValid(owner) or not owner:IsPlayer() then return end
            if not AddBloodLeech then return end
            AddBloodLeech(owner, 8 * powerMult)
        end,
    },
    ["heal"] = {
        name = "Heal",
        color = Color(120, 255, 160),
        duration = 0,
        apply = function(ent, owner, powerMult, durMult)
            if not IsValid(owner) or not owner:IsPlayer() then return end
            local heal = 15 * powerMult
            local newHp = math.min(owner:Health() + heal, owner:GetMaxHealth())
            owner:SetHealth(newHp)
        end,
    },
}

SWEP.EffectA = EFFECT_A
SWEP.EffectB = EFFECT_B
-- =========================================================
-- МАТЕРИАЛЫ ДЛЯ B-ЭФФЕКТОВ (для жидкости main3)
-- =========================================================
SWEP.EffectB_Materials = {
    ["blind"]     = "models/alyx/emptool_glow",
    ["slow"]      = "models/props_combine/stasisfield_beam",
    ["mana_burn"] = "models/props_combine/tprings_globe",
    ["freeze"]    = "models/props_combine/com_shield001a",
    ["ice_stack"] = "models/props_combine/stasisshield_sheet",
    ["leech"]     = "models/props_lab/warp_sheet",
    ["heal"]      = "models/shadertest/shader4",
}
SWEP.BurstPowerMult    = BURST_POWER_MULT
SWEP.BurstDurationMult = BURST_DURATION_MULT
SWEP.PoolPowerMult     = POOL_POWER_MULT
SWEP.PoolDurationMult  = POOL_DURATION_MULT
SWEP.PoolRefreshTime   = POOL_REFRESH_TIME
if SERVER then
    function SWEP:BroadcastVisual(aKey, bKey)
        if not SERVER then return end
        if not IsValid(self:GetOwner()) then return end

        local aCol = Color(180, 180, 180)
        if self.EffectA and self.EffectA[aKey] and self.EffectA[aKey].color then
            aCol = self.EffectA[aKey].color
        end

        local mat = self.EffectB_Materials and self.EffectB_Materials[bKey] or "models/shadertest/shader4"

        net.Start("Flaskmaster_VisualUpdate")
            net.WriteEntity(self:GetOwner())
            net.WriteColor(aCol)
            net.WriteString(mat)
        net.Broadcast()
    end
end
-- =========================================================
-- ПУЛ ЗЕЛИЙ
-- =========================================================
SWEP.FlaskTypes = {
    { id = "fire",   name = "Fire Flask",    color = Color(255, 90, 40, 255),   burst = 24, burstRadius = 100, poolDps = 10, poolRadius = 85, duration = 4.5 },
    { id = "frost",  name = "Frost Flask",   color = Color(120, 200, 255, 255), burst = 18, burstRadius = 100, poolDps = 4,  poolRadius = 85, duration = 4.5 },
    { id = "poison", name = "Poison Flask",  color = Color(120, 220, 90, 255),  burst = 14, burstRadius = 100, poolDps = 8,  poolRadius = 85, duration = 4.5 },
    { id = "heal",   name = "Healing Flask", color = Color(120, 255, 160, 255), burst = 0,  burstRadius = 100, poolDps = 0,  poolRadius = 85, duration = 4.5 },
    { id = "void",   name = "Void Flask",    color = Color(160, 80, 220, 255),  burst = 20, burstRadius = 100, poolDps = 6,  poolRadius = 85, duration = 4.5 },
}

-- =========================================================
-- РАНДОМНЫЙ ВЫБОР A + B
-- =========================================================
local EFFECT_A_KEYS = { "burn", "poison", "lift", "disease", "delayed_poison" }
local EFFECT_B_KEYS = { "blind", "slow", "mana_burn", "freeze", "ice_stack", "leech", "heal" }

function SWEP:RollRandomEffects()
    local aKey = EFFECT_A_KEYS[math.random(#EFFECT_A_KEYS)]
    local bKey = EFFECT_B_KEYS[math.random(#EFFECT_B_KEYS)]
    return aKey, bKey
end

-- =========================================================
-- INITIALIZE
-- =========================================================
function SWEP:Initialize()
    self.BaseClass.Initialize(self)

    self._charging    = false
    self._chargeStart = 0

    if SERVER then
        self:SetNWInt("FlaskCount", 0)
        self:SetNWFloat("NextBrewAt", 0)
        self:SetNWFloat("Charge", 0)
        self:SetNWString("FlaskQueue", "")

        self:RefillStartingFlask()
    end
end

-- =========================================================
-- ОЧЕРЕДЬ
-- =========================================================
function SWEP:RefillStartingFlask()
    if not SERVER then return end

    local flask = PickRandomFlask(self.FlaskTypes)
    if not flask then return end
    local aKey, bKey = self:RollRandomEffects()

    self:SetNWString("FlaskQueue", flask.id .. "|" .. aKey .. "|" .. bKey)
    self:SetNWInt("FlaskCount", 1)
    self:SetNWFloat("NextBrewAt", CurTime() + self.BrewTime)

    self:ApplyQueueToClient()
end

function SWEP:TryBrewOne()
    if not SERVER then return end
    if self:GetNWInt("FlaskCount", 0) >= self.MaxFlasks then return false end

    local flask = PickRandomFlask(self.FlaskTypes)
    if not flask then return false end
    local aKey, bKey = self:RollRandomEffects()

    self:PushFlaskToQueue(flask.id .. "|" .. aKey .. "|" .. bKey)

    -- Звук готовности новой фляги
    local ply = self:GetOwner()
    if IsValid(ply) then
    ply:EmitSound("menus/bubble" .. math.random(1, 4) .. ".ogg", 100, 100)
    end

    return true
end

function SWEP:PopFlaskFromQueue()
    local queueStr = self:GetNWString("FlaskQueue", "")
    if queueStr == "" then return nil end

    local first, rest = string.match(queueStr, "^([^,]+),?(.*)$")
    self:SetNWString("FlaskQueue", rest or "")

    local count = math.max(0, self:GetNWInt("FlaskCount", 0) - 1)
    self:SetNWInt("FlaskCount", count)

    self:ApplyQueueToClient()

    local flaskId, aKey, bKey = string.match(first or "", "^([^|]+)|([^|]+)|(.+)$")
    if not flaskId then return nil end

    local flask = self:GetFlaskDefById(flaskId)
    if not flask then return nil end

    return {
        flask = flask,
        aKey  = aKey,
        bKey  = bKey,
    }
end

function SWEP:PushFlaskToQueue(flaskEntry)
    local queueStr = self:GetNWString("FlaskQueue", "")
    if queueStr == "" then
        self:SetNWString("FlaskQueue", flaskEntry)
    else
        self:SetNWString("FlaskQueue", queueStr .. "," .. flaskEntry)
    end
    self:SetNWInt("FlaskCount", self:GetNWInt("FlaskCount", 0) + 1)
    self:ApplyQueueToClient()
end

function SWEP:ApplyQueueToClient()
    if not SERVER then return end
    if not IsValid(self:GetOwner()) then return end

    local queueStr = self:GetNWString("FlaskQueue", "")
    local first = string.match(queueStr, "^([^,]+)") or ""
    local flaskId, aKey, bKey = string.match(first, "^([^|]+)|([^|]+)|(.+)$")

    if not flaskId then
        self:SetNWString("FlaskName", "")
        self:SetNWString("FlaskAName", "")
        self:SetNWString("FlaskBName", "")
        self:SetNWString("FlaskColorR", "180")
        self:SetNWString("FlaskColorG", "180")
        self:SetNWString("FlaskColorB", "180")
        return
    end

    local def  = self:GetFlaskDefById(flaskId)
    local aDef = self.EffectA and self.EffectA[aKey]
    local bDef = self.EffectB and self.EffectB[bKey]

    if def then
        self:SetNWString("FlaskColorR", tostring(def.color.r))
        self:SetNWString("FlaskColorG", tostring(def.color.g))
        self:SetNWString("FlaskColorB", tostring(def.color.b))
        self:SetNWString("FlaskName", def.name)
    else
        self:SetNWString("FlaskName", "")
    end

    self:SetNWString("FlaskAName", aDef and aDef.name or "")
    self:SetNWString("FlaskBName", bDef and bDef.name or "")

    -- Сохраняем aKey/bKey в NWString — клиент сам применит визуал
    -- (это надёжнее net-пакета: сработает и при повторном Deploy)
    self:SetNWString("CurrentAKey", aKey or "")
    self:SetNWString("CurrentBKey", bKey or "")

    -- Визуал фляги: цвет колбы от A, материал жидкости от B
    self:BroadcastVisual(aKey, bKey)
end


function SWEP:GetFlaskDefById(id)
    if not id then return nil end
    for _, def in ipairs(self.FlaskTypes) do
        if def.id == id then return def end
    end
    return nil
end

function SWEP:GetCurrentFlask()
    local queueStr = self:GetNWString("FlaskQueue", "")
    if queueStr == "" then return nil end
    local first = string.match(queueStr, "^([^,]+)")
    if not first then return nil end
    local flaskId = string.match(first, "^([^|]+)")
    return self:GetFlaskDefById(flaskId)
end

-- =========================================================
-- HOLSTER / REMOVE
-- =========================================================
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
-- LMB — заряжаемый бросок
-- =========================================================
function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if not IsFirstTimePredicted() then return end

    if self._charging then return end

    if self:GetNWInt("FlaskCount", 0) <= 0 then
        ply:EmitSound("buttons/button10.wav", 50, 70)
        return
    end

    self._charging    = true
    self._chargeStart = CurTime()
    self:SetNextPrimaryFire(CurTime() + 0.1)
end

function SWEP:FireCharged(ply)
    local flaskPack = self:PopFlaskFromQueue()
    if not flaskPack then return end

    local charge  = math.Clamp((CurTime() - self._chargeStart) / self.MaxChargeTime, 0, 1)
    local speed   = self.BaseSpeed   + (self.MaxSpeed   - self.BaseSpeed)   * charge
    local gravity = self.BaseGravity + (self.MaxGravity - self.BaseGravity) * charge

    self:SendWeaponAnim(ACT_VM_HITCENTER)
    self.Owner:SetAnimation(PLAYER_ATTACK1)
		self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav",100,math.random(80, 120))


    if SERVER then
        self:SpawnFlask(ply, flaskPack, speed, gravity, charge, false)
    end
end

-- =========================================================
-- RMB — кинуть под себя
-- =========================================================
function SWEP:SecondaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if not IsFirstTimePredicted() then return end
    if not SERVER then return end

    if CurTime() < self:GetNextSecondaryFire() then return end
    self:SetNextSecondaryFire(CurTime() + 0.6)

    if self:GetNWInt("FlaskCount", 0) <= 0 then
        ply:EmitSound("buttons/button10.wav", 70, 70)
        return
    end

    local flaskPack = self:PopFlaskFromQueue()
    if not flaskPack then return end

    self:SendWeaponAnim(ACT_VM_MISSCENTER)
    self.Owner:SetAnimation(PLAYER_ATTACK1)
		self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 90, 120)

    self:SpawnFlask(ply, flaskPack, 0, 0, 0, true)
end

-- =========================================================
-- СПАВН СНАРЯДА
-- =========================================================
function SWEP:SpawnFlask(ply, flaskPack, speed, gravity, charge, groundMode)
    local proj = ents.Create("ent_book_flask_projectile")
    if not IsValid(proj) then return end

    local startPos
    if groundMode then
        startPos = ply:GetPos() + Vector(0, 0, 4)
    else
        startPos = ply:GetShootPos() + ply:GetAimVector() * 16
    end

    proj:SetPos(startPos)
    proj:SetAngles(ply:EyeAngles())

    proj.FlaskData        = flaskPack.flask
    proj.EffectAKey       = flaskPack.aKey
    proj.EffectBKey       = flaskPack.bKey
    proj.OwnerPlayer      = ply
    proj.WeaponRef        = self
    proj.Speed            = speed
    proj.Gravity          = gravity
    proj.Charge           = charge
    proj.Direction        = groundMode and Vector(0, 0, -1) or ply:GetAimVector()
    proj.BaseImpactDamage = self.BaseImpactDamage
    proj.GroundMode       = groundMode

    proj:Spawn()
    proj:Activate()
end

-- =========================================================
-- THINK
-- =========================================================
function SWEP:Think()
    local ply = self:GetOwner()

    if IsValid(ply) and IsValid(ply:GetViewModel()) then
        self.BaseClass.Think(self)
    end

    -- =========================================================
    -- БРОЙЛЕР
    -- =========================================================
    if SERVER then
        local count  = self:GetNWInt("FlaskCount", 0)
        local nextAt = self:GetNWFloat("NextBrewAt", 0)

        if count < self.MaxFlasks then
            if nextAt <= 0 then
                self:SetNWFloat("NextBrewAt", CurTime() + self.BrewTime)
            elseif CurTime() >= nextAt then
                if self:TryBrewOne() then
                    self:SetNWFloat("NextBrewAt", CurTime() + self.BrewTime)
                else
                    self:SetNWFloat("NextBrewAt", CurTime() + 0.5)
                end
            end
        else
            self:SetNWFloat("NextBrewAt", 0)
        end
    end

    -- =========================================================
    -- ЗАРЯД
    -- =========================================================
    if not self._charging then return end
    if not IsValid(ply) then
        self._charging = false
        if SERVER then self:SetNWFloat("Charge", 0) end
        return
    end

    local holding = ply:KeyDown(IN_ATTACK)
    if not holding then
        self:FireCharged(ply)
        self._charging = false
        if SERVER then self:SetNWFloat("Charge", 0) end
        return
    end

    local charge = math.Clamp((CurTime() - self._chargeStart) / self.MaxChargeTime, 0, 1)
    if SERVER then self:SetNWFloat("Charge", charge) end
end

-- =========================================================
-- CLIENT: применяем визуал по NWString в Think
-- (сработает и при первом Deploy, и после свапа, и при заходе)
-- =========================================================
if CLIENT then
    function SWEP:ClientThink_Visual()
        if not self.VElements then return end

        local aKey = self:GetNWString("CurrentAKey", "")
        local bKey = self:GetNWString("CurrentBKey", "")

        if aKey == "" then return end

        local aCol = Color(180, 180, 180)
        if self.EffectA and self.EffectA[aKey] and self.EffectA[aKey].color then
            aCol = self.EffectA[aKey].color
        end

        local mat = self.EffectB_Materials and self.EffectB_Materials[bKey] or "models/shadertest/shader4"

        ApplyFlaskVisual(self, aCol, mat)
    end

    -- Вызываем каждый кадр (кэш в ApplyFlaskVisual не даст спамить)
    hook.Add("Think", "Flaskmaster_ClientVisual", function()
        for _, ply in ipairs(player.GetAll()) do
            local wep = ply:GetActiveWeapon()
            if IsValid(wep) and wep:GetClass() == "weapon_book_flaskmaster" then
                if wep.ClientThink_Visual then wep:ClientThink_Visual() end
            end
        end
    end)
end

-- =========================================================
-- R — ПЕРЕРАБОТКА
-- =========================================================
function SWEP:Reload()
    if not SERVER then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if self:GetNWInt("FlaskCount", 0) <= 0 then return end

    -- =========================================================
    -- КД на переработку (анти-спам R)
    -- =========================================================
    local now = CurTime()
    if now < (self._nextReworkAt or 0) then return end
    self._nextReworkAt = now + 0.5

    self:PopFlaskFromQueue()

    local nextAt = self:GetNWFloat("NextBrewAt", 0)
    if nextAt > 0 then
        local newAt = nextAt - self.ReworkRefund
        if newAt <= CurTime() then
            newAt = CurTime()
        end
        self:SetNWFloat("NextBrewAt", newAt)
    end
    self:SendWeaponAnim(ACT_VM_DRAW)
    self.Owner:SetAnimation(PLAYER_ATTACK1)
		self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    ply:EmitSound("menus/crystal.ogg", 100, 100)

end

-- =========================================================
-- КЛИЕНТ: HUD
-- =========================================================
if CLIENT then

    -- =========================================================
    -- ШРИФТЫ (в стиле cl_hud.lua)
    -- =========================================================
    surface.CreateFont("FlaskHUD_Value", { font = "Segoe UI", size = 18, weight = 900, antialias = true })
    surface.CreateFont("FlaskHUD_Label", { font = "Segoe UI", size = 12, weight = 800, antialias = true })
    surface.CreateFont("FlaskHUD_Small", { font = "Segoe UI", size = 11, weight = 700, antialias = true })
    surface.CreateFont("FlaskHUD_Effects", { font = "Segoe UI", size = 16, weight = 900, antialias = true })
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
        dim         = Color(150, 150, 160, 220),
        hpGreen     = Color(90, 200, 90, 255),
        gold        = Color(255, 220, 120, 255),
    }

    -- =========================================================
    -- ВИЗУАЛ ФЛЯГИ (оставляем как есть — не трогаем)
    -- =========================================================
    local DEFAULT_LIQUID_MAT = "models/shadertest/shader4"
    local flaskVisualCache = setmetatable({}, { __mode = "k" })

    local function ApplyFlaskVisual(wep, col, mat)
        if not IsValid(wep) then return end
        if not wep.VElements then return end

        local cache = flaskVisualCache[wep]
        if cache and cache.col == col and cache.mat == mat then return end
        flaskVisualCache[wep] = { col = col, mat = mat }

        for _, name in ipairs({ "main", "main1", "main2" }) do
            local el = wep.VElements[name]
            if not el then continue end

            local oldAlpha = (el.color and el.color.a) or 255
            el.color = Color(col.r, col.g, col.b, oldAlpha)

            if IsValid(el.modelEnt) then
                el.modelEnt:SetColor(el.color)
                el.modelEnt:SetRenderMode(RENDERMODE_TRANSCOLOR)
            end
        end

        local liquid = wep.VElements["main3"]
        if liquid then
            liquid.material = mat or DEFAULT_LIQUID_MAT
            if IsValid(liquid.modelEnt) then
                liquid.modelEnt:SetMaterial(liquid.material)
            end
        end
    end

    local function ApplyVisualFromNetString(wep)
        if not IsValid(wep) then return end
        if not wep.VElements then return end

        local aKey = wep:GetNWString("CurrentAKey", "")
        local bKey = wep:GetNWString("CurrentBKey", "")
        if aKey == "" then return end

        local aCol = Color(180, 180, 180)
        if wep.EffectA and wep.EffectA[aKey] and wep.EffectA[aKey].color then
            aCol = wep.EffectA[aKey].color
        end

        local mat = (wep.EffectB_Materials and wep.EffectB_Materials[bKey]) or DEFAULT_LIQUID_MAT

        ApplyFlaskVisual(wep, aCol, mat)
    end

    net.Receive("Flaskmaster_VisualUpdate", function()
        local owner = net.ReadEntity()
        local col   = net.ReadColor()
        local mat   = net.ReadString()

        if not IsValid(owner) then return end

        for _, wep in ipairs(owner:GetWeapons()) do
            if not IsValid(wep) then continue end
            if wep:GetClass() ~= "weapon_book_flaskmaster" then continue end
            if not wep.VElements then continue end
            ApplyFlaskVisual(wep, col, mat)
        end

        timer.Simple(0.2, function()
            if not IsValid(owner) then return end
            for _, wep in ipairs(owner:GetWeapons()) do
                if not IsValid(wep) then continue end
                if wep:GetClass() ~= "weapon_book_flaskmaster" then continue end
                if not wep.VElements then continue end
                ApplyFlaskVisual(wep, col, mat)
            end
        end)
    end)

    function SWEP:ClientThink_Visual()
        ApplyVisualFromNetString(self)
    end

    hook.Add("Think", "Flaskmaster_ClientVisual", function()
        for _, ply in ipairs(player.GetAll()) do
            if not IsValid(ply) then continue end
            local wep = ply:GetActiveWeapon()
            if not IsValid(wep) then continue end
            if wep:GetClass() ~= "weapon_book_flaskmaster" then continue end
            ApplyVisualFromNetString(wep)
        end
    end)

    -- =========================================================
    -- ХЕЛПЕРЫ РИСОВАНИЯ (в стиле cl_hud.lua)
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

    local function DrawBarLabel(color, text, x, y)
        draw.SimpleTextOutlined(
            text, "FlaskHUD_Label",
            x + 9, y - 9, color,
            TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER,
            1, Color(0, 0, 0, 255)
        )
    end

    local function DrawBarValue(x, y, w, h, text, font)
        draw.SimpleText(
            text, font or "FlaskHUD_Value",
            x + w / 2, y + h / 2 + 1, THEME.value,
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
        )
    end

    -- =========================================================
    -- HUD
    -- =========================================================
    local PANEL_W  = 270
    local BAR_H    = 18
    local GAP      = 22
    local PAD      = 20
    local SLOT_H   = 44

    hook.Add("HUDPaint", "FlaskMaster_HUD", function()
        local ply = LocalPlayer()
        if not IsValid(ply) or not ply:Alive() then return end
        if ply:GetNWBool("InLobby", false) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_flaskmaster" then return end

        local X = ScrW() - PAD - PANEL_W
        local yBottom = ScrH() - PAD

        -- =====================================================
        -- РАСКЛАДКА СНИЗУ ВВЕРХ
        -- =====================================================
        local y = yBottom

        -- Таймер бройлера (полоска 6px)
        local count    = wep:GetNWInt("FlaskCount", 0)
        local maxFlask = wep.MaxFlasks or 5
        local nextAt   = wep:GetNWFloat("NextBrewAt", 0)
        local brewTime = wep.BrewTime or 3.5

        local brewH = 6
        local brewY = y - brewH
        draw.RoundedBox(2, X - 1, brewY - 1, PANEL_W + 2, brewH + 2, Color(35, 40, 45))
        draw.RoundedBox(1, X + 1, brewY + 1, PANEL_W - 2, brewH - 2, Color(18, 20, 22))

        if count < maxFlask and nextAt > 0 then
            local left = math.max(0, nextAt - CurTime())
            local frac = 1 - math.Clamp(left / brewTime, 0, 1)
            draw.RoundedBox(1, X + 2, brewY + 2, (PANEL_W - 4) * frac, brewH - 4, Color(120, 200, 120))
            draw.SimpleTextOutlined(
                string.format("BREWING  %.1fs", left),
                "FlaskHUD_Small",
                X, brewY - 10,
                Color(180, 220, 180),
                TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP,
                1, Color(0, 0, 0, 255)
            )
        elseif count >= maxFlask then
            draw.SimpleTextOutlined(
                "FULL — RMB: drop at feet, R: rework",
                "FlaskHUD_Small",
                X, brewY - 10,
                THEME.dim,
                TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP,
                1, Color(0, 0, 0, 255)
            )
        end

        y = brewY - 14

        -- =====================================================
        -- СЛОТЫ (5 квадратов)
        -- =====================================================
        local slotGap = 4
        local slotW   = (PANEL_W - slotGap * (maxFlask - 1)) / maxFlask

        local queueStr = wep:GetNWString("FlaskQueue", "")
        local queue = {}
        for entry in string.gmatch(queueStr .. ",", "([^,]*),") do
            if entry ~= "" then queue[#queue + 1] = entry end
        end

        local slotsY = y - SLOT_H
        for i = 1, maxFlask do
            local sx = X + (i - 1) * (slotW + slotGap)
            local sy = slotsY

            local entry  = queue[i]
            local filled = (entry ~= nil)
            local col    = Color(30, 32, 36)

            if filled then
                local _, aKey = string.match(entry, "^([^|]+)|([^|]+)")
                if aKey and wep.EffectA and wep.EffectA[aKey] then
                    col = wep.EffectA[aKey].color
                end
            end

            draw.RoundedBox(3, sx - 1, sy - 1, slotW + 2, SLOT_H + 2, Color(0, 0, 0, 200))
            draw.RoundedBox(2, sx, sy, slotW, SLOT_H, filled and col or Color(30, 32, 36))

            -- верхняя полоска как у HP
            surface.SetDrawColor(THEME.cornerTop)
            surface.DrawRect(sx, sy, slotW, 1)

            if filled then
                draw.SimpleTextOutlined(
                    tostring(i),
                    "FlaskHUD_Small",
                    sx + slotW / 2, sy + SLOT_H / 2,
                    Color(255, 255, 255, 230),
                    TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER,
                    1, Color(0, 0, 0, 255)
                )
            else
                draw.SimpleTextOutlined(
                    tostring(i),
                    "FlaskHUD_Small",
                    sx + slotW / 2, sy + SLOT_H / 2,
                    THEME.dim,
                    TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER,
                    1, Color(0, 0, 0, 255)
                )
            end

            if filled and i == 1 then
                local pulse = 0.6 + 0.4 * math.sin(CurTime() * 6)
                surface.SetDrawColor(255, 255, 255, math.floor(180 * pulse))
                surface.DrawOutlinedRect(sx - 2, sy - 2, slotW + 4, SLOT_H + 4, 2)
            end
        end

        y = slotsY - GAP

        -- =====================================================
        -- ЗАРЯД (полоска, как HP/armor)
        -- =====================================================
        local charge = wep:GetNWFloat("Charge", 0)

        DrawBarFrame(X, y, PANEL_W, BAR_H)

        local col
        if charge >= 1 then col = Color(255, 220, 80, 245)
        elseif charge >= 0.5 then col = Color(255, 180, 60, 245)
        else col = Color(255, 140, 40, 245) end

        local topCol = Color(col.r + 20, col.g + 20, col.b + 20, 180)
        local botCol = Color(math.max(0, col.r - 60), math.max(0, col.g - 60), math.max(0, col.b - 60), 170)

        DrawBarFill(X, y, PANEL_W, BAR_H, charge, col, topCol, botCol)
        DrawBarCorners(X, y, PANEL_W, BAR_H)
        DrawBarLabel(Color(255, 200, 120, 255), "CHARGE", X, y)
        DrawBarValue(X, y, PANEL_W, BAR_H, string.format("%d%%", math.floor(charge * 100)))

        y = y - BAR_H - 16

        -- =====================================================
        -- ТЕКУЩАЯ ФЛЯГА (название + A/B) — ВЫШЕ CHARGE
        -- =====================================================
        local flaskName = wep:GetNWString("FlaskName", "")
        local aName     = wep:GetNWString("FlaskAName", "")
        local bName     = wep:GetNWString("FlaskBName", "")

        local title = flaskName ~= "" and flaskName or "— empty —"
        draw.SimpleTextOutlined(
            title,
            "FlaskHUD_Value",
            X + PANEL_W / 2, y,
            THEME.value,
            TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM,
            1, Color(0, 0, 0, 255)
        )

        -- =====================================================
        -- ЭФФЕКТЫ (A/B) — БОЛЬШИЕ, БЕЛЫЕ, ВЫШЕ ВСЕГО
        -- =====================================================
        if aName ~= "" or bName ~= "" then
            local effText = ""
            if aName ~= "" then effText = "A: " .. aName end
            if bName ~= "" then
                if effText ~= "" then effText = effText .. "   " end
                effText = effText .. "B: " .. bName
            end

            draw.SimpleTextOutlined(
                effText,
                "FlaskHUD_Effects",
                X + PANEL_W / 2, y - 22,
                Color(255, 255, 255, 255),
                TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM,
                2, Color(0, 0, 0, 255)
            )
        end

        y = y - 44
    end)
end
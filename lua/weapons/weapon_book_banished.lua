AddCSLuaFile()
AddCSLuaFile("shared_pact_registry.lua")
AddCSLuaFile("shared_pact_core.lua")
AddCSLuaFile("shared_cancel_functions.lua")
include("shared_pact_registry.lua")
include("shared_pact_core.lua")
include("shared_cancel_functions.lua")

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(38, 38, 38, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.213, 0.035, 0.859), angle = Angle(47.547, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(250, 92, 92, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(38, 38, 38, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.213, 0.035, 0.859), angle = Angle(47.547, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(250, 92, 92, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}




SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Banished Pact"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Costs 48 mana. Doesn't provide mana. Activate to begin charging Banished Pact for 3 seconds. After fully charged you turn into the Banished Tyrant. Fatal."

SWEP.SubCategory = "Morphs"

SWEP.Primary.DefaultClip 	= 0
SWEP.AmmoType = "book_mana" 
SWEP.ManaCost = 48
SWEP.ReadSound = "npc/fast_zombie/idle3.wav"
SWEP.Cooldown = 130

SWEP.NextUseTime = 0


local PACT_ID   = "banished"
local VISION_DURATION = 120

if SERVER then
    PACT.Register({
        id           = PACT_ID,
        activeVar    = "GrimActiveBani",
        weakVar      = "BNWeak",
        displayName  = "Banished Tyrant",
        model        = "models/player/soldier_stripped.mdl",
        health       = 450,
        armor        = 150,
        walkMul      = 1.2,
        runMul       = 1.2,
        jumpMul      = 1.2,
        weapons      = {
            "weapon_book_skull_banished",
            "weapon_book_skeletal_ritual_banished",
            "weapon_book_impending_doom_banished",
            "weapon_book_bone_lord_banished",
            "weapon_book_bone_wings_banished",
            "weapon_book_blood_orbs_banished",
            "weapon_book_banished_necromancy_bone",
            "weapon_book_banished_necromancy",
        },
        weaponLock   = {
            ["weapon_book_skull_banished"]              = true,
            ["weapon_book_skeletal_ritual_banished"]    = true,
            ["weapon_book_impending_doom_banished"]     = true,
            ["weapon_book_bone_lord_banished"]          = true,
            ["weapon_book_bone_wings_banished"]         = true,
            ["weapon_book_blood_orbs_banished"]         = true,
            ["weapon_book_banished_necromancy_bone"]    = true,
            ["weapon_book_banished_necromancy"]         = true,
            ["weapon_book_pactbreaker"]                 = true,
        },
        painSounds = {
            "npc/advisor/advisorscreenvx01.wav",
            "npc/advisor/advisorscreenvx02.wav",
            "npc/advisor/advisorscreenvx03.wav",
            "npc/advisor/advisorscreenvx04.wav",
            "npc/advisor/advisorscreenvx05.wav",
        },
        heavyPainSounds = {
            "npc/advisor/advisorscreenvx06.wav",
            "npc/advisor/advisorscreenvx07.wav",
            "npc/advisor/advisorscreenvx08.wav",
        },
        stepSounds = {
            "npc/zombie/foot1.wav",
            "npc/zombie/foot2.wav",
            "npc/zombie/foot3.wav",
        },

        onApplyExtra = function(ply)
            ply:GiveAmmo(128, "book_mana", false)
            ply:EmitSound("npc/advisor/advisor_scream.wav", 125, 85)
        end,
    })

    -- Уникальный режим: Banished Vision (вместо превращения)
    -- Уникальный режим: Banished Vision (вместо превращения)
    function SWEP:PrimaryAttack()
        local ply = self:GetOwner()
        if not IsValid(ply) then return end
        if CurTime() < (self.NextUseTime or 0) then return end

        if PACT.AnyWeak(ply) then return end
        if PACT.GetActive(ply) then return end

        local manaOn = GetConVar("lotb_mana_system"):GetBool()
        if manaOn and ply:GetAmmoCount(self.AmmoType) < self.ManaCost then return end

        -- Ветка 1: Banished Vision
        if ply.HasFlag and ply:HasFlag("ritual_complete") then
            if ply:HasFlag("under_vision") then return end

            self.NextUseTime = CurTime() + VISION_DURATION
            if manaOn then ply:RemoveAmmo(self.ManaCost, self.AmmoType) end

            ply:EmitSound("ambient/wind/wind1.wav", 100, 50)
            ply:SetFlag("under_vision", true)
            ApplyBookEffect(ply, "banished_vision", "Banished are watching...",
                            VISION_DURATION, Color(150, 0, 200))

            timer.Create("BanishedVision" .. ply:SteamID64(), VISION_DURATION, 1, function()
                if not IsValid(ply) then return end
                ply:StopSound("ambient/wind/wind1.wav")
                ply:SetFlag("under_vision", false)
                RemoveBookEffect(ply, "banished_vision")
            end)
            return
        end

        -- Ветка 2: обычное превращение
        self:DoPactStart(PACT_ID)
    end
end

if CLIENT then
    hook.Add("RenderScreenspaceEffects", "BanishedVisionEffect", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end
        if not ply.HasFlag or not ply:HasFlag("under_vision") then return end

        DrawColorModify({
            ["$pp_colour_addr"]   = 0.05,
            ["$pp_colour_addg"]   = 0,
            ["$pp_colour_addb"]   = 0.08,
            ["$pp_colour_brightness"] = -0.02,
            ["$pp_colour_contrast"]   = 1.1,
            ["$pp_colour_colour"]     = 0.9,
            ["$pp_colour_mulr"] = 0,
            ["$pp_colour_mulg"] = 0,
            ["$pp_colour_mulb"] = 0.1,
        })
    end)
end
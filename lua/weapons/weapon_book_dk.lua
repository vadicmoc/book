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
	["element_name6"] = { type = "Model", model = "models/props_forest/axe.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666", pos = Vector(0.459, 0.022, -0.118), angle = Angle(-180, 135.849, 131.321), size = Vector(0.2, 0.2, 0.2), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name6+"] = { type = "Model", model = "models/props_forest/axe.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666", pos = Vector(0.319, -0.078, -0.134), angle = Angle(-180, 135.849, 131.321), size = Vector(-0.2, 0.2, 0.2), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.213, 0.035, 0.859), angle = Angle(47.547, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(250, 92, 92, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
	--["element_name6661"] = { type = "Model", model = "models/player/skeleton.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666", pos = Vector(0.319, 0.494, -0.455), angle = Angle(31.698, -2.264, -36.226), size = Vector(0.05, 0.05, 0.05), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(38, 38, 38, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name6"] = { type = "Model", model = "models/props_forest/axe.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666", pos = Vector(0.459, 0.022, -0.118), angle = Angle(-180, 135.849, 131.321), size = Vector(0.2, 0.2, 0.2), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name6+"] = { type = "Model", model = "models/props_forest/axe.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666", pos = Vector(0.319, -0.078, -0.134), angle = Angle(-180, 135.849, 131.321), size = Vector(-0.2, 0.2, 0.2), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.213, 0.035, 0.859), angle = Angle(47.547, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(250, 92, 92, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
--	["element_name6661"] = { type = "Model", model = "models/player/skeleton.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666", pos = Vector(0.319, 0.494, -0.455), angle = Angle(31.698, -2.264, -36.226), size = Vector(0.05, 0.05, 0.05), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}







SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Death Pact: Death Knight"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to begin charging Death Pact for 3 seconds. After fully charged you turn into Death Knight with his Two-Handed Runeaxe, similar to Maw of the Damned, yet stronger, improved health, armor, speed, jump power. Dying as Death Knight or cancelling the effect weakens your soul."

SWEP.SubCategory = "Morphs"

SWEP.Primary.DefaultClip 	= 32
SWEP.AmmoType = "book_mana" 
SWEP.ManaCost = 32
SWEP.ReadSound = "npc/fast_zombie/idle3.wav"
SWEP.Cooldown = 130

SWEP.NextUseTime = 0


local PACT_ID = "deathknight"

if SERVER then
    PACT.Register({
        id           = PACT_ID,
        activeVar    = "GrimActiveDK",
        weakVar      = "DKWeak",
        displayName  = "Death Pact: Death Knight",
        model        = "models/player/soldier_stripped.mdl",
        health       = 150,
        armor        = 250,
        walkMul      = 1.0,
        runMul       = 1.0,
        jumpMul      = 1.0,
        weapons      = { "weapon_book_mawofthecursed" },
        weaponLock   = {
            ["weapon_book_mawofthecursed"] = true,
            ["weapon_book_pactbreaker"]    = true,
        },
        painSounds = {
            "npc/barnacle/barnacle_pull1.wav",
            "npc/barnacle/barnacle_pull2.wav",
            "npc/barnacle/barnacle_pull3.wav",
            "npc/barnacle/barnacle_pull4.wav",
        },
        heavyPainSounds = {
            "npc/barnacle/barnacle_crunch2.wav",
            "npc/barnacle/barnacle_crunch3.wav",
        },
        stepSounds = {
            "phx/epicmetal_hard.wav",
            "phx/epicmetal_hard1.wav",
            "phx/epicmetal_hard2.wav",
            "phx/epicmetal_hard3.wav",
            "phx/epicmetal_hard4.wav",
            "phx/epicmetal_hard5.wav",
            "phx/epicmetal_hard6.wav",
            "phx/epicmetal_hard7.wav",
        },
    })

    function SWEP:PrimaryAttack()
        self:DoPactStart(PACT_ID)
    end
end
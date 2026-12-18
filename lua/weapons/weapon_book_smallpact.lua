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
	["7626"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name66617373", pos = Vector(0.468, -0.222, -0.992), angle = Angle(106.415, 180, 18.113), size = Vector(0.03, 0.09, 0.02), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(38, 38, 38, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.213, 0.035, 0.859), angle = Angle(47.547, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(250, 92, 92, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name66617373"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666", pos = Vector(0.59, -0.598, -0.607), angle = Angle(28.748, -8.204, 30.98), size = Vector(0.2, 0.3, 0.45), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["7626"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name66617373", pos = Vector(0.468, -0.222, -0.992), angle = Angle(106.415, 180, 18.113), size = Vector(0.03, 0.09, 0.02), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(38, 38, 38, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.213, 0.035, 0.859), angle = Angle(47.547, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(250, 92, 92, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name66617373"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666", pos = Vector(0.59, -0.598, -0.607), angle = Angle(28.748, -8.204, 30.98), size = Vector(0.2, 0.3, 0.45), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}









SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Death Pact: Violator"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to begin charging Death Pact for 3 seconds. After fully charged you turn into Violator with his dagger, improved health, armor, speed, jump power and ability to damage on mid-air collission for 120 seconds. Dying as Violator or losing the effect weakens your soul."

SWEP.SubCategory = "Morphs"

SWEP.Primary.DefaultClip 	= 16
SWEP.AmmoType = "book_mana" 
SWEP.ManaCost = 16
SWEP.ReadSound = "npc/fast_zombie/idle3.wav"
SWEP.Cooldown = 130

SWEP.NextUseTime = 0

local PACT_ID = "violator"

if SERVER then
    PACT.Register({
        id           = PACT_ID,
        activeVar    = "GrimActive2",
        weakVar      = "ViolWeak",
        displayName  = "Death Pact: Violator",
        model        = "models/player/zombie_fast.mdl",
        health       = 450,
        armor        = 0,
        walkMul      = 1.25,
        runMul       = 2.5,
        jumpMul      = 4.25,
        gravity      = 3,
        weapons      = { "weapon_book_lesserwep" },
        weaponLock   = {
            ["weapon_book_lesserwep"]   = true,
            ["weapon_book_pactbreaker"] = true,
        },
        noFallDamage = true,
        painSounds = {
            "npc/fast_zombie/idle1.wav",
            "npc/fast_zombie/idle2.wav",
            "npc/fast_zombie/idle3.wav",
        },
        heavyPainSounds = {
            "npc/headcrab/pain1.wav",
            "npc/headcrab/pain2.wav",
            "npc/headcrab/pain3.wav",
        },
        stepSounds = {
            "npc/zombie/foot1.wav",
            "npc/zombie/foot2.wav",
            "npc/zombie/foot3.wav",
        },
    })

    function SWEP:PrimaryAttack()
        self:DoPactStart(PACT_ID)
    end
end
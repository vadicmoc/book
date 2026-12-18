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
	["element_name6"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666", pos = Vector(0.225, 0.217, 0.051), angle = Angle(154.185, -85.079, 55.889), size = Vector(0.1, 0.5, 0.1), color = Color(255, 0, 0, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.213, 0.035, 0.859), angle = Angle(47.547, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(250, 92, 92, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name66617373"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name6", pos = Vector(0.24, -1.947, -0.844), angle = Angle(101.887, -29.434, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name66617373+"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name6", pos = Vector(0.109, -0.016, 0.002), angle = Angle(0, 0, 0), size = Vector(0.12, 0.12, 0.12), color = Color(248, 124, 124, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(38, 38, 38, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name6"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666", pos = Vector(0.225, 0.217, 0.051), angle = Angle(154.185, -85.079, 55.889), size = Vector(0.1, 0.5, 0.1), color = Color(255, 0, 0, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.213, 0.035, 0.859), angle = Angle(47.547, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(250, 92, 92, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name66617373"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name6", pos = Vector(0.24, -1.947, -0.844), angle = Angle(101.887, -29.434, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name66617373+"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name6", pos = Vector(0.109, -0.016, 0.002), angle = Angle(0, 0, 0), size = Vector(0.12, 0.12, 0.12), color = Color(248, 124, 124, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} }

}









SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Death Pact: Skeleton Executioner"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to begin charging Death Pact for 3 seconds. After fully charged you turn into Skeleton Executioner with his Scythe, improved health, armor, speed, jump power and ability to collect souls for 120 seconds. Dying as Skeleton Executioner or losing the effect weakens your soul."

SWEP.SubCategory = "Morphs"

SWEP.Primary.DefaultClip 	= 22
SWEP.AmmoType = "book_mana" 
SWEP.ManaCost = 22
SWEP.ReadSound = "npc/fast_zombie/idle3.wav"
SWEP.Cooldown = 130

SWEP.NextUseTime = 0


local PACT_ID = "skeleexe"

if SERVER then
    PACT.Register({
        id           = PACT_ID,
        activeVar    = "GrimActiveExe",
        weakVar      = "SEWeak",
        displayName  = "Death Pact: Skeleton Executioner",
        model        = "models/player/skeleton.mdl",
        color        = Color(40, 0, 90, 255),
        material     = "models/flesh",
        health       = 150,
        armor        = 35,
        walkMul      = 1.15,
        runMul       = 1.3,
        jumpMul      = 1.1,
        weapons      = { "weapon_book_reaperscytheexe" },
        weaponLock   = {
            ["weapon_book_reaperscytheexe"] = true,
            ["weapon_book_pactbreaker"]     = true,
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
            "npc/zombie/foot1.wav",
            "npc/zombie/foot2.wav",
            "npc/zombie/foot3.wav",
        },
    })

    function SWEP:PrimaryAttack()
        self:DoPactStart(PACT_ID)
    end
end
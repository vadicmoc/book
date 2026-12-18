AddCSLuaFile()
AddCSLuaFile("shared_pact_registry.lua")
AddCSLuaFile("shared_pact_core.lua")
AddCSLuaFile("shared_cancel_functions.lua")
include("shared_pact_registry.lua")
include("shared_pact_core.lua")
include("shared_cancel_functions.lua")



SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(38, 38, 38, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	--["element_name6"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666", pos = Vector(0.459, 0.022, -0.118), angle = Angle(0, 135.849, 131.321), size = Vector(0.14, 0.14, 0.14), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
--	["element_name6+"] = { type = "Model", model = "models/props_forest/axe.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666", pos = Vector(0.319, -0.078, -0.134), angle = Angle(-180, 135.849, 131.321), size = Vector(-0.2, 0.2, 0.2), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.213, 0.035, 0.859), angle = Angle(47.547, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(200, 0,200, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
	--["element_name6661"] = { type = "Model", model = "models/player/skeleton.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666", pos = Vector(0.319, 0.494, -0.455), angle = Angle(31.698, -2.264, -36.226), size = Vector(0.05, 0.05, 0.05), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(38, 38, 38, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
--	["element_name6"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666", pos = Vector(0.459, 0.022, -0.118), angle = Angle(0, 135.849, 131.321), size = Vector(0.14, 0.14, 0.14), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
--	["element_name6+"] = { type = "Model", model = "models/props_forest/axe.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666", pos = Vector(0.319, -0.078, -0.134), angle = Angle(-180, 135.849, 131.321), size = Vector(-0.2, 0.2, 0.2), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.213, 0.035, 0.859), angle = Angle(47.547, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(200, 0, 200, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
--	["element_name6661"] = { type = "Model", model = "models/player/skeleton.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666", pos = Vector(0.319, 0.494, -0.455), angle = Angle(31.698, -2.264, -36.226), size = Vector(0.05, 0.05, 0.05), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}







SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Death Pact: Stalker"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to begin charging Death Pact for 3 seconds. After fully charged you turn into Stalker with his backstabbing stake, improved health, armor, speed, jump power. Dying as Stalker or cancelling the effect weakens your soul."

SWEP.SubCategory = "Morphs"

SWEP.Primary.DefaultClip 	= 18
SWEP.AmmoType = "book_mana" 
SWEP.ManaCost = 18
SWEP.ReadSound = "npc/fast_zombie/idle3.wav"
SWEP.Cooldown = 130

SWEP.NextUseTime = 0


local PACT_ID = "stalker"

if SERVER then
    PACT.Register({
        id           = PACT_ID,
        activeVar    = "GrimActiveST",
        weakVar      = "STWeak",
        displayName  = "Death Pact: Stalker",
        model        = "models/player/charple.mdl",
        color        = Color(0, 0, 0, 255),
        health       = 100,
        armor        = 200,
        walkMul      = 1.5,
        runMul       = 1.5,
        jumpMul      = 2.5,
        gravity      = 2,
		noFallDamage = true,
        weapons      = { "weapon_book_stalkerwep" },
        weaponLock   = {
            ["weapon_book_stalkerwep"]  = true,
            ["weapon_book_pactbreaker"] = true,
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

        -- прозрачность по скорости
        endExtra = function(ply)
            ply.ST_CurrentAlpha = nil
        end,
    })

    function SWEP:PrimaryAttack()
        self:DoPactStart(PACT_ID)
    end


end
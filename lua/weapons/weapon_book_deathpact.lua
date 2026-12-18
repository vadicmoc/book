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
	["7626"] = { type = "Model", model = "models/weapons/w_rocket_launcher.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666", pos = Vector(-0.844, -2.166, 0.76), angle = Angle(-27.17, -56.604, 43.019), size = Vector(0.13, 0.14, 0.14), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["7626+"] = { type = "Model", model = "models/weapons/w_crowbar.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666", pos = Vector(0.065, -0.246, -0.12), angle = Angle(-27.17, 54.34, 43.019), size = Vector(0.15, 0.15, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(38, 38, 38, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.213, 0.035, 0.859), angle = Angle(47.547, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(250, 92, 92, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["7626"] = { type = "Model", model = "models/weapons/w_rocket_launcher.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666", pos = Vector(-0.844, -2.166, 0.76), angle = Angle(-27.17, -56.604, 43.019), size = Vector(0.13, 0.14, 0.14), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["7626+"] = { type = "Model", model = "models/weapons/w_crowbar.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666", pos = Vector(0.065, -0.246, -0.12), angle = Angle(-27.17, 54.34, 43.019), size = Vector(0.15, 0.15, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(38, 38, 38, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.213, 0.035, 0.859), angle = Angle(47.547, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(250, 92, 92, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}







SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Death Pact: Behemoth"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to begin charging Death Pact with Behemoth for 3 seconds. After fully charged you turn into Behemoth with his special weapons, improved health, armor, speed, jump power, ability to damage on mid-air collission and ability to gib enemies into explosive RPG flesh ammo rounds. Dying as Behemoth or losing the effect teleports you to location where you activated the book and weakens your soul."

SWEP.SubCategory = "Morphs"

SWEP.Primary.DefaultClip 	= 28
SWEP.AmmoType = "book_mana" 
SWEP.ManaCost = 28
SWEP.ReadSound = "npc/fast_zombie/idle3.wav"
SWEP.Cooldown = 130

SWEP.NextUseTime = 0

local PACT_ID = "behe"

PACT.Register({
    id          = PACT_ID,
    activeVar   = "GrimActive1",
    weakVar     = "BeheWeak",
    displayName = "Death Pact: BEHEMOTH",
    model       = "models/player/zombie_soldier.mdl",
    health      = 500,
    armor       = 175,
    walkMul     = 1.15,
    runMul      = 1.15,
    jumpMul     = 1.8,
    gravity     = 2,
    weapons     = { "weapon_book_behemoth_rpg", "weapon_book_behemoth_crowbar" },
    weaponLock  = {
        ["weapon_book_behemoth_rpg"]     = true,
        ["weapon_book_behemoth_crowbar"] = true,
        ["weapon_book_pactbreaker"]      = true,
    },
    noFallDamage = true,
    activeColor  = Color(105, 0, 40),
    painSounds = {
        "npc/strider/striderx_pain2.wav",
        "npc/strider/striderx_pain5.wav",
        "npc/strider/striderx_pain7.wav",
        "npc/strider/striderx_pain8.wav",
    },
    heavyPainSounds = {
        "npc/strider/striderx_alert5.wav",
        "npc/strider/striderx_alert6.wav",
    },
    stepSounds = {
        "npc/combine_soldier/gear1.wav",
        "npc/combine_soldier/gear2.wav",
        "npc/combine_soldier/gear3.wav",
        "npc/combine_soldier/gear4.wav",
        "npc/combine_soldier/gear5.wav",
        "npc/combine_soldier/gear6.wav",
    },

    -- могила появляется при превращении
    onApplyExtra = function(ply)
        ply.GrimStartPos = ply:GetPos()

        local gravePos = ply:GetPos() + Vector(0, 0, 60)
        local grave = ents.Create("prop_dynamic")
        if IsValid(grave) then
            grave:SetModel("models/props_c17/gravestone_cross001b.mdl")
            grave:SetPos(gravePos)
            grave:SetAngles(Angle(0, 0, 0))
            grave:Spawn()
            grave:SetSolid(SOLID_NONE)
            grave:SetRenderMode(RENDERMODE_TRANSALPHA)
            grave:SetColor(Color(180, 80, 80, 180))
            grave:SetRenderFX(4)
            ply.PhantomGraveEntity = grave
        end
    end,

    -- при снятии — удаляем могилу и телепортируем назад
    endExtra = function(ply)
        if IsValid(ply.PhantomGraveEntity) then
            ply.PhantomGraveEntity:Remove()
            ply.PhantomGraveEntity = nil
        end
        if ply.GrimStartPos then
            ply:SetPos(ply.GrimStartPos)
        end
    end,
})

if SERVER then
    function SWEP:PrimaryAttack()
        self:DoPactStart(PACT_ID)
    end
end


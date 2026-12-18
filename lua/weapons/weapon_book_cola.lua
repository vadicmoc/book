include("weapon_book_food.lua")

SWEP.HoldType = "slam"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_pistol.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -25.868, 0) },
	["ValveBiped.Bip01_L_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 34.491, 0) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(32.335, 17.246, 28.024) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(-0.2, 0, -0.2)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props_junk/PopCan01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.825, 2.992, 0.359), angle = Angle(-172.222, 51.904, 40.554), size = Vector(0.9, 0.9, 0.9), color = Color(124, 91, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props_junk/PopCan01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.129, 2.03, -0.497), angle = Angle(-161.938, 54.832, 28.709), size = Vector(0.9, 0.9, 0.9), color = Color(124, 91, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}


SWEP.Spawnable = true

SWEP.Category     = "Library of the Banished"
SWEP.SubCategory = "Other"


SWEP.PrintName = "Leyline Cola"
SWEP.Food_Heal = 5
SWEP.Food_EatTime = 1.51
SWEP.Food_Mana = 3
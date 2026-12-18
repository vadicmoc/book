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

SWEP.IronSightsPos = Vector(-0.36, 0, -0.12)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props_junk/garbage_metalcan001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.882, 3.886, -0.783), angle = Angle(-169.576, -4.22, 31.888), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props_junk/garbage_metalcan001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.26603, 2.92653, -0.90834), angle = Angle(-175.35948, 41.00065, 19.86963), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}


SWEP.Spawnable = true

SWEP.Category     = "Library of the Banished"
SWEP.SubCategory = "Other"


SWEP.PrintName = "Canned Beans"
SWEP.Food_Heal = 40
SWEP.Food_EatTime = 3.01
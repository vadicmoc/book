if SERVER then
    AddCSLuaFile()
	  include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "Lich Staff"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Other"


SWEP.HoldType = "melee2"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 18.305, 0) },
	["ValveBiped.Bip01_L_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 28.475, 0) },
	["ValveBiped.Bip01_L_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 32.542, 0) },
	["ValveBiped.Bip01_L_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 8.136, 0) },
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(-8.814, -6.78, 0), angle = Angle(14.237, -8.136, -38.644) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 2.712, 0), angle = Angle(0, -12.203, -2.034) },
	["ValveBiped.Bip01_L_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, -13.559, 0), angle = Angle(0, 32.542, 2.034) },
	["ValveBiped.Bip01_R_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(12.203, -10.169, 56.949) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(2.373, 7.797, 0), angle = Angle(2.034, 26.441, 97.627) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -4.068, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(-1.68, 0, 0.72)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["1staff1111"] = { type = "Model", model = "models/props_phx/gears/bevel9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff11", pos = Vector(0, 0, -90), angle = Angle(0, 0, 180), size = Vector(0.75, 0.75, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_animated_breakable/smokestack/brickwall002a", skin = 0, bodygroup = {} },
	["1staff1111+"] = { type = "Model", model = "models/props_phx/gears/bevel9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff11", pos = Vector(0, 0, -94), angle = Angle(0, 0, 0), size = Vector(0.45, 0.45, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_animated_breakable/smokestack/brickwall002a", skin = 0, bodygroup = {} },
	["power"] = { type = "Sprite", sprite = "effects/energyball", bone = "ValveBiped.Bip01_Spine4", rel = "staff11", pos = Vector(0, 0, 7.5), size = { x = 40, y = 40 }, color = Color(50, 255, 50, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["staff"] = { type = "Model", model = "models/props_docks/dock03_pole01a_256.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(-4.123, 2.765, 7.144), angle = Angle(-136.604, 9.238, 5.393), size = Vector(0.15, 0.15, 0.45), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff1"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff", pos = Vector(-4.937, 0.185, 40.554), angle = Angle(52.075, 180, 180), size = Vector(1.55, 1.25, 1.25), color = Color(170, 244, 170, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff1+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff", pos = Vector(5.294, 0.09, 41.15), angle = Angle(120, 180, 0), size = Vector(1.55, 1.25, 1.25), color = Color(178, 255, 183, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff1++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff", pos = Vector(-0.376, -5.35, 40.845), angle = Angle(120, -86.038, 0), size = Vector(1.55, 1.25, 1.25), color = Color(176, 248, 181, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff1+++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff", pos = Vector(0.003, 5.367, 41.418), angle = Angle(120, 90.566, 0), size = Vector(1.55, 1.25, 1.25), color = Color(168, 248, 168, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff11"] = { type = "Model", model = "models/props_c17/gravestone_cross001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff", pos = Vector(0.42, -0.068, 57.243), angle = Angle(0, 0, 0), size = Vector(0.15, 0.25, 0.25), color = Color(148, 255, 193, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff111"] = { type = "Model", model = "models/props/cs_office/Snowman_arm.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff1", pos = Vector(12.765, -7.953, -4.347), angle = Angle(-13.602, 9.491, -70.364), size = Vector(3, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff111+"] = { type = "Model", model = "models/props/cs_office/Snowman_arm.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff1", pos = Vector(10.096, 7.589, -7.041), angle = Angle(-35.773, -29.703, -19.155), size = Vector(3, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff111++"] = { type = "Model", model = "models/props/cs_office/Snowman_arm.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff1", pos = Vector(3.751, 7.806, -18.465), angle = Angle(-42.947, -13.998, 113.866), size = Vector(3, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff111+++"] = { type = "Model", model = "models/props/cs_office/Snowman_arm.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff1", pos = Vector(2.835, -10.253, -17.66), angle = Angle(-37.188, 27.673, -149.577), size = Vector(3, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff1111"] = { type = "Model", model = "models/Mechanics/gears2/vert_12t1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff11", pos = Vector(0, 0, -25), angle = Angle(0, 0, 180), size = Vector(0.4, 0.4, 2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_animated_breakable/smokestack/brickwall002a", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["1gear"] = { type = "Model", model = "models/zombie/zombie_soldier_legs.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(85, 201, 96, 255), surpresslightning = false, bonemerge = true, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1staff1111"] = { type = "Model", model = "models/props_phx/gears/bevel9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff11", pos = Vector(0, 0, -90), angle = Angle(0, 0, 180), size = Vector(0.75, 0.75, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_animated_breakable/smokestack/brickwall002a", skin = 0, bodygroup = {} },
	["1staff1111+"] = { type = "Model", model = "models/props_phx/gears/bevel9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff11", pos = Vector(0, 0, -94), angle = Angle(0, 0, 0), size = Vector(0.45, 0.45, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_animated_breakable/smokestack/brickwall002a", skin = 0, bodygroup = {} },
	["5element_name"] = { type = "Model", model = "models/gibs/advisorpod_wreckage_front.mdl", bone = "ValveBiped.Bip01_L_Clavicle", rel = "", pos = Vector(5.613, -0.752, 0.137), angle = Angle(0, 0, 72.453), size = Vector(0.05, 0.05, 0.05), color = Color(22, 48, 25, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["5element_name+"] = { type = "Model", model = "models/gibs/advisorpod_wreckage_front.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(3.974, -0.823, 0.097), angle = Angle(0, 0, 72.453), size = Vector(0.05, 0.05, 0.05), color = Color(26, 50, 26, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["5element_name55"] = { type = "Model", model = "models/gibs/advisorpod_wreckage_rear.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(2.876, -7.392, 0.43), angle = Angle(-179.563, 143.427, 105.098), size = Vector(0.15, 0.1, 0.11), color = Color(44, 104, 48, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["cape"] = { type = "Model", model = "models/pac/jiggle/clothing/base_cape_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(60, 95, 54, 255), surpresslightning = false, bonemerge = true, highrender = false, nocull = false, material = "phoenix_storms/potato", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/player/skeleton.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = true, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(4.015, 0.995, 0.194), angle = Angle(180, 70.189, 90), size = Vector(1.5, 1.5, 1.5), color = Color(176, 255, 172, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(1.129, -0.083, 0.46), angle = Angle(180, 22.642, -90), size = Vector(1.25, 1, 1.25), color = Color(169, 238, 169, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_c17/gravestone_cross001a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(25.709, 7.455, 2.328), angle = Angle(4.089, 77.019, 80.518), size = Vector(0.25, 0.35, 0.25), color = Color(0, 255, 89, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/props_c17/FurnitureDrawer001a_Shard01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0.248, -5.421, 6.734), angle = Angle(-6.792, 58.868, -18.113), size = Vector(2, 2, 1.01), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_animated_breakable/smokestack/brickwall002a", skin = 0, bodygroup = {} },
	["element_name111+"] = { type = "Model", model = "models/props_c17/FurnitureDrawer001a_Shard01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(-2.619, 5.251, 5.519), angle = Angle(0, -90.566, 15.849), size = Vector(2, 2, 1.01), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_animated_breakable/smokestack/brickwall002a", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "Model", model = "models/props_phx/gears/bevel12.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.755, -0.995, -20.65), angle = Angle(-17.97, 6.277, 8.669), size = Vector(1.15, 1.15, 1), color = Color(27, 38, 26, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_animated_breakable/smokestack/brickwall002a", skin = 0, bodygroup = {} },
	["element_name11111"] = { type = "Sprite", sprite = "effects/energyball", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(4.61, -2.433, 1.264), size = { x = 3, y = 3 }, color = Color(25, 255, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111+"] = { type = "Sprite", sprite = "effects/energyball", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(4.133, 2.193, 1.06), size = { x = 3, y = 3 }, color = Color(25, 255, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["gear"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(16, 46, 14, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["gear+"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(0, 0, 0), angle = Angle(9.057, 2.264, -122.264), size = Vector(0.5, 0.5, 0.5), color = Color(16, 46, 14, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["gear++"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_L_Foot", rel = "", pos = Vector(8.096, 3.554, 0.529), angle = Angle(175.748, 150.724, -86.22), size = Vector(0.75, 0.45, 0.45), color = Color(16, 46, 14, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["gear+++"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Foot", rel = "", pos = Vector(8.393, 3.224, 0.271), angle = Angle(-177.96899, 151.411, -81.061), size = Vector(0.75, 0.45, 0.45), color = Color(16, 46, 14, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["power"] = { type = "Sprite", sprite = "effects/energyball", bone = "ValveBiped.Bip01_R_Hand", rel = "staff11", pos = Vector(0, 0, 7.5), size = { x = 40, y = 40 }, color = Color(38, 255, 67, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["staff"] = { type = "Model", model = "models/props_docks/dock03_pole01a_256.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.207, 1.925, -1.075), angle = Angle(-166.071, 3.214, 9.643), size = Vector(0.15, 0.15, 0.45), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff1"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff", pos = Vector(-4.937, 0.185, 40.554), angle = Angle(52.075, 180, 180), size = Vector(1.55, 1.25, 1.25), color = Color(170, 244, 170, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff1+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff", pos = Vector(5.294, 0.09, 41.15), angle = Angle(120, 180, 0), size = Vector(1.55, 1.25, 1.25), color = Color(178, 255, 183, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff1++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff", pos = Vector(-0.376, -5.35, 40.845), angle = Angle(120, -86.038, 0), size = Vector(1.55, 1.25, 1.25), color = Color(176, 248, 181, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff1+++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff", pos = Vector(0.003, 5.367, 41.418), angle = Angle(120, 90.566, 0), size = Vector(1.55, 1.25, 1.25), color = Color(168, 248, 168, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff11"] = { type = "Model", model = "models/props_c17/gravestone_cross001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff", pos = Vector(0.42, -0.068, 57.243), angle = Angle(0, 0, 0), size = Vector(0.15, 0.25, 0.25), color = Color(0, 255, 119, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff111"] = { type = "Model", model = "models/props/cs_office/Snowman_arm.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff1", pos = Vector(12.765, -7.953, -4.347), angle = Angle(-13.602, 9.491, -70.364), size = Vector(3, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff111+"] = { type = "Model", model = "models/props/cs_office/Snowman_arm.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff1", pos = Vector(10.096, 7.589, -7.041), angle = Angle(-35.773, -29.703, -19.155), size = Vector(3, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff111++"] = { type = "Model", model = "models/props/cs_office/Snowman_arm.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff1", pos = Vector(3.751, 7.806, -18.465), angle = Angle(-42.947, -13.998, 113.866), size = Vector(3, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff111+++"] = { type = "Model", model = "models/props/cs_office/Snowman_arm.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff1", pos = Vector(2.835, -10.253, -17.66), angle = Angle(-37.188, 27.673, -149.577), size = Vector(3, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["staff1111"] = { type = "Model", model = "models/Mechanics/gears2/vert_12t1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "staff11", pos = Vector(0, 0, -25), angle = Angle(0, 0, 180), size = Vector(0.4, 0.4, 2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_animated_breakable/smokestack/brickwall002a", skin = 0, bodygroup = {} }
}




SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "melee2"

SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"

SWEP.Purpose      = "Cursed staff that is imbuied with unholy magic. Has 5 spells: Soul Bolt - launch fast exploding projectile; Bone Shield - Summon skull that absorbs 33 damage, stackable; Lich Grave - Summon Grave that keeps your armor at 50 and damages nearby enemies; Death Pulse - AoE attack, needs charging; Wrath Skull - Summon Sentry that attacks enemies."
SWEP.Instructions = "LMB - Shove, RMB - Use Selected Spell, Hold R - Spell Selection"


SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true

SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "none"

SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"

SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Idle = 0
SWEP.IdleTimer = CurTime()

SWEP.Damage = 18
SWEP.Range = 85
SWEP.Angle = math.cos(math.rad(45))
SWEP.PushForce = 650


SWEP.LichMenuFrame = nil
SWEP.LichMenuAlpha = 0
SWEP.LichMenuTargetAlpha = 0
SWEP.LichMenuOpen = false
SWEP.Abilities = {
    "Soul Bolt",
    "Bone Shield",
    "Lich Grave",
    "Death Pulse",
    "Wrath Skull"
}

SWEP.SelectedAbility = 1
SWEP.NextMenuOpen = 0


function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self:SetNextPrimaryFire(CurTime() + 1.2)

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_MISSCENTER)
 self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 75, 60)
		                        ply:ViewPunch(Angle(math.Rand(-15,15), math.Rand(-15,15), math.Rand(-15,15)))

    if SERVER then
        self:DoLightAttack()
    end
end

function SWEP:DoLightAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local pos = ply:GetShootPos()
    local forward = ply:GetAimVector()

    for _, ent in ipairs(ents.FindInSphere(pos + forward * 50, self.Range)) do
        if not IsValid(ent) or ent == ply then continue end
        if not (ent:IsPlayer() or ent:IsNPC()) then continue end

        local dir = (ent:WorldSpaceCenter() - pos):GetNormalized()
        if dir:Dot(forward) < self.Angle then continue end

        local dmg = DamageInfo()
        dmg:SetDamage(self.Damage)
        dmg:SetAttacker(ply)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_CLUB)
        dmg:SetDamageForce(dir * self.PushForce)

        ent:TakeDamageInfo(dmg)

        if ent:IsPlayer() or ent:IsNPC() then
            ent:SetVelocity(dir * self.PushForce)
        end

        ent:EmitSound("physics/body/body_medium_impact_soft"..math.random(1,5)..".wav")
    end
end

SWEP.AbilityCooldowns = {
    ["Soul Bolt"] = 3,
    ["Bone Shield"] = 10,
	["Lich Grave"] = 60,
	["Death Pulse"] = 20,
	["Wrath Skull"] = 15
}

SWEP.NextAbilityUse = {}

function SWEP:SecondaryAttack()
    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self:SetNextSecondaryFire(CurTime() + 1)

    local ability = self.Abilities[self.SelectedAbility]


    if SERVER then
        self:UseAbility(ability)
    end
end

function SWEP:UseAbility(name)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self.NextAbilityUse[name] = self.NextAbilityUse[name] or 0
    if CurTime() < self.NextAbilityUse[name] then return end

    self.NextAbilityUse[name] = CurTime() + (self.AbilityCooldowns[name] or 1)
 ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
 self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    if name == "Soul Bolt" then
        if SERVER then
            local ent = ents.Create("lich_soulbolt")
            if not IsValid(ent) then return end

            ent:SetPos(ply:GetShootPos() + ply:GetAimVector() * 20)
            local ang = ply:EyeAngles()
ang:RotateAroundAxis(ang:Right(), 90)

ent:SetAngles(ang)
            ent:SetOwner(ply)
            ent:Spawn()

            local phys = ent:GetPhysicsObject()
            if IsValid(phys) then
                phys:SetVelocity(ply:GetAimVector() * 1700)
            end
        end
		                        ply:ViewPunch(Angle(math.Rand(-15,15), math.Rand(-15,15), math.Rand(-15,15)))

        ply:EmitSound("weapons/deathknight_deathpactcaster.ogg", 100, 100)
		ApplyBookEffect(ply, "lich1", "Soul Bolt Cooldown", 3, Color(180,235,200,255))
			timer.Simple(3,function()
						RemoveBookEffect(ply, "lich1")

			end)
    end
	
	if name == "Bone Shield" then
    if SERVER then
        ply.LichShields = ply.LichShields or {}
        ply.LichShieldEffects = ply.LichShieldEffects or {}

        local shield = ents.Create("prop_dynamic")
        if not IsValid(shield) then return end

        shield:SetModel("models/Gibs/HGIBS.mdl")
        shield:SetModelScale(1.5, 0)
        shield:SetColor(Color(0, 255, 0))
        shield:SetMaterial("models/props_lab/cornerunit_cloud")

        shield:SetPos(ply:GetPos())
        shield:Spawn()

        shield:SetParent(ply)
        shield:SetMoveType(MOVETYPE_NONE)

        shield.Absorb = 33
        shield.DieTime = CurTime() + 30
        shield.AngleOffset = math.random(0, 360)

        table.insert(ply.LichShields, shield)

        local uid = "lich2_" .. shield:EntIndex()
        table.insert(ply.LichShieldEffects, uid)

        ApplyBookEffect(ply, uid, "Bone Shield", 30, Color(160,235,180,255))

        timer.Simple(30, function()
            if IsValid(ply) then
                RemoveBookEffect(ply, uid)
            end
        end)

        hook.Add("Think", shield, function(self)
            if not IsValid(self) or not IsValid(ply) then return end

            if CurTime() > self.DieTime then
                self:Remove()
                return
            end

            local radius = 40
            local speed = 5

            local ang = CurTime() * speed + self.AngleOffset
            local offset = Vector(math.cos(ang) * radius, math.sin(ang) * radius, 50)

            self:SetLocalPos(offset)
            self:SetLocalAngles(Angle(0, ang * 2, 0))
        end)

        shield:CallOnRemove("ShieldRemove", function(ent)
            if not IsValid(ply) then return end

            for i, v in ipairs(ply.LichShields or {}) do
                if v == ent then
                    table.remove(ply.LichShields, i)
                    break
                end
            end

            RemoveBookEffect(ply, uid)
        end)
    end

    ply:EmitSound("weapons/deathknight_bloodstrike3.ogg", 100, 100)
end

if name == "Lich Grave" then
    if SERVER then
        if IsValid(ply.LichGrave) then
            ply.LichGrave:Remove()
        end

        local ent = ents.Create("lich_grave")
        if not IsValid(ent) then return end

        ent:SetPos(ply:GetPos()+Vector(0,0,50))
        ent:SetAngles(Angle(0, ply:EyeAngles().y, 0))
        ent:SetOwner(ply)
        ent:Spawn()

        ply.LichGrave = ent

        if ply:Armor() < 50 then
            ply:SetArmor(50)
        end
    end
	ApplyBookEffect(ply, "lich8", "Lich Grave", 120, Color(80,195,140,255))
			timer.Simple(120,function()
						RemoveBookEffect(ply, "lich8")

			end)
	ApplyBookEffect(ply, "lich3", "Lich Grave Cooldown", 60, Color(120,225,140,255))
			timer.Simple(60,function()
						RemoveBookEffect(ply, "lich3")

			end)
    ply:EmitSound("weapons/dkw.ogg", 100, 100)
end
if name == "Death Pulse" then
    if SERVER then
        ply:SetMoveType(MOVETYPE_NONE)
		ply:SetAnimation(PLAYER_ATTACK1)
			                        ply:ViewPunch(Angle(math.Rand(-5,5), math.Rand(-5,5), math.Rand(-5,5)))

    self.DeathPulseCharge = 1
        ply:EmitSound("weapons/cguard/charging.wav", 150, 80)
ApplyBookEffect(ply, "lich4", "Death Pulse Charging Up", 1.5, Color(120,225,140,255))
			timer.Simple(1.5,function()
						RemoveBookEffect(ply, "lich4")

			end)
       local edf = EffectData()
                        edf:SetOrigin(ply:GetPos())
                        util.Effect("VortDispel", edf, true, true)

        timer.Simple(1.5, function()
            if not IsValid(ply) then return end

            ply:SetMoveType(MOVETYPE_WALK)
self.DeathPulseCharge = 0
            if IsValid(ply.DeathPulseTesla) then
                ply.DeathPulseTesla:Remove()
            end
			ApplyBookEffect(ply, "lich5", "Death Pulse", 3, Color(120,235,160,255))
			timer.Simple(3,function()
						RemoveBookEffect(ply, "lich5")

			end)
            local duration = 3
            local interval = 0.295
            local ticks = math.floor(duration / interval)
ply:SetNWBool("DeathPulseActive", true)
timer.Simple(duration, function()
    if IsValid(ply) then
ply:SetNWBool("DeathPulseActive", false)
	ApplyBookEffect(ply, "lich6", "Death Pulse Cooldown", 16.5, Color(120,235,160,255))
			timer.Simple(16.5,function()
						RemoveBookEffect(ply, "lich6")

			end)
    end
end)
            for i = 1, ticks do
                timer.Simple(i * interval, function()
                    if not IsValid(ply) then return end

                    for _, ent in ipairs(ents.FindInSphere(ply:GetPos(), 200)) do
                        if not IsValid(ent) or ent == ply then continue end
                        if not (ent:IsPlayer() or ent:IsNPC()) then continue end

                        local dmg = DamageInfo()
                        dmg:SetDamage(12)
                        dmg:SetAttacker(ply)
                        dmg:SetInflictor(self)
                        dmg:SetDamageType(DMG_SHOCK)

                        ent:TakeDamageInfo(dmg)
	    ent:EmitSound("ambient/levels/labs/electric_explosion1.wav", 75, 120)

                        local ed = EffectData()
                        ed:SetOrigin(ent:GetPos())
                        util.Effect("VortDispel", ed, true, true)
                    end
                end)
            end
        end)
    end

    ply:EmitSound("weapons/deathknight_unholyblight.ogg", 125, 100)
end

if name == "Wrath Skull" then
    if SERVER then
        local pos = ply:GetShootPos() + ply:GetForward() * 50 - Vector(0,0,45)

        local turret = ents.Create("ent_flesh_stinger")
        if not IsValid(turret) then return end

        turret:SetPos(pos)
        turret:SetAngles(Angle(0, ply:EyeAngles().y, 0))
        turret:SetOwner(ply)
        turret.RealOwner = ply 
        turret:Spawn()
		turret.IsLich = 1
        turret:SetColor(Color(105, 255, 105))
       turret:SetMaterial("models/props_lab/cornerunit_cloud")

        if IsValid(turret.TopPart) then
            turret.TopPart:SetColor(Color(105, 255, 105))
            turret.TopPart:SetMaterial("models/props_lab/cornerunit_cloud")
        end
    end
	ApplyBookEffect(ply, "lich7", "Wrath Skull Cooldown", 15, Color(100,215,140,255))
			timer.Simple(15,function()
						RemoveBookEffect(ply, "lich7")

			end)
    ply:EmitSound("ambient/energy/weld2.wav", 100, 90)
end

end
SWEP.DeathPulseCharge = 0
function SWEP:Think()
local ply = self:GetOwner()
if IsValid(ply) and  self.DeathPulseCharge == 1 then
			                        ply:ViewPunch(Angle(math.Rand(-5,5), math.Rand(-5,5), math.Rand(-5,5)))

    self:SendWeaponAnim(ACT_VM_DRAW)
end
if CLIENT then
    local ply = self:GetOwner()
   if IsValid(ply) and ply:GetNWBool("DeathPulseActive") then
        local dlight = DynamicLight(ply:EntIndex())
        if dlight then
            dlight.pos = ply:GetPos() + Vector(0, 0, 50)
            dlight.r = 120
            dlight.g = 255
            dlight.b = 120
            dlight.brightness = 3
            dlight.Decay = 600
            dlight.Size = 250
            dlight.DieTime = CurTime() + 0.2
        end
    end
end
if self.IdleTimer <= CurTime() then
if self.Idle == 0 then
self.Idle = 1
end
if SERVER and self.Idle == 1 then
self.Weapon:SendWeaponAnim( ACT_VM_IDLE )
end
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end

end

if SERVER then
    hook.Add("EntityTakeDamage", "LichBoneShieldAbsorb", function(target, dmg)
        if not target:IsPlayer() then return end
        if not target.LichShields or #target.LichShields == 0 then return end

        local damage = dmg:GetDamage()

        for i = #target.LichShields, 1, -1 do
            local shield = target.LichShields[i]

            if not IsValid(shield) then
                table.remove(target.LichShields, i)
                continue
            end

            if damage <= 0 then break end

            local absorb = math.min(shield.Absorb, damage)

            damage = damage - absorb
            shield.Absorb = shield.Absorb - absorb

            if shield.Absorb <= 0 then
                shield:Remove()
            end
        end

        dmg:SetDamage(damage)
    end)
end

function SWEP:RequestLichMenu()
    if CLIENT then
        net.Start("LichStaff_Menu")
        net.SendToServer()
    end
end

function SWEP:OpenAbilityMenu()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

  net.Start("LichStaff_Menu")
net.Send(ply)
end


if SERVER then
    util.AddNetworkString("LichStaff_Menu")
    util.AddNetworkString("LichStaff_Select")
end
if CLIENT then

    surface.CreateFont("LichStaff_HUD", {
        font = "Trebuchet24",
        size = 28,
        weight = 800,
        antialias = true
    })

    local function InAngleRange(a, start, endang)
        a = (a + 360) % 360
        start = (start + 360) % 360
        endang = (endang + 360) % 360

        if start < endang then
            return a >= start and a <= endang
        else
            return a >= start or a <= endang
        end
    end

    function GenerateArc(cx, cy, radius, startAng, endAng)
        local poly = {}
        table.insert(poly, {x = cx, y = cy})

        for a = startAng, endAng, 2 do
            local rad = math.rad(a)
            table.insert(poly, {
                x = cx + math.cos(rad) * radius,
                y = cy + math.sin(rad) * radius
            })
        end

        return poly
    end


    net.Receive("LichStaff_Menu", function()
        local ply = LocalPlayer()
        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) then return end

        if IsValid(wep.LichMenuFrame) then return end

        local frame = vgui.Create("DFrame")
        wep.LichMenuFrame = frame

        frame:SetSize(ScrW(), ScrH())
        frame:SetPos(0, 0)
        frame:SetTitle("")
        frame:ShowCloseButton(false)
        frame:SetDraggable(false)
        frame:MakePopup()
        frame:SetAlpha(0)

        local centerX, centerY = ScrW() / 2, ScrH() / 2 + 100
        local radius = 400

        frame.Paint = function(self, w, h)
            local alpha = wep.LichMenuAlpha or 0

            draw.RoundedBox(0, 0, 0, w, h, Color(0, 0, 0, alpha * 0.6))

            local mx, my = gui.MousePos()

            local ang = math.deg(math.atan2(my - centerY, mx - centerX))
            ang = (ang + 360) % 360

           local count = #wep.Abilities
local step = 180 / count
local startBase = 180

for i, name in ipairs(wep.Abilities) do
    local startAng = startBase + (i - 1) * step
    local endAng = startAng + step

                local hovered = InAngleRange(ang, startAng, endAng)

                local poly = GenerateArc(centerX, centerY, radius, startAng, endAng)

local baseCol = Color(40, 40, 40, math.max(alpha * 0.13, 2)) 
local hoverCol = Color(80, 255, 120, math.max(alpha * 0.9, 0))

                surface.SetDrawColor(baseCol)
                draw.NoTexture()
                surface.DrawPoly(poly)

                if hovered then
                    surface.SetDrawColor(80, 255, 120, alpha * 0.35)
                    surface.DrawPoly(poly)

                    surface.SetDrawColor(120, 255, 160, alpha * 0.25)
                    surface.DrawPoly(poly)
                end

local midAng = math.rad(startBase + (i - 1) * step + step * 0.5)


                local tx = centerX + math.cos(midAng) * (radius * 0.6)
                local ty = centerY + math.sin(midAng) * (radius * 0.6)

                draw.SimpleText(
                    name,
                    "DermaDefault",
                    tx,
                    ty,
                    Color(255, 255, 255, alpha),
                    TEXT_ALIGN_CENTER,
                    TEXT_ALIGN_CENTER
                )
            end
        end

        frame.OnMousePressed = function(self)
            local mx, my = gui.MousePos()

            local ang = math.deg(math.atan2(my - centerY, mx - centerX))
            ang = (ang + 360) % 360

           local count = #wep.Abilities
local step = 180 / count
local startBase = 180

for i = 1, count do
    local startAng = startBase + (i - 1) * step
    local endAng = startAng + step

                if InAngleRange(ang, startAng, endAng) then
                    net.Start("LichStaff_Select")
                        net.WriteEntity(wep)
                        net.WriteUInt(i, 8)
                    net.SendToServer()

                    self:Remove()
                    break
                end
            end
        end
    end)


    hook.Add("Think", "LichStaff_ReloadHoldMenu", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_lichstaff" then return end

        wep.LichMenuFrame = wep.LichMenuFrame or nil
        wep.LichMenuAlpha = wep.LichMenuAlpha or 0
        wep.LichMenuTargetAlpha = wep.LichMenuTargetAlpha or 0
        wep.LichMenuOpen = wep.LichMenuOpen or false

        local holding = ply:KeyDown(IN_RELOAD)

        if holding then
            if not wep.LichMenuOpen then
                wep.LichMenuOpen = true
                wep:RequestLichMenu()
            end
            wep.LichMenuTargetAlpha = 220
        else
            wep.LichMenuTargetAlpha = 0

            if wep.LichMenuOpen and wep.LichMenuAlpha < 10 then
                wep.LichMenuOpen = false

                if IsValid(wep.LichMenuFrame) then
                    wep.LichMenuFrame:Remove()
                    wep.LichMenuFrame = nil
                end
            end
        end

        wep.LichMenuAlpha = Lerp(FrameTime() * 12, wep.LichMenuAlpha, wep.LichMenuTargetAlpha)

        if IsValid(wep.LichMenuFrame) then
            wep.LichMenuFrame:SetAlpha(wep.LichMenuAlpha)
        end
    end)


    function SWEP:DrawHUD()
        local ply = self:GetOwner()
        if not IsValid(ply) then return end

        local idx = self:GetNWInt("SelectedAbility", 1)
        local ability = self.Abilities and self.Abilities[idx] or "Unknown"

        local x = ScrW() - 40
        local y = ScrH() - 60

        local w, h = 260, 40

        draw.RoundedBox(8, x - w, y - h/2, w, h, Color(0, 0, 0, 180))
        draw.RoundedBox(8, x - w, y - h/2, 6, h, Color(80, 255, 120, 220))

        draw.SimpleText(
            ability,
            "LichStaff_HUD",
            x - w + 15,
            y,
            Color(180, 255, 200, 255),
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_CENTER
        )
    end

end
if SERVER then
net.Receive("LichStaff_Select", function(_, ply)
    local wep = net.ReadEntity()
    local id = net.ReadUInt(8)

    if not IsValid(wep) or wep:GetOwner() ~= ply then return end

    wep.SelectedAbility = id
    wep:SetNWInt("SelectedAbility", id)

    ply:EmitSound("ui/buttonclick.wav", 75, 120)
end)
end


function SWEP:Initialize()

    self:SetHoldType("melee2")
	self.Idle = 0
self.IdleTimer = CurTime() + 1


	-- other initialize code goes here

	if CLIENT then
		-- Create a new table for every weapon instance
		self.VElements = table.FullCopy( self.VElements )
		self.WElements = table.FullCopy( self.WElements )
		self.ViewModelBoneMods = table.FullCopy( self.ViewModelBoneMods )

		self:CreateModels(self.VElements) -- create viewmodels
		self:CreateModels(self.WElements) -- create worldmodels

		-- init view model bone build function
		if IsValid(self:GetOwner()) and (!self.Owner:IsNPC()) then
			local vm = self:GetOwner():GetViewModel()
			if IsValid(vm) then
				self:ResetBonePositions(vm)

				-- Necrossin: Beware, this is old and terrible! Please use PostDrawViewModel and stuff to handle this
				
				-- Init viewmodel visibility
				if (self.ShowViewModel == nil or self.ShowViewModel) then
					vm:SetColor(Color(255,255,255,255))
				else
					-- we set the alpha to 1 instead of 0 because else ViewModelDrawn stops being called
					vm:SetColor(Color(255,255,255,1))
					-- ^ stopped working in GMod 13 because you have to do Entity:SetRenderMode(1) for translucency to kick in
					-- however for some reason the view model resets to render mode 0 every frame so we just apply a debug material to prevent it from drawing
					vm:SetMaterial("debug/debugtranslucentvertexcolor") -- swapped from "debug/hsv" because that doesn't work for some reason???
				end
			end
		end

	end

end

if CLIENT then
    surface.CreateFont("LichStaff_HUD", {
        font = "Trebuchet24",
        size = 28,
        weight = 800,
        antialias = true
    })

    function SWEP:DrawHUD()
        local ply = self:GetOwner()
        if not IsValid(ply) then return end

        local abilityIndex = self:GetNWInt("SelectedAbility", 1)
local ability = self.Abilities and self.Abilities[abilityIndex] or "Unknown"

        local text = ability

        local x = ScrW() - 40
        local y = ScrH() - 60

        local w, h = 260, 40
        draw.RoundedBox(8, x - w, y - h/2, w, h, Color(0, 0, 0, 180))

        draw.RoundedBox(8, x - w, y - h/2, 6, h, Color(80, 255, 120, 220))

        draw.SimpleText(
            text,
            "LichStaff_HUD",
            x - w + 15,
            y,
            Color(180, 255, 200, 255),
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_CENTER
        )
    end
end
if CLIENT then
hook.Add("Think", "LichStaff_ReloadHoldMenu", function()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end

    local wep = ply:GetActiveWeapon()
    if not IsValid(wep) or wep:GetClass() ~= "weapon_book_lichstaff" then return end

    wep.LichMenuFrame = wep.LichMenuFrame or nil
    wep.LichMenuAlpha = wep.LichMenuAlpha or 0
    wep.LichMenuTargetAlpha = wep.LichMenuTargetAlpha or 0
    wep.LichMenuOpen = wep.LichMenuOpen or false

    local holding = ply:KeyDown(IN_RELOAD)

    if holding then
        if not wep.LichMenuOpen then
            wep.LichMenuOpen = true
            wep:RequestLichMenu()
        end
        wep.LichMenuTargetAlpha = 220
    else
        wep.LichMenuTargetAlpha = 0

        if wep.LichMenuOpen and wep.LichMenuAlpha < 10 then
            wep.LichMenuOpen = false

            if IsValid(wep.LichMenuFrame) then
                wep.LichMenuFrame:Remove()
                wep.LichMenuFrame = nil
            end
        end
    end

    wep.LichMenuAlpha = Lerp(FrameTime() * 12, wep.LichMenuAlpha, wep.LichMenuTargetAlpha)

    if IsValid(wep.LichMenuFrame) then
        wep.LichMenuFrame:SetAlpha(wep.LichMenuAlpha)
    end
end)
end

if SERVER then
    util.AddNetworkString("LichStaff_Menu")

    net.Receive("LichStaff_Menu", function(len, ply)
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_lichstaff" then return end

        net.Start("LichStaff_Menu")
        net.Send(ply)
    end)
end

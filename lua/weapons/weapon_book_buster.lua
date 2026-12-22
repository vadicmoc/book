if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
	util.AddNetworkString("SusieAttackStart")
util.AddNetworkString("SusieAttackStop")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Buster' Mane Ax"
SWEP.CustomDrawSound = "weapons/book_sword_draw.ogg"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "melee2"
SWEP.ViewModelFOV = 70.048780487805
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -17.246, -10.778) },
	["ValveBiped.Bip01_L_Finger02"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -38.802, 0) },
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(1.437, -3.593, -8.982), angle = Angle(51.737, -19.401, -90.539) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(4.311, 45.269, -4.311) },
	["ValveBiped.Bip01_L_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(2.515, -5.389, 5.749), angle = Angle(-8.623, -2.156, 2.156) },
	["ValveBiped.Bip01_R_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -40.958, 56.048) },
	["ValveBiped.Bip01_R_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 64.671, 0) },
	["ValveBiped.Bip01_R_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 8.623, 0) },
	["ValveBiped.Bip01_R_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 25.868, 0) },
	["ValveBiped.Bip01_R_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 19.401, 0) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(8.623, 5.389, 9.701), angle = Angle(2.156, 32.335, 112.096) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(17.246, -2.156, 0) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(4.311, -2.156, -6.467) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0, 0, 0)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["brace"] = { type = "Model", model = "models/props_phx/construct/metal_plate_curve360.mdl", bone = "ValveBiped.Bip01_R_Forearm", rel = "", pos = Vector(3.938, 0.411, 1.009), angle = Angle(0, 90, 90), size = Vector(0.08, 0.08, 0.08), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/furniturefabric002a", skin = 0, bodygroup = {} },
	["brace1"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace", pos = Vector(-0.346, 3.559, 1.923), angle = Angle(90, 90, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1+"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace", pos = Vector(-2.789, 2.444, 1.834), angle = Angle(90, 29.434, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1++"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace", pos = Vector(-3.915, -0.062, 1.826), angle = Angle(90, -18.113, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1+++"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace", pos = Vector(2.572, 2.867, 2.04), angle = Angle(90, 124.528, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1++++"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace", pos = Vector(3.867, 0.268, 2.146), angle = Angle(90, 180, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1+++++"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace", pos = Vector(1.956, -3.334, 2.046), angle = Angle(90, -115.472, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1++++++"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace", pos = Vector(-0.903, -3.591, 2.682), angle = Angle(90, -58.868, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1+++++++"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace", pos = Vector(-3.439, -2.132, 1.928), angle = Angle(90, -45.283, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1+++++++_c"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace_c", pos = Vector(-3.439, -2.132, 1.928), angle = Angle(90, -45.283, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1++++++_c"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace_c", pos = Vector(-0.903, -3.591, 2.682), angle = Angle(90, -58.868, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1+++++_c"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace_c", pos = Vector(1.956, -3.334, 2.046), angle = Angle(90, -115.472, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1++++_c"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace_c", pos = Vector(3.867, 0.268, 2.146), angle = Angle(90, 180, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1+++_c"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace_c", pos = Vector(2.572, 2.867, 2.04), angle = Angle(90, 124.528, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1++_c"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace_c", pos = Vector(-3.915, -0.062, 1.826), angle = Angle(90, -18.113, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1+_c"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace_c", pos = Vector(-2.789, 2.444, 1.834), angle = Angle(90, 29.434, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1_c"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace_c", pos = Vector(-0.346, 3.559, 1.923), angle = Angle(90, 90, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace_c"] = { type = "Model", model = "models/props_phx/construct/metal_plate_curve360.mdl", bone = "ValveBiped.Bip01_L_Forearm", rel = "", pos = Vector(3.938, 0.411, 1.009), angle = Angle(0, 90, 90), size = Vector(0.08, 0.08, 0.08), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/furniturefabric002a", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props_docks/channelmarker_gib01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(8.319, 6.433, -10.584), angle = Angle(-22.642, 92.83, -31.698), size = Vector(0.3, 0.3, 1), color = Color(86, 0, 95, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_phx/construct/plastic/plastic_angle_360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-5.037, 3.321, -25.517), angle = Angle(90, 0, 126.792), size = Vector(0.65, 0.16, 0.38), color = Color(251, 217, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/mat/mat_phx_metallic2", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(-8.237, -4.992, -3.888), angle = Angle(-86.228, 0, -45.269)},
	["element_name111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(25.457, -2.761, -0.628), angle = Angle(90.539, 0, -53.892)},
	["element_name111_c"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1_c", pos = Vector(13.347, -4.041, -5.778), angle = Angle(90.539, -32.335, -62.515)},
	["element_name11_c"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1_c", pos = Vector(-6.653, -5.162, -2.52), angle = Angle(-86.228, -19.401, -90.539)},
	["element_name1_c"] = { type = "Model", model = "models/props_phx/construct/plastic/plastic_angle_360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-5.618, 3.898, -26.044), angle = Angle(90, 0, 126.792), size = Vector(0.6, 0.24, 0.2), color = Color(67, 255, 245, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/mat/mat_phx_metallic2", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["belt"] = { type = "Model", model = "models/props_phx/construct/metal_plate_curve360.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(0.214, 0.416, -0.66), angle = Angle(90, 0, -90), size = Vector(0.14, 0.17, 0.06), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/furniturefabric002a", skin = 0, bodygroup = {} },
	["brace"] = { type = "Model", model = "models/props_phx/construct/metal_plate_curve360.mdl", bone = "ValveBiped.Bip01_R_UpperArm", rel = "", pos = Vector(3.938, 0.411, 1.009), angle = Angle(0, 90, 90), size = Vector(0.08, 0.08, 0.08), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/furniturefabric002a", skin = 0, bodygroup = {} },
	["brace1"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace", pos = Vector(-0.346, 3.559, 1.923), angle = Angle(90, 90, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1+"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace", pos = Vector(-2.789, 2.444, 1.834), angle = Angle(90, 29.434, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1++"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace", pos = Vector(-3.915, -0.062, 1.826), angle = Angle(90, -18.113, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1+++"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace", pos = Vector(2.572, 2.867, 2.04), angle = Angle(90, 124.528, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1++++"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace", pos = Vector(3.867, 0.268, 2.146), angle = Angle(90, 180, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1+++++"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace", pos = Vector(1.956, -3.334, 2.046), angle = Angle(90, -115.472, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1++++++"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace", pos = Vector(-0.903, -3.591, 2.682), angle = Angle(90, -58.868, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1+++++++"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace", pos = Vector(-3.439, -2.132, 1.928), angle = Angle(90, -45.283, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1+++++++_c"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace_c", pos = Vector(-3.439, -2.132, 1.928), angle = Angle(90, -45.283, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1++++++_c"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace_c", pos = Vector(-0.903, -3.591, 2.682), angle = Angle(90, -58.868, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1+++++_c"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace_c", pos = Vector(1.956, -3.334, 2.046), angle = Angle(90, -115.472, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1++++_c"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace_c", pos = Vector(3.867, 0.268, 2.146), angle = Angle(90, 180, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1+++_c"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace_c", pos = Vector(2.572, 2.867, 2.04), angle = Angle(90, 124.528, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1++_c"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace_c", pos = Vector(-3.915, -0.062, 1.826), angle = Angle(90, -18.113, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1+_c"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace_c", pos = Vector(-2.789, 2.444, 1.834), angle = Angle(90, 29.434, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace1_c"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "brace_c", pos = Vector(-0.346, 3.559, 1.923), angle = Angle(90, 90, 0), size = Vector(0.04, 0.04, 0.1), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["brace_c"] = { type = "Model", model = "models/props_phx/construct/metal_plate_curve360.mdl", bone = "ValveBiped.Bip01_L_UpperArm", rel = "", pos = Vector(3.938, 0.411, 1.009), angle = Angle(0, 90, 90), size = Vector(0.08, 0.08, 0.08), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/furniturefabric002a", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props_docks/channelmarker_gib01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(5.137, 5.932, -14.292), angle = Angle(-18.113, 120, 0), size = Vector(0.3, 0.3, 1), color = Color(86, 0, 95, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_phx/construct/plastic/plastic_angle_360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-5.202, 3.509, -25.754), angle = Angle(90, 0, 126.792), size = Vector(0.65, 0.16, 0.38), color = Color(251, 217, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/mat/mat_phx_metallic2", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(-8.237, -4.992, -3.888), angle = Angle(-86.228, 0, -45.269)},
	["element_name111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(25.457, -2.761, -0.628), angle = Angle(90.539, 0, -53.892)},
	["element_name111_c"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1_c", pos = Vector(13.347, -4.041, -5.778), angle = Angle(90.539, -32.335, -62.515)},
	["element_name11_c"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1_c", pos = Vector(-6.653, -5.162, -2.52), angle = Angle(-86.228, -19.401, -90.539)},
	["element_name1_c"] = { type = "Model", model = "models/props_phx/construct/plastic/plastic_angle_360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-5.214, 4.243, -26.201), angle = Angle(90, 0, 126.792), size = Vector(0.6, 0.24, 0.2), color = Color(67, 255, 245, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/mat/mat_phx_metallic2", skin = 0, bodygroup = {} },
	["h1"] = { type = "Model", model = "models/Gibs/HGIBS_scapula.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "belt", pos = Vector(7.042, -0.472, 0.706), angle = Angle(0, 0, 0), size = Vector(0.5, 1, 0.6), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["h1+"] = { type = "Model", model = "models/Gibs/HGIBS_scapula.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "belt", pos = Vector(6.583, 1.363, 0.735), angle = Angle(0, 180, 0), size = Vector(0.5, 1, 0.6), color = Color(255, 250, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} }
}





SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = false

SWEP.LMB_Damage   = 32
SWEP.LMB_Range    = 100
SWEP.LMB_Angle    = math.cos(math.rad(20))
SWEP.LMB_Cooldown = 1.5
SWEP.Rip_Duration = 1.5
SWEP.Rip_TickRate = 0.1
SWEP.Rip_Damage = 2

SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"
SWEP.Purpose ="Simple-looking axe with a strange aura. It reacts to its wielder’s intent, shaping raw energy into destructive or restorative force. Yet it seems to be smiling to you."

SWEP.Instructions = [[
LMB - Start Attack / Perform Attack
RMB - Rude Buster / Red Buster
Reload - Heal - look down for self-heal
Attacking grants Tension Points.
This weapon grows abilties grow stronger after every cast, altering its output and properties over time.
]]

SWEP.AttackWindow = 0.75        -- время движения 
SWEP.PerfectWidth = 0.1        -- размер идеальной зоны 

SWEP.MinDamageMul = 0.5
SWEP.MaxDamageMul = 1.75

SWEP.AttackCharging = false
SWEP.AttackStart = 0
SWEP.CurrentDamageMul = 1

function SWEP:PrimaryAttack()

    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if ply.GhostActive then return end


    if not self.AttackCharging then

        self.AttackCharging = true
        self.AttackStart = CurTime()

        self:SetNextPrimaryFire(CurTime() + 0.1)

        if SERVER then

            net.Start("SusieAttackStart")
                net.WriteFloat(self.AttackStart)
                net.WriteFloat(self.AttackWindow)
            net.Send(ply)

        end


        return

    end

    self.AttackCharging = false

    if SERVER then

        net.Start("SusieAttackStop")
        net.Send(ply)

    end

    local progress =
        math.Clamp(
            (CurTime()-self.AttackStart)/self.AttackWindow,
            0,
            1
        )

    local dist = 1 - progress

    local sigma = self.PerfectWidth

    local mul =
        self.MinDamageMul +
        (self.MaxDamageMul-self.MinDamageMul) *
        math.exp(
            -(dist*dist) /
            (6*sigma*sigma)
        )

    self.CurrentDamageMul = mul
	local accuracy = math.Clamp((1 - dist) * 100, 0, 100)
	local normalized = math.Clamp(
    (mul - self.MinDamageMul) / (self.MaxDamageMul - self.MinDamageMul),
    0,
    1
)

local tp = math.Round(Lerp(normalized, 4, 24))
    self:SetNextPrimaryFire(CurTime()+self.LMB_Cooldown)

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)

    ply:ViewPunch(Angle(
        math.Rand(-10,10),
        math.Rand(-10,10),
        math.Rand(-10,10)
    ))
    self.Idle = 0
    self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    if SERVER then
		if accuracy >= 90 then
    ply:EmitSound("weapons/buster/snd_criticalswing.wav", 100, 100) 
else  	        ply:EmitSound("weapons/buster/snd_laz_c.wav",100,100) end

        local hitCount = self:DoSimpleSlash()

if hitCount > 0 then
    local currentTP = ply:GetNWInt("TP", 0)
    ply:SetNWInt("TP", math.min(currentTP + tp, 100))
end
    end

    self.CurrentDamageMul = 1

end

function SWEP:Think()

if self.AttackCharging then

    if CurTime() >= self.AttackStart + self.AttackWindow then

        self.AttackCharging = false

        if SERVER then

            local ply = self:GetOwner()

            if IsValid(ply) then

                net.Start("SusieAttackStop")
                net.Send(ply)

            end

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

function SWEP:DoSimpleSlash()
    local ply = self:GetOwner()
    if not IsValid(ply) then return 0 end

    local startPos = ply:GetShootPos()
    local forward = ply:GetAimVector()

    local range = self.LMB_Range

    local hitEnts = {}
    local hitCount = 0

    ply:LagCompensation(true)

    for i = 1, 5 do
        local tr = util.TraceHull({
            start  = startPos,
            endpos = startPos + forward * range,
            filter = function(ent)
                return ent ~= ply and not hitEnts[ent]
            end,
            mins = Vector(-12, -12, -12),
            maxs = Vector(12, 12, 12),
            mask = MASK_SHOT_HULL,
        })

        local ent = tr.Entity
        if not self:IsDamageableEntity(ent) then
            break
        end

        hitEnts[ent] = true
        hitCount = hitCount + 1
        local dir = forward

        local damage = self.LMB_Damage
            * self.CurrentDamageMul
            * (1 - (i - 1) * 0.1)

        if SERVER then
            local dmg = DamageInfo()
            dmg:SetDamage(damage)
            dmg:SetAttacker(ply)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_SLASH)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
            dmg:SetDamageForce(dir * 600)
            dmg:SetDamagePosition(tr.HitPos)
            ent:TakeDamageInfo(dmg)
        end

        -- Эффекты: кровь для живых, искры для структур
        if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
            for c = 1, 8 do
                timer.Simple(c * 0.02, function()
                    if not IsValid(ent) then return end
                    local eff = EffectData()
                    eff:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                    eff:SetNormal(VectorRand():GetNormalized())
                    eff:SetScale(12)
                    util.Effect("BloodImpact", eff, true, true)
                end)
            end

            if ent:IsPlayer() then
                ent:ViewPunch(Angle(
                    math.Rand(-15, 15),
                    math.Rand(-15, 15),
                    math.Rand(-15, 15)
                ))
            end
        else
            local eff = EffectData()
            eff:SetOrigin(tr.HitPos)
            eff:SetNormal(tr.HitNormal)
            util.Effect("cball_explode", eff, true, true)
        end

        ent:EmitSound("weapons/knife/knife_hit1.wav", 90, 70)
		        self:DoHitFx(ent, damage, tr, DMG_BULLET)
        startPos = tr.HitPos + forward * 10
        range = self.LMB_Range - (startPos - ply:GetShootPos()):Length()

        if range <= 0 then break end
    end

    ply:LagCompensation(false)

    self.Idle = 0
    if IsValid(ply:GetViewModel()) then
        self.IdleTimer = CurTime() + ply:GetViewModel():SequenceDuration()
    end

    return hitCount
end
SWEP.BusterUses = 0
SWEP.RedBuster = false


function SWEP:SecondaryAttack()
    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if CLIENT then return end

    local tpCost = self.RedBuster and 48 or 36

    local tp = ply:GetNWInt("TP", 0)
    if tp < tpCost then return end

    ply:SetNWInt("TP", tp - tpCost)

    self:SetNextSecondaryFire(CurTime() + 2)

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)

    ply:ViewPunch(Angle(
        math.Rand(-10, 10),
        math.Rand(-10, 10),
        math.Rand(-10, 10)
    ))

    self.Idle = 0
    self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()

    if self.RedBuster then
        ply:EmitSound("weapons/buster/snd_scytheburst.wav", 100, 100)
    else
        ply:EmitSound("weapons/buster/snd_rudebuster_swing.wav", 100, 100)
    end

    local ent = ents.Create(self.RedBuster and "ent_red_buster" or "ent_rude_buster")
    if not IsValid(ent) then return end

    ent:SetPos(ply:GetShootPos() + ply:GetAimVector() * 40)
    ent:SetAngles(ply:EyeAngles() + Angle(90, 0, 0))
    ent.Owner = ply
    ent:Spawn()
    ent:Activate()

    local phys = ent:GetPhysicsObject()
    if IsValid(phys) then
        phys:SetVelocity(ply:GetAimVector() * (self.RedBuster and 2200 or 1800))
        phys:EnableGravity(false)
        phys:EnableDrag(false)
    end

    -- Прокачка Rude Buster
    if not self.RedBuster then
        self.BusterUses = (self.BusterUses or 0) + 1

        if self.BusterUses >= 5 then
            self.RedBuster = true
			self:SetNWBool("RedBuster", true)
            ply:EmitSound("weapons/buster/snd_creepyjingle.wav", 100, 100)
self.PerfectWidth = 0.2        -- размер идеальной зоны 

self.MinDamageMul = 0.6
self.MaxDamageMul = 1.85
        end
    end
end




if CLIENT then

    local attackStart = 0
    local attackLength = 0
    local active = false

    net.Receive("SusieAttackStart", function()

        attackStart = net.ReadFloat()
        attackLength = net.ReadFloat()

        active = true

    end)

    net.Receive("SusieAttackStop", function()

        active = false

    end)

    hook.Add("HUDPaint","SusieAttackBar",function()

        if not active then return end

        local t = (CurTime() - attackStart) / attackLength

        if t >= 1 then
            active = false
            return
        end


        t = t ^ 1.45

        local w = 420
        local h = 10

        local x = ScrW()/2 - w/2
        local y = ScrH()/2 + 150

        surface.SetDrawColor(255,255,255,40)
        surface.DrawRect(x,y,w,2)

        local perfectWidth = w * 0.08

        surface.SetDrawColor(255,60,60)

        surface.DrawRect(
            x,
            y-8,
            3,
            18
        )

        local barX = x + w * (1 - t)

        surface.SetDrawColor(255,255,255)

        surface.DrawRect(
            barX,
            y-12,
            4,
            26
        )

        surface.SetDrawColor(255,255,255,80)

        surface.DrawRect(
            barX-3,
            y-14,
            10,
            30
        )

    end)

end

if CLIENT then
	surface.CreateFont("SusieTPFont", {
    font = "Segoe UI",
    size = 34,
    weight = 900,
    italic = true,
    antialias = true,
    extended = true
})
    local displayedTP = 0

    hook.Add("HUDPaint", "SusieTPBar", function()

        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) then return end
if not IsValid(wep) or wep:GetClass() ~= "weapon_book_buster" then return end

        local tp = math.Clamp(ply:GetNWInt("TP", 0), 0, 100)

        displayedTP = Lerp(FrameTime() * 8, displayedTP, tp)


        local barW = 22
        local barH = 260

        local x = 80
        local y = ScrH() * 0.5 - barH * 0.5


        surface.SetDrawColor(70, 15, 15, 255)
        surface.DrawRect(x, y, barW, barH)

        local fill = displayedTP / 100
        local fillH = barH * fill

        local t = tp / 100

local r = Lerp(t, 230, 255)
local g = Lerp(t, 140, 215)
local b = Lerp(t, 30, 70)

surface.SetDrawColor(r, g, b, 255)

        surface.DrawRect(
            x,
            y + barH - fillH,
            barW,
            fillH
        )


        surface.SetDrawColor(255,255,255,40)
        surface.DrawOutlinedRect(x, y, barW, barH, 1)


draw.SimpleTextOutlined(
    math.Round(displayedTP) .. "%",
    "SusieTPFont",
    x + barW - 85,
    y + 155,
    Color(255,220,120),
    TEXT_ALIGN_LEFT,
    TEXT_ALIGN_BOTTOM,
    2,
    Color(0,0,0)
)

draw.SimpleTextOutlined(
    "T",
    "SusieTPFont",
    x + barW - 65,
    y + 95,
    Color(255,255,255),
    TEXT_ALIGN_LEFT,
    TEXT_ALIGN_BOTTOM,
    2,
    Color(0,0,0)
)

draw.SimpleTextOutlined(
    "P",
    "SusieTPFont",
    x + barW - 65,
    y + 125,
    Color(255,255,255),
    TEXT_ALIGN_LEFT,
    TEXT_ALIGN_BOTTOM,
    2,
    Color(0,0,0)
)
end)
end



function SWEP:Deploy()
self:SetWeaponHoldType( self.HoldType )
self.Weapon:SendWeaponAnim( ACT_VM_DRAW )
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    self:EmitSound("weapons/book_sword_draw.ogg", 75, 100) 

return true
end


if SERVER then
    local lastSound = {}

    hook.Add("EntityTakeDamage", "AxeDamageSound", function(target, dmginfo)
        if not IsValid(target) or not target:IsPlayer() then return end

        local wep = target:GetActiveWeapon()
        if not IsValid(wep) then return end

        if wep:GetClass() ~= "weapon_book_buster" then return end

        local ply = target
        local ct = CurTime()

        lastSound[ply] = lastSound[ply] or 0
        if ct < lastSound[ply] then return end
        lastSound[ply] = ct + 0.01

        ply:EmitSound("weapons/buster/snd_hurt1.wav", 100, 100)
    end)
end

SWEP.HealLevel = 0

function SWEP:Reload()
    if CLIENT then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if self.NextHeal and self.NextHeal > CurTime() then return end
    self.NextHeal = CurTime() + 2

    local level = math.Clamp(self.HealLevel or 0, 0, 30)

    local heal = 2 + level * 4
    local cost = 100 - level * 4

    if ply:GetNWInt("TP",0) < cost then return end

    if ply:EyeAngles().pitch > 70 then
		
        ply:SetNWInt("TP", ply:GetNWInt("TP") - cost)
		local maxHP = ply:GetMaxHealth()
local overhealMult = 1 + (level / 15) * 0.5

ply:SetHealth(math.min(ply:Health() + heal, maxHP * overhealMult))

        self:LevelHeal()
			        ply:EmitSound("weapons/buster/snd_spellcast.wav")
			    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_DRAW)

    ply:ViewPunch(Angle(
        math.Rand(-10,10),
        math.Rand(-10,10),
        math.Rand(-10,10)
    ))
    self.Idle = 0
    self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()	

        return
    end

    ply:SetNWInt("TP", ply:GetNWInt("TP") - cost)

    local ent = ents.Create("ent_okheal")
    if not IsValid(ent) then return end

    ent.Owner = ply
    ent.HealAmount = heal

    ent:SetPos(ply:GetShootPos()+ply:GetAimVector()*40)
    ent:SetAngles(ply:EyeAngles())
		
    ent:Spawn()
	ent.HealLevel = self.HealLevel or 0
		    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_MISSCENTER)

    ply:ViewPunch(Angle(
        math.Rand(-10,10),
        math.Rand(-10,10),
        math.Rand(-10,10)
    ))
    self.Idle = 0
    self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()	
	        ply:EmitSound("weapons/buster/snd_spellcast.wav")

    local phys = ent:GetPhysicsObject()
    if IsValid(phys) then
        phys:SetVelocity(ply:GetAimVector()*1400)
    end

    self:LevelHeal()
end

function SWEP:LevelHeal()
    self.HealLevel = math.min((self.HealLevel or 0)+1,15)
	self:SetNWInt("HealLevel", self.HealLevel)
end


if CLIENT then

    surface.CreateFont("SusieSpellFont", {
        font = "Segoe UI",
        size = 34,
        weight = 900,
        italic = false,
        antialias = true,
        extended = true
    })
	
    hook.Add("HUDPaint", "SusieSpellHUD", function()

        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) then return end
        if wep:GetClass() ~= "weapon_book_buster" then return end

        local red = wep:GetNWBool("RedBuster", false)
        local healLevel = math.Clamp(wep:GetNWInt("HealLevel", 0), 0, 30)

        local healCost = 100 - healLevel * 4
        local healAmount = 2 + healLevel * 4

        local sw = ScrW()
        local sh = ScrH()

        local x = sw - 35
        local y = sh - 120

        draw.SimpleTextOutlined(
            red and "Red Buster TP: 48" or "Rude Buster TP: 36",
            "SusieSpellFont",
            x,
            y,
            red and Color(255, 70, 70) or Color(220, 0, 255),
            TEXT_ALIGN_RIGHT,
            TEXT_ALIGN_BOTTOM,
            2,
            Color(0, 0, 0)
        )
		local healName

if healLevel <= 5 then
    healName = "UltimatHeal"
elseif healLevel <= 10 then
    healName = "UltraHeal"
elseif healLevel <= 14 then
    healName = "OKHeal"
else
    healName = "BetterHeal"
end
draw.SimpleTextOutlined(
    string.format("%s TP: %d HP: %d", healName, healCost, healAmount),
    "SusieSpellFont",
    x,
    y + 38,
    Color(0, 255, 120),
    TEXT_ALIGN_RIGHT,
    TEXT_ALIGN_BOTTOM,
    2,
    Color(0, 0, 0)
)

    end)

end
AddCSLuaFile()

SWEP.Base = "weapon_book_base_melee"
SWEP.CustomDrawSound = "weapons/book_sword_draw.ogg"
SWEP.PrintName = "'Frostmourne' Runeblade"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"

SWEP.Spawnable = true
SWEP.AdminOnly = false


SWEP.HoldType = "melee2"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(-1.796, -2.515, -15.09), angle = Angle(23.713, -2.156, -28.024) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(1.078, -2.874, -1.437), angle = Angle(-2.156, -4.311, -38.802) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(2.156, 51.737, 45.269) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-2.156, 0, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(-0.28, 0, -1.44)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props_canal/bridge_pillar02.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.015, -1.054, -6.24), angle = Angle(2.264, -2.264, 33.962), size = Vector(0.04, 0.04, 0.06), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/metal_combinebridge001", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 14.5), angle = Angle(0, 0, 0), size = Vector(0.06, 0.06, 0.06), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/metal_combinebridge001", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1.322, 1.103, 0.425), angle = Angle(23.246, -142.73599, 178.03), size = Vector(0.5, 0.5, 0.5), color = Color(130, 238, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1.351, -0.589, 0.154), angle = Angle(22.114, 27.239, 177.935), size = Vector(0.5, 0.5, 0.5), color = Color(130, 238, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1.094, -2.022, 0.246), angle = Angle(80.193, 18.696, 19.289), size = Vector(1, 0.5, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/metal_combinebridge001", skin = 0, bodygroup = {} },
	["element_name111+"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.884, 2.241, -0.113), angle = Angle(84.683, -72.017, -82.576), size = Vector(1, 0.5, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/metal_combinebridge001", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 0), angle = Angle(0, -61.132, 0), size = Vector(0.4, 0.2, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/metal_combinebridge001", skin = 0, bodygroup = {} },
	["element_name11111"] = { type = "Sprite", sprite = "effects/ar2_altfire1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(1.331, 0.787, 0.375), size = { x = 1, y = 1 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111+"] = { type = "Sprite", sprite = "effects/ar2_altfire1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(1.222, -0.755, 0.37), size = { x = 1, y = 1 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111++"] = { type = "Sprite", sprite = "effects/ar2_altfire1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-3.922, 1.236, -1.645), size = { x = 1, y = 1 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111+++"] = { type = "Sprite", sprite = "effects/ar2_altfire1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-4.325, -0.356, -1.718), size = { x = 1, y = 1 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111++++++"] = { type = "Sprite", sprite = "effects/rollerglow", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-4.293, -0.965, 9.423), size = { x = 4, y = 4 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111+++++++"] = { type = "Sprite", sprite = "effects/rollerglow", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-5.814, -0.691, 12.707), size = { x = 4, y = 4 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111++++++++"] = { type = "Sprite", sprite = "effects/rollerglow", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-7.455, -0.518, 16.244), size = { x = 4, y = 4 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111+++++++++"] = { type = "Sprite", sprite = "effects/rollerglow", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-10.271, -0.186, 20.099), size = { x = 4, y = 4 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111++++++++++"] = { type = "Sprite", sprite = "effects/rollerglow", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-12.02, 0.602, 23.965), size = { x = 4, y = 4 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name111111"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.662, -0.013, -2.872), angle = Angle(169.811, -95.094, 86.038), size = Vector(0.05, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name111111+"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.646, 0.146, -2.809), angle = Angle(171.162, 98.782, 89.11), size = Vector(0.05, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name111111++"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.435, 0.374, -3.509), angle = Angle(156.811, 109.68, 121.604), size = Vector(0.05, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name111111+++"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-2.091, 0.891, -4.072), angle = Angle(-177.049, -82.112, 68.753), size = Vector(0.05, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name1111111"] = { type = "Model", model = "models/hunter/plates/tri2x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(5, 0, -1.5), angle = Angle(0, 0, 90), size = Vector(0.1, 0.05, 0.1), color = Color(157, 157, 157, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1111111+"] = { type = "Model", model = "models/hunter/plates/tri2x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(-4.494, 0.306, -1.495), angle = Angle(0, 180, 90), size = Vector(0.1, 0.05, 0.1), color = Color(174, 174, 174, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1111111++"] = { type = "Model", model = "models/hunter/plates/tri2x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(-6.821, 0.228, -2.87), angle = Angle(0, 0, -90), size = Vector(0.05, 0.025, 0.1), color = Color(157, 157, 157, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1111111+++"] = { type = "Model", model = "models/hunter/plates/tri2x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(7.271, 0.024, -2.945), angle = Angle(0, -180, -90), size = Vector(0.05, 0.025, 0.1), color = Color(180, 180, 180, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name11111111"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(-0.05, 0.164, -1.961), angle = Angle(90, 90, 0), size = Vector(0.3, 0.25, 0.1), color = Color(187, 187, 187, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name11111111+"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(-0.05, 0.164, -1.961), angle = Angle(90, 90, 0), size = Vector(3.5, 0.25, 0.025), color = Color(168, 204, 201, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name11111111++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(-0.05, 0.164, -1.961), angle = Angle(90, 90, 0), size = Vector(3, 0.15, 0.035), color = Color(123, 144, 161, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name111111111"] = { type = "Model", model = "models/props_rooftop/sign_letter02_e002.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111111++", pos = Vector(-7.434, -0.646, 0.168), angle = Angle(90, 45.283, 0), size = Vector(0.1, 0.02, 0.02), color = Color(0, 191, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/mat/mat_phx_metallic", skin = 0, bodygroup = {} },
	["element_name111111111+"] = { type = "Model", model = "models/props_rooftop/sign_letter02_rus1002.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111111++", pos = Vector(-12.342, -0.753, 0.273), angle = Angle(90, 131.321, 0), size = Vector(0.1, 0.02, 0.02), color = Color(0, 191, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/mat/mat_phx_metallic", skin = 0, bodygroup = {} },
	["element_name111111111++"] = { type = "Model", model = "models/props_rooftop/sign_letter02_k002.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111111++", pos = Vector(-15.114, 0.366, 0.283), angle = Angle(90, -47.547, 0), size = Vector(0.1, 0.02, 0.02), color = Color(0, 191, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/mat/mat_phx_metallic", skin = 0, bodygroup = {} },
	["element_name111111111+++"] = { type = "Model", model = "models/props_rooftop/sign_letter02_rus2002.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111111++", pos = Vector(-20.5, 0.238, 0.25), angle = Angle(90, -147.17, 0), size = Vector(0.1, 0.02, 0.02), color = Color(0, 191, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/mat/mat_phx_metallic", skin = 0, bodygroup = {} },
	["element_name111111111++++"] = { type = "Model", model = "models/props_rooftop/sign_letter_f001b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111111++", pos = Vector(-24.905, 0.626, 0.214), angle = Angle(90, -147.17, 0), size = Vector(0.1, 0.08, 0.08), color = Color(0, 191, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/mat/mat_phx_metallic", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props_canal/bridge_pillar02.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.085, 2.604, -5.973), angle = Angle(-4.528, 45.283, -13.585), size = Vector(0.04, 0.04, 0.06), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/metal_combinebridge001", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 14.5), angle = Angle(0, 0, 0), size = Vector(0.06, 0.06, 0.06), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/metal_combinebridge001", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1.322, 1.103, 0.425), angle = Angle(23.246, -142.73599, 178.03), size = Vector(0.5, 0.5, 0.5), color = Color(130, 238, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1.351, -0.589, 0.154), angle = Angle(22.114, 27.239, 177.935), size = Vector(0.5, 0.5, 0.5), color = Color(130, 238, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1.346, -1.895, 0.228), angle = Angle(95.372, 4.514, 16.172), size = Vector(1.9, 0.75, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/metal_combinebridge001", skin = 0, bodygroup = {} },
	["element_name111+"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1.538, 2.015, 0.289), angle = Angle(94.202, -70.681, -87.054), size = Vector(1.9, 0.75, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/metal_combinebridge001", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 0), angle = Angle(0, -61.132, 0), size = Vector(0.4, 0.2, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/metal_combinebridge001", skin = 0, bodygroup = {} },
	["element_name11111"] = { type = "Sprite", sprite = "effects/ar2_altfire1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(1.46, 0.762, 0.401), size = { x = 1, y = 1 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111+"] = { type = "Sprite", sprite = "effects/ar2_altfire1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(1.64, -0.815, 0.509), size = { x = 1, y = 1 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111++"] = { type = "Sprite", sprite = "effects/ar2_altfire1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-3.922, 1.236, -1.645), size = { x = 1, y = 1 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111+++"] = { type = "Sprite", sprite = "effects/ar2_altfire1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-4.325, -0.356, -1.718), size = { x = 1, y = 1 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111++++"] = { type = "Sprite", sprite = "effects/rollerglow", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(3.309, 4.331, 1.42), size = { x = 2.5, y = 2.5 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111+++++"] = { type = "Sprite", sprite = "effects/rollerglow", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(3.603, 4.073, -2.028), size = { x = 2.5, y = 2.5 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111++++++"] = { type = "Sprite", sprite = "effects/rollerglow", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-5.482, 0.124, 9.046), size = { x = 4, y = 4 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111+++++++"] = { type = "Sprite", sprite = "effects/rollerglow", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-6.982, 0.029, 12.526), size = { x = 4, y = 4 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111++++++++"] = { type = "Sprite", sprite = "effects/rollerglow", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-8.713, 0.474, 16.238), size = { x = 4, y = 4 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111+++++++++"] = { type = "Sprite", sprite = "effects/rollerglow", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-10.401, 0.389, 19.967), size = { x = 4, y = 4 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111++++++++++"] = { type = "Sprite", sprite = "effects/rollerglow", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-12.025, 0.597, 23.924), size = { x = 4, y = 4 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name111111"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.662, -0.013, -2.872), angle = Angle(169.811, -95.094, 86.038), size = Vector(0.05, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name111111+"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.646, 0.146, -2.809), angle = Angle(171.162, 98.782, 89.11), size = Vector(0.05, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name111111++"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.435, 0.374, -3.509), angle = Angle(156.811, 109.68, 121.604), size = Vector(0.05, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name111111+++"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-2.091, 0.891, -4.072), angle = Angle(-177.049, -82.112, 68.753), size = Vector(0.05, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name1111111"] = { type = "Model", model = "models/hunter/plates/tri2x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(5, 0, -1.5), angle = Angle(0, 0, 90), size = Vector(0.1, 0.05, 0.1), color = Color(157, 157, 157, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1111111+"] = { type = "Model", model = "models/hunter/plates/tri2x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(-4.494, 0.306, -1.495), angle = Angle(0, 180, 90), size = Vector(0.1, 0.05, 0.1), color = Color(174, 174, 174, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1111111++"] = { type = "Model", model = "models/hunter/plates/tri2x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(-6.821, 0.228, -2.87), angle = Angle(0, 0, -90), size = Vector(0.05, 0.025, 0.1), color = Color(157, 157, 157, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1111111+++"] = { type = "Model", model = "models/hunter/plates/tri2x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(7.271, 0.024, -2.945), angle = Angle(0, -180, -90), size = Vector(0.05, 0.025, 0.1), color = Color(180, 180, 180, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name11111111"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(-0.05, 0.164, -1.961), angle = Angle(90, 90, 0), size = Vector(0.3, 0.25, 0.1), color = Color(187, 187, 187, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name11111111+"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(-0.05, 0.164, -1.961), angle = Angle(90, 90, 0), size = Vector(3.5, 0.25, 0.025), color = Color(168, 204, 201, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name11111111++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111", pos = Vector(-0.05, 0.164, -1.961), angle = Angle(90, 90, 0), size = Vector(3, 0.15, 0.035), color = Color(123, 144, 161, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name111111111"] = { type = "Model", model = "models/props_rooftop/sign_letter02_e002.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111111++", pos = Vector(-7.434, -0.646, 0.168), angle = Angle(90, 45.283, 0), size = Vector(0.1, 0.02, 0.02), color = Color(0, 191, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/mat/mat_phx_metallic", skin = 0, bodygroup = {} },
	["element_name111111111+"] = { type = "Model", model = "models/props_rooftop/sign_letter02_rus1002.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111111++", pos = Vector(-12.342, -0.753, 0.273), angle = Angle(90, 131.321, 0), size = Vector(0.1, 0.02, 0.02), color = Color(0, 191, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/mat/mat_phx_metallic", skin = 0, bodygroup = {} },
	["element_name111111111++"] = { type = "Model", model = "models/props_rooftop/sign_letter02_k002.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111111++", pos = Vector(-15.114, 0.366, 0.283), angle = Angle(90, -47.547, 0), size = Vector(0.1, 0.02, 0.02), color = Color(0, 191, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/mat/mat_phx_metallic", skin = 0, bodygroup = {} },
	["element_name111111111+++"] = { type = "Model", model = "models/props_rooftop/sign_letter02_rus2002.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111111++", pos = Vector(-20.5, 0.238, 0.25), angle = Angle(90, -147.17, 0), size = Vector(0.1, 0.02, 0.02), color = Color(0, 191, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/mat/mat_phx_metallic", skin = 0, bodygroup = {} },
	["element_name111111111++++"] = { type = "Model", model = "models/props_rooftop/sign_letter_f001b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111111++", pos = Vector(-24.905, 0.626, 0.214), angle = Angle(90, -147.17, 0), size = Vector(0.1, 0.08, 0.08), color = Color(0, 191, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/mat/mat_phx_metallic", skin = 0, bodygroup = {} }
}



SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = false

SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"
SWEP.Purpose      = "Did you ever hear the tragedy of the Lich King? I thought not. It’s not a story some fellow stranger would tell you. It’s a Death Knight legend. Prince of human kingdom became a Dark Lord of the Scourge, so powerful and so wise he could use his necromatic powers to create undeath… He had such a knowledge of necromancy, he could even keep the ones he cared about from dying permanently. Ironic, he attempted to save others from death, but couldn't do so to himself.'"
SWEP.Instructions = "Hold LMB - Charge up Obliterate, Release LMB - Obliterate, RMB - Summon 2 Undead for 4 souls, RMB while holding LMB - Death Grip, R - Remorseless Winter. Obliterate has light attacks and charged attacks. If you have at least charged at least 50% of Rune Strike you will also launch Death Coil. Passive: Collect souls on kills. Souls grants Health, Armor and Obliterate Max Damage; All attacks inflict low Freeze."

SWEP.ChargeTimeMax = 1.7
SWEP.MinDamage = 32
SWEP.BaseMaxDamage = 64   -- базовый (без душ)
SWEP.MaxDamage     = 64   -- текущий (растёт от душ)
SWEP.SlashRange = 95
SWEP.SlashAngle = math.cos(math.rad(20))

SWEP.ViewModelFOV_Default = 70
SWEP.ViewModelFOV_Charged = 50
if SERVER then
    util.AddNetworkString("SnowstormParticles")
end

function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end
    
    local ply = self:GetOwner()
    if not IsValid(ply) then return end


    if not self.IsCharging then
        self.IsCharging = true
        self.ChargeStart = CurTime()

        ply:EmitSound("physics/plaster/drywall_impact_soft3.wav", 100, 50)
    end
end
SWEP.WhisperSounds = { 
    "npc/stalker/stalker_alert1b.wav",
    "npc/stalker/stalker_alert2b.wav",
    "npc/stalker/stalker_alert3b.wav"
}
SWEP.S1 = 0
SWEP.S2 = 0
SWEP.S3 = 0
SWEP.WhisperInterval = 20 
SWEP.NextWhisperTime = 0
function SWEP:Think()
local ply = self:GetOwner()
    if not IsValid(ply) then return end
	
   if ply:KeyDown(IN_ATTACK) and CurTime() >= self:GetNextPrimaryFire() then
        self:SetHoldType("melee")
        if not self.LMB_HoldStart then
            self.LMB_HoldStart = CurTime()
        end

        local chargeProgress = math.min((CurTime() - self.LMB_HoldStart) / self.ChargeTimeMax, 1)

        local targetFOV = self.ViewModelFOV_Default - 
                          (self.ViewModelFOV_Default - self.ViewModelFOV_Charged) * chargeProgress
						          local holdTimeS = math.min(CurTime() - self.LMB_HoldStart, self.ChargeTimeMax)

		 if holdTimeS >= self.SkullChargeThreshold and self.S1 == 0 then
		 self.S1 = 1
		        ply:EmitSound("player/footsteps/chainlink2.wav", 50, 50 )
end				  
 if holdTimeS >= self.ChargeTimeMax and self.S2 == 0  then
 self.S2 = 1
		        ply:EmitSound("player/footsteps/chainlink2.wav", 50, 25 )
end
 if holdTimeS >= 0.1 and self.S3 == 0  then
 self.S3 = 1
		        ply:EmitSound("player/footsteps/chainlink2.wav", 50, 150 )
end
        self.ViewModelFOV = targetFOV

    elseif self.LMB_HoldStart then

        local holdTime = math.min(CurTime() - self.LMB_HoldStart, self.ChargeTimeMax)
        local frac = holdTime / self.ChargeTimeMax

        local damage = Lerp(frac, self.MinDamage, self.MaxDamage)

		                        ply:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-10,10), math.Rand(-10,10)))

        self:SetHoldType("melee2")
 ply:SetAnimation(PLAYER_ATTACK1)
     self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
  ply:EmitSound("weapons/Deathknight_Froststrike1.ogg", 100, 100 - frac * 30)

        if SERVER then
            self:DoChargedSlash(damage)
			 if holdTime >= self.SkullChargeThreshold then
        ply:EmitSound("weapons/DeathKnight_DeathpactCaster.ogg", 100, 100)
        self:SpawnSkull()
    end
        end

        self.ViewModelFOV = self.ViewModelFOV_Default
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()

        self.LMB_HoldStart = nil
        self:SetNextPrimaryFire(CurTime() + 1)
    end
	
    if CurTime() >= self.NextWhisperTime then
        if math.random() < 0.5 then
            local soundPath = self.WhisperSounds[math.random(1, #self.WhisperSounds)]
            ply:EmitSound(soundPath, 25, 35)
        end

        self.NextWhisperTime = CurTime() + math.random(10, 30)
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



function SWEP:DoChargedSlash(damage)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self.ViewModelFOV = 70
    self.S1 = 0
    self.S2 = 0
    self.S3 = 0

    -- Через базу: конус-удар + frost stack на каждую цель
local hit =     self:ApplyHullHit(
        self.SlashRange, -- range (длина удара, 95)
        25,              -- width (ширина коробки, 25 - подбери под себя)
        damage, 
        800 + damage * 10,
        function(ent, dir, actualDamage)
            if AddIceDamage and actualDamage > 0 then
                AddIceDamage(ent, actualDamage)
            end

            ent:EmitSound("weapons/SPELL_DK_Obliterate_Cast_01.ogg", 100, 100)
            if ent:IsPlayer() then
                ent:ViewPunch(Angle(math.Rand(-22,22), math.Rand(-22,22), math.Rand(-22,22)))
            end
        end,
        true  -- bulletFx
    )
    -- Звук удара только если кого-то задели
    if hit then
        ply:EmitSound("weapons/SPELL_DK_Obliterate_Cast_01.ogg", 100, 100)
    end
end

SWEP.SkullDamage = 28
SWEP.SkullSpeed = 1650
SWEP.SkullLifeTime = 5
SWEP.SkullChargeThreshold = 0.75

function SWEP:SpawnSkull()
    if CLIENT then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local skull = ents.Create("base_anim")
    if not IsValid(skull) then return end

    skull:SetModel("models/Gibs/HGIBS.mdl")
    local spawnPos = ply:GetShootPos() + ply:GetAimVector() * 40
    skull:SetPos(spawnPos)
    skull:SetAngles(ply:EyeAngles())
    skull:Spawn()
    skull:SetModelScale(2, 0)
    skull:SetMoveType(MOVETYPE_FLY)
    skull:SetSolid(SOLID_BBOX)
    skull:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
    skull:SetTrigger(true)
    skull:SetOwner(ply)
    skull:SetColor(Color(0, 200, 255))
    skull:SetVelocity(ply:GetAimVector() * self.SkullSpeed)

    util.SpriteTrail(
        skull,
        0,
        Color(0, 200, 255),
        false,
        8,
        0,
        0.5,
        1 / 8 * 0.5,
        "trails/smoke"
    )

    function skull:StartTouch(ent)
        if not IsValid(ent) then return end
        if ent == ply then return end
        if ent == self:GetOwner() then return end
        if ent:IsWorld() then self:Remove() return end

        -- Проверка через базу — можно ли бить по энтити
        local damageable =
            ent:IsPlayer()
            or ent:IsNPC()
            or ent:IsNextBot()
            or (ent.GetTeamId and ent:GetTeamId())

        if not damageable then
            self:Remove()
            return
        end

        -- Урон
        local dmg = DamageInfo()
        dmg:SetDamage(24)
        dmg:SetAttacker(ply)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_DIRECT)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
        dmg:SetDamagePosition(ent:WorldSpaceCenter())
        ent:TakeDamageInfo(dmg)

        -- Frost stack
        if AddDirectFrostStack then
            AddDirectFrostStack(ent, 20)
        end

        -- Эффект
        if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
            local eff = EffectData()
            eff:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
            eff:SetNormal(VectorRand():GetNormalized())
            eff:SetScale(1)
            util.Effect("bloodspray", eff, true, true)
        else
            local eff = EffectData()
            eff:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
            eff:SetNormal(VectorRand():GetNormalized())
            eff:SetScale(1)
            util.Effect("cball_explode", eff, true, true)
        end

        self:Remove()
    end

    timer.Simple(self.SkullLifeTime, function()
        if IsValid(skull) then
            skull:Remove()
        end
    end)
end
SWEP.SnowstormCooldown = 20   
SWEP.SnowstormDuration = 8   
SWEP.SnowstormRadius = 250    
SWEP.SnowstormDamage = 6     
SWEP.SnowstormFreezeChance = 1 

SWEP.NextSnowstorm = 0

function SWEP:ActivateSnowstorm()
    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local curTime = CurTime()
    if curTime < self.NextSnowstorm then
        return
    end

    self.NextSnowstorm = curTime + self.SnowstormCooldown
	        ply:EmitSound("ambient/wind/wind_moan4.wav", 100, 75)

				ApplyBookEffect(ply, "remwint", "Remorseless Winter", 8, Color(67,139,153,255))
			timer.Simple(8,function()
						RemoveBookEffect(ply, "remwint")
										ApplyBookEffect(ply, "remwintcd", "Remorseless Winter Cooldown", 12, Color(47,119,123,255))


			end)
				timer.Simple(12,function()
						RemoveBookEffect(ply, "remwintcd")


			end)
    if SERVER then
    local endTime = curTime + self.SnowstormDuration

local timerName = "SnowstormTimer_" .. ply:EntIndex()

timer.Create(timerName, 0.5, self.SnowstormDuration, function()

    if not IsValid(ply) or not ply:Alive() then
        timer.Remove(timerName)
        return
    end

        net.Start("SnowstormParticles")
        net.WriteVector(ply:GetPos())
        net.Broadcast() 

                for _, ent in pairs(ents.FindInSphere(ply:GetPos(), self.SnowstormRadius)) do
            if not IsValid(ent) then continue end
            if ent == ply then continue end
            if ent:IsWorld() then continue end

            -- Проверка типа: живые или постройка
            local damageable =
                ent:IsPlayer()
                or ent:IsNPC()
                or ent:IsNextBot()
                or (ent.GetTeamId and ent:GetTeamId())

            if not damageable then continue end
            if ent.Health and ent:Health() <= 0 then continue end

            -- Урон
            local dmg = DamageInfo()
            dmg:SetDamage(self.SnowstormDamage)
            dmg:SetAttacker(ply)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_GENERIC)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
            dmg:SetDamagePosition(ent:WorldSpaceCenter())
            ent:TakeDamageInfo(dmg)

            -- Frost stack
            if AddDirectFrostStack then
                AddDirectFrostStack(ent, 5)
            end

            -- Заморозка только для игроков / NPC
            if ent:IsPlayer() or ent:IsNPC() then
                if math.random(1, 100) <= self.SnowstormFreezeChance then
                    if ent:IsPlayer() then
                        ent:Freeze(true)
                        timer.Simple(1, function()
                            if IsValid(ent) then ent:Freeze(false) end
                        end)
                    elseif ent:IsNPC() and ent.SetSchedule then
                        ent:SetSchedule(SCHED_IDLE_STAND)
                    end
                end
            end
        end
    
	end)
end


end

 if CLIENT then
    local SNOW_RADIUS = 250 
    local SNOW_PARTICLES_PER_TICK = 32

    net.Receive("SnowstormParticles", function()
        local pos = net.ReadVector()
        local emitter = ParticleEmitter(pos)
        if not IsValid(emitter) then return end

        for i = 1, SNOW_PARTICLES_PER_TICK do
            local offset = VectorRand()
            offset:Normalize()
            offset = offset * math.Rand(0, SNOW_RADIUS)

            local particle = emitter:Add("particle/smokesprites_0001", pos + offset)
            if particle then
                particle:SetVelocity(VectorRand() * 20)
                particle:SetLifeTime(0)
                particle:SetDieTime(5)
                particle:SetStartAlpha(120)
                particle:SetEndAlpha(0)
                particle:SetStartSize(math.Rand(20,40))
                particle:SetEndSize(math.Rand(30,60))
                particle:SetColor(100, 150, 255) 
                particle:SetAirResistance(20)
                particle:SetGravity(Vector(0,0,10))
            end
        end

        emitter:Finish()
    end)
end
hook.Add("PlayerDeath", "Frostmourne_StopSnowstorm", function(ply)

    timer.Remove("SnowstormTimer_" .. ply:EntIndex())

end)
function SWEP:StopSnowstorm()
    local ply = self:GetOwner()
	
    if not IsValid(ply) then return end

    timer.Remove("SnowstormTimer_" .. ply:EntIndex())

    RemoveBookEffect(ply, "remwint")
end
function SWEP:Reload()
    self:ActivateSnowstorm()
	    local ply = self:GetOwner()


end
SWEP.Souls = 0                  
SWEP.SoulHealthBonus = 10       
SWEP.SoulArmorBonus = 10        
SWEP.SoulMaxHealth = 200        
SWEP.SoulMaxArmor = 200         

if SERVER then
    util.AddNetworkString("FrostmourneUpdateSouls")

    -- =========================================================
    -- ХЕЛПЕРЫ: состояние хранится на игроке, не на SWEP.
    --   ply.FrostmourneSouls         — счётчик душ
    --   ply.FrostmourneBonusDamage   — накопленный бонус к MaxDamage
    -- =========================================================
    local function GetSouls(ply)
        if not IsValid(ply) then return 0 end
        return ply.FrostmourneSouls or 0
    end

    local function GetBonusDamage(ply)
        if not IsValid(ply) then return 0 end
        return ply.FrostmourneBonusDamage or 0
    end

    local function SetSouls(ply, souls, bonusDamage)
        if not IsValid(ply) then return end
        souls = math.max(0, math.floor(souls or 0))
        ply.FrostmourneSouls = souls
        if bonusDamage ~= nil then
            ply.FrostmourneBonusDamage = math.max(0, math.floor(bonusDamage))
        end
        ply:SetNWInt("FrostmourneSouls", souls)

        -- Синхронизация HUD (если у клиента открыт Frostmourne)
        net.Start("FrostmourneUpdateSouls")
            net.WriteInt(souls, 16)
        net.Send(ply)
    end

    -- Применить бонус к текущему экземпляру оружия
    local function SyncWeaponFromPlayer(ply)
        if not IsValid(ply) then return end
        local wep = ply:GetWeapon("weapon_book_frostmourne")
        if not IsValid(wep) then return end

        wep.Souls = GetSouls(ply)
        wep.MaxDamage = (wep.BaseMaxDamage or 64) + GetBonusDamage(ply)
    end
function SWEP:GainSoul(ownerPly)
    local ply = ownerPly
    if not IsValid(ply) or not ply:IsPlayer() then
        ply = self:GetOwner()
    end
    if not IsValid(ply) or not ply:IsPlayer() then return end

    local souls = GetSouls(ply) + 1
    local bonus = GetBonusDamage(ply) + 1

    SetSouls(ply, souls, bonus)

    local HP_PER_SOUL    = 20
    local ARMOR_PER_SOUL = 10

    if ply:IsPlayer() then
        ply:SetHealth(ply:Health() + HP_PER_SOUL)


            ply:SetArmor(ply:Armor() + ARMOR_PER_SOUL)
        
    end

    SyncWeaponFromPlayer(ply)

    ply:EmitSound("npc/antlion/distract1.wav", 40, 150)
end


    function SWEP:GainSoulDamageOnly(count)
        count = math.max(1, math.floor(count or 1))

        local ply = self:GetOwner()
        if not IsValid(ply) then return end

        local souls = GetSouls(ply) + count
        local bonus = GetBonusDamage(ply) + count

        SetSouls(ply, souls, bonus)
        SyncWeaponFromPlayer(ply)
    end

    -- =========================================================
    -- ДУШИ С NPC/NextBot (включая крипов BookDota)
    -- =========================================================
    local CREEP_SOUL_CHANCE = 0.15

    hook.Add("OnNPCKilled", "FrostmourneSoulSteal_NPC", function(npc, attacker, inflictor)
        if not IsValid(attacker) or not attacker:IsPlayer() then return end
        local wep = attacker:GetActiveWeapon()
        if not IsValid(wep) then return end
        if wep:GetClass() ~= "weapon_book_frostmourne" then return end

        if npc and npc.CreepClass then
            if math.Rand(0, 1) >= CREEP_SOUL_CHANCE then return end
        end

        wep:GainSoul()
    end)

    hook.Add("EntityKilled", "FrostmourneSoulSteal_Entity", function(ent, attacker, inflictor)
        if not IsValid(ent) or not IsValid(attacker) then return end
        if not attacker:IsPlayer() then return end

        if not ent.CreepClass then return end
        if not (ent.IsNextBot and ent:IsNextBot()) then return end

        if ent._FrostmourneSoulGiven then return end
        ent._FrostmourneSoulGiven = true

        local wep = attacker:GetActiveWeapon()
        if not IsValid(wep) then return end
        if wep:GetClass() ~= "weapon_book_frostmourne" then return end

        if math.Rand(0, 1) >= CREEP_SOUL_CHANCE then return end
        wep:GainSoul()
    end)

    -- =========================================================
    -- СМЕРТЬ ИГРОКА: потеря 25% + передача убийце
    -- =========================================================
    hook.Add("PlayerDeath", "FrostmourneSoulTransfer_OnDeath", function(victim, inflictor, attacker)
        if not IsValid(victim) then return end

        -- ШАГ 1: жертва теряет 25%
        local victimSouls = GetSouls(victim)
        local lostSouls = 0

        if victimSouls > 0 then
            lostSouls = math.floor(victimSouls * 0.25)

            if lostSouls > 0 then
                local oldSouls = victimSouls
                local oldBonus = GetBonusDamage(victim)
                local newBonus = math.max(0, oldBonus - lostSouls)

                -- MaxDamage не должен уйти ниже базового
                SetSouls(victim, victimSouls - lostSouls, newBonus)
                SyncWeaponFromPlayer(victim)

                victim:ChatPrint(string.format(
                    "You lost %d soul(s) on death (%d → %d).",
                    lostSouls, oldSouls, GetSouls(victim)
                ))
            end
        end

        -- ШАГ 2: убийца получает души
        if not IsValid(attacker) or not attacker:IsPlayer() then return end
        if attacker == victim then return end

        -- Обычная +1 (полный GainSoul)
        local killerWep = attacker:GetWeapon("weapon_book_frostmourne")
        if not IsValid(killerWep) then return end

        killerWep:GainSoul()

        -- Душекрадство: только Souls + MaxDamage, без HP/Armor
        if lostSouls > 0 then
            local bonus = lostSouls + 1
            killerWep:GainSoulDamageOnly(bonus)

            attacker:ChatPrint(string.format(
                "Soul harvest! Stole %d soul(s) from %s (+1 bonus, damage only).",
                lostSouls, victim:Nick()
            ))

            attacker:EmitSound("menus/chant2.ogg", 100, 80)
            victim:EmitSound("menus/chant2.ogg", 100, 80)

            local eff = EffectData()
            eff:SetOrigin(victim:WorldSpaceCenter())
            eff:SetScale(2)
            eff:SetColor(200)
            util.Effect("cball_explode", eff, true, true)
        end
    end)

    -- =========================================================
    -- КЛЮЧЕВОЙ ХУК: восстановление состояния при выдаче
    -- оружия (после респавна, после смены карты и т.д.).
    -- =========================================================
    hook.Add("PlayerLoadout", "Frostmourne_RestoreOnSpawn", function(ply)
        if not IsValid(ply) then return end
        timer.Simple(0.1, function()
            if not IsValid(ply) then return end
            SyncWeaponFromPlayer(ply)
        end)
    end)

    -- Дополнительно: если оружие выдаётся напрямую (WeaponEquip),
    -- синхронизируем сразу при экипировке.
    hook.Add("WeaponEquip", "Frostmourne_RestoreOnEquip", function(wep, ply)
        if not IsValid(wep) or not IsValid(ply) then return end
        if wep:GetClass() ~= "weapon_book_frostmourne" then return end

        timer.Simple(0, function()
            if not IsValid(wep) or not IsValid(ply) then return end
            wep.Souls = GetSouls(ply)
            wep.MaxDamage = (wep.BaseMaxDamage or 64) + GetBonusDamage(ply)
        end)
    end)
end
if CLIENT then
    surface.CreateFont("Frostmourne_HUD", {
        font = "Trebuchet24", size = 26, weight = 900, antialias = true
    })
    surface.CreateFont("Frostmourne_HUDSmall", {
        font = "Trebuchet24", size = 18, weight = 700, antialias = true
    })

    hook.Add("HUDPaint", "FrostmourneSoulsHUD", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end
        if not ply:Alive() then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) then return end
        if wep:GetClass() ~= "weapon_book_frostmourne" then return end

        -- Souls берём с NWInt — реплицируется всегда, даже если
        -- wep.Souls на клиенте устарел после респавна.
        local souls = ply:GetNWInt("FrostmourneSouls", 0)

        -- Сколько нужно на скелетов (RMB без LMB)
        local SUMMON_COST = 2

        -- =========================================================
        -- Геометрия панели (правый-нижний угол, как у Ice Staff)
        -- =========================================================
        local w, h  = 340, 44
        local x, y  = ScrW() - 40, ScrH() - 60

        -- Фон панели
        draw.RoundedBox(8, x - w, y - h / 2, w, h, Color(0, 0, 0, 180))

        -- Цветная полоска слева (ледяной синий, как у Ice Staff)
        draw.RoundedBox(8, x - w, y - h / 2, 6, h, Color(0, 200, 255, 220))

        -- Заголовок "SOULS" слева
        draw.SimpleText(
            "SOULS",
            "Frostmourne_HUDSmall",
            x - w + 18, y - 6,
            Color(160, 220, 255, 255),
            TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER
        )

        -- Большое значение справа
        draw.SimpleText(
            tostring(souls),
            "Frostmourne_HUD",
            x - 14, y,
            Color(200, 235, 255, 255),
            TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER
        )

        -- Подсказка «до скелетов»
        if souls >= SUMMON_COST then
            draw.SimpleText(
                "RMB: Summon (2 souls)",
                "Frostmourne_HUDSmall",
                x - w + 18, y + 10,
                Color(120, 200, 255, 220),
                TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER
            )
        else
            draw.SimpleText(
                string.format("Need %d more for summon", SUMMON_COST - souls),
                "Frostmourne_HUDSmall",
                x - w + 18, y + 10,
                Color(180, 140, 120, 220),
                TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER
            )
        end

    end)
end
if CLIENT then
    net.Receive("FrostmourneUpdateSouls", function()
        -- Только чтобы мгновенно обновить локальный кэш (NWInt может
        -- прийти на 1 тик позже). Ничего в wep.Souls не пишем —
        -- он устаревает после респавна.
        local wep = LocalPlayer():GetActiveWeapon()
        if IsValid(wep) and wep:GetClass() == "weapon_book_frostmourne" then
            wep.Souls = net.ReadInt(16)
        end
    end)
end

SWEP.LassoCooldown = 12
SWEP.NextLassoTime = 0
SWEP.LassoRange = 800  
SWEP.LassoSpeed = 250 

if not SWEP.ActiveLasso then SWEP.ActiveLasso = {} end
SWEP.NextSummonTime = 0
SWEP.SummonCooldown = 20  
SWEP.SkeletonCooldown = 21
SWEP.SkeletonLifetime = 60
SWEP.NextSkeletonSummon = 0


function SWEP:SecondaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local isHoldingLMB = ply:KeyDown(IN_ATTACK)

    if isHoldingLMB then
        if CurTime() < self.NextLassoTime then return end

        local tr = ply:GetEyeTrace()
        local target = tr.Entity
        if not IsValid(target) then return end
        if target == ply then return end
        if not (target:IsPlayer() or target:IsNPC()) then return end
        if tr.HitPos:Distance(ply:GetPos()) > self.LassoRange then return end

        self.NextLassoTime = CurTime() + self.LassoCooldown
         ply:EmitSound("weapons/DeathKnight_Deathgrip.ogg", 100, 100)
        ply:SetAnimation(PLAYER_ATTACK1)
        self:SendWeaponAnim(ACT_VM_DRAW)
								                        ply:ViewPunch(Angle(math.Rand(-25,5), math.Rand(-10,10), math.Rand(-10,10)))

			ApplyBookEffect(ply, "deathgrip", "Death Grip Cooldown", 12, Color(138,33,138,255))
			timer.Simple(12,function()
						RemoveBookEffect(ply, "deathgrip")

			end)
        if SERVER then
            local duration = 0.5
            local steps = 30
            local interval = duration / steps

            self.ActiveLasso[target] = {ply = ply, endTime = CurTime() + duration}
            self:StartDeathGripLightning(target, duration)

            timer.Create("FrostmourneLasso_" .. target:EntIndex(), interval, steps, function()
                if not IsValid(target) or not IsValid(ply) then 
                    timer.Remove("FrostmourneLasso_" .. target:EntIndex())
                    self.ActiveLasso[target] = nil
                    return 
                end

                local dir = (ply:GetPos() - target:GetPos())
                local dist = dir:Length()
                if dist < 10 then
                    timer.Remove("FrostmourneLasso_" .. target:EntIndex())
                    self.ActiveLasso[target] = nil
                    return
                end
                dir:Normalize()

                if target:IsPlayer() then
                    target:SetVelocity(dir * self.LassoSpeed)
																	                        target:ViewPunch(Angle(math.Rand(-5,0), math.Rand(-10,10), math.Rand(-10,10)))

                elseif target:IsNPC() then
                    local newPos = target:GetPos() + dir * math.min(dist, self.LassoSpeed * 2 * interval)
                    target:SetPos(newPos)
                end
            end)
        end

    else
        if CurTime() < self.NextSummonTime then
				        ply:EmitSound("npc/antlion/distract1.wav", 30, 100)

            return
        end

        if self.Souls < 2 then
            return
        end

        self.Souls = self.Souls - 2

        if SERVER then
            -- Сохраняем на игроке
            ply.FrostmourneSouls = math.max(0, (ply.FrostmourneSouls or 0) - 2)
            ply:SetNWInt("FrostmourneSouls", ply.FrostmourneSouls)

            net.Start("FrostmourneUpdateSouls")
                net.WriteInt(self.Souls, 16)
            net.Send(ply)
        end
        self.NextSummonTime = CurTime() + self.SummonCooldown  
	self:SummonSkeletons()

    end
end

function SWEP:SummonSkeletons()
    if not SERVER then return end

    local ply = self.Owner
    if not IsValid(ply) then return end

    if CurTime() < (self.NextSkeletonSummon or 0) then
        return
    end

    self.NextSkeletonSummon = CurTime() + self.SkeletonCooldown

    local right = ply:GetRight()
    local pos = ply:GetPos()

    local offsets = {
        right * 60,
        -right * 60
    }

    for i = 1, 2 do
        local skel = ents.Create("npc_necromancer_skeleton")
        if not IsValid(skel) then continue end

        skel:SetPos(pos + offsets[i] + Vector(0, 0, 5))
        skel:SetAngles(Angle(0, ply:EyeAngles().y, 0))
        skel.OwnerPlayer = ply
        skel:Spawn()
        skel:Activate()

        timer.Simple(self.SkeletonLifetime, function()
            if IsValid(skel) then
                if IsValid(ply) then
                    RemoveBookEffect(ply, "boners")
                end
                skel:Remove()
            end
        end)
    end

    	ply:EmitSound("npc/barnacle/barnacle_tongue_pull1.wav", 100, 80)

	ApplyBookEffect(ply, "boners", "Undead Lifetime", 60, Color(200,220,220,255))
	ApplyBookEffect(ply, "bonerscdFS", "Undead Summon Cooldown", 20, Color(160,180,180,255))
		timer.Simple(20,function()
			RemoveBookEffect(ply, "bonerscdFS")
			            ply:EmitSound("npc/fast_zombie/leap1.wav", 75, 70)

			end)
					timer.Simple(60,function()
			RemoveBookEffect(ply, "boners")
			end)
end
function SWEP:Deploy()
    self:PlayCustomDrawSound()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    -- Синхронизация Souls/MaxDamage из сохранённого состояния игрока
    if SERVER then
        self.Souls = ply.FrostmourneSouls or 0
        self.MaxDamage = (self.BaseMaxDamage or 64) + (ply.FrostmourneBonusDamage or 0)

        -- Отправляем клиенту актуальное значение
        net.Start("FrostmourneUpdateSouls")
            net.WriteInt(self.Souls, 16)
        net.Send(ply)
    end

    if not self._FirstDeployDone then
        self._FirstDeployDone = true

        if SERVER then
            timer.Simple(0.1, function()
                if not IsValid(ply) then return end
                local wep = ply:GetActiveWeapon()
if IsValid(wep) and wep.GainSoulDamageOnly then
    wep:GainSoulDamageOnly(1)   -- только Souls и MaxDamage, без HP/Armor
    ply:EmitSound("weapons/Deathknight_Frostpresence.ogg", 100, 100)
end
            end)
        end
    end

    self:SetWeaponHoldType(self.HoldType)
    self.Weapon:SendWeaponAnim(ACT_VM_DRAW)
    self.Idle = 0
    self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    return true
end

function SWEP:Initialize()
	self.LastLMBTime = -math.huge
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



function SWEP:OnRemove()
   local ply = self:GetOwner()
    if not IsValid(ply) then return end
    timer.Remove("SnowstormTimer_" .. ply:EntIndex())
	self:Holster()
end

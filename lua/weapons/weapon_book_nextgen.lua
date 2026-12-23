if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Nextgen' Bountful Crucifier"
SWEP.CustomDrawSound = "weapons/book_sword_draw.ogg"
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
	["ValveBiped.Bip01_L_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 18.305, 0) },
	["ValveBiped.Bip01_L_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 28.475, 0) },
	["ValveBiped.Bip01_L_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 32.542, 0) },
	["ValveBiped.Bip01_L_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 8.136, 0) },
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(-8.814, -6.78, 0), angle = Angle(14.237, -8.136, -38.644) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(3.234, 6.826, -3.234), angle = Angle(12.934, -8.623, -8.623) },
	["ValveBiped.Bip01_L_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, -13.559, 0), angle = Angle(0, 32.542, 2.034) },
	["ValveBiped.Bip01_R_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(12.203, -25.868, -17.246) },
	["ValveBiped.Bip01_R_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-2.156, 43.114, 0) },
	["ValveBiped.Bip01_R_Finger11"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 23.713, 0) },
	["ValveBiped.Bip01_R_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 49.581, 0) },
	["ValveBiped.Bip01_R_Finger21"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 6.467, 0) },
	["ValveBiped.Bip01_R_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 36.647, 0) },
	["ValveBiped.Bip01_R_Finger31"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 6.467, 0) },
	["ValveBiped.Bip01_R_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 45.269, 0) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(2.373, 7.797, 0), angle = Angle(2.034, 26.441, 97.627) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(4.311, -17.246, -15.09) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -4.068, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(-1.68, 0, 0.72)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["1element_name1111"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-2.199, -3.493, 9.797), angle = Angle(33.962, 79.245, 2.264), size = Vector(1, 1, 1), color = Color(223, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(5.963, 4.157, -8.445), angle = Angle(-4.528, 65.66, -4.528), size = Vector(1, 1, 1), color = Color(42, 0, 46, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_combine/weaponstripper.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-2, 0, -21.4), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(78, 0, 80, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11+"] = { type = "Model", model = "models/props_combine/weaponstripper.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(2, 0, -21.4), angle = Angle(0, 180, 0), size = Vector(0.1, 0.1, 0.1), color = Color(88, 0, 114, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/Mechanics/gears2/vert_12t1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "saw", pos = Vector(0, 0, 1), angle = Angle(0, 0, 0), size = Vector(0.75, 0.75, 0.1), color = Color(72, 0, 76, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111+"] = { type = "Model", model = "models/Mechanics/gears2/vert_12t1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "saw", pos = Vector(0, 0, -1), angle = Angle(180, 15, 0), size = Vector(0.75, 0.75, 0.1), color = Color(72, 0, 76, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade3++"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grade3+", pos = Vector(1.941, 2.756, 6.961), angle = Angle(0, -115.472, 18.113), size = Vector(0.5, 0.5, 1), color = Color(82, 0, 114, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade1"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade004a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "saw", pos = Vector(0, 0, 3), angle = Angle(90, 180, 0), size = Vector(0.15, 0.15, 0.15), color = Color(255, 0, 254, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade1+"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade004a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "saw", pos = Vector(0, 0, -3), angle = Angle(-90, 180, 0), size = Vector(0.15, 0.15, 0.15), color = Color(255, 0, 254, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade0"] = { type = "Model", model = "models/props_lab/jar01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.003, -0.194, 1.114), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(248, 121, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade0+"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grade0", pos = Vector(2.458, -0.621, -8.206), angle = Angle(0, -90.566, 0), size = Vector(0.3, 0.3, 1), color = Color(183, 0, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade0++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grade0", pos = Vector(-2.727, -0.291, -8.603), angle = Angle(0, 120, 0), size = Vector(0.3, 0.3, 1), color = Color(183, 0, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade2"] = { type = "Model", model = "models/Gibs/Fast_Zombie_Torso.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name1111", pos = Vector(9.629, 10.499, 9.348), angle = Angle(138.11301, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(31, 0, 33, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade2+"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name1111", pos = Vector(4.1, 10.198, 2.075), angle = Angle(138.11301, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 0, 204, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/metalfence004a", skin = 0, bodygroup = {} },
	["grade2++"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name1111", pos = Vector(4.1, 10.198, 2.075), angle = Angle(138.11301, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 204, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/pack2/interior_sides", skin = 0, bodygroup = {} },
	["grade2+++"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name1111", pos = Vector(-1.676, 10.325, -5.065), angle = Angle(138.11301, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 204, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/pack2/interior_sides", skin = 0, bodygroup = {} },
	["grade2++++"] = { type = "Model", model = "models/props_vehicles/carparts_muffler01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name1111", pos = Vector(3.724, 7.144, 0.566), angle = Angle(180, -43.019, 180), size = Vector(0.2, 0.2, 0.2), color = Color(0, 0, 0, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/pack2/interior_sides", skin = 0, bodygroup = {} },
	["grade3"] = { type = "Model", model = "models/props_c17/TrapPropeller_Engine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1.276, -3.283, 0.553), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(76, 0, 87, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade3+"] = { type = "Model", model = "models/props_canal/mattpipe.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grade3", pos = Vector(3.214, 0.484, -7.792), angle = Angle(180, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(132, 0, 136, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade4"] = { type = "Model", model = "models/Gibs/helicopter_brokenpiece_05_tailfan.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.364, -9.767, 22.583), angle = Angle(-49.811, -88.302, -18.113), size = Vector(0.1, 0.1, 0.1), color = Color(84, 0, 89, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade4+"] = { type = "Model", model = "models/Gibs/helicopter_brokenpiece_05_tailfan.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.879, -11.715, 18.498), angle = Angle(-13.585, -88.302, -18.113), size = Vector(0.1, 0.1, 0.1), color = Color(84, 0, 89, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade4++"] = { type = "Model", model = "models/Gibs/helicopter_brokenpiece_05_tailfan.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.93, -11.453, 14.138), angle = Angle(24.906, -88.302, -18.113), size = Vector(0.1, 0.1, 0.1), color = Color(84, 0, 89, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade5"] = { type = "Model", model = "models/props_combine/combine_intmonitor001.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name1111", pos = Vector(2.687, -4.423, -1.071), angle = Angle(-104.151, 180, -11.321), size = Vector(0.1, 0.15, 0.15), color = Color(183, 0, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade6"] = { type = "Model", model = "models/combine_helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "saw", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.35, 0.35, 0.35), color = Color(223, 0, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM/LightLinesRed_tool", skin = 0, bodygroup = {} },
	["grade7"] = { type = "Model", model = "models/props_combine/combine_mortar01b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.213, -1.639, -0.446), angle = Angle(0, 76.981, 0), size = Vector(0.3, 0.3, 0.3), color = Color(0, 0, 0, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade7+"] = { type = "Model", model = "models/props_combine/combine_mortar01b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.213, -1.639, -0.446), angle = Angle(0, 76.981, 0), size = Vector(0.31, 0.31, 0.31), color = Color(232, 0, 255, 0), surpresslightning = false, bonemerge = true, highrender = true, nocull = false, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} },
	["grade8"] = { type = "Model", model = "models/Items/combine_rifle_ammo01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(12.165, -4.411, 18.618), angle = Angle(90, 0, 0), size = Vector(1.1, 1.1, 1.1), color = Color(195, 0, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade8+"] = { type = "Model", model = "models/Items/combine_rifle_ammo01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(11.794, -4.363, 18.569), angle = Angle(90, 0, 0), size = Vector(0.75, 0.75, 0.75), color = Color(0, 0, 0, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM/LightLinesRed_tool", skin = 0, bodygroup = {} },
	["grade9"] = { type = "Model", model = "models/healthvial.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.073, -3.335, 19.162), angle = Angle(90, 0, 0), size = Vector(1, 1, 1), color = Color(191, 71, 250, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade9+"] = { type = "Model", model = "models/props_combine/combinebutton.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grade9", pos = Vector(-1.699, 0.797, 4.096), angle = Angle(0, -180, 92.83), size = Vector(0.2, 0.5, 0.3), color = Color(234, 0, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["saw"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -15), angle = Angle(0, 90, 90), size = Vector(0.5, 0.5, 4.5), color = Color(237, 144, 250, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["1element_name1111"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-2.199, -3.493, 9.797), angle = Angle(33.962, 79.245, 2.264), size = Vector(1, 1, 1), color = Color(223, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(5.772, 2.307, -8.126), angle = Angle(0, 65.66, 0), size = Vector(1, 1, 1), color = Color(42, 0, 46, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_combine/weaponstripper.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-2, 0, -21.4), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(78, 0, 80, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11+"] = { type = "Model", model = "models/props_combine/weaponstripper.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(2, 0, -21.4), angle = Angle(0, 180, 0), size = Vector(0.1, 0.1, 0.1), color = Color(88, 0, 114, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/Mechanics/gears2/vert_12t1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "saw", pos = Vector(0, 0, 1), angle = Angle(0, 0, 0), size = Vector(0.75, 0.75, 0.1), color = Color(72, 0, 76, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111+"] = { type = "Model", model = "models/Mechanics/gears2/vert_12t1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "saw", pos = Vector(0, 0, -1), angle = Angle(180, 15, 0), size = Vector(0.75, 0.75, 0.1), color = Color(72, 0, 76, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade3++"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grade3+", pos = Vector(1.941, 2.756, 6.961), angle = Angle(0, -115.472, 18.113), size = Vector(0.5, 0.5, 1), color = Color(82, 0, 114, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade1"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade004a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "saw", pos = Vector(0, 0, 3), angle = Angle(90, 180, 0), size = Vector(0.15, 0.15, 0.15), color = Color(255, 0, 254, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade1+"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade004a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "saw", pos = Vector(0, 0, -3), angle = Angle(-90, 180, 0), size = Vector(0.15, 0.15, 0.15), color = Color(255, 0, 254, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade0"] = { type = "Model", model = "models/props_lab/jar01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.003, -0.194, 1.114), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(248, 121, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade0+"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grade0", pos = Vector(2.458, -0.621, -8.206), angle = Angle(0, -90.566, 0), size = Vector(0.3, 0.3, 1), color = Color(183, 0, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade0++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grade0", pos = Vector(-2.727, -0.291, -8.603), angle = Angle(0, 120, 0), size = Vector(0.3, 0.3, 1), color = Color(183, 0, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade2"] = { type = "Model", model = "models/Gibs/Fast_Zombie_Torso.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name1111", pos = Vector(9.629, 10.499, 9.348), angle = Angle(138.11301, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(31, 0, 33, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade2+"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name1111", pos = Vector(4.1, 10.198, 2.075), angle = Angle(138.11301, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 0, 204, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/metalfence004a", skin = 0, bodygroup = {} },
	["grade2++"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name1111", pos = Vector(4.1, 10.198, 2.075), angle = Angle(138.11301, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 204, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/pack2/interior_sides", skin = 0, bodygroup = {} },
	["grade2+++"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name1111", pos = Vector(-1.676, 10.325, -5.065), angle = Angle(138.11301, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 204, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/pack2/interior_sides", skin = 0, bodygroup = {} },
	["grade2++++"] = { type = "Model", model = "models/props_vehicles/carparts_muffler01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name1111", pos = Vector(3.724, 7.144, 0.56582), angle = Angle(180, -43.019, 180), size = Vector(0.2, 0.2, 0.2), color = Color(0, 0, 0, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/pack2/interior_sides", skin = 0, bodygroup = {} },
	["grade3"] = { type = "Model", model = "models/props_c17/TrapPropeller_Engine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1.276, -3.283, 0.553), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(76, 0, 87, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade3+"] = { type = "Model", model = "models/props_canal/mattpipe.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grade3", pos = Vector(3.214, 0.484, -7.792), angle = Angle(180, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(132, 0, 136, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade4"] = { type = "Model", model = "models/Gibs/helicopter_brokenpiece_05_tailfan.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.364, -9.767, 22.583), angle = Angle(-49.811, -88.302, -18.113), size = Vector(0.1, 0.1, 0.1), color = Color(84, 0, 89, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade4+"] = { type = "Model", model = "models/Gibs/helicopter_brokenpiece_05_tailfan.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.879, -11.715, 18.498), angle = Angle(-13.585, -88.302, -18.113), size = Vector(0.1, 0.1, 0.1), color = Color(84, 0, 89, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade4++"] = { type = "Model", model = "models/Gibs/helicopter_brokenpiece_05_tailfan.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.93, -11.453, 14.138), angle = Angle(24.906, -88.302, -18.113), size = Vector(0.1, 0.1, 0.1), color = Color(84, 0, 89, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade5"] = { type = "Model", model = "models/props_combine/combine_intmonitor001.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name1111", pos = Vector(2.687, -4.423, -1.071), angle = Angle(-104.151, 180, -11.321), size = Vector(0.1, 0.15, 0.15), color = Color(183, 0, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade6"] = { type = "Model", model = "models/combine_helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "saw", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.35, 0.35, 0.35), color = Color(223, 0, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM/LightLinesRed_tool", skin = 0, bodygroup = {} },
	["grade7"] = { type = "Model", model = "models/props_combine/combine_mortar01b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.213, -1.63937, -0.446), angle = Angle(0, 76.981, 0), size = Vector(0.3, 0.3, 0.3), color = Color(0, 0, 0, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade7+"] = { type = "Model", model = "models/props_combine/combine_mortar01b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.213, -1.639, -0.446), angle = Angle(0, 76.981, 0), size = Vector(0.31, 0.31, 0.31), color = Color(232, 0, 255, 0), surpresslightning = false, bonemerge = true, highrender = true, nocull = false, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} },
	["grade8"] = { type = "Model", model = "models/Items/combine_rifle_ammo01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(12.165, -4.411, 18.618), angle = Angle(90, 0, 0), size = Vector(1.1, 1.1, 1.1), color = Color(195, 0, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade8+"] = { type = "Model", model = "models/Items/combine_rifle_ammo01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(11.794, -4.363, 18.569), angle = Angle(90, 0, 0), size = Vector(0.75, 0.75, 0.75), color = Color(0, 0, 0, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM/LightLinesRed_tool", skin = 0, bodygroup = {} },
	["grade9"] = { type = "Model", model = "models/healthvial.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.073, -3.335, 19.162), angle = Angle(90, 0, 0), size = Vector(1, 1, 1), color = Color(191, 71, 250, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["grade9+"] = { type = "Model", model = "models/props_combine/combinebutton.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grade9", pos = Vector(-1.699, 0.797, 4.096), angle = Angle(0, -180, 92.83), size = Vector(0.2, 0.5, 0.3), color = Color(234, 0, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["saw"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -15), angle = Angle(0, 90, 90), size = Vector(0.5, 0.5, 4.5), color = Color(237, 144, 250, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true

SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"

SWEP.Purpose = "An illegally produced weapon, created from various defensive mechanisms. Capable of accepting various upgrade modules to unlock its potential."
SWEP.Instructions = "LMB - Slash; RMB - Special Ability 1; Reload - Special Ability 2; Shift+E - Claim Bounty"

----------------------------------------------------------------------
-- BOUNTY SYSTEM
----------------------------------------------------------------------

SWEP.LMB_Damage   = 24
SWEP.LMB_Range    = 75
SWEP.LMB_Angle    = math.cos(math.rad(20))
SWEP.LMB_Cooldown = 0.8

-- dmg to bounty
SWEP.BountyPerDamage = 2

-- Killing an enemy bonus
SWEP.BountyPerKill = 15

-- First milestone 
SWEP.FirstBountyMilestone = 250
SWEP.BountyMilestoneStep = 250

SWEP.MaxUpgrades = 10

function SWEP:SetupDataTables()
    self:NetworkVar("Int", 0, "BountyUpgrade1")
    self:NetworkVar("Int", 1, "BountyUpgrade2")
    self:NetworkVar("Int", 2, "BountyUpgrade3")
    self:NetworkVar("Int", 3, "BountyUpgrade4")
    self:NetworkVar("Int", 4, "BountyUpgrade5")
    self:NetworkVar("Int", 5, "BountyUpgrade6")
    self:NetworkVar("Int", 6, "BountyUpgrade7")
    self:NetworkVar("Int", 7, "BountyUpgrade8")
    self:NetworkVar("Int", 8, "BountyUpgrade9")
    self:NetworkVar("Int", 9, "BountyUpgrade10")
end

----------------------------------------------------------------------
-- BOUNTY UPGRADES 
----------------------------------------------------------------------

SWEP.BountyUpgrades = {
    {
        id = "upgrade1",
        name = "Whirlwind Attachment",
        description = "Hitting an enemy reduces the cooldown of your next attack by 33%.",
        apply = function(wep, ply)
            wep:SetBountyUpgrade1(1)
        end
    },
    {
        id = "upgrade2",
        name = "Ghoul Brain AI",
        description = "Hitting an enemy generates Leech stacks at 66% efficiency.",
        apply = function(wep, ply)
            wep:SetBountyUpgrade2(1)
        end
    },
    {
        id = "upgrade3",
        name = "Bloody Accelerator",
        description = "Melee attacks become automatic. Attacks have a 17% chance to deal double damage.",
        apply = function(wep, ply)
            wep:SetBountyUpgrade3(1)
        end
    },
    {
        id = "upgrade4",
        name = "Evasive Pads",
        description = "New RMB Ability: Increase speed by 35% for 6 seconds. Cooldown 12 seconds. Passively grants a 15% chance to dodge damage.",
        apply = function(wep, ply)
            wep:SetBountyUpgrade4(1)
        end
    },
    {
        id = "upgrade5",
        name = "Info Monitor",
        description = "New R Ability: Reveal all NPCs and players through walls for 1.5 seconds. Cooldown 12 seconds. Passively grants 25% more Bounty Progress.",
        apply = function(wep, ply)
            wep:SetBountyUpgrade5(1)
        end
    },
    {
        id = "upgrade6",
        name = "Pure Ruby Core",
        description = "Melee attacks ignite enemies for 3 seconds.",
        apply = function(wep, ply)
            wep:SetBountyUpgrade6(1)
        end
    },
    {
        id = "upgrade7",
        name = "Self-Conductive Coil",
        description = "25% of received damage is dealt to everyone around you.",
        apply = function(wep, ply)
            wep:SetBountyUpgrade7(1)
        end
    },
    {
        id = "upgrade8",
        name = "Cascade Device",
        description = "Killing an enemy grants 4 armor. Attacks have a 33% chance to release a shock wave hitting up to 3 nearby targets.",
        apply = function(wep, ply)
            wep:SetBountyUpgrade8(1)
        end
    },
    {
        id = "upgrade9",
        name = "Butcher's Scavenger",
        description = "Killing an enemy drops 3 flesh chunks. Press E on them to eat and regenerate 5 HP each. Despawns after 5s.",
        apply = function(wep, ply)
            wep:SetBountyUpgrade9(1)
        end
    },
    {
        id = "upgrade10",
        name = "Singularity Matrix",
        description = "Receiving fatal hit triggers singularity explosion that grants you damage immunity for 2 seconds and pushes enemies away. Cooldown 120 seconds.",
        apply = function(wep, ply)
            wep:SetBountyUpgrade10(1)
        end
    }
}

----------------------------------------------------------------------
if SERVER then
    util.AddNetworkString("BountySword_OpenUpgradeMenu")
    util.AddNetworkString("BountySword_SelectUpgrade")
    util.AddNetworkString("BountySword_UpdateProgress")
    util.AddNetworkString("BountySword_RequestOpenMenu")
end

function SWEP:Initialize()
    if self.BaseClass.Initialize then
        self.BaseClass.Initialize(self)
    end

    -- Все поля по умолчанию
    self.BountyProgress = 0
    self.BountyTokens = 0
    self.BountyPreviousMilestone = 0
    self.BountyNextMilestone = self.FirstBountyMilestone
    self.BountyUpgradePending = false
    self.BountyCurrentChoices = {}

    self.BountyInfoMonitorEnd = 0
    self.BountyInfoMonitorCooldown = 0
    self.BountyPerDamageMultiplier = 1
    self.BountyForceMultiplier = 1
    self.BountyCooldownMultiplier = 1
    self.BountyCritChance = 0
    self.BountySpeedBoostEnd = 0
    self.BountyOriginalWalkSpeed = nil
    self.BountyOriginalRunSpeed = nil
    self.BountySpeedBoostCooldown = 0
    self.BountyVampirism = false

    -- ВАЖНО: НЕ привязываемся к ply здесь. В Sandbox владельца может ещё не быть.
    -- Просто создаём локальную таблицу-заглушку; в Deploy она будет заменена
    -- ссылкой на ply.BountyOwnedUpgrades.
    self.BountyOwnedUpgrades = self.BountyOwnedUpgrades or {}

    if SERVER then
        self:SetBountyUpgrade1(0)
        self:SetBountyUpgrade2(0)
        self:SetBountyUpgrade3(0)
        self:SetBountyUpgrade4(0)
        self:SetBountyUpgrade5(0)
        self:SetBountyUpgrade6(0)
        self:SetBountyUpgrade7(0)
        self:SetBountyUpgrade8(0)
        self:SetBountyUpgrade9(0)
        self:SetBountyUpgrade10(0)
        self.BountyNextAttackCooldownMultiplier = 1

        self:SetNWInt("BountyProgress", 0)
        self:SetNWInt("BountyMilestone", self.FirstBountyMilestone)
        self:SetNWInt("BountyTokens", 0)
        self:SetNWInt("BountyUpgradeCount", 0)
    end
end

-- =========================================================
-- ЦЕНА СЛЕДУЮЩЕГО ТОКЕНА (производная от количества улучшений)
-- =========================================================
-- idx = сколько уже получено (upgrades + tokens), 0-based
function SWEP:GetMilestoneForIndex(idx)
    if idx <= 3 then
        return 250 * (idx + 1)
    end
    return 1000 + (idx - 3) * 1000
end

-- Пересчитать BountyNextMilestone из текущего состояния
function SWEP:RecalcNextMilestone()
    local totalClaimed = table.Count(self.BountyOwnedUpgrades or {}) + (self.BountyTokens or 0)
    self.BountyNextMilestone = self:GetMilestoneForIndex(totalClaimed)
    if SERVER then
        self:SetNWInt("BountyMilestone", self.BountyNextMilestone)
    end
end

-- Привязывает таблицу улучшений к игроку-владельцу.
-- Вызывается из Deploy и Think (пока owner не назначен).
function SWEP:BindToOwner()
    if not SERVER then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    ply.BountyOwnedUpgrades = ply.BountyOwnedUpgrades or {}
    self.BountyOwnedUpgrades = ply.BountyOwnedUpgrades

    -- Пересчитываем цену следующего токена из текущего количества улучшений
    self:RecalcNextMilestone()

    self:RestoreOwnedUpgrades()
end

function SWEP:Deploy()
    self:BindToOwner()

    if self.BaseClass.Deploy then
        return self.BaseClass.Deploy(self)
    end
    return true
end

-- Восстановить визуальные/игровые эффекты от уже имеющихся улучшений
function SWEP:RestoreOwnedUpgrades()
    if not SERVER then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    for _, upgrade in ipairs(self.BountyUpgrades) do
        if self.BountyOwnedUpgrades[upgrade.id] and upgrade.apply then
            upgrade.apply(self, ply)
        end
    end

    self:SetNWInt("BountyUpgradeCount", table.Count(self.BountyOwnedUpgrades))
end


function SWEP:GetNextBountyMilestone()
    return self.BountyNextMilestone or self.FirstBountyMilestone
end


function SWEP:AddBountyProgress(amount)
    if not SERVER then return end

    local ply = self:GetOwner()
    if not IsValid(ply) or amount <= 0 then return end

    local totalClaimedAndTokens = table.Count(self.BountyOwnedUpgrades) + self.BountyTokens
    if totalClaimedAndTokens >= self.MaxUpgrades then
        return
    end

    self.BountyProgress = (self.BountyProgress or 0) + amount
    self:SetNWInt("BountyProgress", math.floor(self.BountyProgress))

    self:CheckBountyMilestones()
end


function SWEP:CheckBountyMilestones()
    if not SERVER then return end

    local totalClaimedAndTokens = table.Count(self.BountyOwnedUpgrades) + self.BountyTokens
    if totalClaimedAndTokens >= self.MaxUpgrades then
        return
    end

    local milestone = self:GetNextBountyMilestone()

    while self.BountyProgress >= milestone and ((table.Count(self.BountyOwnedUpgrades) + self.BountyTokens) < self.MaxUpgrades) do
        self.BountyProgress = self.BountyProgress - milestone
        self.BountyTokens = self.BountyTokens + 1

        -- Пересчитываем цену от актуального количества (upgrades + tokens)
        self:RecalcNextMilestone()
        milestone = self.BountyNextMilestone
    end

    self:SetNWInt("BountyProgress", math.floor(self.BountyProgress))
    self:SetNWInt("BountyMilestone", self.BountyNextMilestone)
    self:SetNWInt("BountyTokens", self.BountyTokens)
end


function SWEP:GetBountyUpgrade(id)
    for _, upgrade in ipairs(self.BountyUpgrades) do
        if upgrade.id == id then return upgrade end
    end
    return nil
end

function SWEP:HasBountyUpgrade(id)
    return self.BountyOwnedUpgrades[id] == true
end


function SWEP:GenerateBountyChoices()
    local available = {}
    for _, upgrade in ipairs(self.BountyUpgrades) do
        if not self:HasBountyUpgrade(upgrade.id) then
            table.insert(available, upgrade)
        end
    end

    local choices = {}
    while #available > 0 and #choices < 3 do
        local index = math.random(1, #available)
        local upgrade = table.remove(available, index)
        table.insert(choices, upgrade)
    end

    return choices
end


function SWEP:OpenBountyUpgradeMenu()
    if not SERVER then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if self.BountyUpgradePending then return end
    if (self.BountyTokens or 0) <= 0 then return end

    local choices = self:GenerateBountyChoices()
    if #choices <= 0 then return end

    self.BountyCurrentChoices = {}
    for _, upgrade in ipairs(choices) do
        table.insert(self.BountyCurrentChoices, upgrade.id)
    end

    self.BountyUpgradePending = true

    net.Start("BountySword_OpenUpgradeMenu")
        net.WriteEntity(self)
        net.WriteUInt(#choices, 4)
        for _, upgrade in ipairs(choices) do
            net.WriteString(upgrade.id)
            net.WriteString(upgrade.name)
            net.WriteString(upgrade.description)
        end
    net.Send(ply)
end

function SWEP:ApplyBountyUpgrade(id)
    if not SERVER then return false end

    local ply = self:GetOwner()
    if not IsValid(ply) or not self.BountyUpgradePending then
        return false
    end

    local offered = false
    for _, offeredID in ipairs(self.BountyCurrentChoices) do
        if offeredID == id then
            offered = true
            break
        end
    end

    if not offered or self:HasBountyUpgrade(id) then
        return false
    end

    local upgrade = self:GetBountyUpgrade(id)
    if not upgrade then return false end

    self.BountyOwnedUpgrades[id] = true

    if upgrade.apply then
        upgrade.apply(self, ply)
    end

    self.BountyTokens = math.max(0, self.BountyTokens - 1)
    self:SetNWInt("BountyTokens", self.BountyTokens)

    self.BountyUpgradePending = false
    self.BountyCurrentChoices = {}

    self:SetNWInt("BountyUpgradeCount", table.Count(self.BountyOwnedUpgrades))

    -- После получения улучшения цена следующего токена пересчитывается
    -- (tokens уменьшился на 1, upgrades вырос на 1 → сумма та же → цена та же,
    --  но вызов не повредит и гарантирует консистентность)
    self:RecalcNextMilestone()

    ply:EmitSound("items/battery_pickup.wav", 75, 130)

    net.Start("BountySword_UpdateProgress")
        net.WriteEntity(self)
        net.WriteUInt(math.floor(self.BountyProgress), 32)
        net.WriteUInt(self.BountyNextMilestone, 32)
    net.Send(ply)

    return true
end

if CLIENT then
    net.Receive("BountySword_OpenUpgradeMenu", function()
        local wep = net.ReadEntity()
        if not IsValid(wep) then return end

        local count = net.ReadUInt(4)
        local choices = {}

        for i = 1, count do
            choices[i] = {
                id = net.ReadString(),
                name = net.ReadString(),
                description = net.ReadString()
            }
        end

        local frame = vgui.Create("DFrame")
        frame:SetSize(900, 500)
        frame:Center()
        frame:SetTitle("")
        frame:ShowCloseButton(false)
        frame:SetDraggable(false)
        frame:MakePopup()

        frame.Paint = function(self, w, h)
            draw.RoundedBox(12, 0, 0, w, h, Color(18, 12, 22, 250))
            draw.RoundedBox(12, 2, 2, w - 4, 70, Color(38, 20, 48, 255))

            draw.SimpleText("BOUNTY REWARD", "DermaLarge", w / 2, 22, Color(235, 210, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            draw.SimpleText("Choose your next upgrade", "DermaDefault", w / 2, 52, Color(190, 170, 200), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end

        local cardWidth = 250
        local cardHeight = 350
        local totalWidth = count * cardWidth + (count - 1) * 20
        local startX = (900 - totalWidth) / 2

        for i, choice in ipairs(choices) do
            local card = vgui.Create("DButton", frame)
            card:SetText("")
            card:SetSize(cardWidth, cardHeight)
            card:SetPos(startX + (i - 1) * (cardWidth + 20), 105)
            card.HoveredCard = false

            card.OnCursorEntered = function(self) self.HoveredCard = true end
            card.OnCursorExited = function(self) self.HoveredCard = false end

            card.Paint = function(self, w, h)
                local bg = self.HoveredCard and Color(65, 35, 75, 255) or Color(35, 24, 42, 255)

                draw.RoundedBox(10, 0, 0, w, h, bg)
                draw.RoundedBox(10, 3, 3, w - 6, 6, Color(190, 70, 255, 255))
                draw.RoundedBox(6, 15, 130, w - 30, 155, Color(20, 14, 25, 180))

                draw.RoundedBox(6, 35, h - 65, w - 70, 40, self.HoveredCard and Color(150, 50, 210, 255) or Color(75, 35, 90, 255))
                draw.SimpleText("SELECT", "DermaDefaultBold", w / 2, h - 45, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end

            local namePanel = vgui.Create("DPanel", card)
            namePanel:SetPos(10, 15)
            namePanel:SetSize(cardWidth - 20, 75)
            namePanel.Paint = function(self, w, h)
                local font = "DermaLarge"
                local text = choice.name
                surface.SetFont(font)

                local maxWidth = w - 10
                local words = string.Explode(" ", text)
                local lines = {}
                local currentLine = ""

                for _, word in ipairs(words) do
                    local testLine = (currentLine == "") and word or (currentLine .. " " .. word)
                    if surface.GetTextSize(testLine) > maxWidth and currentLine ~= "" then
                        table.insert(lines, currentLine)
                        currentLine = word
                    else
                        currentLine = testLine
                    end
                end
                if currentLine ~= "" then table.insert(lines, currentLine) end

                local lineHeight = 30
                local totalHeight = #lines * lineHeight
                local startY = (h - totalHeight) / 2

                for iLine, line in ipairs(lines) do
                    draw.SimpleText(line, font, w / 2, startY + (iLine - 1) * lineHeight + lineHeight / 2, Color(245, 220, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
                end
            end

            local upgradeLabel = vgui.Create("DLabel", card)
            upgradeLabel:SetText("UPGRADE")
            upgradeLabel:SetFont("DermaDefaultBold")
            upgradeLabel:SetTextColor(Color(190, 100, 255))
            upgradeLabel:SetContentAlignment(5)
            upgradeLabel:SetPos(10, 92)
            upgradeLabel:SetSize(cardWidth - 20, 25)

            local description = vgui.Create("DLabel", card)
            description:SetText(choice.description)
            description:SetFont("DermaDefault")
            description:SetTextColor(Color(220, 210, 225))
            description:SetWrap(true)
            description:SetAutoStretchVertical(false)
            description:SetContentAlignment(5)
            description:SetPos(27, 140)
            description:SetSize(cardWidth - 54, 135)

            card.DoClick = function()
                if not IsValid(wep) then
                    frame:Close()
                    return
                end

                net.Start("BountySword_SelectUpgrade")
                    net.WriteEntity(wep)
                    net.WriteString(choice.id)
                net.SendToServer()

                frame:Close()
            end
        end
    end)

    net.Receive("BountySword_UpdateProgress", function()
        local wep = net.ReadEntity()
        if not IsValid(wep) then return end

        wep.BountyProgress = net.ReadUInt(32)
        wep.BountyNextMilestone = net.ReadUInt(32)
    end)
end


if SERVER then
    net.Receive("BountySword_SelectUpgrade", function(_, ply)
        local wep = net.ReadEntity()
        local id = net.ReadString()

        if not IsValid(wep) or wep:GetOwner() ~= ply then return end
        if wep:GetClass() ~= "weapon_book_nextgen" then return end

        wep:ApplyBountyUpgrade(id)
    end)

    net.Receive("BountySword_RequestOpenMenu", function(_, ply)
        local wep = net.ReadEntity()
        if not IsValid(wep) or wep:GetOwner() ~= ply then return end
        if wep:GetClass() ~= "weapon_book_nextgen" then return end

        if (wep.BountyTokens or 0) > 0 and not wep.BountyUpgradePending then
            wep:OpenBountyUpgradeMenu()
        end
    end)
end


function SWEP:GiveBountyForDamage(damage)
    if not SERVER then return end

    local multiplier = (self:GetBountyUpgrade5() == 1) and 1.25 or 1
    local bounty = damage * self.BountyPerDamage * multiplier

    self:AddBountyProgress(bounty)
end

----------------------------------------------------------------------

function SWEP:DoSimpleSlash()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local startPos = ply:GetShootPos()
    local forward = ply:GetAimVector()
    local range = self.LMB_Range
    local hitEnts = {}

    for i = 1, 5 do
        local tr = util.TraceHull({
            start = startPos,
            endpos = startPos + forward * range,
            filter = function(ent)
                return ent ~= ply and not hitEnts[ent]
            end,
            mins = Vector(-12, -12, -12),
            maxs = Vector(12, 12, 12),
            mask = MASK_SHOT_HULL
        })

        local ent = tr.Entity
        if not self:IsDamageableEntity(ent) then break end

        hitEnts[ent] = true
        local damage = self.LMB_Damage * (1 - (i - 1) * 0.2)

        if self:GetBountyUpgrade3() == 1 and math.random(1, 100) <= 17 then
            damage = damage * 2
        end

        self:ApplyMeleeHit(tr, damage, 600 * (self.BountyForceMultiplier or 1), DMG_SLASH, true)

        if self:GetBountyUpgrade6() == 1 and ent.Ignite then
            ent:Ignite(3)
        end

        if self:GetBountyUpgrade8() == 1 and math.random(1, 100) <= 33 then
            local shockTargets = 0
            for _, nearby in ipairs(ents.FindInSphere(ent:GetPos(), 220)) do
                if shockTargets >= 3 then break end
                if not IsValid(nearby) then continue end
                if nearby == ent or nearby == ply then continue end
                if not self:IsDamageableEntity(nearby) then continue end

                shockTargets = shockTargets + 1

                local shockDmg = DamageInfo()
                shockDmg:SetDamage(16)
                shockDmg:SetAttacker(ply)
                shockDmg:SetInflictor(self)
                shockDmg:SetDamageType(DMG_SHOCK)
                if LOTB_SetDamageType then LOTB_SetDamageType(shockDmg, LOTB_DAMAGE_TYPES.MAGICAL) end
                shockDmg:SetDamagePosition(nearby:WorldSpaceCenter())
                nearby:TakeDamageInfo(shockDmg)

                local ed = EffectData()
                ed:SetStart(ent:WorldSpaceCenter())
                ed:SetOrigin(nearby:WorldSpaceCenter())
                ed:SetEntity(nearby)
                util.Effect("cshot_tesla", ed, true, true)

                nearby:EmitSound("ambient/energy/zap1.wav", 65, 110)
            end
        end

        self:GiveBountyForDamage(damage)

        if self:GetBountyUpgrade1() == 1 then
            self.BountyNextAttackCooldownMultiplier = 0.66
        end
        if self:GetBountyUpgrade2() == 1 and AddBloodLeechFromDamage then
            AddBloodLeechFromDamage(ply, damage * 0.66)
        end

        if self.BountyVampirism then
            ply:SetHealth(math.min(ply:Health() + 2, ply:GetMaxHealth()))
        end

        ent:EmitSound("weapons/knife/knife_hit1.wav", 90, 70)

        if ent:IsPlayer() then
            ent:ViewPunch(Angle(math.Rand(-15, 15), math.Rand(-15, 15), math.Rand(-15, 15)))
        end

        startPos = tr.HitPos + forward * 10
        range = self.LMB_Range - (startPos - ply:GetShootPos()):Length()
        if range <= 0 then break end
    end

    self.Idle = 0
    if IsValid(ply) and IsValid(ply:GetViewModel()) then
        self.IdleTimer = CurTime() + ply:GetViewModel():SequenceDuration()
    end
end
----------------------------------------------------------------------

function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end
    if CurTime() < self:GetNextPrimaryFire() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if self:GetBountyUpgrade3() == 1 then
        self.Primary.Automatic = true
    end

    local cooldownMultiplier = (self:GetBountyUpgrade1() == 1) and (self.BountyNextAttackCooldownMultiplier or 1) or 1
    self:SetNextPrimaryFire(CurTime() + self.LMB_Cooldown * cooldownMultiplier)
    self.BountyNextAttackCooldownMultiplier = 1

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 90, 70)
    ply:ViewPunch(Angle(math.Rand(-10, 10), math.Rand(-10, 10), math.Rand(-10, 10)))

    if SERVER then
        self:DoSimpleSlash()
    end
end

----------------------------------------------------------------------

if SERVER then
    local function HandleBountyKill(victim, attacker, inflictor)
        if not IsValid(attacker) or not attacker:IsPlayer() then return end
        if not IsValid(inflictor) or inflictor:GetClass() ~= "weapon_book_nextgen" then return end

        local wep = inflictor
        if wep:GetOwner() ~= attacker then return end

        wep:AddBountyProgress(wep.BountyPerKill or 15)

        -- Grade 8
        if wep:GetBountyUpgrade8() == 1 then
            attacker:SetArmor(math.min(100, attacker:Armor() + 4))
        end

        -- Grade 9
        if wep:GetBountyUpgrade9() == 1 and IsValid(victim) then
            local deathPos = victim:GetPos() + Vector(0, 0, 15)

            timer.Simple(0, function()
                if IsValid(victim) then
                    if victim:IsNPC() then
                        victim:Remove()
                    else
                        local rag = victim:GetRagdollEntity()
                        if IsValid(rag) then
                            rag:Remove()
                        end
                    end
                end
            end)

            for i = 1, 3 do
                local meat = ents.Create("base_anim")
                if IsValid(meat) then
                    meat:SetModel("models/props_junk/watermelon01_chunk01b.mdl")
					meat:SetMaterial("models/flesh")
                    meat:SetPos(deathPos + Vector(math.Rand(-15, 15), math.Rand(-15, 15), 10 + i * 4))
                    meat:SetAngles(AngleRand())
                    meat:Spawn()

                    meat:PhysicsInit(SOLID_VPHYSICS)
                    meat:SetMoveType(MOVETYPE_VPHYSICS)
                    meat:SetSolid(SOLID_VPHYSICS)
                    meat:SetCollisionGroup(COLLISION_GROUP_WEAPON)
                    meat:SetUseType(SIMPLE_USE)

                    local phys = meat:GetPhysicsObject()
                    if IsValid(phys) then
                        phys:Wake()
                        phys:SetVelocity(VectorRand() * 90 + Vector(0, 0, 130))
                    end

                    meat.Use = function(s, act)
                        if IsValid(act) and act == attacker and act:Alive() then
                            act:SetHealth(math.min(act:GetMaxHealth(), act:Health() + 5))
                            act:EmitSound("physics/flesh/flesh_squish1.wav", 65, 120)
                            s:Remove()
                        end
                    end

                    timer.Simple(5, function()
                        if IsValid(meat) then
                            meat:Remove()
                        end
                    end)
                end
            end
        end
    end

    hook.Add("PlayerDeath", "NextgenBountfulCrucifier_PlayerDeath", function(victim, inflictor, attacker)
        HandleBountyKill(victim, attacker, inflictor)
    end)

    hook.Add("OnNPCKilled", "NextgenBountfulCrucifier_NPCKilled", function(npc, attacker, inflictor)
        HandleBountyKill(npc, attacker, inflictor)
    end)
end

----------------------------------------------------------------------
-- HUD PAINT
----------------------------------------------------------------------

if CLIENT then
    hook.Add("HUDPaint", "NextgenBountfulCrucifier_BountyHUD", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_nextgen" then return end

        local progress = math.floor(wep:GetNWInt("BountyProgress", 0))
        local milestone = math.floor(wep:GetNWInt("BountyMilestone", 250))
        local tokens = wep:GetNWInt("BountyTokens", 0)

        local fraction = (milestone > 0) and math.Clamp(progress / milestone, 0, 1) or 0

        local w = 470
        local h = 66
        local x = ScrW() / 2 - w / 2
        local y = ScrH() - 125

        local dark = Color(11, 8, 16, 235)
        local dark2 = Color(23, 15, 30, 245)
        local metal = Color(82, 60, 100, 255)
        local metalDark = Color(42, 29, 52, 255)
        local bloodDark = Color(38, 15, 55, 255)
        local blood = Color(105, 35, 145, 255)

        draw.RoundedBox(10, x + 3, y + 4, w, h, Color(0, 0, 0, 180))
        draw.RoundedBox(10, x, y, w, h, dark)
        draw.RoundedBox(8, x + 3, y + 3, w - 6, h - 6, dark2)

        surface.SetDrawColor(105, 70, 78, 180)
        surface.DrawRect(x + 13, y + 24, w - 26, 1)

        local titleText = "BOUNTY PROGRESS"
        if tokens > 0 then
            titleText = titleText .. "  |  TOKENS: " .. tokens .. " [SHIFT + E]"
        end

        draw.SimpleText(
            titleText,
            "DermaDefaultBold",
            x + 14,
            y + 7,
            tokens > 0 and Color(255, 180, 255, 255) or Color(205, 175, 180, 255),
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_TOP
        )

        draw.SimpleText(
            tostring(progress) .. " / " .. tostring(milestone),
            "DermaDefaultBold",
            x + w - 14,
            y + 7,
            Color(225, 205, 210, 255),
            TEXT_ALIGN_RIGHT,
            TEXT_ALIGN_TOP
        )

        local barX = x + 14
        local barY = y + 32
        local barW = w - 28
        local barH = 22

        draw.RoundedBox(7, barX + 2, barY + 3, barW, barH, Color(0, 0, 0, 190))
        draw.RoundedBox(7, barX, barY, barW, barH, Color(25, 18, 22, 255))
        draw.RoundedBox(5, barX + 2, barY + 2, barW - 4, barH - 4, Color(45, 27, 34, 255))

        local fillW = (barW - 4) * fraction

        if fillW > 0 then
            draw.RoundedBox(5, barX + 2, barY + 2, fillW, barH - 4, bloodDark)
            if fillW > 4 then
                draw.RoundedBox(4, barX + 3, barY + 3, fillW - 2, barH - 6, blood)
            end

            if fillW > 8 then
                draw.RoundedBox(3, barX + 5, barY + 5, fillW - 6, 3, Color(225, 75, 90, 120))
            end

            local bubbleCount = math.floor(fillW / 25)
            for i = 1, bubbleCount do
                local seed = i * 47
                local bx = barX + 7 + ((seed * 13) % math.max(fillW - 14, 1))
                local wave = math.sin(CurTime() * 1.8 + i * 1.7)
                local by = barY + barH / 2 + wave * 5
                local radius = 2 + ((i * 17) % 3)

                if bx + radius < barX + fillW then
                    draw.NoTexture()
                    surface.SetDrawColor(205, 120, 245, 85)
                    surface.DrawCircle(bx, by, radius, 245, 115, 125, 85)

                    surface.SetDrawColor(235, 190, 255, 110)
                    surface.DrawCircle(bx - radius * 0.35, by - radius * 0.35, math.max(radius * 0.25, 1), 255, 190, 195, 110)
                end
            end

            local shimmerX = barX + 4 + ((CurTime() * 45) % math.max(fillW, 1))
            if shimmerX < barX + fillW - 5 then
                surface.SetDrawColor(220, 150, 255, 35)
                surface.DrawRect(shimmerX, barY + 4, 2, barH - 8)
            end
        end

        surface.SetDrawColor(metal.r, metal.g, metal.b, metal.a)
        surface.DrawOutlinedRect(barX, barY, barW, barH, 1)

        surface.SetDrawColor(metalDark.r, metalDark.g, metalDark.b, 255)
        surface.DrawOutlinedRect(barX - 1, barY - 1, barW + 2, barH + 2, 1)

        surface.SetDrawColor(125, 85, 95, 200)
        surface.DrawRect(barX - 2, barY + 5, 2, barH - 10)
        surface.DrawRect(barX + barW, barY + 5, 2, barH - 10)

        if fraction > 0.05 then
            draw.SimpleText(
                math.floor(fraction * 100) .. "%",
                "DermaDefaultBold",
                barX + barW * fraction - 5,
                barY + 3,
                Color(255, 225, 225, 180),
                TEXT_ALIGN_RIGHT,
                TEXT_ALIGN_TOP
            )
        end
    end)
end


if CLIENT then
    hook.Add("Think", "BountfulCrucifier_UpgradeVisibility", function()
        for _, ply in ipairs(player.GetAll()) do
            if not IsValid(ply) then continue end

            local wep = ply:GetActiveWeapon()
            if not IsValid(wep) or wep:GetClass() ~= "weapon_book_nextgen" then continue end

            local upgradeCheckList = {
                { upgrade = 1, tag = "grade1" },
                { upgrade = 2, tag = "grade2" },
                { upgrade = 3, tag = "grade3" },
                { upgrade = 4, tag = "grade4" },
                { upgrade = 5, tag = "grade5" },
                { upgrade = 6, tag = "grade6" },
                { upgrade = 7, tag = "grade7" },
                { upgrade = 8, tag = "grade8" },
                { upgrade = 9, tag = "grade9" },
                { upgrade = 10, tag = "grade0" },
            }

            for _, info in ipairs(upgradeCheckList) do
                local getter = wep["GetBountyUpgrade" .. info.upgrade]
                local alpha = (getter and getter(wep) == 1) and 255 or 0

                local function ApplyAlpha(elements)
                    if not elements then return end
                    for name, element in pairs(elements) do
                        if string.find(name, info.tag, 1, true) then
                            if element.color then element.color.a = alpha end
                            if IsValid(element.modelEnt) then
                                element.modelEnt:SetRenderMode(RENDERMODE_TRANSCOLOR)
                                local col = element.color or Color(255, 255, 255, 255)
                                element.modelEnt:SetColor(Color(col.r, col.g, col.b, alpha))
                            end
                        end
                    end
                end

                ApplyAlpha(wep.VElements)
                ApplyAlpha(wep.WElements)
            end

            local rot = -(CurTime() * 480) % 360
            if rot > 180 then rot = rot - 360 end

            local function RotateSaw(elements)
                if not elements then return end
                for name, element in pairs(elements) do
                    if string.find(name, "saw", 1, true) and element.angle then
                        element.angle = Angle(rot, element.angle.y, element.angle.r)
                    end
                end
            end

            RotateSaw(wep.VElements)
            RotateSaw(wep.WElements)
        end
    end)
end


function SWEP:SecondaryAttack()
    if not IsValid(self:GetOwner()) then return end

    local ply = self:GetOwner()
    if self:GetBountyUpgrade4() ~= 1 then return end
    if CurTime() < self.BountySpeedBoostCooldown then return end

    self.BountySpeedBoostEnd = CurTime() + 6
    self.BountySpeedBoostCooldown = CurTime() + 12

    if SERVER then
        ply:EmitSound("buttons/button14.wav", 70, 110)

        if EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier then
            self._BountySpeedToken = (self._BountySpeedToken or 0) + 1
            local token = self._BountySpeedToken
            self._BountyDotaSpeedActive = true
            EQUIPMENT.SetExternalSpeedMultiplier(ply, "book_nextgen_bounty", 1.35)

            timer.Create("BookNextGenSpeed_" .. ply:SteamID64(), 6, 1, function()
                if IsValid(ply) and EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier then
                    EQUIPMENT.SetExternalSpeedMultiplier(ply, "book_nextgen_bounty", nil)
                end
                if IsValid(self) and self._BountySpeedToken == token then
                    self._BountyDotaSpeedActive = false
                end
            end)
        end
    end

    if ApplyBookEffect then
        ApplyBookEffect(ply, "evas", "Evasion Module", 6, Color(200, 0, 200))
        timer.Simple(5.9, function()
            ApplyBookEffect(ply, "evascd", "Evasion Module Cooldown", 6, Color(100, 0, 200))
            RemoveBookEffect(ply, "evas")
        end)
        timer.Simple(11.9, function()
            RemoveBookEffect(ply, "evascd")
        end)
    end

    self:SetNextSecondaryFire(CurTime() + 12)
end

function SWEP:Think()
    if IsValid(self:GetOwner()) then
        local ply = self:GetOwner()
        local ct = CurTime()

        if SERVER and IsValid(self:GetOwner()) and (not self._boundToOwner) then
            self._boundToOwner = true
            self:BindToOwner()
        end

        if ply:KeyDown(IN_SPEED) and ply:KeyPressed(IN_USE) then
            if CLIENT then
                net.Start("BountySword_RequestOpenMenu")
                    net.WriteEntity(self)
                net.SendToServer()
            end
        end

        if self:GetBountyUpgrade4() == 1 and SERVER then
            -- Dota mode applies the temporary multiplier through its shared speed system.
            -- The timer created by SecondaryAttack removes it even after weapon switching.
            if not (EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier) then
                if self.BountyOriginalWalkSpeed == nil then
                    self.BountyOriginalWalkSpeed = ply:GetWalkSpeed()
                end
                if self.BountyOriginalRunSpeed == nil then
                    self.BountyOriginalRunSpeed = ply:GetRunSpeed()
                end

                if ct < (self.BountySpeedBoostEnd or 0) then
                    ply:SetWalkSpeed(self.BountyOriginalWalkSpeed * 1.35)
                    ply:SetRunSpeed(self.BountyOriginalRunSpeed * 1.35)
                else
                    ply:SetWalkSpeed(self.BountyOriginalWalkSpeed)
                    ply:SetRunSpeed(self.BountyOriginalRunSpeed)
                end
            end
        end
    end

    if self.IdleTimer and self.IdleTimer <= CurTime() then
        if self.Idle == 0 then self.Idle = 1 end
        if SERVER and self.Idle == 1 then
            self.Weapon:SendWeaponAnim(ACT_VM_IDLE)
        end
        local vm = self.Owner and self.Owner:GetViewModel()
        if IsValid(vm) then
            self.IdleTimer = CurTime() + vm:SequenceDuration()
        end
    end
end


if SERVER then
    hook.Add("EntityTakeDamage", "BountySword_DamageHooks", function(target, dmginfo)
        if not IsValid(target) or not target:IsPlayer() or not target:Alive() then return end

        local wep = target:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_nextgen" then return end

        local damage = dmginfo:GetDamage()
        if damage <= 0 then return end

        local ct = CurTime()

        -- Grade 10: неуязвимость после сингулярности
        if wep.BountyInvulnerableUntil and ct < wep.BountyInvulnerableUntil then
            dmginfo:SetDamage(0)
            return true
        end

        -- Grade 4: уклонение
        if wep.GetBountyUpgrade4 and wep:GetBountyUpgrade4() == 1 then
            if math.random(1, 100) <= 15 then
                dmginfo:SetDamage(0)
                target:EmitSound("physics/flesh/flesh_impact_hard1.wav", 65, 140)
                return true
            end
        end

        -- Grade 10: сингулярность при смертельном ударе
        if wep.GetBountyUpgrade10 and wep:GetBountyUpgrade10() == 1 then
            local cd = wep.BountySingularityCD or 0
            if ct >= cd and (target:Health() - damage) <= 0 then
                dmginfo:SetDamage(0)
                target:SetHealth(1)

                wep.BountyInvulnerableUntil = ct + 2
                wep.BountySingularityCD = ct + 120

                target:EmitSound("ambient/explosions/explode_4.wav", 100, 100)

                local ed = EffectData()
                ed:SetOrigin(target:GetPos() + Vector(0, 0, 30))
                ed:SetScale(200)
                util.Effect("Explosion", ed, true, true)

                local pos = target:GetPos()
                for _, ent in ipairs(ents.FindInSphere(pos, 400)) do
                    if not IsValid(ent) or ent == target then continue end
                    if not wep:IsDamageableEntity(ent) then continue end

                    local dir = (ent:GetPos() - pos):GetNormalized()
                    dir.z = math.max(dir.z, 0.4)

                    if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
                        ent:SetVelocity(dir * 800)
                    else
                        local phys = ent:GetPhysicsObject()
                        if IsValid(phys) then
                            phys:ApplyForceCenter(dir * 15000)
                        end
                    end
                end

                if ApplyBookEffect then
                    ApplyBookEffect(target, "singularity", "Singularity Shield", 2, Color(255, 100, 0))
                    timer.Simple(2, function()
                        if IsValid(target) then
                            ApplyBookEffect(target, "singularitycd", "Singularity Cooldown", 118, Color(100, 100, 100))
                            RemoveBookEffect(target, "singularity")
                        end
                    end)
                    timer.Simple(120, function()
                        if IsValid(target) then
                            RemoveBookEffect(target, "singularitycd")
                        end
                    end)
                end

                return true
            end
        end

        -- Grade 7: отражение 25% урона вокруг
        if wep.GetBountyUpgrade7 and wep:GetBountyUpgrade7() == 1 then
            local reflectedDmg = damage * 0.25
            if reflectedDmg > 0 then
                local pos = target:GetPos()
                for _, ent in ipairs(ents.FindInSphere(pos, 300)) do
                    if not IsValid(ent) or ent == target then continue end
                    if not wep:IsDamageableEntity(ent) then continue end

                    local reflectInfo = DamageInfo()
                    reflectInfo:SetDamage(reflectedDmg)
                    reflectInfo:SetAttacker(target)
                    reflectInfo:SetInflictor(wep)
                    reflectInfo:SetDamageType(DMG_SHOCK)
                    -- Keep this marker outside the two bits reserved for the damage type.
                    reflectInfo:SetDamageCustom(4)
                    if LOTB_SetDamageType then LOTB_SetDamageType(reflectInfo, LOTB_DAMAGE_TYPES.MAGICAL) end
                    reflectInfo:SetDamagePosition(ent:WorldSpaceCenter())
                    ent:TakeDamageInfo(reflectInfo)
                end
            end
        end
    end)
end
----------------------------------------------------------------------

function SWEP:Reload()
    if not IsValid(self:GetOwner()) then return end

    local ply = self:GetOwner()

    if self:GetBountyUpgrade5() ~= 1 then
        return
    end

    if CurTime() < (self.BountyInfoMonitorCooldown or 0) then
        return
    end

    local endTime = CurTime() + 1.5
    self.BountyInfoMonitorEnd = endTime
    self.BountyInfoMonitorCooldown = CurTime() + 12
    self:SetNWFloat("BountyInfoMonitorEnd", endTime)

    if SERVER then
        ply:EmitSound("buttons/blip1.wav", 65, 130)
    end

    if ApplyBookEffect then
        ApplyBookEffect(ply, "whg", "Active Scan", 1.5, Color(200, 0, 250))
        timer.Simple(1.45, function()
            if IsValid(ply) then
                ApplyBookEffect(ply, "whgcd", "Scan Cooldown", 10.5, Color(100, 0, 250))
                RemoveBookEffect(ply, "whg")
            end
        end)
        timer.Simple(12, function()
            if IsValid(ply) then
                RemoveBookEffect(ply, "whgcd")
            end
        end)
    end
end

hook.Add("PreDrawHalos", "BountySword_InfoMonitor_Halo", function()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end

    local wep = ply:GetActiveWeapon()
    if not IsValid(wep) or wep:GetClass() ~= "weapon_book_nextgen" then return end

    if not wep.GetBountyUpgrade5 or wep:GetBountyUpgrade5() ~= 1 then return end

    local monitorEnd = wep:GetNWFloat("BountyInfoMonitorEnd", wep.BountyInfoMonitorEnd or 0)
    if CurTime() >= monitorEnd then
        return
    end

    local targets = {}
    for _, ent in ipairs(ents.GetAll()) do
        if not IsValid(ent) then continue end

        if ent:IsPlayer() then
            if ent ~= ply and ent:Alive() then
                table.insert(targets, ent)
            end
        elseif ent:IsNPC() then
            if ent:Health() > 0 then
                table.insert(targets, ent)
            end
        end
    end

    if #targets > 0 then
        halo.Add(
            targets,
            Color(180, 80, 255),
            2,
            2,
            2,
            true,
            true
        )
    end
end)

----------------------------------------------------------------------
-- СМЕРТЬ: потеря части улучшений
----------------------------------------------------------------------

if SERVER then
    hook.Add("PlayerDeath", "NextgenBountfulCrucifier_DeathPenalty", function(victim, inflictor, attacker)
        if not IsValid(victim) then return end

        local owned = victim.BountyOwnedUpgrades
        if not owned or table.Count(owned) == 0 then return end

        local count = table.Count(owned)
        if count < 3 then return end

        local loss = math.floor(count / 3)

        local ids = {}
        for id, _ in pairs(owned) do
            ids[#ids + 1] = id
        end

        for i = #ids, 2, -1 do
            local j = math.random(i)
            ids[i], ids[j] = ids[j], ids[i]
        end

        local lostNames = {}
        for i = 1, math.min(loss, #ids) do
            local id = ids[i]
            local upgName = id
            for _, w in ipairs(ents.FindByClass("weapon_book_nextgen")) do
                if IsValid(w) and w.BountyUpgrades then
                    for _, u in ipairs(w.BountyUpgrades) do
                        if u.id == id then upgName = u.name break end
                    end
                    break
                end
            end
            owned[id] = nil
            lostNames[#lostNames + 1] = upgName
        end

        local wep = victim:GetActiveWeapon()
        if IsValid(wep) and wep:GetClass() == "weapon_book_nextgen" then
            wep.BountyOwnedUpgrades = owned
            wep:SetNWInt("BountyUpgradeCount", table.Count(owned))

            for _, upgrade in ipairs(wep.BountyUpgrades) do
                if not owned[upgrade.id] then
                    local field = upgrade.id:gsub("upgrade", "")
                    local setter = "SetBountyUpgrade" .. field
                    if wep[setter] then wep[setter](wep, 0) end
                end
            end

            -- Сбрасываем только прогресс и токены
            wep.BountyProgress = 0
            wep.BountyTokens = 0
            wep:SetNWInt("BountyProgress", 0)
            wep:SetNWInt("BountyTokens", 0)

            -- Цену следующего токена НЕ сбрасываем, а пересчитываем от оставшихся улучшений
            wep:RecalcNextMilestone()
        end

        if #lostNames > 0 then
            victim:ChatPrint(string.format(
                "You lost %d upgrade(s): %s",
                #lostNames, table.concat(lostNames, ", ")
            ))
        end

    end)
end
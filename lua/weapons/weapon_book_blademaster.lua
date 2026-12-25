if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.CustomDrawSound = "weapons/book_sword_draw.ogg"
SWEP.PrintName = "'Blademaster' Katana"

SWEP.Purpose      = "This katana, forged by the primordial winds, was used by the champions of the highland shamanic clans. Wind Walk grants precise ghostly movement, speed, dodge chance and guaranteed critical strike. Mirror Image briefly hides you in the mirror-verse, then shatters your image into four unstable illusions."
SWEP.Instructions = "LMB - Slash; RMB - Wind Walk; Reload - Mirror Image; Passive - 15% Chance for 250% Critical Damage"

SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"

SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"

SWEP.HoldType = "melee2"
SWEP.ViewModelFOV = 50
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-2.156, 8.623, 34.491) },
	["ValveBiped.Bip01_L_Finger01"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(8.623, -8.623, -6.467) },
	["ValveBiped.Bip01_L_Finger02"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(19.401, -8.623, 0) },
	["ValveBiped.Bip01_L_Finger11"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 21.557, 0) },
	["ValveBiped.Bip01_L_Finger12"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 6.467, 0) },
	["ValveBiped.Bip01_L_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-9, 10.778, 0) },
	["ValveBiped.Bip01_L_Finger21"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 34.491, 0) },
	["ValveBiped.Bip01_L_Finger22"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 21.557, 0) },
	["ValveBiped.Bip01_L_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-19.401, 25.868, 0) },
	["ValveBiped.Bip01_L_Finger31"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 21.557, 0) },
	["ValveBiped.Bip01_L_Finger32"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 34.491, 0) },
	["ValveBiped.Bip01_L_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-21.557, 34.491, -19.401) },
	["ValveBiped.Bip01_L_Finger41"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 32.335, 0) },
	["ValveBiped.Bip01_L_Finger42"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 32.335, 0) },
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(17.246, -4.311, -12.934) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-4.311, -19.401, -28.024) },
	["ValveBiped.Bip01_L_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 10.419), angle = Angle(23.713, 2.156, 19.401) },
	["ValveBiped.Bip01_R_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-10.778, -12.934, -6.467) },
	["ValveBiped.Bip01_R_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 25.868, 0) },
	["ValveBiped.Bip01_R_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 43.114, 0) },
	["ValveBiped.Bip01_R_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 51.737, 0) },
	["ValveBiped.Bip01_R_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 19.401, 0) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(1.437, 0.359, 0), angle = Angle(2.156, 10.778, -28.024) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-17.246, -25.868, 60.359) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(2.439, 0, -2)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["5151element_name1111111111"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.1, 0.907, -3.214), size = { x = 5, y = 5 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = true},
	["blade"] = { type = "Model", model = "models/props_c17/FurnitureShelf001b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grip", pos = Vector(-0.236, 0.221, 36.076), angle = Angle(180, 90, 90), size = Vector(0.1, 1.5, 0.2), color = Color(148, 148, 148, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["blade+"] = { type = "Model", model = "models/props_c17/FurnitureShelf001b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grip", pos = Vector(-0.236, 1.221, 36.076), angle = Angle(180, 90, 90), size = Vector(0.05, 1.525, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grip", pos = Vector(0.571, -0.478, -2.879), angle = Angle(-180, 13.585, 0), size = Vector(0.45, 0.45, 0.45), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0.834, -0.636, 0.222), angle = Angle(-86.038, -20.377, 52.075), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11+"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0.956, 0.636, 0.237), angle = Angle(-83.774, -79.245, 52.075), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grip", pos = Vector(-0.844, 0.769, 3.35), angle = Angle(-99.623, 180, 0), size = Vector(0.2, 0.5, 0.1), color = Color(140, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/plastic", skin = 0, bodygroup = {} },
	["element_name111+"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grip", pos = Vector(0.451, 0.848, 3.538), angle = Angle(-79.245, 0, 0), size = Vector(0.2, 0.5, 0.1), color = Color(110, 110, 110, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/plastic", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grip", pos = Vector(-1.319, 0.672, 3.414), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/tprings_globe", skin = 0, bodygroup = {} },
	["grip"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.39, 2.097, -0.572), angle = Angle(29.434, 38.491, 180), size = Vector(1, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["5151element_name111"] = { type = "Model", model = "models/props_c17/FurnitureCupboard001a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(5.228, 6.766, -4.333), angle = Angle(0.63, -97.358, -2.02), size = Vector(0.5, 0.45, 0.4), color = Color(121, 121, 121, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["5151element_name111111"] = { type = "Model", model = "models/props_docks/dock01_pole01a_128.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "5151element_name111", pos = Vector(-0.816, -14.182, -1.5), angle = Angle(0, 0, -90), size = Vector(0.15, 0.15, 0.4), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["5151element_name1111111+"] = { type = "Model", model = "models/props_interiors/pot02a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "5151element_name111111", pos = Vector(0.032, 2.137, -24.399), angle = Angle(0, 0, 0), size = Vector(0.4, 0.4, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["5151element_name1111111++"] = { type = "Model", model = "models/props_interiors/pot02a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "5151element_name111111", pos = Vector(0.032, 2.137, -21.399), angle = Angle(0, 0, 0), size = Vector(0.4, 0.4, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["5151element_name1111111+++"] = { type = "Model", model = "models/props_interiors/pot02a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "5151element_name111111", pos = Vector(0.032, 2.137, -18.399), angle = Angle(0, 0, 0), size = Vector(0.4, 0.4, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["5151element_name1111111++++"] = { type = "Model", model = "models/props_interiors/pot02a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "5151element_name111111", pos = Vector(0.032, 2.137, -15.399), angle = Angle(0, 0, 0), size = Vector(0.4, 0.4, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["5151element_name1111111+++++"] = { type = "Model", model = "models/props_interiors/pot02a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "5151element_name111111", pos = Vector(0.032, 2.137, -12.399), angle = Angle(0, 0, 0), size = Vector(0.4, 0.4, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["5151element_name1111111++++++"] = { type = "Model", model = "models/props_interiors/pot02a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "5151element_name111111", pos = Vector(2.243, -0.081, 23.295), angle = Angle(0, 90, 0), size = Vector(0.4, 0.4, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["5151element_name1111111+++++++"] = { type = "Model", model = "models/props_interiors/pot02a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "5151element_name111111", pos = Vector(2.201, 0.005, 15.411), angle = Angle(0, 90, 0), size = Vector(0.4, 0.4, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["5151element_name11111111"] = { type = "Model", model = "models/hunter/plates/plate075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "5151element_name111111", pos = Vector(9.858, -0.476, 17.673), angle = Angle(0, 0, 90), size = Vector(0.3, 0.7, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["5151element_name1111111111"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.52, 1.089, -2.693), size = { x = 15, y = 15 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = true},
	["arm"] = { type = "Model", model = "models/hunter/tubes/tubebend1x2x90a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-4.072, 10.378, -6.144), angle = Angle(2.432, -89.768, 79.245), size = Vector(0.2, 0.1, 0.1), color = Color(133, 133, 133, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/top", skin = 0, bodygroup = {} },
	["arm+"] = { type = "Model", model = "models/hunter/tubes/tubebend1x2x90a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-4.982, 7.997, -5.59), angle = Angle(2.432, -89.768, 79.245), size = Vector(0.2, 0.1, 0.1), color = Color(133, 133, 133, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/top", skin = 0, bodygroup = {} },
	["arm++"] = { type = "Model", model = "models/hunter/tubes/tubebend1x2x90a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-7.435, 7.29, -4.856), angle = Angle(2.432, -95.094, 61.132), size = Vector(0.2, 0.1, 0.1), color = Color(133, 133, 133, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/top", skin = 0, bodygroup = {} },
	["arm+++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-0.702, -0.905, -0.704), angle = Angle(0, 0, 90), size = Vector(0.18, 0.14, 0.2), color = Color(251, 255, 153, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/FurnitureFabric003a", skin = 0, bodygroup = {} },
	["ball"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(3.761, -1.872, -3.221), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/pipesystem01a_skin1", skin = 0, bodygroup = {} },
	["ball+"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(3.297, -3.766, -2.868), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/pipesystem01a_skin1", skin = 0, bodygroup = {} },
	["ball++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(2.052, -5.344, -1.748), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/pipesystem01a_skin1", skin = 0, bodygroup = {} },
	["ball+++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(1.476, -6.816, 0.287), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/pipesystem01a_skin1", skin = 0, bodygroup = {} },
	["ball++++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(2.157, -5.76, 2.45), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/pipesystem01a_skin1", skin = 0, bodygroup = {} },
	["ball+++++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(2.809, -3.686, 3.359), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/pipesystem01a_skin1", skin = 0, bodygroup = {} },
	["ball++++++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(3.451, -1.789, 3.591), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/pipesystem01a_skin1", skin = 0, bodygroup = {} },
	["ball+++++++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(3.367, 0.214, 2.705), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/pipesystem01a_skin1", skin = 0, bodygroup = {} },
	["ball++++++++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(3.065, 0.75, 1.095), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/pipesystem01a_skin1", skin = 0, bodygroup = {} },
	["ball+++++++++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(3.19, 0.432, -0.731), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/pipesystem01a_skin1", skin = 0, bodygroup = {} },
	["ball++++++++++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(3.503, -0.265, -2.404), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/pipesystem01a_skin1", skin = 0, bodygroup = {} },
	["blade"] = { type = "Model", model = "models/props_c17/FurnitureShelf001b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grip", pos = Vector(-0.236, 0.221, 36.076), angle = Angle(180, 90, 90), size = Vector(0.1, 1.5, 0.2), color = Color(148, 148, 148, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["blade+"] = { type = "Model", model = "models/props_c17/FurnitureShelf001b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grip", pos = Vector(-0.236, 1.221, 36.076), angle = Angle(180, 90, 90), size = Vector(0.05, 1.525, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grip", pos = Vector(0.262, -0.358, -4.337), angle = Angle(-135.849, 180, 0), size = Vector(0.45, 0.45, 0.45), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0.834, -0.636, 0.222), angle = Angle(-86.038, -20.377, 52.075), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11+"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0.956, 0.636, 0.237), angle = Angle(-83.774, -79.245, 52.075), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grip", pos = Vector(-0.844, 0.769, 3.35), angle = Angle(-99.623, 180, 0), size = Vector(0.2, 0.4, 0.1), color = Color(102, 102, 102, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/plastic", skin = 0, bodygroup = {} },
	["element_name111+"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grip", pos = Vector(0.451, 0.848, 3.538), angle = Angle(-79.245, 0, 0), size = Vector(0.2, 0.4, 0.1), color = Color(144, 144, 144, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/plastic", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "grip", pos = Vector(0.738, 0.205, 3.689), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/tprings_globe", skin = 0, bodygroup = {} },
	["element_name67373"] = { type = "Model", model = "models/mechanics/solid_steel/i_beam_4.mdl", bone = "ValveBiped.Bip01_L_Forearm", rel = "", pos = Vector(4.867, -0.686, 1.844), angle = Angle(-2.264, -2.264, 76.981), size = Vector(0.3, 0.3, 0.3), color = Color(95, 95, 95, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/top", skin = 0, bodygroup = {} },
	["element_name673731"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_R_Forearm", rel = "", pos = Vector(4.156, 0.834, -0.376), angle = Angle(81.509, 0, -4.528), size = Vector(0.11, 0.11, 0.11), color = Color(231, 157, 157, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/top", skin = 0, bodygroup = {} },
	["grip"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.507, 1.675, 0.732), angle = Angle(11.321, 67.925, 165.283), size = Vector(1, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
}

SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = true
SWEP.Primary.Delay = 1.65
SWEP.Primary.Damage = 38.8
SWEP.Primary.Range = 120
SWEP.Primary.AngleDot = 0.95 

SWEP.AbilityCooldown = 12
SWEP.AbilityDuration = 5
SWEP.SpeedBonus = 350
SWEP.CritChance = 0.15
SWEP.CritMultiplier = 2.5

-- Directional katana swing
SWEP.DirectionalSwingLength = 150
SWEP.DirectionalSwingWidth = 8
SWEP.DirectionalSwingVisualWidth = 22
SWEP.DirectionalSwingSamples = 14
SWEP.DirectionalSwingMaxAngle = 115
SWEP.DirectionalSwingMaxHoldTime = 0.8
SWEP.DirectionalSwingAnimationDelay = 0.2
SWEP.DirectionalSwingDamage = SWEP.Primary.Damage
SWEP.DirectionalSwingForce = 900
SWEP.DirectionalSwingBulletFx = true
SWEP.DirectionalSwingColor = Color(255, 190, 45, 245)

SWEP.VoiceCooldown = 5

SWEP.DrawLines = {
    "weapons/dr1.ogg",
    "weapons/dr2.ogg",
    "weapons/dr3.ogg",
    "weapons/dr4.ogg"
}

SWEP.CritLines = {
    "weapons/cr1.ogg",
    "weapons/cr2.ogg",
    "weapons/cr3.ogg",
    "weapons/cr4.ogg",
    "weapons/cr5.ogg"
}

SWEP.KillLines = {
    "weapons/k1.ogg",
    "weapons/k2.ogg",
    "weapons/k3.ogg",
    "weapons/k4.ogg",
    "weapons/k5.ogg",
    "weapons/k6.ogg",
    "weapons/k7.ogg",
}

function SWEP:PlayVoiceLine(lines)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if (self.NextVoiceLine or 0) > CurTime() then return end

    local line = table.Random(lines)
    ply:EmitSound(line, 75, 100)

    self.NextVoiceLine = CurTime() + self.VoiceCooldown
end

function SWEP:Deploy()
    self:PlayCustomDrawSound()
    if SERVER then
        self:PlayVoiceLine(self.DrawLines)
    end

    self:SetWeaponHoldType(self.HoldType)
    self.Weapon:SendWeaponAnim(ACT_VM_DRAW)

    self.Idle = 0
    local vm = self.Owner and self.Owner:GetViewModel()
    if IsValid(vm) then
        self.IdleTimer = CurTime() + vm:SequenceDuration()
    end
    return true
end
function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsFirstTimePredicted() then return end
    if not IsValid(ply) then return end
    if self.DirectionalSwingActive then return end

    local wasInWindWalk = ply.SmokeSlicerActive == true
    self.DirectionalSwingGuaranteedCrit = wasInWindWalk
    self.DirectionalSwingCooldown = wasInWindWalk and 1.2 or self.Primary.Delay

    if not self:StartDirectionalSwing() then return end

    -- Prevent repeated input while the player is preparing the swing.
    self:SetNextPrimaryFire(CurTime() + (self.DirectionalSwingMaxHoldTime or 0.8))
end

function SWEP:OnDirectionalSwingAnimation()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 100, 75)
    ply:ViewPunch(Angle(math.Rand(-25, 5), math.Rand(-5, 30), math.Rand(-10, 10)))

    self.Idle = 0
    local vm = ply:GetViewModel()
    if IsValid(vm) then
        self.IdleTimer = CurTime() + vm:SequenceDuration()
    end
end

function SWEP:GetDirectionalSwingDamage(tr, damage)
    local isCrit = self.DirectionalSwingGuaranteedCrit
        or math.Rand(0, 1) <= (self.CritChance or 0.15)

    if isCrit then
        return damage * (self.CritMultiplier or 2.5), { isCrit = true }
    end

    return damage, { isCrit = false }
end

function SWEP:OnDirectionalSwingHit(tr, damage, hitData)
    local ply = self:GetOwner()
    local ent = tr.Entity
    if not IsValid(ent) or not IsValid(ply) then return end

    if hitData and hitData.isCrit then
        for c = 1, 20 do
            timer.Simple(c * 0.02, function()
                if not IsValid(ent) then return end
                local effectdata = EffectData()
                effectdata:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                effectdata:SetNormal(VectorRand():GetNormalized())
                effectdata:SetScale(120)
                util.Effect("BloodImpact", effectdata, true, true)
            end)
        end

        ply:ViewPunch(Angle(math.Rand(-45, -25), math.Rand(-5, 30), math.Rand(-10, 10)))
        self:PlayVoiceLine(self.CritLines)
    end

    timer.Simple(0, function()
        if not IsValid(ent) or not IsValid(ply) then return end
        if ent.Health and ent:Health() <= 0 and math.Rand(0, 1) <= 0.33 then
            if IsValid(self) then self:PlayVoiceLine(self.KillLines) end
        end
    end)
end

function SWEP:OnDirectionalSwingComplete()
    local ply = self:GetOwner()
    if IsValid(ply) and self.DirectionalSwingGuaranteedCrit and SERVER then
        self:DeactivateAbility(ply)
    end

    self.DirectionalSwingGuaranteedCrit = nil
    -- Keep DirectionalSwingCooldown until the base state machine applies it
    -- immediately after this completion callback.
end

function SWEP:Think()
    -- The base SWEP's Think handles idle animations, but does not advance
    -- the directional swing state machine automatically.
    self:UpdateDirectionalSwing()

    if self.BaseClass and self.BaseClass.Think then
        self.BaseClass.Think(self)
    end
end

if SERVER then
    util.AddNetworkString("BM_ArcSlash")
end

function SWEP:DoVerticalSlash(guaranteedCrit)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local startPos = ply:GetShootPos()
    local forward = ply:GetAimVector()
    local worldUp = Vector(0,0,1)

    if math.abs(forward:Dot(worldUp)) > 0.95 then
        worldUp = ply:GetRight()
    end

    local right = forward:Cross(worldUp):GetNormalized()
    local up = right:Cross(forward):GetNormalized()

    local range = self.Primary.Range

    local steps = 6
    local arcHeight = -10
    local arcWidth = 100

    local hitEntities = {}
    local arcPoints = {}

    for i = 0, steps do
        local t = i / steps
        local height = up * (arcHeight * (1 - t))
        local forwardOffset = forward * 40
        local pos = startPos + forwardOffset + height

        local tr = util.TraceHull({
            start = pos,
            endpos = pos + forward * range,
            mins = Vector(-6, -6, -6),
            maxs = Vector(6, 6, 6),
            filter = ply,
            mask = MASK_SHOT
        })

        local ent = tr.Entity
        if not self:IsDamageableEntity(ent) then continue end
        if hitEntities[ent] then continue end

        hitEntities[ent] = true

        local damage = self.Primary.Damage
        local isCrit = false

        if guaranteedCrit or math.Rand(0, 1) <= self.CritChance then
            damage = damage * self.CritMultiplier
            isCrit = true
        end

        -- Урон через базу + рана
        self:ApplyMeleeHit(tr, damage, 900, DMG_SLASH, true)

        -- Крит: усиленный кровавый визуал
        if isCrit then
            for c = 1, 20 do
                timer.Simple(c * 0.02, function()
                    if not IsValid(ent) then return end
                    local effectdata = EffectData()
                    effectdata:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                    effectdata:SetNormal(VectorRand():GetNormalized())
                    effectdata:SetScale(120)
                    util.Effect("BloodImpact", effectdata, true, true)
                end)
            end
        end

        if isCrit then
            ply:ViewPunch(Angle(math.Rand(-45,-25), math.Rand(-5,30), math.Rand(-10,10)))
            self:PlayVoiceLine(self.CritLines)
        end

        timer.Simple(0, function()
            if not IsValid(ent) or not IsValid(ply) then return end
            if ent.Health and ent:Health() <= 0 then
                if math.Rand(0,1) <= 0.33 then
                    self:PlayVoiceLine(self.KillLines)
                end
            end
        end)

        sound.Play("weapons/knife/knife_hit1.wav", ent:GetPos(), 100, 70)

        if ent:IsPlayer() then
            ent:ViewPunch(Angle(math.Rand(-22,22), math.Rand(-22,22), math.Rand(-22,22)))
        end
    end

    if SERVER then
        net.Start("BM_ArcSlash")
            net.WriteUInt(#arcPoints, 8)
            for i = 1, #arcPoints do
                net.WriteVector(arcPoints[i])
            end
        net.Send(ply)
    end

    if next(hitEntities) then
        sound.Play("weapons/knife/knife_hit1.wav", ply:GetPos(), 100, 70)
    end
end
function SWEP:SecondaryAttack()
    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if CurTime() < (self.NextAbility or 0) then return end

    self.NextAbility = CurTime() + self.AbilityCooldown
    self:SetNextSecondaryFire(CurTime() + 0.5)

    -- Wind Walk refreshes the katana attack: the next LMB can be used
    -- immediately, regardless of its remaining cooldown.
    self:SetNextPrimaryFire(CurTime())

    if SERVER then
        self:ActivateAbility(ply)
    end

    self:SendWeaponAnim(ACT_VM_DRAW)
        self.Idle = 0
    local vm = self.Owner and self.Owner:GetViewModel()
    if IsValid(vm) then
        self.IdleTimer = CurTime() + vm:SequenceDuration()
    end
end

function SWEP:ActivateAbility(ply)
    if ply.SmokeSlicerActive then return end
    ply.SmokeSlicerActive = true
    local duration = self.AbilityDuration or 5
    self:SetSmokeSlicerInvisible(true)
    ply.SmokeSlicerEndTime = CurTime() + self.AbilityDuration
    ply:EmitSound("weapons/windwalk.ogg", 100, 100)

    -- Use Book Dota's external speed bridge when available; otherwise keep
    -- the standalone addon's original direct WalkSpeed/RunSpeed behavior.
    if EQUIPMENT and EQUIPMENT.SetExternalSpeedBonus then
        ply.SmokeSlicerUsesDotaSpeed = true
        EQUIPMENT.SetExternalSpeedBonus(ply, "book_blademaster_windwalk", self.SpeedBonus)
    else
        ply.SmokeSlicerUsesDotaSpeed = false
        ply.SmokeSlicerWalk = ply:GetWalkSpeed()
        ply.SmokeSlicerRun  = ply:GetRunSpeed()

        ply:SetWalkSpeed(ply.SmokeSlicerWalk + self.SpeedBonus)
        ply:SetRunSpeed(ply.SmokeSlicerRun + self.SpeedBonus)
    end
    ply:SetMoveType(MOVETYPE_WALK)

    if EQUIPMENT and isfunction(EQUIPMENT.AddPhasedMovement) then
        ply.SmokeSlicerUsesSharedPhase = true
        EQUIPMENT.AddPhasedMovement(ply, "blademaster_wind_walk", duration)
    else
        ply.SmokeSlicerUsesSharedPhase = false
        ply:SetCustomCollisionCheck(true)
    end

    ply:SetRenderMode(RENDERMODE_TRANSALPHA)
    ply:SetColor(Color(255, 255, 255, 40))

    ApplyBookEffect(ply, "blademaster", "Wind Walk", duration, Color(100, 100, 255))

    local timerName = "BM_WindWalk_" .. ply:EntIndex()
    timer.Create(timerName, duration, 1, function()
        if IsValid(self) and IsValid(ply) then
            self:DeactivateAbility(ply)
        end
    end)
end

function SWEP:DeactivateAbility(ply)
    if not IsValid(ply) or not ply.SmokeSlicerActive then return end

    local timerName = "BM_WindWalk_" .. ply:EntIndex()
    if timer.Exists(timerName) then
        timer.Remove(timerName)
    end

    ply:SetRenderMode(RENDERMODE_NORMAL)
    ply:SetColor(Color(255, 255, 255, 255))

    if ply.SmokeSlicerUsesDotaSpeed then
        if EQUIPMENT and EQUIPMENT.SetExternalSpeedBonus then
            EQUIPMENT.SetExternalSpeedBonus(ply, "book_blademaster_windwalk", nil)
        end
    else
        if ply.SmokeSlicerWalk then
            ply:SetWalkSpeed(ply.SmokeSlicerWalk)
        end
        if ply.SmokeSlicerRun then
            ply:SetRunSpeed(ply.SmokeSlicerRun)
        end
    end
    ply.SmokeSlicerUsesDotaSpeed = nil

    if ply.SmokeSlicerUsesSharedPhase then
        if EQUIPMENT and isfunction(EQUIPMENT.RemovePhasedMovement) then
            EQUIPMENT.RemovePhasedMovement(ply, "blademaster_wind_walk")
        end
    else
        ply:SetCustomCollisionCheck(true)
    end
    ply.SmokeSlicerUsesSharedPhase = nil

    RemoveBookEffect(ply, "blademaster")
    ply.SmokeSlicerActive = false
    self:SetSmokeSlicerInvisible(false)

    ApplyBookEffect(ply, "blademastercd", "Wind Walk Cooldown", self.NextAbility - CurTime(), Color(50, 50, 255))
    timer.Simple(self.NextAbility - CurTime(), function()
        if IsValid(ply) then
            RemoveBookEffect(ply, "blademastercd")
        end
    end)
end

function SWEP:SetupDataTables()
    self:NetworkVar("Bool", 0, "SmokeSlicerInvisible")
end

if CLIENT then
    hook.Add("Think", "SCK_SmokeSlicer_NetworkTransparency", function()
        for _, ply in ipairs(player.GetAll()) do
            if not IsValid(ply) then continue end
            local wep = ply:GetActiveWeapon()
            if not IsValid(wep) then continue end
            if wep:GetClass() ~= "weapon_book_blademaster" then continue end

            local alpha = 255
            if wep:GetSmokeSlicerInvisible() then
                alpha = 30
            end

            if wep.WElements then
                for name, el in pairs(wep.WElements) do
                    -- Сохраняем исходные R, G, B из таблицы SWEP.WElements, меняем только Alpha
                    local baseColor = wep.WElements[name] and wep.WElements[name].color or Color(255, 255, 255, 255)
                    local targetColor = Color(baseColor.r, baseColor.g, baseColor.b, alpha)

                    el.color = targetColor
                    if IsValid(el.modelEnt) then
                        el.modelEnt:SetRenderMode(RENDERMODE_TRANSCOLOR)
                        el.modelEnt:SetColor(targetColor)
                    end
                end
            end
        end
    end)
end

SWEP.SkeletonCooldown = 13
SWEP.SkeletonLifetime = 10
SWEP.NextSkeletonSummon = 0

function SWEP:Reload()
    if not IsFirstTimePredicted() then return end
    self:SummonSkeletons()
end

function SWEP:SummonSkeletons()
    if not SERVER then return end

    local ply = self.Owner
    if not IsValid(ply) then return end

    if CurTime() < (self.NextSkeletonSummon or 0) then return end
    self.NextSkeletonSummon = CurTime() + self.SkeletonCooldown
    ply:SetNWBool("BMThirdPerson", true)
    local pos = ply:GetPos()
    local right = ply:GetRight()
    local forward = ply:GetForward()

    local offsets = {
        right * 60,
        -right * 60,
        forward * 60,
        -forward * 60
    }

    ply:SetNoDraw(true)
    ply:GodEnable()
    ply:Freeze(true)
    ApplyBookEffect(ply, "dsp", "Dispersion...", 1, Color(190,210,210,255))
    ply:EmitSound("weapons/mirrorimage.ogg", 100, 100)

    local effect = EffectData()
    effect:SetEntity(ply)
    util.Effect("cball_explode", effect) 

    -- ТОЧКИ СПАВНА ДЛЯ 5 ГОЛОГРАММ (1 - исходная точка игрока, 4 - окружающие точки)
    local holoPositions = {
        pos,
        pos + offsets[1],
        pos + offsets[2],
        pos + offsets[3],
        pos + offsets[4]
    }

    local holograms = {}
    local pModel = ply:GetModel()
    local pAng = Angle(0, ply:EyeAngles().y, 0)
    local pSeq = ply:GetSequence()
    local pCycle = ply:GetCycle()

    -- СОЗДАНИЕ 5 ЖЕЛТОВАТЫХ НЕФИЗИЧНЫХ ГОЛОГРАММ
    for _, hPos in ipairs(holoPositions) do
        local holo = ents.Create("prop_dynamic")
        if IsValid(holo) then
            holo:SetModel(pModel)
            holo:SetPos(hPos + Vector(0, 0, 5))
            holo:SetAngles(pAng)
            holo:SetSolid(SOLID_NONE)
            holo:SetMoveType(MOVETYPE_NONE)
            holo:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
            holo:SetRenderMode(RENDERMODE_TRANSALPHA)
            holo:SetColor(Color(255, 230, 80, 140)) -- Прозрачно-желтоватый оттенок
            holo:Spawn()
            holo:Activate()

            if pSeq then
                holo:ResetSequence(pSeq)
                holo:SetCycle(pCycle)
            end

            table.insert(holograms, holo)
        end
    end

    -- ЧЕРЕЗ 1 СЕКУНДУ: СЛУЧАЙНЫЙ ВЫБОР ТОЧКИ ДЛЯ ИГРОКА И СПАВН КЛОНОВ
    timer.Simple(1, function()
        for _, holo in ipairs(holograms) do
            if IsValid(holo) then
                holo:Remove()
            end
        end

        if not IsValid(ply) then return end
        RemoveBookEffect(ply, "dsp")

        -- Случайным образом выбираем 1 позицию из 5 для игрока
        local playerIndex = math.random(1, #holoPositions)
        local playerTargetPos = holoPositions[playerIndex]

        ply:SetPos(playerTargetPos)
        ply:SetNoDraw(false)
        ply:GodDisable()
        ply:Freeze(false)

        -- На остальных 4 позициях спавним клонов
        for i, spawnPos in ipairs(holoPositions) do
            if i ~= playerIndex then
                local skel = ents.Create("npc_blademaster")
                if IsValid(skel) then
                    skel:SetPos(spawnPos + Vector(0, 0, 5))
                    skel:SetAngles(Angle(0, ply:EyeAngles().y, 0))
                    skel.OwnerPlayer = ply
                    skel:Spawn()
                    skel:Activate()

                    timer.Simple(self.SkeletonLifetime, function()
                        if IsValid(skel) then
                            if IsValid(ply) then
                                RemoveBookEffect(ply, "illusion")
                            end
                            skel:Remove()
                        end
                    end)
                end
            end
        end

        ApplyBookEffect(ply, "illusion", "Mirror Image", self.SkeletonLifetime, Color(200,220,220,255))
        ply:EmitSound("weapons/mirrorimagedeath.ogg", 100, 100)
    end)

    timer.Simple(2.5, function()
        if IsValid(ply) then
            ply:StopSound("weapons/mirrorimagedeath.ogg")
        end
    end)

    timer.Simple(1.5, function()
        if IsValid(ply) then
            ply:SetNWBool("BMThirdPerson", false)
        end
    end)

    timer.Simple(11, function()
        if not IsValid(ply) then return end
        RemoveBookEffect(ply, "illusion")
        ApplyBookEffect(ply, "illusioncd", "Mirror Image Cooldown", 2, Color(160,180,180,255))
        ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 75, 115)
    end)

    timer.Simple(13, function()
        if not IsValid(ply) then return end
        RemoveBookEffect(ply, "illusioncd")
        ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 75, 175)
    end)
end

if CLIENT then
    hook.Add("CalcView", "BM_ThirdPersonView", function(ply, pos, angles, fov)
        if not ply:GetNWBool("BMThirdPerson") then return end

        local view = {}
        local distance = 120
        local height = 40

        local offset = angles:Forward() * -distance + Vector(0, 0, height)

        local trace = util.TraceHull({
            start = pos,
            endpos = pos + offset,
            mins = Vector(-8,-8,-8),
            maxs = Vector(8,8,8),
            filter = ply
        })

        view.origin = trace.HitPos
        view.angles = angles
        view.fov = fov
        view.drawviewer = true

        return view
    end)
end

function SWEP:Initialize()
    self:SetHoldType(self.HoldType)
    if SERVER then
        self:SetSmokeSlicerInvisible(false) 
    end
    self.Idle = 0
    self.IdleTimer = CurTime() + 1
    if SERVER then
        self.NextAbility = 0
    end

    if CLIENT then
        self.VElements = table.FullCopy( self.VElements )
        self.WElements = table.FullCopy( self.WElements )
        self.ViewModelBoneMods = table.FullCopy( self.ViewModelBoneMods )

        self:CreateModels(self.VElements)
        self:CreateModels(self.WElements)

        if IsValid(self:GetOwner()) and (!self.Owner:IsNPC()) then
            local vm = self:GetOwner():GetViewModel()
            if IsValid(vm) then
                self:ResetBonePositions(vm)

                if (self.ShowViewModel == nil or self.ShowViewModel) then
                    vm:SetColor(Color(255,255,255,255))
                else
                    vm:SetColor(Color(255,255,255,1))
                    vm:SetMaterial("debug/debugtranslucentvertexcolor")
                end
            end
        end
    end
end

if SERVER then
    hook.Add("EntityTakeDamage", "BM_DodgeSystem", function(target, dmginfo)
        if not IsValid(target) or not target:IsPlayer() then return end

        local ply = target
        if not ply.SmokeSlicerActive then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) then return end

        if wep.PrintName ~= "'Blademaster' Katana" and wep.PrintName ~= "'Blademaster' Sword" then return end

        if math.Rand(0, 1) <= 0.35 then
            dmginfo:SetDamage(0)
            ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 75, 200)

            local effect = EffectData()
            effect:SetOrigin(ply:GetPos() + Vector(0,0,40))

            return true
        end
    end)
end

-- Standalone fallback: Wind Walk also works without Book Dota installed.
hook.Add("ShouldCollide", "GhostBDForm_NoPlayerCollision", function(ent1, ent2)
    if EQUIPMENT and isfunction(EQUIPMENT.AddPhasedMovement) then return end
    if not IsValid(ent1) or not IsValid(ent2) then return end

    local function IsWindWalkCollisionTarget(ent)
        return ent:IsPlayer()
            or ent:IsNPC()
            or (ent.IsNextBot and ent:IsNextBot())
            or ent.CreepClass ~= nil
    end

    if ent1:IsPlayer() and ent1.SmokeSlicerActive and IsWindWalkCollisionTarget(ent2) then return false end
    if ent2:IsPlayer() and ent2.SmokeSlicerActive and IsWindWalkCollisionTarget(ent1) then return false end
end)
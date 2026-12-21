if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Maw of the Cursed' Runeaxe"
--SWEP.Category = "Library of the Banished"
--SWEP.SubCategory = "Other"

SWEP.Spawnable = true
SWEP.AdminOnly = false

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
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1.041, 1.041, 1.041), pos = Vector(-1.796, -2.515, -15.09), angle = Angle(28.024, 36.647, -21.557) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1.19, 1), pos = Vector(1.078, -2.874, -1.437), angle = Angle(10.778, -19.401, -12.934) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-30.18, 49.581, 58.204) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-15.09, 2.156, 2.156) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-2.156, 0, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(-0.28, 0, -1.4)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["COLORelement_name11111++COLOR"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(4.643, -2.319, 1.701), size = { x = 5, y = 5 }, color = Color(255, 137, 137, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name"] = { type = "Model", model = "models/props_canal/bridge_pillar02.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(-8.623, -13.991, -31.534), angle = Angle(-15.849, -120, -29.434), size = Vector(0.05, 0.05, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 54), angle = Angle(0, 0, 0), size = Vector(0.06, 0.06, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name11+COLOR"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(0, 0, -3.898), angle = Angle(-142.642, 180, 0), size = Vector(1.5, 1.25, 1), color = Color(255, 127, 127, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111+++++++COLOR"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(4.421, 2.376, 1.595), size = { x = 5, y = 5 }, color = Color(255, 137, 137, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111++++++COLOR"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(4.421, 2.376, 1.595), size = { x = 5, y = 5 }, color = Color(255, 137, 137, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111+++COLOR"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(4.643, -2.319, 1.701), size = { x = 5, y = 5 }, color = Color(255, 137, 137, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111+COLOR"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(4.643, -2.319, 1.701), size = { x = 5, y = 5 }, color = Color(255, 137, 137, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name111111"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(0.662, -0.013, -2.872), angle = Angle(169.811, -95.094, 86.038), size = Vector(0.05, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name111111+"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(0.646, 0.146, -2.809), angle = Angle(171.162, 98.782, 89.11), size = Vector(0.05, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name111111++"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(-1.435, 0.374, -3.509), angle = Angle(156.811, 109.68, 121.604), size = Vector(0.05, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name111111+++"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(-2.091, 0.891, -4.072), angle = Angle(-177.049, -82.112, 68.753), size = Vector(0.05, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name11111COLOR"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(4.421, 2.376, 1.595), size = { x = 5, y = 5 }, color = Color(255, 137, 137, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11COLOR"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1, 0, 5), angle = Angle(23.246, -6.792, 178.03), size = Vector(1.5, 1.5, 2), color = Color(255, 120, 120, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1666"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name166COLOR", pos = Vector(0, 0, 0), angle = Angle(0, 0, 90), size = Vector(0.07, 0.09, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name16666"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(-0.7, 0, -0.6), angle = Angle(114, 0, 0), size = Vector(0.179, 0.179, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name16666+COLOR"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(-0.8, 0, -0.7), angle = Angle(114, 0, 0), size = Vector(0.14, 0.14, 0.51), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(7, 0, 0), angle = Angle(0, 180, 0), size = Vector(0.8, 0.2, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(5, 4, 0), angle = Angle(0, 135, 0), size = Vector(0.6, 0.2, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(5, -4, 0), angle = Angle(0, -135, 180), size = Vector(0.6, 0.2, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(1.5, -6, 0), angle = Angle(0, -90, 180), size = Vector(0.4, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(-1.5, -6, 0), angle = Angle(0, -90, 180), size = Vector(0.4, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(-1.5, 6, 0), angle = Angle(0, 90, 180), size = Vector(0.4, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(1.5, 6, 0), angle = Angle(0, 90, 180), size = Vector(0.4, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+++++++++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(4.5, 10, 0), angle = Angle(0, 135, 0), size = Vector(0.8, 0.2, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++++++++++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, 13, 0), angle = Angle(0, 90, 0), size = Vector(1, 0.2, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+++++++++++++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(-4.5, 10, 0), angle = Angle(0, 45, 0), size = Vector(0.8, 0.2, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++++++++++++++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(4.5, -10, 0), angle = Angle(0, -135, 180), size = Vector(0.8, 0.2, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+++++++++++++++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, -13, 0), angle = Angle(0, -90, 180), size = Vector(1, 0.2, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++++++++++++++++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(-4.5, -10, 0), angle = Angle(0, -45, 180), size = Vector(0.8, 0.2, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++++++++++++++COLOR"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(4.5, 10, 0), angle = Angle(0, 135, 0), size = Vector(0.7, 0.16, 0.11), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+++++++++++++COLOR"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, 13, 0), angle = Angle(0, 90, 0), size = Vector(0.8, 0.15, 0.11), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++++++++++COLOR"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(-4.5, 10, 0), angle = Angle(0, 45, 0), size = Vector(0.7, 0.16, 0.11), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+++++++++COLOR"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(-4.5, -10, 0), angle = Angle(0, -45, 180), size = Vector(0.7, 0.16, 0.11), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++++++++COLOR"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, -13, 0), angle = Angle(0, -90, 180), size = Vector(0.8, 0.15, 0.11), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+++++++COLOR"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(4.5, -10, 0), angle = Angle(0, -135, 180), size = Vector(0.7, 0.16, 0.11), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1666667"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, 0, 0), angle = Angle(0, 90, 0), size = Vector(0.255, 0.2, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1666667+"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, 0.8, 0), angle = Angle(0, 90, 0), size = Vector(0.255, 0.2, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1666667++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, 1.6, 0), angle = Angle(0, 90, 0), size = Vector(0.255, 0.2, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1666667+++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, 0, 0), angle = Angle(0, -90, 0), size = Vector(0.255, 0.2, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1666667++++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, -0.8, 0), angle = Angle(0, -90, 0), size = Vector(0.255, 0.2, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1666667+++++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, -1.6, 0), angle = Angle(0, -90, 0), size = Vector(0.255, 0.2, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1666667+++++++COLOR"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, 0.8, 0), angle = Angle(0, 90, 0), size = Vector(0.256, 0.201, 0.055), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1666667++++++COLOR"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, -0.8, 0), angle = Angle(0, -90, 0), size = Vector(0.256, 0.201, 0.055), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166COLOR"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 50.314), angle = Angle(0, 90, 0), size = Vector(0.4, 0.4, 0.8), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["COLORelement_name11111++COLOR"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(4.643, -2.319, 1.701), size = { x = 5, y = 5 }, color = Color(255, 137, 137, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name"] = { type = "Model", model = "models/props_canal/bridge_pillar02.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(8.091, 10.167, -38.361), angle = Angle(-4.528, 45.283, -13.585), size = Vector(0.05, 0.05, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/hunter/misc/cone1x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 54), angle = Angle(0, 0, 0), size = Vector(0.06, 0.06, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name11+COLOR"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(0, 0, -3.898), angle = Angle(-142.642, 180, 0), size = Vector(1.5, 1.25, 1), color = Color(255, 127, 127, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111+++++++COLOR"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(4.421, 2.376, 1.595), size = { x = 5, y = 5 }, color = Color(255, 137, 137, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111++++++COLOR"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(4.421, 2.376, 1.595), size = { x = 5, y = 5 }, color = Color(255, 137, 137, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111+++COLOR"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(4.643, -2.319, 1.701), size = { x = 5, y = 5 }, color = Color(255, 137, 137, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111+COLOR"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(4.643, -2.319, 1.701), size = { x = 5, y = 5 }, color = Color(255, 137, 137, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name111111"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(0.662, -0.013, -2.872), angle = Angle(169.811, -95.094, 86.038), size = Vector(0.05, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name111111+"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(0.646, 0.146, -2.809), angle = Angle(171.162, 98.782, 89.11), size = Vector(0.05, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name111111++"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(-1.435, 0.374, -3.509), angle = Angle(156.811, 109.68, 121.604), size = Vector(0.05, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name111111+++"] = { type = "Model", model = "models/hunter/misc/platehole1x1d.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(-2.091, 0.891, -4.072), angle = Angle(-177.049, -82.112, 68.753), size = Vector(0.05, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/oak_tree01", skin = 0, bodygroup = {} },
	["element_name11111COLOR"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(4.421, 2.376, 1.595), size = { x = 5, y = 5 }, color = Color(255, 137, 137, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11COLOR"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1, 0, 5), angle = Angle(23.246, -6.792, 178.03), size = Vector(1.5, 1.5, 2), color = Color(255, 120, 120, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1666"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name166COLOR", pos = Vector(0, 0, 0), angle = Angle(0, 0, 90), size = Vector(0.07, 0.09, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name16666"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(-0.8, 0, -0.7), angle = Angle(114, 0, 0), size = Vector(0.16, 0.16, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name16666+COLOR"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11COLOR", pos = Vector(-0.8, 0, -0.7), angle = Angle(114, 0, 0), size = Vector(0.14, 0.14, 0.51), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(7, 0, 0), angle = Angle(0, 180, 0), size = Vector(0.8, 0.2, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(5, 4, 0), angle = Angle(0, 135, 0), size = Vector(0.6, 0.2, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(5, -4, 0), angle = Angle(0, -135, 180), size = Vector(0.6, 0.2, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(1.5, -6, 0), angle = Angle(0, -90, 180), size = Vector(0.4, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(-1.5, -6, 0), angle = Angle(0, -90, 180), size = Vector(0.4, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(-1.5, 6, 0), angle = Angle(0, 90, 180), size = Vector(0.4, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(1.5, 6, 0), angle = Angle(0, 90, 180), size = Vector(0.4, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+++++++++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(4.5, 10, 0), angle = Angle(0, 135, 0), size = Vector(0.8, 0.2, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++++++++++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, 13, 0), angle = Angle(0, 90, 0), size = Vector(1, 0.2, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+++++++++++++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(-4.5, 10, 0), angle = Angle(0, 45, 0), size = Vector(0.8, 0.2, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++++++++++++++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(4.5, -10, 0), angle = Angle(0, -135, 180), size = Vector(0.8, 0.2, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+++++++++++++++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, -13, 0), angle = Angle(0, -90, 180), size = Vector(1, 0.2, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++++++++++++++++++"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(-4.5, -10, 0), angle = Angle(0, -45, 180), size = Vector(0.8, 0.2, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++++++++++++++COLOR"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(4.5, 10, 0), angle = Angle(0, 135, 0), size = Vector(0.7, 0.16, 0.11), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+++++++++++++COLOR"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, 13, 0), angle = Angle(0, 90, 0), size = Vector(0.8, 0.15, 0.11), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++++++++++COLOR"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(-4.5, 10, 0), angle = Angle(0, 45, 0), size = Vector(0.7, 0.16, 0.11), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+++++++++COLOR"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(-4.5, -10, 0), angle = Angle(0, -45, 180), size = Vector(0.7, 0.16, 0.11), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666++++++++COLOR"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, -13, 0), angle = Angle(0, -90, 180), size = Vector(0.8, 0.15, 0.11), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166666+++++++COLOR"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(4.5, -10, 0), angle = Angle(0, -135, 180), size = Vector(0.7, 0.16, 0.11), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1666667"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, 0, 0), angle = Angle(0, 90, 0), size = Vector(0.255, 0.2, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1666667+"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, 0.8, 0), angle = Angle(0, 90, 0), size = Vector(0.255, 0.2, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1666667++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, 1.6, 0), angle = Angle(0, 90, 0), size = Vector(0.255, 0.2, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1666667+++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, 0, 0), angle = Angle(0, -90, 0), size = Vector(0.255, 0.2, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1666667++++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, -0.8, 0), angle = Angle(0, -90, 0), size = Vector(0.255, 0.2, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1666667+++++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, -1.6, 0), angle = Angle(0, -90, 0), size = Vector(0.255, 0.2, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1666667+++++++COLOR"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, 0.8, 0), angle = Angle(0, 90, 0), size = Vector(0.256, 0.201, 0.055), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name1666667++++++COLOR"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name16666", pos = Vector(0, -0.8, 0), angle = Angle(0, -90, 0), size = Vector(0.256, 0.201, 0.055), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["element_name166COLOR"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 50.314), angle = Angle(0, 90, 0), size = Vector(0.4, 0.4, 0.8), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk"] = { type = "Model", model = "models/xqm/afterburner1.mdl", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(6.512, 0.289, 0.037), angle = Angle(-90, 0, 0), size = Vector(0.5, 0.5, 0.3), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk+"] = { type = "Model", model = "models/xqm/afterburner1.mdl", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(-1.746, -1.606, -0.03), angle = Angle(-90, 180, 29.434), size = Vector(0.5, 0.5, 0.3), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk1"] = { type = "Model", model = "models/XQM/Rails/gumball_1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "dk", pos = Vector(0, 0, -0.3), angle = Angle(90, 0, 0), size = Vector(0.3, 0.3, 0.3), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk11"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "dk", pos = Vector(-3.555, -5.272, 3.811), angle = Angle(-70.189, -108.679, -2.264), size = Vector(2, 1, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_animated_breakable/smokestack/brickwall002a", skin = 0, bodygroup = {} },
	["dk11+"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "dk", pos = Vector(5.367, -4.51, 4.384), angle = Angle(-70.189, -108.679, -2.264), size = Vector(2, -1, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_animated_breakable/smokestack/brickwall002a", skin = 0, bodygroup = {} },
	["dk11111++COLOR"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "dk1", pos = Vector(3, 3, 0), angle = Angle(0, 135, 0), size = Vector(0.5, 0.1, 0.3), color = Color(255, 95, 95, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk11111+COLOR"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "dk1", pos = Vector(3, -3, 0), angle = Angle(0, -135, 0), size = Vector(0.5, 0.1, 0.3), color = Color(255, 90, 90, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk111111+COLOR"] = { type = "Sprite", sprite = "effects/rollerglow", bone = "ValveBiped.Bip01_R_Hand", rel = "dk111COLOR", pos = Vector(3, -1.5, 1), size = { x = 5, y = 5 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["dk1111111"] = { type = "Model", model = "models/props_combine/combine_train02a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(3, -2, 5), angle = Angle(0, 90, 0), size = Vector(0.1, 0.03, 0.02), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk1111111+"] = { type = "Model", model = "models/props_combine/combine_train02a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(3, -2, -5), angle = Angle(180, 90, 0), size = Vector(0.1, 0.03, 0.02), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk1111111++"] = { type = "Model", model = "models/props_combine/combine_train02a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(3, -6, 0), angle = Angle(-90, 90, 0), size = Vector(0.1, 0.03, 0.04), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk1111111+++"] = { type = "Model", model = "models/props_combine/combine_train02a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(3, 0, 0), angle = Angle(90, 90, 0), size = Vector(0.1, 0.03, 0.04), color = Color(140, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk11111111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(5, 0, -2), angle = Angle(-9.057, 0, -90), size = Vector(0, 0, 0), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["dk11111111+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_L_Clavicle", rel = "", pos = Vector(5, 0, 0), angle = Angle(-9.057, 0, -90), size = Vector(0, 0, 0), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["dk111111111"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(0, 0, -1), angle = Angle(0, 0, -90), size = Vector(0.37, 0.3, 0.1), color = Color(140, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk111111111+"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(0, -2, -1), angle = Angle(0, 0, -90), size = Vector(0.37, 0.25, 0.1), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk111111111++"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(0, 2, -1), angle = Angle(0, 0, -90), size = Vector(0.37, 0.25, 0.1), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk11111111111"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "dk11111111", pos = Vector(3, 0.034, 2), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk111111111111"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "dk11111111+", pos = Vector(4, 0, 2), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk1111111111111"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_UpperArm", rel = "", pos = Vector(4.83, 0.571, 1.171), angle = Angle(0, 0, 0), size = Vector(0.12, 0.14, 0.14), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk1111111111111+"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_L_UpperArm", rel = "", pos = Vector(5.227, 0.216, -0.8), angle = Angle(-1.276, -12.323, 17.881), size = Vector(0.12, 0.14, 0.14), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk1111111111111++"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_L_Forearm", rel = "", pos = Vector(6.047, 0.801, -0.577), angle = Angle(6.645, 2.431, 26.145), size = Vector(0.1, 0.12, 0.12), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk1111111111111+++"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Forearm", rel = "", pos = Vector(7.113, 0.186, 0.571), angle = Angle(0.355, -5.148, 21.439), size = Vector(0.1, 0.12, 0.12), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk11111111111111"] = { type = "Model", model = "models/props_combine/weaponstripper.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "dk1111111111111++", pos = Vector(0.131, -1.464, -2.536), angle = Angle(0, 90, 0), size = Vector(0.05, 0.1, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["dk111111111111111"] = { type = "Model", model = "models/props_interiors/VendingMachineSoda01a_door.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "dk11111111111111", pos = Vector(1.273, -0.07, 2.232), angle = Angle(0, 0, 90), size = Vector(0.15, 0.1, 0.15), color = Color(142, 142, 142, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk11111111111111111"] = { type = "Model", model = "models/props_combine/weaponstripper.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "dk1111111111111+++", pos = Vector(-0.273, -2.474, -2.587), angle = Angle(-91.799, 6.754, 97.446), size = Vector(0.05, 0.1, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["dk111111111111111111"] = { type = "Model", model = "models/props_interiors/VendingMachineSoda01a_door.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "dk11111111111111111", pos = Vector(1.054, 0.41, 2.56), angle = Angle(0, 0, -90), size = Vector(0.15, 0.1, 0.15), color = Color(140, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk1111111111111111111"] = { type = "Model", model = "models/props_combine/combine_train02a.mdl", bone = "ValveBiped.Bip01_L_Foot", rel = "", pos = Vector(4.59, 1.203, 0.077), angle = Angle(91.68, -34.11001, 90.333), size = Vector(0.1, 0.025, 0.025), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk1111111111111111111+"] = { type = "Model", model = "models/props_combine/combine_train02a.mdl", bone = "ValveBiped.Bip01_R_Foot", rel = "", pos = Vector(4.59, 1.203, 0.077), angle = Angle(91.68, -34.11, 90.333), size = Vector(0.1, 0.025, 0.025), color = Color(140, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk11111111111111111111"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Calf", rel = "", pos = Vector(9, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.15, 0.25, 0.25), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk11111111111111111111+"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_L_Calf", rel = "", pos = Vector(9.085, -0.204, 0.535), angle = Angle(-0.501, -4.118, -15.182), size = Vector(0.15, 0.25, 0.25), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk11111111111111111111++"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_L_Thigh", rel = "", pos = Vector(11.884, 0.277, 0.939), angle = Angle(2.116, -3.863, 14.975), size = Vector(0.15, 0.25, 0.25), color = Color(140, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk11111111111111111111+++"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Thigh", rel = "", pos = Vector(10.8, -0.447, 1.176), angle = Angle(-10.492, -8.422, -6.573), size = Vector(0.15, 0.25, 0.25), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk1111111111111111111111"] = { type = "Model", model = "models/hunter/tubes/tube2x2x1c.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(0.129, 2.26, 3.054), angle = Angle(63.396, 90, 0), size = Vector(0.2, 0.2, 0.2), color = Color(140, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk11111111111111111111111"] = { type = "Model", model = "models/Gibs/helicopter_brokenpiece_05_tailfan.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(11.697, -6.621, -3.305), angle = Angle(-178.10201, 33.962, -180), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_animated_breakable/smokestack/brickwall002a", skin = 0, bodygroup = {} },
	["dk11111111111111111111111+"] = { type = "Model", model = "models/Gibs/helicopter_brokenpiece_05_tailfan.mdl", bone = "ValveBiped.Bip01_L_Clavicle", rel = "", pos = Vector(14.888, -6.677, -4.026), angle = Angle(27.17, -156.226, 180), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_animated_breakable/smokestack/brickwall002a", skin = 0, bodygroup = {} },
	["dk111111111111111111111111"] = { type = "Model", model = "models/hunter/tubes/tube2x2x1d.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-3.024, 10.08, 2.078), angle = Angle(59.368, -27.924, -92.707), size = Vector(0.2, 0.2, 0.2), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk111111111111111111111111+"] = { type = "Model", model = "models/hunter/tubes/tube2x2x1d.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(4.756, 6.711, 1.611), angle = Angle(137.92, 14.933, 118.331), size = Vector(0.2, 0.2, 0.2), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk111111111111111111111111++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x1d.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(7.013, 7.128, 2.869), angle = Angle(34.561, -5.44, 112.396), size = Vector(0.4, 0.2, 0.2), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk111111111111111111111111+++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x1d.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(6.251, 10.24, 3.444), angle = Angle(34.561, -5.44, 112.396), size = Vector(0.4, 0.2, 0.2), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk111111111111111111111111++++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x1d.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-3.646, 7.842, 2.522), angle = Angle(59.368, -27.924, -92.707), size = Vector(0.2, 0.2, 0.2), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk111111111111111111111111+++++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x1d.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(6.357, 9.869, 2.962), angle = Angle(137.92, 14.933, 118.331), size = Vector(0.2, 0.2, 0.2), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk111111111111111111111111++++++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x1d.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-1.07, 8.54, -2.775), angle = Angle(-138.808, 13.585, 115.472), size = Vector(0.3, 0.2, 0.2), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk111111111111111111111111+++++++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x1d.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-1.091, 7.054, -2.655), angle = Angle(-138.808, 13.585, 115.472), size = Vector(0.3, 0.2, 0.2), color = Color(138, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk1111111111111111111111111"] = { type = "Model", model = "models/props_c17/gravestone_coffinpiece001a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(5, -11, 0), angle = Angle(0, 0, -90), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["dk1111111111111111111111111+"] = { type = "Model", model = "models/props_c17/gravestone_coffinpiece001a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(3, 4.988, -0.053), angle = Angle(180, 180, -90), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["dk11111111111111111111111111"] = { type = "Model", model = "models/props_c17/gravestone_coffinpiece001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "dk111111111111111", pos = Vector(1, -0.018, -0.092), angle = Angle(-90, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["dk111111111111111111111111111"] = { type = "Model", model = "models/props_c17/gravestone_coffinpiece001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "dk111111111111111111", pos = Vector(1, 0, 0), angle = Angle(-90, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["dk1111111111COLOR"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "dk111111111", pos = Vector(-0.851, 7.344, 3.424), angle = Angle(-51.79, -85.521, 11.252), size = Vector(1.25, 1.25, 1.25), color = Color(238, 140, 140, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["dk111111COLOR"] = { type = "Sprite", sprite = "effects/rollerglow", bone = "ValveBiped.Bip01_R_Hand", rel = "dk111COLOR", pos = Vector(3, 1.5, 1), size = { x = 5, y = 5 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["dk11111COLOR"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "dk1", pos = Vector(4, 0, 0), angle = Angle(0, -180, 0), size = Vector(0.5, 0.1, 0.3), color = Color(250, 109, 109, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
	["dk111COLOR"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "dk", pos = Vector(0.066, 1.098, -4.618), angle = Angle(-18.113, -86.038, 0), size = Vector(1, 1, 1), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }

}




SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = false

SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"
SWEP.Purpose      = "Rune-inscribed two-handed battle axe that hungers for flesh. This weapon has 3 types of runes inscribed on it which allows switching Presences between Blood, Frost and Unholy. Blood Presence grants 25% lifesteal that allows you to get up to 150% health and ability to receive Blood Armor Leech Stacks, increased primary attack damage and Boiling Blood Presence Ability. Frost Presence grants 65% damage resistance, default attack, Howling Blast Presence Ability and all attacks inflict low Freeze. Unholy Presence grants increased move speed, faster attack speed and attack charge speed, extra-faster Death Coil chargetime, lower primary attack damage and Plague Strike Presence Ability."
SWEP.Instructions = "Hold LMB - Charge up Rune Strike, Release LMB - Rune Strike, RMB - Presence Ability, RMB while holding LMB - Death Grip, R - Switch Presence. Rune Strike has light attacks and charged attacks. If you have at least charged at least 50% of Rune Strike you will also launch Death Coil."

SWEP.ChargeTimeMax = 2.4
SWEP.MinDamage = 30
SWEP.MaxDamage = 56
SWEP.SlashRange = 80
SWEP.SlashAngle = math.cos(math.rad(60))

SWEP.ViewModelFOV_Default = 70
SWEP.ViewModelFOV_Charged = 50
SWEP.Presence = 1
SWEP.AttackDelay = 1.25

function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end
    
    local ply = self:GetOwner()
    if not IsValid(ply) then return end


    if not self.IsCharging then
        self.IsCharging = true
        self.ChargeStart = CurTime()

    end
end



function SWEP:DoChargedSlash(damage)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local pos = ply:GetShootPos()
    local forward = ply:GetAimVector()
    self.ViewModelFOV = 70
self.S1 = 0
		self.S2 = 0
		self.S3 = 0
    local vampirism = 0
    if self:GetPresenceMode() == 1 then
        vampirism = 0.25 
    end

    for _, ent in ipairs(ents.FindInSphere(pos + forward * 50, self.SlashRange)) do
        if not IsValid(ent) or ent == ply then continue end
        if not (ent:IsPlayer() or ent:IsNPC()) then continue end

        local dir = (ent:WorldSpaceCenter() - pos):GetNormalized()
        if dir:Dot(forward) < self.SlashAngle then continue end

        local actualDamage = damage
        if damage == self.MaxDamage then
            actualDamage = damage
        end

        local dmg = DamageInfo()
        dmg:SetDamage(actualDamage)
        dmg:SetAttacker(ply)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_SLASH)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
        dmg:SetDamageForce(dir * (800 + actualDamage * 10))
for с = 1, 8 do
                    timer.Simple(с * 0.016, function()

                        if not IsValid(ent) then return end

                        local effectdata = EffectData()
                        effectdata:SetOrigin(
                            ent:WorldSpaceCenter() +
                            VectorRand() * 20
                        )
                        effectdata:SetNormal(VectorRand():GetNormalized())
                        effectdata:SetScale(12)

                        util.Effect("BloodImpact", effectdata, true, true)

                    end)
                end
        ent:TakeDamageInfo(dmg)
			if self:GetPresenceMode() == 2 then
				AddDirectFrostStack(ent,18)
	end
		local bullet = {}
bullet.Num = 1
bullet.Src = self.Owner:GetShootPos()
bullet.Dir = self.Owner:GetAimVector()
bullet.Distance = self.Primary.Distance
bullet.Spread = Vector( 0, 0, 0 )
bullet.Tracer = 0
bullet.Force = self.Primary.Force
bullet.Damage = 0
bullet.AmmoType = "none"
self.Owner:FireBullets(bullet)	
        ent:EmitSound("weapons/SPELL_DK_Obliterate_Cast_01.ogg", 100, 100)
if ent:IsPlayer() then
                        ent:ViewPunch(Angle(math.Rand(-35,35), math.Rand(-35,35), math.Rand(-35,35)))

        end
       
        if vampirism > 0 then
            local heal = actualDamage * vampirism
            ply:SetHealth(math.min(ply:Health() + heal, 300))
			  AddBloodLeechFromDamage(
                ply,
                actualDamage
            )
        end
    end
end

if SERVER then
    hook.Add("EntityTakeDamage", "FrostmournePresenceDamageReductionDK", function(target, dmginfo)
        if not IsValid(target) then return end
        if not target:IsPlayer() then return end

        local wep = target:GetActiveWeapon()
        if not IsValid(wep) then return end
        if wep:GetClass() ~= "weapon_book_mawofthecursed" then return end

        if wep:GetPresenceMode() == 2 then
            local reduction = 0.65 
            local newDamage = dmginfo:GetDamage() * (1 - reduction)
            dmginfo:SetDamage(newDamage)
        end
    end)
end

SWEP.SkullDamage = 36
SWEP.SkullSpeed = 1300
SWEP.SkullLifeTime = 5
SWEP.SkullChargeThreshold = 1.2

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
	  
    skull:SetMoveType(MOVETYPE_FLY)
    skull:SetSolid(SOLID_BBOX)
    skull:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
    skull:SetTrigger(true)
	skull:SetOwner(ply)
	 skull:SetModelScale(2,0)
	local mode = self:GetPresenceMode()
	if mode == 1 then
	 skull:SetColor(Color(232,64,67))
	end
		if mode == 2 then
	 skull:SetColor(Color(76,177,195))
	end
		if mode == 3 then
	 skull:SetColor(Color(29,243,43))
	end
    local velocity = ply:GetAimVector() * self.SkullSpeed
    skull:SetVelocity(velocity)
	if mode == 1 then
    util.SpriteTrail(
        skull,
        0,
        Color(232,64,67),
        false,
        8,
        0,
        0.5,
        1 / 8 * 0.5,
        "trails/smoke"
    )
end
	if mode == 2 then
    util.SpriteTrail(
        skull,
        0,
        Color(76,177,195),
        false,
        8,
        0,
        0.5,
        1 / 8 * 0.5,
        "trails/smoke"
    )
end
	if mode == 3 then
    util.SpriteTrail(
        skull,
        0,
        Color(29,243,43),
        false,
        8,
        0,
        0.5,
        1 / 8 * 0.5,
        "trails/smoke"
    )
end
 function skull:StartTouch(ent)
    if not IsValid(ent) then return end
    if ent == ply then return end
    if ent == self:GetOwner() then return end 

    if ent:IsPlayer() or ent:IsNPC() then
        local dmg = DamageInfo()
        dmg:SetDamage(24)
        dmg:SetAttacker(ply)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_DIRECT)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end

        ent:TakeDamageInfo(dmg)
			if mode == 2 then
				AddDirectFrostStack(ent,18)
	end
    end

    self:Remove()
end

    timer.Simple(self.SkullLifeTime, function()
        if IsValid(skull) then
            skull:Remove()
        end
    end)
end


SWEP.LassoCooldown = 9
SWEP.NextLassoTime = 0
SWEP.LassoRange = 950  
SWEP.LassoSpeed = 300 

if not SWEP.ActiveLasso then SWEP.ActiveLasso = {} end
SWEP.PresenceAbilityCooldown = 10
SWEP.NextPresenceAbility = 0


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
        ply:EmitSound("weapons/Deathknight_Deathgrip.ogg", 100, 100)
        ply:SetAnimation(PLAYER_ATTACK1)
        self:SendWeaponAnim(ACT_VM_DRAW)
										                        ply:ViewPunch(Angle(math.Rand(-25,5), math.Rand(-10,10), math.Rand(-10,10)))

			ApplyBookEffect(ply, "deathgrip", "Death Grip Cooldown", 9, Color(138,33,138,255))
			timer.Simple(9,function()
						RemoveBookEffect(ply, "deathgrip")

			end)
        if SERVER then
            local duration = 0.5
            local steps = 30
            local interval = duration / steps

            self.ActiveLasso[target] = {ply = ply, endTime = CurTime() + duration}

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
 local curTimeSA = CurTime()
    if curTimeSA < self.NextPresenceAbility then
        return 
    end

    local mode = self:GetPresenceMode()
    self.NextPresenceAbility = curTimeSA + self.PresenceAbilityCooldown
	ApplyBookEffect(ply, "presenceCD", "Presence Ability Cooldown", 10, Color(100,100,100,255))
			timer.Simple(10,function()
						RemoveBookEffect(ply, "presenceCD")

			end)

if mode == 1 then
        local radius = 250
        local damage = 15

        local entities = ents.FindInSphere(ply:GetPos(), radius)
        local totalDamageDealt = 0

for _, ent in ipairs(entities) do
    if not IsValid(ent) or ent == ply then continue end
    if not ent.TakeDamageInfo then continue end 

    local dir = (ent:WorldSpaceCenter() - ply:GetPos()):GetNormalized()
    local dmg = DamageInfo()
    dmg:SetDamage(damage)
    dmg:SetAttacker(ply)
    dmg:SetInflictor(self)
    dmg:SetDamageType(DMG_SLASH)
    if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
    dmg:SetDamageForce(dir * 500)
	for с = 1, 8 do
                    timer.Simple(с * 0.016, function()

                        if not IsValid(ent) then return end

                        local effectdata = EffectData()
                        effectdata:SetOrigin(
                            ent:WorldSpaceCenter() +
                            VectorRand() * 20
                        )
                        effectdata:SetNormal(VectorRand():GetNormalized())
                        effectdata:SetScale(12)

                        util.Effect("BloodImpact", effectdata, true, true)

                    end)
                end
    ent:TakeDamageInfo(dmg)
	
            totalDamageDealt = damage
			  AddBloodLeechFromDamage(
                ply,
                totalDamageDealt
            )
        ent:EmitSound("weapons/BBT.ogg", 100, 100)
				ed = EffectData()
                        ed:SetOrigin(ent:GetPos() + Vector(0,0,50))
                        util.Effect("BloodImpact", ed, true, true)
						ed1 = EffectData()
                        ed1:SetOrigin(ent:GetPos() + Vector(0,0,40))
                        util.Effect("BloodImpact", ed1, true, true)
						ed2 = EffectData()
                        ed2:SetOrigin(ent:GetPos() + Vector(0,0,60))
                        util.Effect("BloodImpact", ed2, true, true)
end



        local healAmount = totalDamageDealt * 2
        ply:SetHealth(math.min(ply:Health() + healAmount, 300))
        ply:EmitSound("weapons/DKBB.ogg", 100, 100)
		            totalDamageDealt =  0
ply:SetAnimation(PLAYER_ATTACK1)
        self:SendWeaponAnim(ACT_VM_DRAW)

    elseif mode == 2 then
        local forward = ply:GetAimVector()
        local startPos = ply:GetShootPos()
        local length = 1000
        local radius = 150
        local damage = 32
		ply:SetAnimation(PLAYER_ATTACK1)
        self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
        for _, ent in ipairs(ents.FindInBox(startPos, startPos + forward * length)) do
            if not IsValid(ent) or ent == ply then continue end
            if not (ent:IsPlayer() or ent:IsNPC()) then continue end
			 if not ent.TakeDamageInfo then continue end
            local centerToEnt = ent:GetPos() - startPos
            local proj = centerToEnt:Dot(forward)
            local dist = (centerToEnt - forward * proj):Length()

            if dist <= radius and proj >= 0 and proj <= length then
                local dmg = DamageInfo()
                dmg:SetDamage(damage)
                dmg:SetAttacker(ply)
                dmg:SetInflictor(self)
                dmg:SetDamageType(DMG_GENERIC)
                if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
                ent:TakeDamageInfo(dmg)
				AddDirectFrostStack(ent,24)
	ed = EffectData()
                        ed:SetOrigin(ent:GetPos() + Vector(0,0,50))
                        util.Effect("watersplash", ed, true, true)
						ed1 = EffectData()
                        ed1:SetOrigin(ent:GetPos() + Vector(0,0,40))
                        util.Effect("watersplash", ed1, true, true)
						ed2 = EffectData()
                        ed2:SetOrigin(ent:GetPos() + Vector(0,0,30))
                        util.Effect("watersplash", ed2, true, true)
                if ply:Health() < 100 then
                    local pushDir = (ent:GetPos() - ply:GetPos()):GetNormalized()
                    if ent:IsPlayer() then
                        ent:SetVelocity(pushDir * 4000)
                    elseif ent:IsNPC() then
                        ent:SetPos(ent:GetPos() + pushDir * 4000 * FrameTime())
                    end
                elseif ply:Health() > 101 then
                    if ent:IsPlayer() then
                        ent:Freeze(true)
                        timer.Simple(1.5, function()
                            if IsValid(ent) then ent:Freeze(false) end
                        end)
                    elseif ent:IsNPC() and ent.SetSchedule then
                        ent:SetSchedule(SCHED_IDLE_STAND)
                        timer.Simple(1.5, function()
                            if IsValid(ent) then
                                ent:SetSchedule(SCHED_IDLE_STAND)
                            end
                        end)
                    end
                end
                ent:EmitSound("weapons/DKW.ogg", 100, 100)
            end
        end

    elseif mode == 3 then
 
        local damage = 28
        local plyPos = ply:GetShootPos()
        local forward = ply:GetAimVector()
        local slashRange = self.SlashRange
        local slashAngle = self.SlashAngle

        for _, ent in ipairs(ents.FindInSphere(plyPos + forward * 50, slashRange)) do
            if not IsValid(ent) or ent == ply then continue end
            if not (ent:IsPlayer() or ent:IsNPC()) then continue end
						 if not ent.TakeDamageInfo then continue end 

            local dir = (ent:WorldSpaceCenter() - plyPos):GetNormalized()
            if dir:Dot(forward) < slashAngle then continue end

            local dmg = DamageInfo()
            dmg:SetDamage(damage)
            dmg:SetAttacker(ply)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_SLASH)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
            dmg:SetDamageForce(Vector(0,0,1000)) 
			for с = 1, 8 do
                    timer.Simple(с * 0.016, function()

                        if not IsValid(ent) then return end

                        local effectdata = EffectData()
                        effectdata:SetOrigin(
                            ent:WorldSpaceCenter() +
                            VectorRand() * 20
                        )
                        effectdata:SetNormal(VectorRand():GetNormalized())
                        effectdata:SetScale(12)

                        util.Effect("BloodImpact", effectdata, true, true)

                    end)
                end
            ent:TakeDamageInfo(dmg)
			    ed:SetOrigin(ent:GetPos() + Vector(0,0,50))
                        util.Effect("AntlionGib", ed, true, true)
						ed1 = EffectData()
                        ed1:SetOrigin(ent:GetPos() + Vector(0,0,40))
                        util.Effect("AntlionGib", ed1, true, true)
						ed2 = EffectData()
                        ed2:SetOrigin(ent:GetPos() + Vector(0,0,30))
                        util.Effect("AntlionGib", ed2, true, true)	
            ent:EmitSound("weapons/Deathknight_Unholyblight.ogg", 100, 100)
				ent:SetVelocity(Vector(0,0,222))
				if ent:IsPlayer() then
	ApplyBookEffect(ent, "plague", "Death Plague", 8, Color(150,0,150,255))
timer.Simple(8,function()
						RemoveBookEffect(ent, "plague")
end)
end
            timer.Create("FrostmourneDisease_" .. ent:EntIndex(), 1, 8, function()
                if IsValid(ent) then
                    local d = DamageInfo()
                    d:SetDamage(9)
                    d:SetAttacker(ply)
                    d:SetInflictor(self)
                    d:SetDamageType(DMG_GENERIC)
                    if LOTB_SetDamageType then LOTB_SetDamageType(d, LOTB_DAMAGE_TYPES.MAGICAL) end
                    ent:TakeDamageInfo(d)
					 			ed = EffectData()
                        ed:SetOrigin(ent:GetPos() + Vector(0,0,50))
                        util.Effect("HunterDamage", ed, true, true)
						ed1 = EffectData()
                        ed1:SetOrigin(ent:GetPos() + Vector(0,0,40))
                        util.Effect("HunterDamage", ed1, true, true)
						ed2 = EffectData()
                        ed2:SetOrigin(ent:GetPos() + Vector(0,0,30))
                        util.Effect("HunterDamage", ed2, true, true)	               
                end
            end)
        end

        ply:SetAnimation(PLAYER_ATTACK1)
        self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
        ply:EmitSound("weapons/DeathKnight_BloodStrike3.ogg", 100, 100)
    end


    end
	
	self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end

function SWEP:SetElementColor(name, col)
    if CLIENT then
        local el = self.VElements[name]
        if el and el.modelEnt then
            el.modelEnt:SetRenderMode(RENDERMODE_TRANSCOLOR)
            el.modelEnt:SetColor(col)
			 if el.modelEnt then
                    el.modelEnt.SuppressLighting = true
                end
        end
    end
end
if SERVER then
    util.AddNetworkString("DK_PresenceParticles")
end
if CLIENT then

net.Receive("DK_PresenceParticles", function()

    local ply = net.ReadEntity()
    local mode = net.ReadInt(3)

    if not IsValid(ply) then return end

    local col = Color(255,255,255)

    if mode == 1 then
        col = Color(232,64,67)
    elseif mode == 2 then
        col = Color(76,177,195)
    elseif mode == 3 then
        col = Color(29,243,43)
    end

    local pos = ply:GetPos() + Vector(0,0,50)

    local emitter = ParticleEmitter(pos)
    if not emitter then return end

    for i = 1,6 do

        local offset = VectorRand() * 10

        local particle = emitter:Add("particle/smokesprites_0001", pos + offset)

        if particle then
            particle:SetVelocity(VectorRand()*60 + Vector(0,0,80))
            particle:SetLifeTime(0)
            particle:SetDieTime(math.Rand(2,3))

            particle:SetStartAlpha(140)
            particle:SetEndAlpha(0)

            particle:SetStartSize(math.Rand(20,40))
            particle:SetEndSize(math.Rand(50,80))

            particle:SetColor(col.r,col.g,col.b)

            particle:SetAirResistance(40)
            particle:SetGravity(Vector(0,0,30))
        end
    end

    emitter:Finish()

end)

end

function SWEP:SpawnPresenceSkull()

    if CLIENT then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local skull = ents.Create("prop_dynamic")
    if not IsValid(skull) then return end

     skull:SetModel("models/Gibs/HGIBS.mdl")
    skull:SetPos(ply:GetPos() + Vector(0,0,135))
    skull:SetAngles(Angle(0,0,0)) 
    skull:SetNoDraw(false)
    skull:SetSolid(SOLID_NONE)
	skull:SetColor(Color(40,0,0,255))
	skull:SetModelScale(3,0 )
    skull:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
    skull:Spawn()

	local yaw = 0
    local timerName = "SkullDKPos_"..skull:EntIndex()
    timer.Create(timerName, 0, 0, function()
        if not IsValid(skull) or not IsValid(ply) then
            timer.Remove(timerName)
            if IsValid(skull) then skull:Remove() end
            return
        end
        local pos = ply:GetPos() + Vector(0,0,100)
        skull:SetPos(pos)
		yaw = (yaw + 2) % 360 
        skull:SetAngles(Angle(0, yaw, 0))
    end)
    local mode = self:GetPresenceMode()

    if mode == 1 then
        skull:SetColor(Color(232,64,67))
    elseif mode == 2 then
        skull:SetColor(Color(76,177,195))
    elseif mode == 3 then
        skull:SetColor(Color(29,243,43))
    end

    skull:Spawn()

    timer.Simple(1.5,function()
        if IsValid(skull) then
            skull:Remove()
        end
    end)

end

SWEP.NextPresence = 0
function SWEP:Reload()

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local curTimeP = CurTime()
    if curTimeP < self.NextPresence then return end

    self.NextPresence = curTimeP + 3.5
		ApplyBookEffect(ply, "presenceCDD", "Presence Switch Cooldown", 3.5, Color(140,140,140,255))
			timer.Simple(3.49,function()
						RemoveBookEffect(ply, "presenceCDD")

			end)
    local mode = self:GetPresenceMode()
		 ply:SetAnimation(PLAYER_ATTACK1)
        self:SendWeaponAnim(ACT_VM_DRAW)
    if mode == 1 then
        self:SetPresenceMode(2)
		self.AttackDelay = 1.2
		self.ChargeTimeMax = 2.4
		self.MinDamage = 32 
		self.MaxDamage = 70 
		self.SkullChargeThreshold = 1.2
								self.SkullSpeed = 1300

        ply:EmitSound("weapons/Deathknight_Frostpresence.ogg",100,100)

    elseif mode == 2 then
        self:SetPresenceMode(3)
		self.AttackDelay = 1
		self.ChargeTimeMax = 1.6
		self.MinDamage = 26
		self.MaxDamage = 56
		self.SkullChargeThreshold = 0.55
						self.SkullSpeed = 1300

        ply:EmitSound("weapons/Deathknight_Unholypresence.ogg",100,100)

    elseif mode == 3 then
        self:SetPresenceMode(1)
		self.AttackDelay = 1.2
		self.ChargeTimeMax = 2.4
		self.MinDamage = 32 * 1.2
		self.MaxDamage = 70 * 1.2
		self.SkullChargeThreshold = 1.2
								self.SkullSpeed = 1500

        ply:EmitSound("weapons/Deathknight_Bloodpresence.ogg",100,100)
    end
	if SERVER then
    self:SpawnPresenceSkull()
  net.Start("DK_PresenceParticles")
        net.WriteEntity(self:GetOwner())
        net.WriteInt(self:GetPresenceMode(), 3)
    net.Broadcast()
end
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end
if SERVER then
    hook.Add("PlayerTick", "FrostmournePresenceMovementBoostDK", function(ply, mv)
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_mawofthecursed" then
            if ply.FrostmourneSpeedBoostAppliedDK then
                ply:SetWalkSpeed(ply.FrostmourneOriginalWalkDK or ply:GetWalkSpeed())
                ply:SetRunSpeed(ply.FrostmourneOriginalRunDK or ply:GetRunSpeed())
                ply:SetJumpPower(ply.FrostmourneOriginalJumpDK or ply:GetJumpPower())
                ply.FrostmourneSpeedBoostAppliedDK = false
            end
            return
        end

        local mode = wep:GetPresenceMode()

        if mode == 3 then 
            if not ply.FrostmourneSpeedBoostAppliedDK then
                ply.FrostmourneOriginalWalkDK = ply:GetWalkSpeed()
                ply.FrostmourneOriginalRunDK = ply:GetRunSpeed()
                ply.FrostmourneOriginalJumpDK = ply:GetJumpPower()

                ply:SetWalkSpeed(ply.FrostmourneOriginalWalkDK * 1.2)
                ply:SetRunSpeed(ply.FrostmourneOriginalRunDK * 1.2)
                ply:SetJumpPower(ply.FrostmourneOriginalJumpDK * 1.2)

                ply.FrostmourneSpeedBoostAppliedDK = true
            end
        else
            if ply.FrostmourneSpeedBoostAppliedDK then
                ply:SetWalkSpeed(ply.FrostmourneOriginalWalkDK or ply:GetWalkSpeed())
                ply:SetRunSpeed(ply.FrostmourneOriginalRunDK or ply:GetRunSpeed())
                ply:SetJumpPower(ply.FrostmourneOriginalJumpDK or ply:GetJumpPower())
                ply.FrostmourneSpeedBoostAppliedDK = false
            end
        end
    end)

    hook.Add("PlayerSwitchWeapon", "FrostmourneSpeedResetOnSwitchDK", function(ply, oldWep, newWep)
        if ply.FrostmourneSpeedBoostAppliedDK then
            ply:SetWalkSpeed(ply.FrostmourneOriginalWalkDK or ply:GetWalkSpeed())
            ply:SetRunSpeed(ply.FrostmourneOriginalRunDK or ply:GetRunSpeed())
            ply:SetJumpPower(ply.FrostmourneOriginalJumpDK or ply:GetJumpPower())
            ply.FrostmourneSpeedBoostAppliedDK = false
        end
    end)
end

SWEP.WhisperSounds = { 
    "npc/stalker/stalker_alert1b.wav",
    "npc/stalker/stalker_alert2b.wav",
    "npc/stalker/stalker_alert3b.wav"
}

SWEP.WhisperInterval = 20 
SWEP.NextWhisperTime = 0

SWEP.S1 = 0
SWEP.S2 = 0
SWEP.S3 = 0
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

        self:SetHoldType("melee2")
 ply:SetAnimation(PLAYER_ATTACK1)
     self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
        ply:EmitSound("weapons/Deathknight_Froststrike1.ogg", 100, 100 - frac * 30)
				                        ply:ViewPunch(Angle(math.Rand(-15,15), math.Rand(-15,15), math.Rand(-15,15)))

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
        self:SetNextPrimaryFire(CurTime() + self.AttackDelay)
		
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
if CLIENT then
    local PresenceColors = {
        [1] = Color(232,64,67),
        [2] = Color(76,177,195),
        [3] = Color(29,243,43)
    }

    hook.Add("Think", "SCK_ApplyPresenceColor_AllPlayersDK", function()
        for _, ply in ipairs(player.GetAll()) do
            if not IsValid(ply) then continue end

            local wep = ply:GetActiveWeapon()
            if not IsValid(wep) then continue end
            if wep:GetClass() ~= "weapon_book_mawofthecursed" then continue end
            if not wep.VElements then continue end

            local mode = wep:GetPresenceMode()
            local col = PresenceColors[mode]
            if not col then continue end

            for name, el in pairs(wep.VElements) do
                if string.find(name, "COLOR")  then
                    el.color = Color(col.r, col.g, col.b, 255)
                end
            end

            for name, el in pairs(wep.WElements) do
                if string.find(name, "COLOR")  then
                    el.color = Color(col.r, col.g, col.b, 255)
                end
            end
        end
    end)
end
function SWEP:SetupDataTables()
    self:NetworkVar("Int", 0, "PresenceMode")
end


function SWEP:Initialize()
if SERVER then
    self:SetPresenceMode(1)
end
	self.LastLMBTime = -math.huge
    self:SetHoldType("melee2")
    if SERVER then
        self.NextAbility = 0
    end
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

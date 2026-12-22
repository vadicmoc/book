if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Maw of the Damned' Runeaxe"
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
	["element_name11111++++COLOR"] = { type = "Sprite", sprite = "effects/rollerglow", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(3.309, 4.331, 1.42), size = { x = 2.5, y = 2.5 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name11111+++++COLOR"] = { type = "Sprite", sprite = "effects/rollerglow", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(3.603, 4.073, -2.028), size = { x = 2.5, y = 2.5 }, color = Color(0, 229, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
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
	["element_name166COLOR"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 50.314), angle = Angle(0, 90, 0), size = Vector(0.4, 0.4, 0.8), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} }
}




SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = false

SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"
SWEP.Purpose      = "Rune-inscribed two-handed battle axe that hungers for flesh. This weapon has 3 types of runes inscribed on it which allows switching Presences between Blood, Frost and Unholy. Blood Presence grants 20% lifesteal that allows you to get up to 150% health and ability to receive Blood Armor Leech Stacks at reduced rate, increased primary attack damage and Boiling Blood Presence Ability. Frost Presence grants 50% damage resistance, default attack, Howling Blast Presence Ability and all attacks inflict low Freeze. Unholy Presence grants increased move speed, faster attack speed and attack charge speed, extra-faster Death Coil chargetime, lower primary attack damage and Plague Strike Presence Ability."
SWEP.Instructions = "Hold LMB - Charge up Rune Strike, Release LMB - Rune Strike, RMB - Presence Ability, RMB while holding LMB - Death Grip, R - Switch Presence. Rune Strike has light attacks and charged attacks. If you have at least charged at least 50% of Rune Strike you will also launch Death Coil."

SWEP.ChargeTimeMax = 2.7
SWEP.MinDamage = 30
SWEP.MaxDamage = 56
SWEP.SlashRange = 80
SWEP.SlashAngle = math.cos(math.rad(60))

SWEP.ViewModelFOV_Default = 70
SWEP.ViewModelFOV_Charged = 50
SWEP.Presence = 1
SWEP.AttackDelay = 1.3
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

    end
end



function SWEP:DoChargedSlash(damage)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self.ViewModelFOV = 70
    self.S1 = 0
    self.S2 = 0
    self.S3 = 0

    local mode = self:GetPresenceMode()
    local vampirism = (mode == 1) and 0.2 or 0
    local totalDamage = 0

    -- Конус-удар через базу: бьёт всех, не бьёт сквозь стены,
    -- автоматически применяет урон и эффекты.
local hit = self:ApplyHullHit(
    self.SlashRange, self.SlashAngle, damage, 800 + damage * 10,
    function(ent, dir, dmg)
        if mode == 2 and AddDirectFrostStack then
            AddDirectFrostStack(ent, 18)
        end
        if vampirism > 0 then
            totalDamage = totalDamage + dmg
        end
    end,
    true  -- bulletFx
)
    -- Вампиризм: хил и Blood Leech стеки от суммарного урона
    if vampirism > 0 and totalDamage > 0 then
        local heal = totalDamage * vampirism
        ply:SetHealth(math.min(ply:Health() + heal, 150))

        if AddBloodLeechFromDamage then
            AddBloodLeechFromDamage(ply, totalDamage)
        end
    end

    -- Один звук удара, если хоть кого-то зацепили
    if hit then
        ply:EmitSound("weapons/SPELL_DK_Obliterate_Cast_01.ogg", 100, 100)
    end
end
if SERVER then
    hook.Add("EntityTakeDamage", "FrostmournePresenceDamageReduction", function(target, dmginfo)
        if not IsValid(target) then return end
        if not target:IsPlayer() then return end

        local wep = target:GetActiveWeapon()
        if not IsValid(wep) then return end
        if wep:GetClass() ~= "weapon_book_mawofthedamned" then return end

        if wep:GetPresenceMode() == 2 then
            local reduction = 0.5 
            local newDamage = dmginfo:GetDamage() * (1 - reduction)
            dmginfo:SetDamage(newDamage)
        end
    end)
end

SWEP.SkullDamage = 24
SWEP.SkullSpeed = 1100
SWEP.SkullLifeTime = 5
SWEP.SkullChargeThreshold = 1.35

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
    skull:SetModelScale(2, 0)

    local mode = self:GetPresenceMode()
    local col, trailCol
    if mode == 1 then
        col = Color(232, 64, 67)
    elseif mode == 2 then
        col = Color(76, 177, 195)
    elseif mode == 3 then
        col = Color(29, 243, 43)
    end

    skull:SetColor(col)
    skull:SetVelocity(ply:GetAimVector() * self.SkullSpeed)

    util.SpriteTrail(
        skull, 0, col, false,
        8, 0, 0.5, 1 / 8 * 0.5,
        "trails/smoke"
    )

    function skull:StartTouch(ent)
        if not IsValid(ent) then return end
        if ent == ply then return end
        if ent == self:GetOwner() then return end
        if ent:IsWorld() then self:Remove() return end

        -- Проверка через базу — можно ли бить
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
                -- Урон
        if ent.TakeDamageInfo then
            local dmg = DamageInfo()
            dmg:SetDamage(24)
            dmg:SetAttacker(ply)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_DIRECT)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
            dmg:SetDamagePosition(ent:WorldSpaceCenter())
            ent:TakeDamageInfo(dmg)
        elseif ent.TakeDamage then
            ent:TakeDamage(24, ply, self)
        end

        -- Frost stack в режиме Frost Presence
        if mode == 2 and AddDirectFrostStack then
            AddDirectFrostStack(ent, 18)
        end

        -- Эффекты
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

SWEP.LassoCooldown = 12
SWEP.NextLassoTime = 0
SWEP.LassoRange = 800  
SWEP.LassoSpeed = 250 

if not SWEP.ActiveLasso then SWEP.ActiveLasso = {} end
SWEP.PresenceAbilityCooldown = 12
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
												                        target:ViewPunch(Angle(math.Rand(-5,0), math.Rand(-10,10), math.Rand(-10,10)))

                    target:SetVelocity(dir * self.LassoSpeed)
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
	ApplyBookEffect(ply, "presenceCD", "Presence Ability Cooldown", 12, Color(100,100,100,255))
			timer.Simple(12,function()
						RemoveBookEffect(ply, "presenceCD")

			end)

    if mode == 1 then
        -- Blood Presence: AOE-взрыв вокруг игрока
        local radius = 200
        local baseDamage = 10
        local totalDamage = 0

        ply:SetAnimation(PLAYER_ATTACK1)
        self:SendWeaponAnim(ACT_VM_DRAW)

        for _, ent in ipairs(ents.FindInSphere(ply:GetPos(), radius)) do
            if not IsValid(ent) or ent == ply then continue end
            if not self:IsDamageableEntity(ent) then continue end

            local dir = (ent:WorldSpaceCenter() - ply:GetPos()):GetNormalized()
                        if ent.TakeDamageInfo then
                local dmg = DamageInfo()
                dmg:SetDamage(baseDamage)
                dmg:SetAttacker(ply)
                dmg:SetInflictor(self)
                dmg:SetDamageType(DMG_SLASH)
                if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
                dmg:SetDamageForce(dir * 500)
                dmg:SetDamagePosition(ent:WorldSpaceCenter())
                ent:TakeDamageInfo(dmg)
            elseif ent.TakeDamage then
                ent:TakeDamage(baseDamage, ply, self)
            end

            totalDamage = totalDamage + baseDamage

            -- Кровь и звук
            if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
                for c = 1, 8 do
                    timer.Simple(c * 0.016, function()
                        if not IsValid(ent) then return end
                        local ed = EffectData()
                        ed:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                        ed:SetNormal(VectorRand():GetNormalized())
                        ed:SetScale(12)
                        util.Effect("BloodImpact", ed, true, true)
                    end)
                end
            else
                local ed = EffectData()
                ed:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                ed:SetScale(1)
                util.Effect("cball_explode", ed, true, true)
            end

            ent:EmitSound("weapons/BBT.ogg", 100, 100)
        end

        -- Вампиризм: хил от общего урона
        if totalDamage > 0 then
            local healAmount = totalDamage * 2
            ply:SetHealth(math.min(ply:Health() + healAmount, 200))

            if AddBloodLeechFromDamage then
                AddBloodLeechFromDamage(ply, totalDamage)
            end
        end

        ply:EmitSound("weapons/DKBB.ogg", 100, 100)

    elseif mode == 2 then
        -- Frost Presence: ледяной конус
        local forward = ply:GetAimVector()
        local startPos = ply:GetShootPos()
        local length = 800
        local radius = 100
        local damage = 25

        ply:SetAnimation(PLAYER_ATTACK1)
        self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)

        for _, ent in ipairs(ents.FindInBox(startPos, startPos + forward * length)) do
            if not IsValid(ent) or ent == ply then continue end
            if not self:IsDamageableEntity(ent) then continue end

            local centerToEnt = ent:GetPos() - startPos
            local proj = centerToEnt:Dot(forward)
            local dist = (centerToEnt - forward * proj):Length()

            if dist <= radius and proj >= 0 and proj <= length then
                                if ent.TakeDamageInfo then
                    local dmg = DamageInfo()
                    dmg:SetDamage(damage)
                    dmg:SetAttacker(ply)
                    dmg:SetInflictor(self)
                    dmg:SetDamageType(DMG_GENERIC)
                    if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
                    dmg:SetDamagePosition(ent:WorldSpaceCenter())
                    ent:TakeDamageInfo(dmg)
                elseif ent.TakeDamage then
                    ent:TakeDamage(damage, ply, self)
                end

                if AddDirectFrostStack then
                    AddDirectFrostStack(ent, 24)
                end

                -- Эффект воды/льда
                if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
                    for c = 1, 3 do
                        local ed = EffectData()
                        ed:SetOrigin(ent:GetPos() + Vector(0, 0, 30 + c * 10))
                        util.Effect("watersplash", ed, true, true)
                    end
                else
                    local ed = EffectData()
                    ed:SetOrigin(ent:WorldSpaceCenter())
                    util.Effect("cball_explode", ed, true, true)
                end

                -- Заморозка/отталкивание
                if ply:Health() < 50 then
                    local pushDir = (ent:GetPos() - ply:GetPos()):GetNormalized()
                    if ent:IsPlayer() then
                        ent:SetVelocity(pushDir * 4000)
                    elseif ent:IsNPC() then
                        ent:SetPos(ent:GetPos() + pushDir * 4000 * FrameTime())
                    end
                else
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
        -- Unholy Presence: удар с чумой
        local damage = 24
        local plyPos = ply:GetShootPos()
        local forward = ply:GetAimVector()
        local slashRange = self.SlashRange
        local slashAngle = self.SlashAngle

        ply:SetAnimation(PLAYER_ATTACK1)
        self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)

        for _, ent in ipairs(ents.FindInSphere(plyPos + forward * 50, slashRange)) do
            if not IsValid(ent) or ent == ply then continue end
            if not self:IsDamageableEntity(ent) then continue end

            local dir = (ent:WorldSpaceCenter() - plyPos):GetNormalized()
            if dir:Dot(forward) < slashAngle then continue end

                        if ent.TakeDamageInfo then
                local dmg = DamageInfo()
                dmg:SetDamage(damage)
                dmg:SetAttacker(ply)
                dmg:SetInflictor(self)
                dmg:SetDamageType(DMG_SLASH)
                if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
                dmg:SetDamageForce(Vector(0, 0, 1000))
                dmg:SetDamagePosition(ent:WorldSpaceCenter())
                ent:TakeDamageInfo(dmg)
            elseif ent.TakeDamage then
                ent:TakeDamage(damage, ply, self)
            end

            -- Кровь
            if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
                for c = 1, 8 do
                    timer.Simple(c * 0.016, function()
                        if not IsValid(ent) then return end
                        local ed = EffectData()
                        ed:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                        ed:SetNormal(VectorRand():GetNormalized())
                        ed:SetScale(12)
                        util.Effect("BloodImpact", ed, true, true)
                    end)
                end
            else
                local ed = EffectData()
                ed:SetOrigin(ent:WorldSpaceCenter())
                util.Effect("AntlionGib", ed, true, true)
            end

            ent:EmitSound("weapons/Deathknight_Unholyblight.ogg", 100, 100)

            if ent:IsPlayer() then
                ent:SetVelocity(Vector(0, 0, 222))
            elseif ent:IsNPC() then
                ent:SetVelocity(Vector(0, 0, 222))
            end

            if ent:IsPlayer() then
                ApplyBookEffect(ent, "plague", "Death Plague", 5, Color(150, 0, 150, 255))
                timer.Simple(5, function()
                    RemoveBookEffect(ent, "plague")
                end)
            end

            local entIndex = ent:EntIndex()
            timer.Create("FrostmourneDisease_" .. entIndex, 1, 5, function()
                if not IsValid(ent) then
                    timer.Remove("FrostmourneDisease_" .. entIndex)
                    return
                end
                if not IsValid(ply) then
                    timer.Remove("FrostmourneDisease_" .. entIndex)
                    return
                end

                                if ent.TakeDamageInfo then
                    local d = DamageInfo()
                    d:SetDamage(8)
                    d:SetAttacker(ply)
                    d:SetInflictor(self)
                    d:SetDamageType(DMG_GENERIC)
                    if LOTB_SetDamageType then LOTB_SetDamageType(d, LOTB_DAMAGE_TYPES.MAGICAL) end
                    d:SetDamagePosition(ent:WorldSpaceCenter())
                    ent:TakeDamageInfo(d)
                elseif ent.TakeDamage then
                    ent:TakeDamage(8, ply, self)
                end

                for c = 1, 3 do
                    local ed = EffectData()
                    ed:SetOrigin(ent:GetPos() + Vector(0, 0, 30 + c * 10))
                    util.Effect("HunterDamage", ed, true, true)
                end
            end)
        end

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

    self.NextPresence = curTimeP + 5
		ApplyBookEffect(ply, "presenceCDD", "Presence Switch Cooldown", 5, Color(140,140,140,255))
			timer.Simple(5,function()
						RemoveBookEffect(ply, "presenceCDD")

			end)
    local mode = self:GetPresenceMode()
		 ply:SetAnimation(PLAYER_ATTACK1)
        self:SendWeaponAnim(ACT_VM_DRAW)
    if mode == 1 then
        self:SetPresenceMode(2)
		self.AttackDelay = 1.3
		self.ChargeTimeMax = 2.7
		self.MinDamage = 32 
		self.MaxDamage = 70 
		self.SkullChargeThreshold = 1.35
				self.SkullSpeed = 1100

        ply:EmitSound("weapons/Deathknight_Frostpresence.ogg",100,100)

    elseif mode == 2 then
        self:SetPresenceMode(3)
		self.AttackDelay = 1
		self.ChargeTimeMax = 1.7
		self.MinDamage = 24
		self.MaxDamage = 54
		self.SkullChargeThreshold = 0.65
				self.SkullSpeed = 1100

        ply:EmitSound("weapons/Deathknight_Unholypresence.ogg",100,100)

    elseif mode == 3 then
        self:SetPresenceMode(1)
		self.AttackDelay = 1.3
		self.ChargeTimeMax = 2.7
		self.MinDamage = 32 * 1.2
		self.MaxDamage = 70 * 1.2
		self.SkullChargeThreshold = 1.35
		self.SkullSpeed = 1300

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
    hook.Add("PlayerTick", "FrostmournePresenceMovementBoost", function(ply, mv)
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_mawofthedamned" then
            if ply.FrostmourneSpeedBoostApplied then
                if EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier then
                    EQUIPMENT.SetExternalSpeedMultiplier(ply, "book_maw_unholy_presence", nil)
                else
                    ply:SetWalkSpeed(ply.FrostmourneOriginalWalk or ply:GetWalkSpeed())
                    ply:SetRunSpeed(ply.FrostmourneOriginalRun or ply:GetRunSpeed())
                end
                ply:SetJumpPower(ply.FrostmourneOriginalJump or ply:GetJumpPower())
                ply.FrostmourneSpeedBoostApplied = false
            end
            return
        end

        local mode = wep:GetPresenceMode()

        if mode == 3 then 
            if not ply.FrostmourneSpeedBoostApplied then
                ply.FrostmourneOriginalWalk = ply:GetWalkSpeed()
                ply.FrostmourneOriginalRun = ply:GetRunSpeed()
                ply.FrostmourneOriginalJump = ply:GetJumpPower()

                if EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier then
                    -- +15% becomes +7.5% in Dota mode.
                    EQUIPMENT.SetExternalSpeedMultiplier(ply, "book_maw_unholy_presence", 1.15)
                else
                    ply:SetWalkSpeed(ply.FrostmourneOriginalWalk * 1.15)
                    ply:SetRunSpeed(ply.FrostmourneOriginalRun * 1.15)
                end
                ply:SetJumpPower(ply.FrostmourneOriginalJump * 1.15)

                ply.FrostmourneSpeedBoostApplied = true
            end
        else
            if ply.FrostmourneSpeedBoostApplied then
                if EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier then
                    EQUIPMENT.SetExternalSpeedMultiplier(ply, "book_maw_unholy_presence", nil)
                else
                    ply:SetWalkSpeed(ply.FrostmourneOriginalWalk or ply:GetWalkSpeed())
                    ply:SetRunSpeed(ply.FrostmourneOriginalRun or ply:GetRunSpeed())
                end
                ply:SetJumpPower(ply.FrostmourneOriginalJump or ply:GetJumpPower())
                ply.FrostmourneSpeedBoostApplied = false
            end
        end
    end)

    hook.Add("PlayerSwitchWeapon", "FrostmourneSpeedResetOnSwitch", function(ply, oldWep, newWep)
        if ply.FrostmourneSpeedBoostApplied then
            if EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier then
                EQUIPMENT.SetExternalSpeedMultiplier(ply, "book_maw_unholy_presence", nil)
            else
                ply:SetWalkSpeed(ply.FrostmourneOriginalWalk or ply:GetWalkSpeed())
                ply:SetRunSpeed(ply.FrostmourneOriginalRun or ply:GetRunSpeed())
            end
            ply:SetJumpPower(ply.FrostmourneOriginalJump or ply:GetJumpPower())
            ply.FrostmourneSpeedBoostApplied = false
        end
    end)
end

if SERVER then
    hook.Add("PlayerSpawn", "FrostmourneSpeedResetOnSpawn", function(ply)
        if not IsValid(ply) then return end
        ply.FrostmourneSpeedBoostApplied = false
        ply.FrostmourneOriginalWalk = nil
        ply.FrostmourneOriginalRun = nil
        ply.FrostmourneOriginalJump = nil
    end)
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

    hook.Add("Think", "SCK_ApplyPresenceColor_AllPlayers", function()
        for _, ply in ipairs(player.GetAll()) do
            if not IsValid(ply) then continue end

            local wep = ply:GetActiveWeapon()
            if not IsValid(wep) then continue end
            if wep:GetClass() ~= "weapon_book_mawofthedamned" then continue end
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
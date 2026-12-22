SWEP.PrintName    = "Skeleton Captain's Axe"
SWEP.Category     = "Library of the Banished"
SWEP.SubCategory     = "Other"
SWEP.Purpose      = "Missing adds a greater delay between attacks. Dashing gives 75% damage resistance. Press Reload to summon 2 Skeleton Shamblers to aid you. Cooldown 20 seconds, skeletons live for 60 seconds."

SWEP.Instructions = "LMB - Attack, RMB - Dash, R - Summon Skeleton Shamblers/Taunt"
 
SWEP.AdminSpawnable = true
SWEP.AutoSwitchTo   = false
SWEP.Spawnable      = true
SWEP.AutoSwitchFrom = false
SWEP.FiresUnderwater= false
SWEP.Weight         = 5
SWEP.DrawCrosshair  = true
SWEP.Slot           = 0
SWEP.SlotPos        = 1
SWEP.DrawAmmo		= false
SWEP.base           = "weapon_base"
SWEP.HoldType       = "melee2"

SWEP.UseHands = true
SWEP.ViewModelFOV   = 40
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ViewModelFlip  = false
SWEP.ShowWorldModel = false

SWEP.ViewModelBoneMods = {
	["v_weapon.Knife_Handle"] = { scale = Vector(0.093, 0.093, 0.093), pos = Vector(0, 0, 0), angle = Angle(-7.778, 0, 0) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 0, 0) },
	["ValveBiped.Bip01_Spine4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, -12.778), angle = Angle(0, 0, 0) },
	["ValveBiped.Bip01_R_Clavicle"] = { scale = Vector(1, 1, 1), pos = Vector(-0.556, 0, 2.407), angle = Angle(0, 0, 0) },
	["ValveBiped.Bip01_L_Clavicle"] = { scale = Vector(1, 1, 1), pos = Vector(-2.3, 0, 0), angle = Angle(0, 0, 0) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0.925), angle = Angle(-56.667, 0, 0) }
}
SWEP.VElements = {
	["hils++++++"] = { type = "Model", model = "models/hunter/blocks/cube025x025x025.mdl", bone = "v_weapon.Knife_Handle", rel = "hils", pos = Vector(0, 0, 33), angle = Angle(90, 0, 90), size = Vector(0.107, 0.301, 0.009), color = Color(200, 0, 0, 255), surpresslightning = false, material = "models/XQM/LightLinesRed_tool", skin = 0, bodygroup = {} },
	["hils++"] = { type = "Model", model = "models/hunter/misc/sphere1x1.mdl", bone = "v_weapon.Knife_Handle", rel = "hils", pos = Vector(0, 0, 4.675), angle = Angle(0, 90, 0), size = Vector(0.028, 0.039, 0.028), color = Color(255, 255, 255, 255), surpresslightning = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["hils+++++++"] = { type = "Model", model = "models/props_c17/oildrum001.mdl", bone = "v_weapon.Knife_Handle", rel = "hils", pos = Vector(0, 0, 4.675), angle = Angle(0, 0.8, 0), size = Vector(0.05, 0.039, 0.699), color = Color(140, 0, 0, 255), surpresslightning = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["hils+"] = { type = "Model", model = "models/hunter/misc/sphere1x1.mdl", bone = "v_weapon.Knife_Handle", rel = "hils", pos = Vector(0, 0, -0.102), angle = Angle(0, 90, 0), size = Vector(0.028, 0.039, 0.028), color = Color(255, 255, 255, 255), surpresslightning = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["hils+++++"] = { type = "Model", model = "models/hunter/tubes/circle2x2c.mdl", bone = "v_weapon.Knife_Handle", rel = "hils", pos = Vector(1.5, 0, 33), angle = Angle(0, 180, 90), size = Vector(0.107, 0.107, 0.107), color = Color(200, 0, 0, 255), surpresslightning = false, material = "models/XQM/LightLinesRed_tool", skin = 0, bodygroup = {} },
	["hils+++"] = { type = "Model", model = "models/props_c17/oildrum001.mdl", bone = "v_weapon.Knife_Handle", rel = "hils", pos = Vector(0, 0, 31.399), angle = Angle(0, 0.8, 0), size = Vector(0.05, 0.05, 0.107), color = Color(40, 0, 0, 255), surpresslightning = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["hils"] = { type = "Model", model = "models/props_c17/oildrum001.mdl", bone = "v_weapon.Knife_Handle", rel = "", pos = Vector(0, 0, -0.7), angle = Angle(0, 0.8, 0), size = Vector(0.05, 0.039, 0.108), color = Color(40, 0, 0, 255), surpresslightning = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["hils++++"] = { type = "Model", model = "models/hunter/tubes/circle2x2c.mdl", bone = "v_weapon.Knife_Handle", rel = "hils", pos = Vector(-1.5, 0, 33), angle = Angle(0, 0.8, 90), size = Vector(0.107, 0.107, 0.107), color = Color(200, 0, 0, 255), surpresslightning = false, material = "models/XQM/LightLinesRed_tool", skin = 0, bodygroup = {} }
}
SWEP.WElements = {
	["hils++++"] = { type = "Model", model = "models/hunter/tubes/circle2x2c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "hils", pos = Vector(-1.5, 0, 33), angle = Angle(0, 0.8, 90), size = Vector(0.107, 0.107, 0.107), color = Color(200, 0, 0, 255), surpresslightning = false, material = "models/XQM/LightLinesRed_tool", skin = 0, bodygroup = {} },
	["hils++"] = { type = "Model", model = "models/hunter/misc/sphere1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "hils", pos = Vector(0, 0, 4.675), angle = Angle(0, 90, 0), size = Vector(0.028, 0.039, 0.028), color = Color(255, 255, 255, 255), surpresslightning = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["hils+++++++"] = { type = "Model", model = "models/props_c17/oildrum001.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "hils", pos = Vector(0, 0, 4.675), angle = Angle(0, 0.8, 0), size = Vector(0.05, 0.039, 0.699), color = Color(140, 0, 0, 255), surpresslightning = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["hils+"] = { type = "Model", model = "models/hunter/misc/sphere1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "hils", pos = Vector(0, 0, -0.102), angle = Angle(0, 90, 0), size = Vector(0.028, 0.039, 0.028), color = Color(255, 255, 255, 255), surpresslightning = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["hils+++++"] = { type = "Model", model = "models/hunter/tubes/circle2x2c.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "hils", pos = Vector(1.5, 0, 33), angle = Angle(0, 180, 90), size = Vector(0.107, 0.107, 0.107), color = Color(200, 0, 0, 255), surpresslightning = false, material = "models/XQM/LightLinesRed_tool", skin = 0, bodygroup = {} },
	["hils+++"] = { type = "Model", model = "models/props_c17/oildrum001.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "hils", pos = Vector(0, 0, 31.399), angle = Angle(0, 0.8, 0), size = Vector(0.05, 0.05, 0.107), color = Color(40, 0, 0, 255), surpresslightning = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["hils"] = { type = "Model", model = "models/props_c17/oildrum001.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3, 1, 2.5), angle = Angle(-170, -24.546, 8), size = Vector(0.05, 0.039, 0.108), color = Color(40, 0, 0, 255), surpresslightning = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["hils++++++"] = { type = "Model", model = "models/hunter/blocks/cube025x025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "hils", pos = Vector(0, 0, 33), angle = Angle(90, 0, 90), size = Vector(0.107, 0.301, 0.009), color = Color(200, 0, 0, 255), surpresslightning = false, material = "models/XQM/LightLinesRed_tool", skin = 0, bodygroup = {} },

	["7element_name6674785"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(4.437, 2.999, 1.212), angle = Angle(99.623, -40.755, -29.434), size = Vector(0.05, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["7element_name6674785+"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(4.372, 2.895, -1.22), angle = Angle(97.358, 142.642, -29.434), size = Vector(0.05, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["7element_name66747856"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Thigh", rel = "", pos = Vector(4.066, -0.528, -0.168), angle = Angle(0, 0, 0), size = Vector(0.15, 0.2, 0.2), color = Color(102, 52, 52, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["7element_name66747856+"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_L_Thigh", rel = "", pos = Vector(6.81, -1.051, 0.04), angle = Angle(0, 0, 0), size = Vector(0.15, 0.2, 0.2), color = Color(102, 52, 52, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["7element_name66747856+1"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_L_Thigh", rel = "7element_name66747856+", pos = Vector(9.358, -0.805, -0.011), angle = Angle(83.774, 65.66, 56.604), size = Vector(0.3, 0.3, 0.3), color = Color(178, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["7element_name66747856+1+"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_L_Thigh", rel = "7element_name66747856", pos = Vector(10.338, -0.154, -0.321), angle = Angle(83.774, 65.66, 56.604), size = Vector(0.3, 0.3, 0.3), color = Color(178, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["7element_name66747856+17"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Calf", rel = "", pos = Vector(7.952, -0.383, 0.243), angle = Angle(0, -4.528, 0), size = Vector(0.15, 0.15, 0.15), color = Color(116, 59, 59, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["7element_name66747856+17+"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_L_Calf", rel = "", pos = Vector(7.952, -0.383, 0.243), angle = Angle(0, -4.528, 0), size = Vector(0.15, 0.15, 0.15), color = Color(116, 59, 59, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["7element_name66747856+176436"] = { type = "Model", model = "models/combine_dropship_container.mdl", bone = "ValveBiped.Bip01_R_Foot", rel = "", pos = Vector(1.745, 0.308, 0.602), angle = Angle(2.264, 149.43401, 79.245), size = Vector(0.055, 0.055, 0.055), color = Color(123, 60, 60, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["7element_name66747856+176436+"] = { type = "Model", model = "models/combine_dropship_container.mdl", bone = "ValveBiped.Bip01_L_Foot", rel = "", pos = Vector(1.393, 0.034, 0.008), angle = Angle(18.113, 147.17, 79.245), size = Vector(0.055, 0.055, 0.055), color = Color(123, 60, 60, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["7element_name66747856+17643677"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_L_UpperArm", rel = "", pos = Vector(4.913, -0.184, 0.132), angle = Angle(0, 0, 0), size = Vector(0.125, 0.125, 0.125), color = Color(116, 58, 58, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["7element_name66747856+17643677+"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_UpperArm", rel = "", pos = Vector(4.913, -0.184, 0.132), angle = Angle(0, 0, 0), size = Vector(0.125, 0.125, 0.125), color = Color(116, 58, 58, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["7element_name66747856+176436771"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "7element_name66747856+17643677+", pos = Vector(5.847, -0.864, 0.384), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(144, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["7element_name66747856+176436771+"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "7element_name66747856+17643677", pos = Vector(5.963, -0.824, -0.21), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(144, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["7element_name66747856+176436771151"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Forearm", rel = "", pos = Vector(6.778, 0.012, 0.563), angle = Angle(0, 11.321, 0), size = Vector(0.125, 0.125, 0.125), color = Color(119, 55, 55, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["7element_name66747856+176436771151+"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_L_Forearm", rel = "", pos = Vector(6.417, -0.641, -0.232), angle = Angle(0, 11.321, 0), size = Vector(0.125, 0.125, 0.125), color = Color(119, 55, 55, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["7element_name66747856+1764367711516"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "7element_name66747856+176436771151+", pos = Vector(6.195, -0.384, 0.839), angle = Angle(0, 0, 0), size = Vector(0.3, 0.3, 0.3), color = Color(146, 4, 4, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["7element_name66747856+1764367711516+"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "7element_name66747856+176436771151", pos = Vector(6.485, 0.206, -1.518), angle = Angle(-6.792, 9.057, 180), size = Vector(0.3, 0.3, 0.3), color = Color(140, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props_c17/pipe_cap003.mdl", bone = "ValveBiped.Bip01_Neck1", rel = "", pos = Vector(9.681, -7.218, -0.473), angle = Angle(4.528, -113.208, 86.038), size = Vector(0.7, 0.7, 0.7), color = Color(131, 38, 38, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name66"] = { type = "Model", model = "models/props_c17/fountain_01.mdl", bone = "ValveBiped.Bip01_Neck1", rel = "element_name", pos = Vector(0.812, 0.137, 0.089), angle = Angle(90, 0, 0), size = Vector(0.057, 0.057, 0.03), color = Color(133, 70, 70, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name66+"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_Neck1", rel = "element_name", pos = Vector(-10.111, 0.11, 0.306), angle = Angle(90, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(133, 70, 70, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_lab/Tank_Glass001", skin = 0, bodygroup = {} },
	["element_name66++"] = { type = "Model", model = "models/props_c17/gravestone_coffinpiece001a.mdl", bone = "ValveBiped.Bip01_Neck1", rel = "element_name", pos = Vector(2.722, 0.562, -5.042), angle = Angle(180, 0, 0), size = Vector(0.05, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name66+++"] = { type = "Model", model = "models/props_phx/construct/metal_plate_curve180x2.mdl", bone = "ValveBiped.Bip01_Neck1", rel = "element_name", pos = Vector(9.635, -0.292, 0.177), angle = Angle(180, 92.83, -83), size = Vector(0.1, 0.1, 0.05), color = Color(116, 58, 58, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name66747"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(6.024, -2.384, 0.531), angle = Angle(-2.264, 2.264, -90), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name66747+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_L_Clavicle", rel = "", pos = Vector(5.447, -2.89, -3.299), angle = Angle(-2.264, 2.264, -90), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name66747++"] = { type = "Model", model = "models/props_combine/combine_train02a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(-4.173, -3.812, 1.064), angle = Angle(79.245, 67.925, 0), size = Vector(0.1, 0.025, 0.025), color = Color(146, 73, 73, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name66747+++"] = { type = "Model", model = "models/props_combine/combine_train02a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(6.955, -1.545, 0.369), angle = Angle(79.245, 67.925, 24.906), size = Vector(0.155, 0.025, 0.025), color = Color(123, 67, 67, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name66747++++"] = { type = "Model", model = "models/props_combine/combine_train02a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(4.915, -4.832, 0.544), angle = Angle(-88.302, 104.151, 24.906), size = Vector(0.15, 0.03, 0.025), color = Color(123, 67, 67, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name66747+++++"] = { type = "Model", model = "models/props_combine/combine_train02a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(-4.8, -8.113, 0.504), angle = Angle(-88.302, 104.151, 24.906), size = Vector(0.075, 0.035, 0.015), color = Color(123, 67, 67, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name66747++++++"] = { type = "Model", model = "models/props_combine/combine_light002a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(-10.845, -6.695, 4.689), angle = Angle(-92.83, 83.774, 92.83), size = Vector(0.5, 0.5, 0.5), color = Color(146, 73, 73, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name66747+++++++"] = { type = "Model", model = "models/props_combine/combine_light002a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(-11.387, -5.909, -5.537), angle = Angle(92.83, 79.245, 92.83), size = Vector(0.5, 0.5, 0.5), color = Color(146, 73, 73, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name66747++++++++"] = { type = "Model", model = "models/props_c17/gravestone_coffinpiece001a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(4.816, -7.972, 0.507), angle = Angle(0, -11.321, -81.509), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name6674785"] = { type = "Sprite", sprite = "effects/ar2_altfire1", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(4.874, 3.995, 1.399), size = { x = 3, y = 3 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name6674785+"] = { type = "Sprite", sprite = "effects/ar2_altfire1", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(4.915, 3.941, -1.487), size = { x = 3, y = 3 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["cape"] = { type = "Model", model = "models/pac/jiggle/clothing/base_cape_2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 79.245, 90), size = Vector(1, 1, 1), color = Color(88, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/potato", skin = 0, bodygroup = {} }

}





SWEP.BobScale = 1
SWEP.SwayScale = 0

SWEP.Idle = 0
SWEP.IdleTimer = CurTime()

SWEP.Primary.ClipSize 	 = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic   = true
SWEP.Primary.Ammo 		 = "none"

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = true
SWEP.Secondary.Ammo = "none"

SWEP.Primary.Damage 	 = 48
SWEP.Primary.DelayMiss	 = 1.8
SWEP.Primary.DelayHit 	 = 1.5
SWEP.Primary.Force 		 = 1
SWEP.Primary.ImpactDecal = "ManhackCut"
SWEP.Primary.Range       = 32

SWEP.Secondary.Life        = true
SWEP.Secondary.Damage 	   = 35
SWEP.Secondary.DelayMiss   = 1
SWEP.Secondary.DelayHit	   = 1
SWEP.Secondary.Force	   = 5
SWEP.Secondary.ImpactDecal = "Impact.Metal"
SWEP.Secondary.Range       = 32

local SwingSound = Sound( "weapons/iceaxe/iceaxe_swing1.wav" )
local HitSoundWorld = Sound( "GlassBottle.ImpactHard" )
local HitSoundBody = Sound( "Flesh_Bloody.ImpactHard" )
local HitSoundProp = Sound( "GlassBottle.ImpactHard" )
local indec = 0

SWEP.indec = 0

function SWEP:Initialize()
self:SetWeaponHoldType( self.HoldType )
self.Idle = 0
self.IdleTimer = CurTime() + 1
end

function SWEP:Deploy()
if SERVER then self:EmitSound("weapons/book_sword_draw.ogg", 75, 100) end
self:SetWeaponHoldType( self.HoldType )
self.Weapon:SendWeaponAnim( ACT_VM_DRAW )
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
return true
end

function SWEP:Holster()
self.Idle = 0
self.IdleTimer = CurTime()
self.indec = 0
return true
end

function SWEP:PrimaryAttack()
self.Owner:ViewPunch(Angle(math.Rand(-0,30), math.Rand(-40,-10), math.Rand(-10,10)))

self:SetHoldType( self.HoldType )
self:EmitSound( SwingSound,100,50 )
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

local tr = util.TraceLine( {
start = self.Owner:GetShootPos(),
endpos = self.Owner:GetShootPos() + self.Owner:GetAimVector() * self.Primary.Range*4,
filter = self.Owner,
mask = MASK_SHOT_HULL,
} )
if ( tr.Hit ) then
util.Decal(self.Primary.ImpactDecal, tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal)  
end
if !IsValid( tr.Entity ) then
tr = util.TraceHull( {
start = self.Owner:GetShootPos(),
endpos = self.Owner:GetShootPos() + self.Owner:GetAimVector() * self.Primary.Range*4,
filter = self.Owner,
mins = Vector( -1* self.Primary.Range, -1*self.Primary.Range, 0 ),
maxs = Vector(  1* self.Primary.Range,  1*self.Primary.Range, 0 ),
mask = MASK_SHOT_HULL,
} )
end
if SERVER then
if IsValid( tr.Entity ) then
local dmg = DamageInfo()
local attacker = self.Owner
if !IsValid( attacker ) then
attacker = self
end
dmg:SetAttacker( attacker )
dmg:SetInflictor( self )
dmg:SetDamage( self.Primary.Damage )
dmg:SetDamageForce( self.Owner:GetForward() * self.Primary.Force )
tr.Entity:TakeDamageInfo( dmg )
 if tr.Entity:IsPlayer() then
                        tr.Entity:ViewPunch(Angle(math.Rand(-25,25), math.Rand(-25,25), math.Rand(-25,25)))

        end
end
if ( tr.Hit ) then
		if tr.Entity:IsPlayer() or string.find(tr.Entity:GetClass(),"npc") or string.find(tr.Entity:GetClass(),"prop_ragdoll") or string.find(tr.Entity:GetClass(),"prop_physics") then
		if string.find(tr.Entity:GetClass(),"prop_physics") then
		self:EmitSound( HitSoundProp,100,70 )
		else
		self:EmitSound( HitSoundBody,100,70 )
		if self.indec < 11 then
		self.indec = self.indec + 1
		
		end
		end
		self.Owner:FireBullets(bullet)	
		else
		self:EmitSound( HitSoundWorld,100,70 )
		end
		end
end
if !tr.Hit then
self.Weapon:SendWeaponAnim( ACT_VM_PRIMARYATTACK )
self:SetNextPrimaryFire( CurTime() + self.Primary.DelayMiss )
self:SetNextSecondaryFire( CurTime() + 0.25 )
end
if tr.Hit then
self.Weapon:SendWeaponAnim( ACT_VM_MISSCENTER )
self:SetNextPrimaryFire( CurTime() + self.Primary.DelayHit )
self:SetNextSecondaryFire( CurTime() + 0.25 )
end
self:ShootEffects()
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end

function SWEP:SecondaryAttack()

    if self.ShieldBlockActive then return end
    if not IsValid(self.Owner) then return end

    local ply = self.Owner

   if not ply:OnGround() then return end

    self:SetNextSecondaryFire(CurTime() + 1)
  --  self:SetNextPrimaryFire(CurTime() + 0.4)

    local forward = ply:GetForward()

    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
    ply:SetAnimation(PLAYER_ATTACK1)
    self:EmitSound(SwingSound)
self.Owner:ViewPunch(Angle(math.Rand(-25,5), math.Rand(-10,10), math.Rand(-10,10)))

    if SERVER then
     

         local backward = ply:GetForward()

    backward.z = 0
    backward:Normalize()

    local dashPower = 1600
ApplyBookEffect(ply, "DASHCD", "Dash Cooldown", 1, Color(52,44,22,255))
			timer.Simple(1,function()
						RemoveBookEffect(ply, "DASHCD")

			end)
    ply:SetVelocity(backward * dashPower + Vector(0,0,50))

        ply.HShieldActive = true
        timer.Simple(0.4, function()
            if IsValid(ply) then
                ply.HShieldActive = false
            end
        end)
    end
end

hook.Add("EntityTakeDamage", "HShieldDamageReduction", function(target, dmginfo)
    if target.HShieldActive then
        dmginfo:ScaleDamage(0.75) 
    end
end)






function SWEP:ShootEffects()
self.Owner:SetAnimation( PLAYER_ATTACK1 )
end



function SWEP:Think() 
if self.IdleTimer <= CurTime() then 
if self.Idle == 0 
then self.Idle = 1 end 
if SERVER and self.Idle == 1 
then self.Weapon:SendWeaponAnim( ACT_VM_IDLE ) 
end 
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration() 
end 
end


SWEP.SkeletonCooldown = 21
SWEP.SkeletonLifetime = 60
SWEP.NextSkeletonSummon = 0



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

    	ply:EmitSound("vo/npc/male01/gordead_ans10.wav", 100, 60)
		ply:EmitSound("vo/npc/male01/gordead_ans10.wav", 100, 59)
		ply:EmitSound("vo/npc/male01/gordead_ans10.wav", 100, 58)
--	ApplyBookEffect(ply, "boners", "Skeleton Shamblers Summoned", 60, Color(200,220,220,255))
	ApplyBookEffect(ply, "bonerscd", "Skeleton Shamblers Cooldown", 20, Color(160,180,180,255))
		timer.Simple(20,function()
			RemoveBookEffect(ply, "bonerscd")
			            ply:EmitSound("npc/fast_zombie/leap1.wav", 75, 70)

			end)
					timer.Simple(60,function()
			RemoveBookEffect(ply, "boners")
			end)
end


function SWEP:Reload()
    if not IsFirstTimePredicted() then return end
    self:SummonSkeletons()

end




/********************************************************
	SWEP Construction Kit base code
		Created by Clavus
	Available for public use, thread at:
	   facepunch.com/threads/1032378
	   
	   
	DESCRIPTION:
		This script is meant for experienced scripters 
		that KNOW WHAT THEY ARE DOING. Don't come to me 
		with basic Lua questions.
		
		Just copy into your SWEP or SWEP base of choice
		and merge with your own code.
		
		The SWEP.VElements, SWEP.WElements and
		SWEP.ViewModelBoneMods tables are all optional
		and only have to be visible to the client.
********************************************************/

function SWEP:Initialize()

	// other initialize code goes here

	if CLIENT then
		
		self:SetWeaponHoldType( self.HoldType )	
		// Create a new table for every weapon instance
		self.VElements = table.FullCopy( self.VElements )
		self.WElements = table.FullCopy( self.WElements )
		self.ViewModelBoneMods = table.FullCopy( self.ViewModelBoneMods )

		self:CreateModels(self.VElements) // create viewmodels
		self:CreateModels(self.WElements) // create worldmodels
		
		// init view model bone build function
		if IsValid(self.Owner) then
			local vm = self.Owner:GetViewModel()
			if IsValid(vm) then
				self:ResetBonePositions(vm)
				
				--[[// Init viewmodel visibility
				if (self.ShowViewModel == nil or self.ShowViewModel) then
					vm:SetColor(Color(255,255,255,255))
				else
					// we set the alpha to 1 instead of 0 because else ViewModelDrawn stops being called
					vm:SetColor(Color(255,255,255,1))
					// ^ stopped working in GMod 13 because you have to do Entity:SetRenderMode(1) for translucency to kick in
					// however for some reason the view model resets to render mode 0 every frame so we just apply a debug material to prevent it from drawing
					vm:SetMaterial("Debug/hsv")			
				end]]--
			end
		end
		
	end

end

function SWEP:Holster()
	
	if CLIENT and IsValid(self.Owner) then
		local vm = self.Owner:GetViewModel()
		if IsValid(vm) then
			self:ResetBonePositions(vm)
		end
	end
	
	return true
end

function SWEP:OnRemove()
	self:Holster()
end

if CLIENT then

	SWEP.vRenderOrder = nil
	function SWEP:ViewModelDrawn()
		
		local vm = self.Owner:GetViewModel()
		if !IsValid(vm) then return end
		
		if (!self.VElements) then return end
		
		self:UpdateBonePositions(vm)

		if (!self.vRenderOrder) then
			
			// we build a render order because sprites need to be drawn after models
			self.vRenderOrder = {}

			for k, v in pairs( self.VElements ) do
				if (v.type == "Model") then
					table.insert(self.vRenderOrder, 1, k)
				elseif (v.type == "Sprite" or v.type == "Quad") then
					table.insert(self.vRenderOrder, k)
				end
			end
			
		end

		for k, name in ipairs( self.vRenderOrder ) do
		
			local v = self.VElements[name]
			if (!v) then self.vRenderOrder = nil break end
			if (v.hide) then continue end
			
			local model = v.modelEnt
			local sprite = v.spriteMaterial
			
			if (!v.bone) then continue end
			
			local pos, ang = self:GetBoneOrientation( self.VElements, v, vm )
			
			if (!pos) then continue end
			
			if (v.type == "Model" and IsValid(model)) then

				model:SetPos(pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z )
				ang:RotateAroundAxis(ang:Up(), v.angle.y)
				ang:RotateAroundAxis(ang:Right(), v.angle.p)
				ang:RotateAroundAxis(ang:Forward(), v.angle.r)

				model:SetAngles(ang)
				//model:SetModelScale(v.size)
				local matrix = Matrix()
				matrix:Scale(v.size)
				model:EnableMatrix( "RenderMultiply", matrix )
				
				if (v.material == "") then
					model:SetMaterial("")
				elseif (model:GetMaterial() != v.material) then
					model:SetMaterial( v.material )
				end
				
				if (v.skin and v.skin != model:GetSkin()) then
					model:SetSkin(v.skin)
				end
				
				if (v.bodygroup) then
					for k, v in pairs( v.bodygroup ) do
						if (model:GetBodygroup(k) != v) then
							model:SetBodygroup(k, v)
						end
					end
				end
				
				if (v.surpresslightning) then
					render.SuppressEngineLighting(true)
				end
				
				render.SetColorModulation(v.color.r/255, v.color.g/255, v.color.b/255)
				render.SetBlend(v.color.a/255)
				model:DrawModel()
				render.SetBlend(1)
				render.SetColorModulation(1, 1, 1)
				
				if (v.surpresslightning) then
					render.SuppressEngineLighting(false)
				end
				
			elseif (v.type == "Sprite" and sprite) then
				
				local drawpos = pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z
				render.SetMaterial(sprite)
				render.DrawSprite(drawpos, v.size.x, v.size.y, v.color)
				
			elseif (v.type == "Quad" and v.draw_func) then
				
				local drawpos = pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z
				ang:RotateAroundAxis(ang:Up(), v.angle.y)
				ang:RotateAroundAxis(ang:Right(), v.angle.p)
				ang:RotateAroundAxis(ang:Forward(), v.angle.r)
				
				cam.Start3D2D(drawpos, ang, v.size)
					v.draw_func( self )
				cam.End3D2D()

			end
			
		end
		
	end

	SWEP.wRenderOrder = nil
	function SWEP:DrawWorldModel()
		
		if (self.ShowWorldModel == nil or self.ShowWorldModel) then
			self:DrawModel()
		end
		
		if (!self.WElements) then return end
		
		if (!self.wRenderOrder) then

			self.wRenderOrder = {}

			for k, v in pairs( self.WElements ) do
				if (v.type == "Model") then
					table.insert(self.wRenderOrder, 1, k)
				elseif (v.type == "Sprite" or v.type == "Quad") then
					table.insert(self.wRenderOrder, k)
				end
			end

		end
		
		if (IsValid(self.Owner)) then
			bone_ent = self.Owner
		else
			// when the weapon is dropped
			bone_ent = self
		end
		
		for k, name in pairs( self.wRenderOrder ) do
		
			local v = self.WElements[name]
			if (!v) then self.wRenderOrder = nil break end
			if (v.hide) then continue end
			
			local pos, ang
			
			if (v.bone) then
				pos, ang = self:GetBoneOrientation( self.WElements, v, bone_ent )
			else
				pos, ang = self:GetBoneOrientation( self.WElements, v, bone_ent, "ValveBiped.Bip01_R_Hand" )
			end
			
			if (!pos) then continue end
			
			local model = v.modelEnt
			local sprite = v.spriteMaterial
			
			if (v.type == "Model" and IsValid(model)) then

				model:SetPos(pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z )
				ang:RotateAroundAxis(ang:Up(), v.angle.y)
				ang:RotateAroundAxis(ang:Right(), v.angle.p)
				ang:RotateAroundAxis(ang:Forward(), v.angle.r)

				model:SetAngles(ang)
				//model:SetModelScale(v.size)
				local matrix = Matrix()
				matrix:Scale(v.size)
				model:EnableMatrix( "RenderMultiply", matrix )
				
				if (v.material == "") then
					model:SetMaterial("")
				elseif (model:GetMaterial() != v.material) then
					model:SetMaterial( v.material )
				end
				
				if (v.skin and v.skin != model:GetSkin()) then
					model:SetSkin(v.skin)
				end
				
				if (v.bodygroup) then
					for k, v in pairs( v.bodygroup ) do
						if (model:GetBodygroup(k) != v) then
							model:SetBodygroup(k, v)
						end
					end
				end
				
				if (v.surpresslightning) then
					render.SuppressEngineLighting(true)
				end
				
				render.SetColorModulation(v.color.r/255, v.color.g/255, v.color.b/255)
				render.SetBlend(v.color.a/255)
				model:DrawModel()
				render.SetBlend(1)
				render.SetColorModulation(1, 1, 1)
				
				if (v.surpresslightning) then
					render.SuppressEngineLighting(false)
				end
				
			elseif (v.type == "Sprite" and sprite) then
				
				local drawpos = pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z
				render.SetMaterial(sprite)
				render.DrawSprite(drawpos, v.size.x, v.size.y, v.color)
				
			elseif (v.type == "Quad" and v.draw_func) then
				
				local drawpos = pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z
				ang:RotateAroundAxis(ang:Up(), v.angle.y)
				ang:RotateAroundAxis(ang:Right(), v.angle.p)
				ang:RotateAroundAxis(ang:Forward(), v.angle.r)
				
				cam.Start3D2D(drawpos, ang, v.size)
					v.draw_func( self )
				cam.End3D2D()

			end
			
		end
		
	end

	function SWEP:GetBoneOrientation( basetab, tab, ent, bone_override )
		
		local bone, pos, ang
		if (tab.rel and tab.rel != "") then
			
			local v = basetab[tab.rel]
			
			if (!v) then return end
			
			// Technically, if there exists an element with the same name as a bone
			// you can get in an infinite loop. Let's just hope nobody's that stupid.
			pos, ang = self:GetBoneOrientation( basetab, v, ent )
			
			if (!pos) then return end
			
			pos = pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z
			ang:RotateAroundAxis(ang:Up(), v.angle.y)
			ang:RotateAroundAxis(ang:Right(), v.angle.p)
			ang:RotateAroundAxis(ang:Forward(), v.angle.r)
				
		else
		
			bone = ent:LookupBone(bone_override or tab.bone)

			if (!bone) then return end
			
			pos, ang = Vector(0,0,0), Angle(0,0,0)
			local m = ent:GetBoneMatrix(bone)
			if (m) then
				pos, ang = m:GetTranslation(), m:GetAngles()
			end
			
			if (IsValid(self.Owner) and self.Owner:IsPlayer() and 
				ent == self.Owner:GetViewModel() and self.ViewModelFlip) then
				ang.r = -ang.r // Fixes mirrored models
			end
		
		end
		
		return pos, ang
	end

	function SWEP:CreateModels( tab )

		if (!tab) then return end

		// Create the clientside models here because Garry says we can't do it in the render hook
		for k, v in pairs( tab ) do
			if (v.type == "Model" and v.model and v.model != "" and (!IsValid(v.modelEnt) or v.createdModel != v.model) and 
					string.find(v.model, ".mdl") and file.Exists (v.model, "GAME") ) then
				
				v.modelEnt = ClientsideModel(v.model, RENDER_GROUP_VIEW_MODEL_OPAQUE)
				if (IsValid(v.modelEnt)) then
					v.modelEnt:SetPos(self:GetPos())
					v.modelEnt:SetAngles(self:GetAngles())
					v.modelEnt:SetParent(self)
					v.modelEnt:SetNoDraw(true)
					v.createdModel = v.model
				else
					v.modelEnt = nil
				end
				
			elseif (v.type == "Sprite" and v.sprite and v.sprite != "" and (!v.spriteMaterial or v.createdSprite != v.sprite) 
				and file.Exists ("materials/"..v.sprite..".vmt", "GAME")) then
				
				local name = v.sprite.."-"
				local params = { ["$basetexture"] = v.sprite }
				// make sure we create a unique name based on the selected options
				local tocheck = { "nocull", "additive", "vertexalpha", "vertexcolor", "ignorez" }
				for i, j in pairs( tocheck ) do
					if (v[j]) then
						params["$"..j] = 1
						name = name.."1"
					else
						name = name.."0"
					end
				end

				v.createdSprite = v.sprite
				v.spriteMaterial = CreateMaterial(name,"UnlitGeneric",params)
				
			end
		end
		
	end
	
	local allbones
	local hasGarryFixedBoneScalingYet = false

	function SWEP:UpdateBonePositions(vm)
		
		if self.ViewModelBoneMods then
			
			if (!vm:GetBoneCount()) then return end
			
			// !! WORKAROUND !! //
			// We need to check all model names :/
			local loopthrough = self.ViewModelBoneMods
			if (!hasGarryFixedBoneScalingYet) then
				allbones = {}
				for i=0, vm:GetBoneCount() do
					local bonename = vm:GetBoneName(i)
					if (self.ViewModelBoneMods[bonename]) then 
						allbones[bonename] = self.ViewModelBoneMods[bonename]
					else
						allbones[bonename] = { 
							scale = Vector(1,1,1),
							pos = Vector(0,0,0),
							angle = Angle(0,0,0)
						}
					end
				end
				
				loopthrough = allbones
			end
			// !! ----------- !! //
			
			for k, v in pairs( loopthrough ) do
				local bone = vm:LookupBone(k)
				if (!bone) then continue end
				
				// !! WORKAROUND !! //
				local s = Vector(v.scale.x,v.scale.y,v.scale.z)
				local p = Vector(v.pos.x,v.pos.y,v.pos.z)
				local ms = Vector(1,1,1)
				if (!hasGarryFixedBoneScalingYet) then
					local cur = vm:GetBoneParent(bone)
					while(cur >= 0) do
						local pscale = loopthrough[vm:GetBoneName(cur)].scale
						ms = ms * pscale
						cur = vm:GetBoneParent(cur)
					end
				end
				
				s = s * ms
				// !! ----------- !! //
				
				if vm:GetManipulateBoneScale(bone) != s then
					vm:ManipulateBoneScale( bone, s )
				end
				if vm:GetManipulateBoneAngles(bone) != v.angle then
					vm:ManipulateBoneAngles( bone, v.angle )
				end
				if vm:GetManipulateBonePosition(bone) != p then
					vm:ManipulateBonePosition( bone, p )
				end
			end
		else
			self:ResetBonePositions(vm)
		end
		   
	end
	 
	function SWEP:ResetBonePositions(vm)
		
		if (!vm:GetBoneCount()) then return end
		for i=0, vm:GetBoneCount() do
			vm:ManipulateBoneScale( i, Vector(1, 1, 1) )
			vm:ManipulateBoneAngles( i, Angle(0, 0, 0) )
			vm:ManipulateBonePosition( i, Vector(0, 0, 0) )
		end
		
	end

	/**************************
		Global utility code
	**************************/

	// Fully copies the table, meaning all tables inside this table are copied too and so on (normal table.Copy copies only their reference).
	// Does not copy entities of course, only copies their reference.
	// WARNING: do not use on tables that contain themselves somewhere down the line or you'll get an infinite loop
	function table.FullCopy( tab )

		if (!tab) then return nil end
		
		local res = {}
		for k, v in pairs( tab ) do
			if (type(v) == "table") then
				res[k] = table.FullCopy(v) // recursion ho!
			elseif (type(v) == "Vector") then
				res[k] = Vector(v.x, v.y, v.z)
			elseif (type(v) == "Angle") then
				res[k] = Angle(v.p, v.y, v.r)
			else
				res[k] = v
			end
		end
		
		return res
		
	end
	
end


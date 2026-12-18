AddCSLuaFile()


SWEP.ViewModelBoneMods = {}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.08, 0, 0.04)
SWEP.IronSightsAng = Vector(0, 0, 0)
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11515"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.29, -0.083), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(144, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name55111"] = { type = "Model", model = "models/gibs/shield_scanner_gib4.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11515", pos = Vector(-0.058, -0.139, 1.864), angle = Angle(-100.158, -13.041, -34.642), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name55111111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name55111", pos = Vector(-0.284, -0.18, 1.198), angle = Angle(-78.481, -133.14799, 59.7), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551111111"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name55111111", pos = Vector(2.723, 0.619, -2.476), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_lab/warp_sheet", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11515"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.29, -0.083), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(144, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name55111"] = { type = "Model", model = "models/gibs/shield_scanner_gib4.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11515", pos = Vector(-0.058, -0.139, 1.864), angle = Angle(-100.158, -13.041, -34.642), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name55111111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name55111", pos = Vector(-0.284, -0.18, 1.198), angle = Angle(-78.481, -133.14799, 59.7), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551111111"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name55111111", pos = Vector(2.723, 0.619, -2.476), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_lab/warp_sheet", skin = 0, bodygroup = {} }
}






SWEP.Purpose 			= "Activate to transfer 3 flesh, 1 brain, 1 bone and 2 guts into 8 mana."



SWEP.Base = "weapon_book_base_flesh"
SWEP.PrintName = "Book of Blood Fuel"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Fleshcrafting"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.ManaCost = -8
SWEP.Duration = 60
SWEP.Cooldown = 35
SWEP.NextUseTime = 0

SWEP.Primary.DefaultClip = 0
local RESOURCE_COST = {
    flesh = 3,
    brain = 1,
    bone  = 1,
    guts  = 2
}
SWEP.ResourceCost = RESOURCE_COST


if SERVER then

util.AddNetworkString("Fleshcrafting_Update")

SWEP.Cooldown = 1
SWEP.NextUseTime = 0

function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if CurTime() < self.NextUseTime then return end
    self.NextUseTime = CurTime() + self.Cooldown

    ply.FleshResources = ply.FleshResources or {
        flesh = 0,
        brain = 0,
        bone = 0,
        guts = 0
    }

    if ply.FleshResources.flesh < 3
    or ply.FleshResources.brain < 1
    or ply.FleshResources.bone  < 1
    or ply.FleshResources.guts  < 2 then
		        ply:EmitSound("garrysmod/ui_return.wav", 75, 90)

        return
    end

    ply.FleshResources.flesh = ply.FleshResources.flesh - 3
    ply.FleshResources.brain = ply.FleshResources.brain - 1
    ply.FleshResources.bone  = ply.FleshResources.bone  - 1
    ply.FleshResources.guts  = ply.FleshResources.guts  - 3

    ply:GiveAmmo(8, "book_mana")

    net.Start("Fleshcrafting_Update")
        net.WriteTable(ply.FleshResources)
    net.Send(ply)

        ply:EmitSound("physics/body/body_medium_break2.wav", 75, math.random(75,125))
end

end

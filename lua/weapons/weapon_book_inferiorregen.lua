AddCSLuaFile()

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.ViewModelBoneMods = {}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.08, 0, 0.04)
SWEP.IronSightsAng = Vector(0, 0, 0)


SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11515"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(144, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name55111"] = { type = "Model", model = "models/props_junk/garbage_milkcarton002a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11515", pos = Vector(0.489, 0.793, 0.992), angle = Angle(-13.585, 90.566, 86.038), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name5511111111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name55111", pos = Vector(1.581, -0.103, -1.247), angle = Angle(-47.547, 101.887, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name55111111111"] = { type = "Model", model = "models/props_lab/Ladel.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name5511111111", pos = Vector(-0.806, -0.426, 1.034), angle = Angle(39.132, 70.525, -36.776), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11515"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(144, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name55111"] = { type = "Model", model = "models/props_junk/garbage_milkcarton002a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11515", pos = Vector(0.489, 0.793, 0.992), angle = Angle(-13.585, 90.566, 86.038), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name5511111111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name55111", pos = Vector(1.581, -0.103, -1.247), angle = Angle(-47.547, 101.887, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name55111111111"] = { type = "Model", model = "models/props_lab/Ladel.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name5511111111", pos = Vector(-0.806, -0.426, 1.034), angle = Angle(39.132, 70.525, -36.776), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}





SWEP.Purpose 			= "Activate to transfer flesh and guts into health, allowing you to gain extra 100 health. RMB to transfer brains and bones into armor, allowing you to gain extra 100 armor."



SWEP.Base = "weapon_book_base_flesh"
SWEP.PrintName = "Book of Unholy Remedy"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Fleshcrafting"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.ManaCost = 0

SWEP.PrimaryCooldown = 3.5
SWEP.SecondaryCooldown = 2.5

SWEP.NextPrimaryUse = 0
SWEP.NextSecondaryUse = 0
local RESOURCE_COST = {
    flesh = 4,
    brain = 2,
    bone  = 3,
    guts  = 3
}
SWEP.ResourceCost = RESOURCE_COST


if SERVER then

util.AddNetworkString("Fleshcrafting_Update")


function SWEP:PrimaryAttack()

    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if CurTime() < self.NextPrimaryUse then return end

    self.NextPrimaryUse = CurTime() + self.PrimaryCooldown

    ply.FleshResources = ply.FleshResources or {
        flesh = 0,
        brain = 0,
        bone  = 0,
        guts  = 0
    }

    if ply.FleshResources.flesh < 4
    or ply.FleshResources.guts  < 3 then
		        ply:EmitSound("garrysmod/ui_return.wav", 75, 90)
        return
    end

    ply.FleshResources.flesh = ply.FleshResources.flesh - 4
    ply.FleshResources.guts  = ply.FleshResources.guts  - 4

    local newHP = math.min(ply:Health() + 50, 200)
    ply:SetHealth(newHP)
		
        ply:EmitSound("physics/body/body_medium_break2.wav", 75, math.random(75,125))

    net.Start("Fleshcrafting_Update")
        net.WriteTable(ply.FleshResources)
    net.Send(ply)
end


function SWEP:SecondaryAttack()

    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if CurTime() < self.NextSecondaryUse then return end

    self.NextSecondaryUse = CurTime() + self.SecondaryCooldown
	
    ply.FleshResources = ply.FleshResources or {
        flesh = 0,
        brain = 0,
        bone  = 0,
        guts  = 0
    }

    if ply.FleshResources.brain < 2
    or ply.FleshResources.bone  < 3 then
		        ply:EmitSound("garrysmod/ui_return.wav", 75, 90)
        return
    end

    ply.FleshResources.brain = ply.FleshResources.brain - 2
    ply.FleshResources.bone  = ply.FleshResources.bone  - 2
	
    local newArmor = math.min(ply:Armor() + 25, 200)
    ply:SetArmor(newArmor)

        ply:EmitSound("physics/body/body_medium_break2.wav", 75, math.random(75,125))

    net.Start("Fleshcrafting_Update")
        net.WriteTable(ply.FleshResources)
    net.Send(ply)
end

end

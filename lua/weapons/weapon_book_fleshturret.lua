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
	["element_name111"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name55111", pos = Vector(-0.076, 0.094, 1.016), angle = Angle(126.792, 13.585, 169.811), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11515"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(144, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name55111"] = { type = "Model", model = "models/props_phx/gears/bevel90_24.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11515", pos = Vector(0.185, 0.049, 0.08), angle = Angle(0, 0, 0), size = Vector(0.125, 0.125, 0.125), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name111"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name55111", pos = Vector(-0.259, 0.373, 0.579), angle = Angle(107.534, 41.331, 128.315), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11515"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(144, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name55111"] = { type = "Model", model = "models/props_phx/gears/bevel90_24.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11515", pos = Vector(0.185, 0.049, 0.08), angle = Angle(0, 0, 0), size = Vector(0.125, 0.125, 0.125), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}






SWEP.Purpose 			= "Build a flesh structure in front of you. Flesh Sentry shoots hitscan teeth into enemies. Medium accuracy and low-medium damage."



SWEP.Base = "weapon_book_base_flesh"
SWEP.PrintName = "Book of Flesh Sentry"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Fleshcrafting"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.ManaCost = 0
SWEP.Cooldown = 0
SWEP.Duration = 25

SWEP.ManaCost = 0
SWEP.Cooldown = 15

local RESOURCE_COST = {
    flesh = 4,
    brain = 1,
    bone  = 3,
    guts  = 0
}
SWEP.ResourceCost = RESOURCE_COST
if SERVER then

util.AddNetworkString("Fleshcrafting_Update")

function SWEP:PrimaryAttack()
    if self:GetNextPrimaryFire() > CurTime() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    ply.FleshResources = ply.FleshResources or {
        flesh = 0,
        brain = 0,
        bone  = 0,
        guts  = 0
    }

    for res, cost in pairs(RESOURCE_COST) do
        if ply.FleshResources[res] < cost then
            ply:EmitSound("garrysmod/ui_return.wav", 75, 90)
            return
        end
    end

    for res, cost in pairs(RESOURCE_COST) do
        ply.FleshResources[res] = ply.FleshResources[res] - cost
    end

    net.Start("Fleshcrafting_Update")
        net.WriteTable(ply.FleshResources)
    net.Send(ply)

    local pos = ply:GetShootPos() + ply:GetForward() * 50 - Vector(0,0,45)

    local turret = ents.Create("ent_flesh_turret")
    if not IsValid(turret) then return end

    turret:SetPos(pos)
    turret:SetAngles(Angle(0, ply:EyeAngles().y, 0))
    turret:SetOwner(ply)
    turret:Spawn()

    ply:EmitSound("physics/flesh/flesh_bloody_break.wav", 75, 90)
	    ApplyBookEffect(ply, "fsc", "Flesh Sentry Cooldown", 15, Color(150, 0, 0))
timer.Simple(15,function()
    RemoveBookEffect(ply, "fsc")

end)
    self:SetNextPrimaryFire(CurTime() + self.Cooldown)
end

end
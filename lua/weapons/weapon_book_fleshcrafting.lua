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
	["element_name55"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11515", pos = Vector(0.113, -0.397, 0.652), angle = Angle(90, -36.226, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name55", pos = Vector(-0.551, 0.705, -0.887), angle = Angle(-153.96201, -92.83, 92.83), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name5511"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name551", pos = Vector(-0.446, -0.157, -0.265), angle = Angle(-126.792, 95.094, 22.642), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11515"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.29, -0.083), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(144, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name55"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11515", pos = Vector(0.113, -0.397, 0.652), angle = Angle(90, -36.226, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name55", pos = Vector(-0.551, 0.705, -0.887), angle = Angle(-153.96201, -92.83, 92.83), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name5511"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name551", pos = Vector(-0.446, -0.157, -0.265), angle = Angle(-126.792, 95.094, 22.642), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}






SWEP.Purpose 			= "Activate to receive ability to gather flesh resources from killed enemies with a random chance. Right Click to convert some of your health into flesh resources."



SWEP.Base = "weapon_book_base_flesh"
SWEP.PrintName = "Book of Flesh Harvest"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Fleshcrafting"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.ManaCost = 4
SWEP.Duration = 60
SWEP.Cooldown = 15
SWEP.NextUseTime = 0

SWEP.Primary.DefaultClip = 4
SWEP.SecondaryCooldown = 2
SWEP.NextSecondaryUse = 0

local RESOURCE_COST = {
    flesh = 0,
    brain = 0,
    bone  = 0,
    guts  = 0
}
SWEP.ResourceCost = RESOURCE_COST

if SERVER then

util.AddNetworkString("Fleshcrafting_Update")
local function FleshCrafting(ply)
    if math.random(1, 25) ~= 1 then return end
    if not IsValid(ply) then return end

    local fleshy = "77 68 65 6E 20 74 68 65 20 75 6E 64 65 61 64 20 63 72 6F 77 6E 20 68 75 6E 67 65 72 73 20 6F 6E 6C 79 20 74 68 65 20 72 6F 6F 74 73 20 6F 66 20 62"
	local crafty = "6C 75 65 20 77 61 74 65 72 20 66 72 75 69 74 20 61 63 63 65 70 74 20 69 74 73 20 62 6C 61 73 74 69 6E 67 20 6E 61 74 75 72 65"

    ply:PrintMessage(HUD_PRINTCONSOLE, fleshy)
	ply:PrintMessage(HUD_PRINTCONSOLE, crafty)

    ply:EmitSound("garrysmod/save_load1.wav", 100, 15)
    ply:ScreenFade(SCREENFADE.IN, Color(120,0,0,100), 0.4, 0)
end
local dropChances = {
    flesh = 85,
    brain = 65,
    bone  = 65,
    guts  = 85
}

local function GiveResource(ply, res)
    ply.FleshResources = ply.FleshResources or {
        flesh = 0,
        brain = 0,
        bone = 0,
        guts = 0
    }

    ply.FleshResources[res] = ply.FleshResources[res] + 1

    net.Start("Fleshcrafting_Update")
        net.WriteTable(ply.FleshResources)
    net.Send(ply)
end

function SWEP:PrimaryAttack()
    if not SERVER then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if CurTime() < self.NextUseTime then return end
	if GetConVar("lotb_mana_system"):GetBool() == true then
    if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then return end

    ply:RemoveAmmo(self.ManaCost, self.AmmoType)
	end
    self.NextUseTime = CurTime() + self.Cooldown

    ply:SetNWBool("FleshBuffActive", true)
		        ply:EmitSound("garrysmod/ui_return.wav", 75, 90)

    ApplyBookEffect(ply, "fleshcraft", "Flesh Harvest", self.Duration, Color(150,40,40))
    ApplyBookEffect(ply, "fleshkcd", "Flesh Harvest Cooldown", 15, Color(80,20,20))

 timer.Simple(15, function()
        RemoveBookEffect(ply, "fleshkcd")
    end)
        

    timer.Create("FleshBuffExpire_"..ply:SteamID64(), self.Duration, 1, function()
        if not IsValid(ply) then return end
        ply:SetNWBool("FleshBuffActive", false)
        RemoveBookEffect(ply, "fleshcraft")
    end)
	FleshCrafting(ply)
end

function SWEP:SecondaryAttack()

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if CurTime() < self.NextSecondaryUse then return end
		if GetConVar("lotb_mana_system"):GetBool() == true then

    if ply:GetAmmoCount(self.AmmoType) < 3 then return end
	end
    if ply:Health() <= 24 then return end 

    self.NextSecondaryUse = CurTime() + self.SecondaryCooldown
	if GetConVar("lotb_mana_system"):GetBool() == true then

    ply:RemoveAmmo(3, self.AmmoType)
end
    ply:SetHealth(ply:Health() - 24)

    for res, chance in pairs(dropChances) do
        if math.random(1,100) <= chance then
            GiveResource(ply, res)
        end
    end
		FleshCrafting(ply)
        ply:EmitSound("physics/body/body_medium_break2.wav", 75, math.random(75,125))
end


hook.Add("OnNPCKilled", "FleshcraftingDropsNPC", function(npc, attacker)
    if not IsValid(attacker) or not attacker:IsPlayer() then return end
    if not attacker:GetNWBool("FleshBuffActive", false) then return end

    for res, chance in pairs(dropChances) do
        if math.random(1,100) <= chance then
            GiveResource(attacker, res)
			        attacker:EmitSound("garrysmod/ui_return.wav", 75, 90)


        end
    end
end)

hook.Add("PlayerDeath", "FleshcraftingDropsPlayer", function(victim, inflictor, attacker)
    if not IsValid(attacker) or not attacker:IsPlayer() then return end
    if not attacker:GetNWBool("FleshBuffActive", false) then return end

    for res, chance in pairs(dropChances) do
        if math.random(1,100) <= chance then
            GiveResource(attacker, res)
			        attacker:EmitSound("garrysmod/ui_return.wav", 75, 90)


        end
    end
end)

end


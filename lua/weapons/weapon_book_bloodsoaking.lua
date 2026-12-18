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
	["element_name11515"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.29, -0.083), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(144, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name55111"] = { type = "Model", model = "models/props_lab/Cleaver.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11515", pos = Vector(-0.807, -1.334, 0.906), angle = Angle(0, 140.377, 90), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name55111", pos = Vector(-2.144, 0.25, -1.306), angle = Angle(-31.339, 38.205, -43.746), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name5511111"] = { type = "Model", model = "models/Items/HealthKit.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name551111", pos = Vector(-1.845, -0.241, 1.669), angle = Angle(-41.717, -15.242, -31.208), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11515"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.29, -0.083), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(144, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name55111"] = { type = "Model", model = "models/props_lab/Cleaver.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11515", pos = Vector(-0.807, -1.334, 0.906), angle = Angle(0, 140.377, 90), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name551111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name55111", pos = Vector(-2.144, 0.25, -1.306), angle = Angle(-31.339, 38.205, -43.746), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name5511111"] = { type = "Model", model = "models/Items/HealthKit.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name551111", pos = Vector(-1.845, -0.241, 1.669), angle = Angle(-41.717, -15.242, -31.208), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}




SWEP.Purpose 			= "'MANKIND IS DEAD. BLOOD IS FUEL. HELL IS FULL.' Activate to receive abiltiy to collect blood at the rate of 50% of damage dealt to enemies that are close enough."



SWEP.Base = "weapon_book_base_flesh"
SWEP.PrintName = "Book of Blood Soaking"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Fleshcrafting"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.ManaCost = 0
SWEP.Cooldown = 0
SWEP.Duration = 25

local RESOURCE_COST = {
    flesh = 2,
    brain = 4,
    bone  = 2,
    guts  = 4
}
SWEP.ResourceCost = RESOURCE_COST

if SERVER then

util.AddNetworkString("Fleshcrafting_Update")

function SWEP:PrimaryAttack()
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

    ply:EmitSound("physics/flesh/flesh_bloody_break.wav", 75, 90)

    local newEndTime = CurTime() + self.Duration
    ply.BloodHarvestEndTime = math.max(ply.BloodHarvestEndTime or 0, CurTime()) + self.Duration

    ApplyBookEffect(ply, "bloodsoaking", "Blood Soaking", self.Duration, Color(150, 0, 0))
	if not IsValid(ply.BloodAuraProp) then

    local aura = ents.Create("prop_physics")
    if not IsValid(aura) then return end

    aura:SetModel("models/hunter/misc/sphere075x075.mdl")
    aura:SetPos(ply:GetPos() + Vector(0,0,50))
    aura:SetAngles(Angle(0,0,0))
    aura:Spawn()

    aura:SetSolid(SOLID_NONE)
    aura:SetMoveType(MOVETYPE_NONE)
    aura:SetRenderMode(RENDERMODE_TRANSALPHA)
    aura:SetColor(Color(255, 0, 0, 125))
    aura:SetMaterial("models/XQM/LightLinesRed_tool")
    aura:SetModelScale(2, 0)

    aura:SetNWEntity("AuraOwner", ply)

    ply.BloodAuraProp = aura

    local pulse = 0

    timer.Create("BloodAuraTimer_" .. ply:SteamID64(), 0.03, 0, function()

        if not IsValid(aura) or not IsValid(ply) then return end

        pulse = pulse + 0.05

        local height = 60 + math.sin(pulse * 2) * 5
        aura:SetPos(ply:GetPos() + Vector(0,0,height))

        local scale = 2 + math.sin(pulse) * 0.1
        aura:SetModelScale(scale, 0)

    end)
end
    timer.Create("BloodHarvestTimer_" .. ply:SteamID64(), 0.5, 0, function()
        if not IsValid(ply) then return end
      if CurTime() >= ply.BloodHarvestEndTime then

    RemoveBookEffect(ply, "bloodsoaking")

    if IsValid(ply.BloodAuraProp) then
        ply.BloodAuraProp:Remove()
        ply.BloodAuraProp = nil
    end

    timer.Remove("BloodAuraTimer_" .. ply:SteamID64())
    timer.Remove("BloodHarvestTimer_" .. ply:SteamID64())

end
    end)
end


hook.Add("EntityTakeDamage", "BloodHarvest_Lifesteal", function(target, dmginfo)

    local attacker = dmginfo:GetAttacker()
    if not IsValid(attacker) or not attacker:IsPlayer() then return end
    if not attacker.BloodHarvestEndTime then return end
    if CurTime() >= attacker.BloodHarvestEndTime then return end

    if not (IsValid(target) and (target:IsNPC() or target:IsPlayer())) then return end
    if target == attacker then return end

    if attacker:GetPos():Distance(target:GetPos()) > 100 then return end

    local dmg = dmginfo:GetDamage()
    if dmg <= 0 then return end

    local heal = dmg * 0.5
    local newHP = math.min(attacker:Health() + heal, attacker:GetMaxHealth())

    attacker:SetHealth(newHP)
    attacker:EmitSound("physics/flesh/flesh_squishy_impact_soft1.wav", 65, 110)

end)

end
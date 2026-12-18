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
	["element_name55"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11515", pos = Vector(0.084, 0.04, 0.822), angle = Angle(90, -36.226, 0), size = Vector(0.2, 0.2, 0.2), color = Color(70, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props_lab/cornerunit_cloud", skin = 0, bodygroup = {} },
	["element_name55+"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11515", pos = Vector(0.161, 0.093, 0.447), angle = Angle(90, -36.226, 0), size = Vector(0.22, 0.22, 0.22), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/tprings_globe", skin = 0, bodygroup = {} },
	["element_name55111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name55+", pos = Vector(1.149, 0.005, 0.207), angle = Angle(26.431, -24.9, -141.575), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11515"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.29, -0.083), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(144, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name55"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11515", pos = Vector(0.084, 0.04, 0.822), angle = Angle(90, -36.226, 0), size = Vector(0.2, 0.2, 0.2), color = Color(70, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props_lab/cornerunit_cloud", skin = 0, bodygroup = {} },
	["element_name55+"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11515", pos = Vector(0.161, 0.093, 0.447), angle = Angle(90, -36.226, 0), size = Vector(0.22, 0.22, 0.22), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/tprings_globe", skin = 0, bodygroup = {} },
	["element_name55111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name55+", pos = Vector(1.149, 0.005, 0.207), angle = Angle(26.431, -24.9, -141.575), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}





SWEP.Purpose 			= "Activate to turn 4 flesh, 1 bone and 2 guts into flesh shield that orbits around you, blocks bullets and grants 55 health barrier."



SWEP.Base = "weapon_book_base_flesh"
SWEP.PrintName = "Book of Flesh Shield"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Fleshcrafting"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.ManaCost = 0
SWEP.Cooldown = 30
SWEP.Duration = 20
SWEP.NextUseTime = 0

local RESOURCE_COST = {
    flesh = 4,
    brain = 0,
    bone  = 1,
    guts  = 2
}
SWEP.ResourceCost = RESOURCE_COST


if SERVER then

util.AddNetworkString("Fleshcrafting_Update")


function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if CurTime() < self.NextUseTime then return end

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

    self.NextUseTime = CurTime() + self.Cooldown

    ply:EmitSound("physics/body/body_medium_break2.wav", 75, 90)
	    ApplyBookEffect(ply, "fleshield", "Flesh Shield", self.Duration, Color(150,40,40))
	    ApplyBookEffect(ply, "fleshieldcd", "Flesh Shield Cooldown", 30, Color(120,20,20))
	timer.Simple(30, function()
					        RemoveBookEffect(ply, "fleshieldcd")

	end)
    local shield = ents.Create("prop_physics")
    if not IsValid(shield) then return end
    shield:SetModel("models/hunter/misc/sphere075x075.mdl")
    shield:SetPos(ply:GetPos() + Vector(0,0,50))
    shield:SetAngles(Angle(0,0,0))
    shield:Spawn()
    shield:SetSolid(SOLID_NONE)
    shield:SetMoveType(MOVETYPE_NONE)
    shield:SetRenderMode(RENDERMODE_TRANSALPHA)
    shield:SetColor(Color(180,40,40,255))
	    shield:SetMaterial("models/flesh")

	
    shield:SetNWInt("ShieldHP", 55)
    shield:SetNWEntity("ShieldOwner", ply)

    ply.FleshShieldProp = shield

    local rot = 0
    timer.Create("FleshShieldTimer_"..ply:SteamID64(), 0.03, 0, function()
        if not IsValid(shield) or not IsValid(ply) then return end
        rot = rot + 5
        local offset = Vector(50 * math.cos(math.rad(rot)), 50 * math.sin(math.rad(rot)), 50)
        shield:SetPos(ply:GetPos() + offset)
    end)

    timer.Simple(self.Duration, function()
        if IsValid(shield) then shield:Remove() end
        timer.Remove("FleshShieldTimer_"..ply:SteamID64())
				        RemoveBookEffect(ply, "fleshield")

    end)
end

hook.Add("EntityTakeDamage", "FleshShieldPropAbsorb", function(target, dmginfo)
    local attacker = dmginfo:GetAttacker()
    if not IsValid(target) or not target:IsPlayer() then return end
    local shield = target.FleshShieldProp
    if not IsValid(shield) then return end

    local shieldHP = shield:GetNWInt("ShieldHP", 0)
    if shieldHP <= 0 then return end

    local dmg = dmginfo:GetDamage()

    if dmg >= shieldHP then
        dmginfo:SetDamage(dmg - shieldHP)
        shield:Remove()
        target.FleshShieldProp = nil
        target:EmitSound("physics/flesh/flesh_squishy_impact_hard1.wav")
				        RemoveBookEffect(target, "fleshield")

    else
        dmginfo:SetDamage(0)
        shield:SetNWInt("ShieldHP", shieldHP - dmg)
        target:EmitSound("physics/flesh/flesh_squishy_impact_soft1.wav")
    end
end)
end
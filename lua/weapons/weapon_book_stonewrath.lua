if SERVER then
    AddCSLuaFile()
    include("weapon_book_base.lua")
end
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props/CS_militia/militiarock05.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(1, -0.7, 1), angle = Angle(90, 54.34, 0), size = Vector(0.05, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props/CS_militia/militiarock05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(1, -0.7, 1), angle = Angle(90, 54.34, 0), size = Vector(0.05, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}





SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Stonewrath"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to turn into stone for 10 seconds, While petrified you can't move, yet you accumulate all  damage you receive. After petrification ends you get healed for 75% of received damage. 5 seconds cooldown after petrification end."
SWEP.SubCategory = "Combat"
SWEP.ManaCost = 8
SWEP.Primary.DefaultClip 	= 8
SWEP.Cooldown = 15 
SWEP.NextPrimaryFire = 0
SWEP.FreezeDuration = 10 
SWEP.Primary.TakeAmmo = 8
SWEP.HealthCost = 25 
if SERVER then
    util.AddNetworkString("BookFreeze_Update")
end

if CLIENT then
    local FreezeData = {}

    net.Receive("BookFreeze_Update", function()
        local ply = net.ReadEntity()
        if not IsValid(ply) then return end
        FreezeData[ply:EntIndex()] = {
            startTime = net.ReadFloat(),
            damage = net.ReadFloat()
        }
    end)

    hook.Add("HUDPaint", "BookFreeze_HUD", function()
        local ply = LocalPlayer()
        local data = FreezeData[ply:EntIndex()]
        if not data or data.startTime == 0 then return end

        local duration = 10
        local remaining = math.max(0, data.startTime + duration - CurTime())
        local percent = remaining / duration

        surface.SetDrawColor(0, 0, 0, 150)
        surface.DrawRect(50, ScrH() - 250, 200, 25)

        surface.SetDrawColor(0, 150, 255, 200)
        surface.DrawRect(50, ScrH() - 250, 200 * percent, 25)

        draw.SimpleText("Petrified! Damage Tanked: "..math.Round(data.damage),
            "DermaDefault", 150, ScrH() - 262, Color(255,255,255), TEXT_ALIGN_CENTER)
    end)
end

function SWEP:ApplyBookAbilityEffect(ply)
    if not SERVER or not IsValid(ply) then return end

	if GetConVar("lotb_mana_system"):GetBool() == true then
    if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then
 
        return
    end
end
    if CurTime() < (self.NextPrimaryFire or 0) then
      
        return
	
    end

	if GetConVar("lotb_mana_system"):GetBool() == true then
    ply:RemoveAmmo(self.ManaCost, self.AmmoType)
	end
    self.NextPrimaryFire = CurTime() + self.Cooldown

    ApplyBookEffect(ply, "stone", "Petrified", self.FreezeDuration, Color(66, 66, 66, 255))
    ply.FreezeDamageTaken = 0
    ply.FreezeStartTime = CurTime()
	ply:SetMaterial("phoenix_storms/plastic")
	ply:SetColor(Color(58,58,58))
    ply:Lock()
    ply:SetMoveType(MOVETYPE_NONE)
    ply:EmitSound("physics/concrete/boulder_impact_hard4.wav", 75, 100)

    net.Start("BookFreeze_Update")
        net.WriteEntity(ply)
        net.WriteFloat(ply.FreezeStartTime)
        net.WriteFloat(ply.FreezeDamageTaken)
    net.Broadcast()

    hook.Add("EntityTakeDamage", "BookFreeze_Absorb_" .. ply:SteamID(), function(target, dmginfo)
        if target == ply then
            ply.FreezeDamageTaken = ply.FreezeDamageTaken + dmginfo:GetDamage()
            dmginfo:SetDamage(0)

            net.Start("BookFreeze_Update")
                net.WriteEntity(ply)
                net.WriteFloat(ply.FreezeStartTime)
                net.WriteFloat(ply.FreezeDamageTaken)
            net.Broadcast()
        end
    end)

    timer.Create("BookFreezeEffect_"..ply:SteamID64(), self.FreezeDuration, 1, function()
        if not IsValid(ply) then return end

        ply:UnLock()
        ply:SetMoveType(MOVETYPE_WALK)
        RemoveBookEffect(ply, "stone")
        local heal = ply.FreezeDamageTaken * 0.75
	--	local maxHP = ply:Get
      --  ply:SetHealth(ply:Health() + heal)
		    ply:SetHealth(math.min(ply:GetMaxHealth()*2, ply:Health() + heal))

		ply:SetMaterial("")
	ply:SetColor(Color(255,255,255))
        ApplyBookEffect(ply, "stone1", "Stonewrath Cooldown", 5, Color(14, 14, 14,255))
        hook.Remove("EntityTakeDamage", "BookFreeze_Absorb_" .. ply:SteamID())

        net.Start("BookFreeze_Update")
            net.WriteEntity(ply)
            net.WriteFloat(0)
            net.WriteFloat(0)
        net.Broadcast()
    end)
end

function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
	if ply:Health() <= self.HealthCost then return end
    self:ApplyBookAbilityEffect(ply)
	  ply:SetHealth(ply:Health() - self.HealthCost)	
    timer.Simple(self.Cooldown, function()
        if not IsValid(ply) then return end
        RemoveBookEffect(ply, "stone1")
    end)
end
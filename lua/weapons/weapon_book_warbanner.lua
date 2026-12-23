if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Val'Anyr' Warhammer"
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
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(5.749, 2.156, -16.886), angle = Angle(32.335, -17.246, -58.204) },
	["ValveBiped.Bip01_L_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(-0.359, -4.671, 7.186), angle = Angle(-8.623, -2.156, 2.156) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(6.108, 7.186, 8.623), angle = Angle(10.778, 28.024, 75.449) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(-1.72, 0, 0.16)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name111111"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.385, -0.795, -7.587), angle = Angle(17.737, 71.639, 91.516), size = Vector(1, 3, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1111111"] = { type = "Model", model = "models/props_c17/cashregister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111", pos = Vector(-2, 18, -10), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/concrete3", skin = 0, bodygroup = {} },
	["element_name1111111+"] = { type = "Model", model = "models/props_c17/cashregister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111", pos = Vector(1, 18, 10), angle = Angle(0, 180, 180), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/concrete3", skin = 0, bodygroup = {} },
	["element_name11111111"] = { type = "Model", model = "models/props_c17/canister_propane01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111", pos = Vector(0, 10, 0), angle = Angle(0, 0, 90), size = Vector(0.3, 0.3, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/concrete3", skin = 0, bodygroup = {} },
	["element_name111111111"] = { type = "Model", model = "models/props_c17/canister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111", pos = Vector(0, 5, 0), angle = Angle(0, 0, -90), size = Vector(0.6, 0.6, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/black_brushes", skin = 0, bodygroup = {} },
	["element_name1111111111"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111", pos = Vector(-0.592, 23.189, 0.297), angle = Angle(0, -90, 0), size = Vector(0.05, 0.15, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/black_chrome", skin = 0, bodygroup = {} },
	["element_name11111111111"] = { type = "Model", model = "models/Mechanics/gears2/pinion_20t3.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111111", pos = Vector(1.5, 0, 27), angle = Angle(0, 90, -90), size = Vector(0.15, 0.3, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111111111+"] = { type = "Model", model = "models/Mechanics/gears2/pinion_20t3.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111111", pos = Vector(1.5, 0, -7), angle = Angle(0, 90, 90), size = Vector(0.15, 0.3, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111111111111"] = { type = "Model", model = "models/props_junk/TrashDumpster02.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111", pos = Vector(0, 18, 0), angle = Angle(90, 0, 90), size = Vector(0.15, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/car_tire", skin = 0, bodygroup = {} },
	["element_name111111111111111"] = { type = "Model", model = "models/props_doors/door03_slotted_left.mdl", bone = "ValveBiped.Bip01_L_Forearm", rel = "", pos = Vector(-2.632, 0.431, 4.06), angle = Angle(-91.987, 54.197, 130.535), size = Vector(0.25, 0.25, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/metalbox2", skin = 0, bodygroup = {} },
	["element_name1111111111111111"] = { type = "Model", model = "models/props_docks/dock01_cleat01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111111111111", pos = Vector(0.167, -5.658, 1.782), angle = Angle(0, 90, 90), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1111111111111111+"] = { type = "Model", model = "models/props_docks/dock01_cleat01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111111111111", pos = Vector(-0.226, -5.69, -3.247), angle = Angle(0, 90, 90), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111111111111111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111111111111", pos = Vector(-0.402, -5.483, 0.061), angle = Angle(0, 180, 0), size = Vector(0.1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["SH"] = { type = "Model", model = "models/props_vehicles/carparts_tire01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111111111111", pos = Vector(-0.656, -6.243, 0.613), angle = Angle(-5.686, 87.083, -2.301), size = Vector(0.6, 0.6, 0.6), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/de_inferno/woodfloor008a", skin = 0, bodygroup = {} },
	["SH11"] = { type = "Model", model = "models/hunter/misc/cone4x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "SH", pos = Vector(0.126, -2.974, 0.298), angle = Angle(0, 0, -90), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/pipeset_metal02", skin = 0, bodygroup = {} },
	["SH111"] = { type = "Model", model = "models/props_wasteland/prison_toiletchunk01m.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111111111111", pos = Vector(0.307, -6.796, -2.634), angle = Angle(147.17, 92.83, 20.377), size = Vector(0.7, 0.7, 0.7), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props_junk/harpoon002a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(32.635, 21.558, 2.238), angle = Angle(-0.032, -28.993, 31.838), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1COLOR"] = { type = "Model", model = "models/props_c17/FurnitureShelf001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-40.694, 6.064, -4.8), angle = Angle(-1.23, 91.804, 90), size = Vector(0.25, 0.25, 0.25), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1+COLOR"] = { type = "Model", model = "models/props_c17/FurnitureShelf001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-40.924, 2.798, -4.402), angle = Angle(-2.87, -86.318, 88.468), size = Vector(0.25, 0.25, 0.25), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(35.009, -0.39, 0.084), angle = Angle(0, 0, 90), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111COLOR"] = { type = "Model", model = "models/props_c17/FurnitureMattress001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-20.396, 0.198, -1.073), angle = Angle(0, 0, 0), size = Vector(0.75, 0.75, 0.25), color = Color(255, 49, 49, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/mat/mat_phx_metallic", skin = 0, bodygroup = {} },
	["element_name111+COLOR"] = { type = "Model", model = "models/props_c17/FurnitureMattress001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-20.396, 0.198, 2), angle = Angle(0, 0, 0), size = Vector(0.75, 0.75, 0.25), color = Color(255, 49, 49, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/mat/mat_phx_metallic", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111COLOR", pos = Vector(0.002, -0.674, -1.171), angle = Angle(88.494, -43.797, 24.906), size = Vector(0.1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1111+"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111COLOR", pos = Vector(0.002, -0.674, 4), angle = Angle(90.883, -42.928, 22.649), size = Vector(0.1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111COLOR", pos = Vector(1.005, -0.25, -1.338), angle = Angle(-90.02, 0, 0), size = Vector(0.1, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111COLOR", pos = Vector(0.006, 0.342, 4.258), angle = Angle(90.566, 180, -4.528), size = Vector(0.1, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111111"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.485, 1.833, -11.437), angle = Angle(-0.449, 83.629, 81.038), size = Vector(1, 3, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1111111"] = { type = "Model", model = "models/props_c17/cashregister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111", pos = Vector(-2, 18, -10), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/concrete3", skin = 0, bodygroup = {} },
	["element_name1111111+"] = { type = "Model", model = "models/props_c17/cashregister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111", pos = Vector(1, 18, 10), angle = Angle(0, 180, 180), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/concrete3", skin = 0, bodygroup = {} },
	["element_name11111111"] = { type = "Model", model = "models/props_c17/canister_propane01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111", pos = Vector(0, 10, 0), angle = Angle(0, 0, 90), size = Vector(0.3, 0.3, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/concrete3", skin = 0, bodygroup = {} },
	["element_name111111111"] = { type = "Model", model = "models/props_c17/canister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111", pos = Vector(0, 5, 0), angle = Angle(0, 0, -90), size = Vector(0.6, 0.6, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/black_brushes", skin = 0, bodygroup = {} },
	["element_name1111111111"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111", pos = Vector(-0.592, 23.189, 0.297), angle = Angle(0, -90, 0), size = Vector(0.05, 0.15, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/black_chrome", skin = 0, bodygroup = {} },
	["element_name11111111111"] = { type = "Model", model = "models/Mechanics/gears2/pinion_20t3.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111111", pos = Vector(1.5, 0, 27), angle = Angle(0, 90, -90), size = Vector(0.15, 0.3, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111111111+"] = { type = "Model", model = "models/Mechanics/gears2/pinion_20t3.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1111111", pos = Vector(1.5, 0, -7), angle = Angle(0, 90, 90), size = Vector(0.15, 0.3, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111111111111"] = { type = "Model", model = "models/props_junk/TrashDumpster02.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111", pos = Vector(0, 18, 0), angle = Angle(90, 0, 90), size = Vector(0.15, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/car_tire", skin = 0, bodygroup = {} },
	["element_name11111111111111"] = { type = "Model", model = "models/props_docks/channelmarker_gib01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111111", pos = Vector(-0.1, -12.566, -0.171), angle = Angle(0, 0, 90), size = Vector(0.3, 0.3, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111111111111111"] = { type = "Model", model = "models/props_doors/door03_slotted_left.mdl", bone = "ValveBiped.Bip01_L_Forearm", rel = "", pos = Vector(-1.828, 2.228, -3.338), angle = Angle(-36.226, -61.132, 24.906), size = Vector(0.25, 0.25, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/metalbox2", skin = 0, bodygroup = {} },
	["element_name1116363"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "SH11", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.6, 0.6, 0.6), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}





SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = false

SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"
SWEP.Purpose      = "Legendary Warhammer that was used by most righteous human paladins. It contains holy power that can support teammates and the wielder of Val'Anyr. This weapon also comes with a combat gear that includes stout shield and war banner."
SWEP.Instructions = "Hold LMB - Charge up Smash, Release LMB - Smash, RMB - Active AOE Banner Power, RMB while holding LMB - Block, R - Change Banner, E - Tag Ally. Only allies get buffs from banner aura. Smash has light attacks and charged attacks. Passive 20% chance to reduce any damage to 4. Has Passive AOE Banner Power. Block reduces all damage to 2. Banner Powers - Red Vitality - passive: 3 health regeneration, active: health can't go below 1; Blue Perseverance - passive: 25% DMG Resistance, active: 50% DMG reflection; Green Vigour - passive: 25% Move Speed boost, active: missing health to armor + 33% DMG boost."

SWEP.ChargeTimeMax = 2.5
SWEP.MinDamage = 21
SWEP.MaxDamage = 42
SWEP.SlashRange = 80
SWEP.SlashAngle = math.cos(math.rad(30))
SWEP.NoBlockUntil = 0
SWEP.ViewModelFOV_Default = 70
SWEP.ViewModelFOV_Charged = 50

SWEP.Idle = 0
SWEP.IdleTimer = CurTime()

function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end
    
    local ply = self:GetOwner()
    if not IsValid(ply) then return end


    if not self.IsCharging then
        self.IsCharging = true
        self.ChargeStart = CurTime()

        ply:EmitSound("physics/plaster/drywall_impact_soft3.wav", 100, 50)
    end
end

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
				                        ply:ViewPunch(Angle(math.Rand(-20,20), math.Rand(-20,20), math.Rand(-20,20)))

 ply:SetAnimation(PLAYER_ATTACK1)
     self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
	 self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
  ply:EmitSound("weapons/Deathknight_Froststrike1.ogg", 100, 100 - frac * 30)

        if SERVER then
            self:DoChargedSlash(damage)
		
        end

        self.ViewModelFOV = self.ViewModelFOV_Default

        self.LMB_HoldStart = nil
        self:SetNextPrimaryFire(CurTime() + 1.3)
		self.S1 = 0
self.S2 = 0
self.S3 = 0
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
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



function SWEP:DoChargedSlash(damage)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self.ViewModelFOV = self.ViewModelFOV_Default
    self.S1, self.S2, self.S3 = 0, 0, 0

    -- единый удар через базу: бьёт игроков, NPC, NextBot, крипов, турели, энтити
    self:ApplyHullHit(
    self.SlashRange, self.SlashAngle, damage, 800 + damage * 10,
    function(ent, dir, actualDamage)
        ent:EmitSound("physics/concrete/boulder_impact_hard3.wav", 100, 100)
        if ent:IsPlayer() then
            ent:ViewPunch(Angle(math.Rand(-45,45), math.Rand(-45,45), math.Rand(-45,45)))
        end
    end,
    true  -- bulletFx: эффект раны
)

end
SWEP.BannerRadius = 150

SWEP.NextBannerSwitch = 0

SWEP.BannerCooldown = 3

function SWEP:Reload()


    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end
	self.NoBlockUntil = CurTime() + 0.25
    self.LMB_HoldStart = nil
    self.IsCharging = false
    self.ViewModelFOV = self.ViewModelFOV_Default

    if CurTime() < self.NextBannerSwitch then return end

    self.NextBannerSwitch = CurTime() + self.BannerCooldown

    local mode = self:GetBannerMode() + 1
if mode > 3 then mode = 1 end

self:SetBannerMode(mode)
	ApplyBookEffect(ply, "bannercd", "Banner Switch Cooldown", 3, Color(111,111,111,255))
			timer.Simple(2.9,function()
						RemoveBookEffect(ply, "bannercd")

			end)
    local ply = self:GetOwner()
local mode = self:GetBannerMode()

if mode == 1 then
        ply:EmitSound("friends/friend_join.wav",70,80)
    elseif mode == 2 then
        ply:EmitSound("friends/friend_join.wav",70,110)
    elseif mode == 3 then
        ply:EmitSound("friends/friend_join.wav",70,140)
    end

end

--  ауры

if SERVER then

timer.Create("BannerHammer_Aura",1,0,function()

    for _,ply in ipairs(player.GetAll()) do

  if ply._BookDotaBannerSpeedActive then
    if EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier then
        EQUIPMENT.SetExternalSpeedMultiplier(ply, "book_warbanner_vigour", nil)
    end
    ply._BookDotaBannerSpeedActive = nil
  end

  if ply.BannerSpeedBuff then
    ply:SetWalkSpeed(ply.BannerBaseWalk or 200)
    ply:SetRunSpeed(ply.BannerBaseRun or 400)
    ply.BannerSpeedBuff = false
  end

    end

    for _,ply in ipairs(player.GetAll()) do

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) then continue end
        if wep:GetClass() ~= "weapon_book_warbanner" then continue end

        local mode = wep:GetBannerMode()
        local radius = wep.BannerRadius

      for _,ent in ipairs(wep:GetBuffTargets()) do
    if not (ent:IsPlayer() or ent:IsNPC()) then continue end

            if not IsValid(ent) then continue end

            -- HEAL

            if mode == 1 then

                if ent:IsPlayer() or ent:IsNPC() then
					if ent:Health() <= 100 then
                    local newHP = math.min(ent:Health()+3,ent:GetMaxHealth())
                    ent:SetHealth(newHP)
end
                end

            end

            -- SPEED

            if mode == 3 then

        if ent:IsPlayer() then

    if EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier then
        EQUIPMENT.SetExternalSpeedMultiplier(ent, "book_warbanner_vigour", 1.25)
        ent._BookDotaBannerSpeedActive = true
    else
        if not ent.BannerBaseWalk then
            ent.BannerBaseWalk = ent:GetWalkSpeed()
            ent.BannerBaseRun = ent:GetRunSpeed()
        end

        ent:SetWalkSpeed(ent.BannerBaseWalk * 1.25)
        ent:SetRunSpeed(ent.BannerBaseRun * 1.25)

        ent.BannerSpeedBuff = true
    end
end

            end

        end

    end

end)

end


-- Damage reduction

hook.Add("EntityTakeDamage","BannerHammer_DR",function(ent,dmg)

    if not ent:IsPlayer() then return end

    for _,ply in ipairs(player.GetAll()) do

        local wep = ply:GetActiveWeapon()

        if not IsValid(wep) then continue end
        if wep:GetClass() ~= "weapon_book_warbanner" then continue end
        if wep:GetBannerMode() ~= 2 then continue end

        if ply:GetPos():Distance(ent:GetPos()) <= wep.BannerRadius then

            dmg:ScaleDamage(0.75)

        end

    end

end)

if CLIENT then
    local PresenceColors = {
        [1] = Color(232,64,67),
        [2] = Color(76,177,195),
        [3] = Color(29,243,43)
    }

    hook.Add("Think", "SCK_ApplyPresenceColor_AllPlayersCDD", function()

        for _, ply in ipairs(player.GetAll()) do
            if not IsValid(ply) then continue end

            local wep = ply:GetActiveWeapon()
            if not IsValid(wep) then continue end
            if wep:GetClass() ~= "weapon_book_warbanner" then continue end

            local col = PresenceColors[wep:GetBannerMode()]
            if not col then continue end

            for name, el in pairs(wep.WElements or {}) do

                if string.find(name, "COLOR") then

                    el.color = col

                    if IsValid(el.modelEnt) then
                        el.modelEnt:SetColor(col)
                        el.modelEnt:SetRenderMode(RENDERMODE_TRANSCOLOR)
                    end

                end

            end

        end

    end)
end

function SWEP:SetupDataTables()
    self:NetworkVar("Int", 0, "BannerMode")
end

SWEP.AbilityRadius = 150
SWEP.AbilityDuration = 6
SWEP.AbilityCooldown = 18
SWEP.NextAbilityUse = 0

SWEP.BlockDuration = 0.5
SWEP.BlockCooldown = 2
SWEP.NextBlock = 0

function SWEP:SecondaryAttack()

    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

 local isHoldingLMB = ply:KeyDown(IN_ATTACK)

    if isHoldingLMB then
    self:StartShieldBlock()
    return
end

    if CurTime() < self.NextAbilityUse then return end

    self.NextAbilityUse = CurTime() + self.AbilityCooldown

    local mode = self:GetBannerMode()

    ply:EmitSound("beams/beamstart5.wav", 100, 150)
ApplyBookEffect(ply, "banab", "Banner Ability", 6, Color(200,200,200,255))
			timer.Simple(6,function()
						RemoveBookEffect(ply, "banab")
					ApplyBookEffect(ply, "banabcd", "Banner Ability Cooldown", 12, Color(150,150,150,255))
timer.Simple(12,function()
						RemoveBookEffect(ply, "banabcd")

end)
			end)
    if SERVER then
        self:ActivateBannerAbility(mode)
    end

end

function SWEP:StartShieldBlock()

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if CurTime() < self.NextBlock then return end
    self.NextBlock = CurTime() + self.BlockCooldown

    ply.BannerShieldBlock = true

    ply:EmitSound("physics/metal/metal_box_impact_bullet1.wav",75,120)
self:SendWeaponAnim(ACT_VM_MISSCENTER)
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
	ApplyBookEffect(ply, "shield", "BLOCK!", 0.5, Color(55,200,200,255))
			timer.Simple(2,function()
					RemoveBookEffect(ply, "shieldCD")	

			end)
    self.LMB_HoldStart = nil
    self.ViewModelFOV = self.ViewModelFOV_Default

    timer.Simple(self.BlockDuration,function()

        if not IsValid(ply) then return end
        ply.BannerShieldBlock = nil
		RemoveBookEffect(ply, "shield")
		ApplyBookEffect(ply, "shieldCD", "Block Cooldown", 1.5, Color(55,100,100,255))
    end)

end

hook.Add("EntityTakeDamage","BannerHammer_ShieldBlock",function(ent,dmg)

    if not ent:IsPlayer() then return end
    if not ent.BannerShieldBlock then return end

    ent:EmitSound("physics/metal/metal_computer_impact_bullet2.wav",100,100)
			                        ent:ViewPunch(Angle(math.Rand(-5,5), math.Rand(-5,5), math.Rand(-5,5)))

    dmg:SetDamage(2)

end)


function SWEP:ActivateBannerAbility(mode)

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local affected = {}

   for _,ent in ipairs(self:GetBuffTargets()) do

        if not (ent:IsPlayer() or ent:IsNPC()) then continue end

        affected[ent] = true

        if mode == 1 then
            ent.BannerImmortal = true
        end

        if mode == 2 then
            ent.BannerReflect = true
        end

        if mode == 3 then

            local bonusArmor = math.max(0, 100 - ent:Health())
			if ent:IsPlayer() then
            ent:SetArmor(ent:Armor() + bonusArmor)
end
            ent.BannerDamageBuff = true

        end

    end

    timer.Simple(self.AbilityDuration,function()

        for ent,_ in pairs(affected) do
            if not IsValid(ent) then continue end

            ent.BannerImmortal = nil
            ent.BannerReflect = nil
            ent.BannerDamageBuff = nil

        end

    end)

end

hook.Add("EntityTakeDamage","BannerHammer_Immortal",function(ent,dmg)

    if not (ent:IsPlayer() or ent:IsNPC()) then return end
    if not ent.BannerImmortal then return end

    local attacker = dmg:GetAttacker()

    for _,ply in ipairs(player.GetAll()) do

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) then continue end
        if wep:GetClass() ~= "weapon_book_warbanner" then continue end


    end

    local newHP = ent:Health() - dmg:GetDamage()

    if newHP < 1 then

        dmg:SetDamage(ent:Health() - 1)

    end

end)

hook.Add("EntityTakeDamage","BannerHammer_Reflect",function(ent,dmg)

    if not ent.BannerReflect then return end

    local attacker = dmg:GetAttacker()
    if not IsValid(attacker) then return end
    if not (attacker:IsPlayer() or attacker:IsNPC()) then return end

    if bit.band(dmg:GetDamageType(), DMG_DISSOLVE) ~= 0 then return end

    for _,ply in ipairs(player.GetAll()) do

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) then continue end
        if wep:GetClass() ~= "weapon_book_warbanner" then continue end


    end

    local reflect = dmg:GetDamage() * 0.5

    local dmginfo = DamageInfo()
    dmginfo:SetDamage(reflect)
    dmginfo:SetAttacker(ent)
    dmginfo:SetInflictor(ent)

    dmginfo:SetDamageType(DMG_GENERIC + DMG_DISSOLVE)
    if LOTB_SetDamageType then LOTB_SetDamageType(dmginfo, LOTB_DAMAGE_TYPES.MAGICAL) end

    attacker:TakeDamageInfo(dmginfo)

end)

hook.Add("EntityTakeDamage","BannerHammer_DamageBuff",function(ent,dmg)

    local attacker = dmg:GetAttacker()

    if not IsValid(attacker) then return end
    if not attacker.BannerDamageBuff then return end

    dmg:ScaleDamage(1.35)

end)
SWEP.PassiveBlockChance = 0.2
SWEP.PassiveBlockDamage = 4

hook.Add("EntityTakeDamage","BannerHammer_PassiveBlock",function(ent,dmg)

    if not ent:IsPlayer() then return end

    local wep = ent:GetActiveWeapon()
    if not IsValid(wep) then return end
    if wep:GetClass() ~= "weapon_book_warbanner" then return end

    if math.random() > wep.PassiveBlockChance then return end

    dmg:SetDamage(wep.PassiveBlockDamage)

    ent:EmitSound("physics/metal/metal_computer_impact_bullet2.wav",100,100)
				                        ent:ViewPunch(Angle(math.Rand(-5,5), math.Rand(-5,5), math.Rand(-5,5)))


end)

function SWEP:Initialize()
	self.LastLMBTime = -math.huge
    self:SetHoldType("melee2")
	self.Idle = 0
self.IdleTimer = CurTime() + 1
if SERVER then
        self:SetBannerMode(1)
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
if CLIENT then
    local modeIcons = {
        [1] = Material("icon16/heart.png"),
        [2] = Material("icon16/shield.png"),
        [3] = Material("icon16/bomb.png")
    }

    hook.Add("HUDPaint", "WarBanner_ModeHUD", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) then return end
        if wep:GetClass() ~= "weapon_book_warbanner" then return end

        local mode = wep:GetBannerMode()
        local mat = modeIcons[mode]
        if not mat then return end

        local size = 64
        local x = ScrW() - 100
        local y = ScrH() - 100

        surface.SetMaterial(mat)
        surface.SetDrawColor(255, 255, 255, 255)
        surface.DrawTexturedRect(x, y, size, size)
    end)
end

if CLIENT then
    hook.Add("PostDrawTranslucentRenderables", "WarBanner_AuraRing_AllPlayers", function()
        local lp = LocalPlayer()
        if not IsValid(lp) then return end

        for _, ply in ipairs(player.GetAll()) do
            if not IsValid(ply) then continue end

            if ply:GetPos():DistToSqr(lp:GetPos()) > (1500 * 1500) then continue end

            local wep = ply:GetActiveWeapon()
            if not IsValid(wep) then continue end
            if wep:GetClass() ~= "weapon_book_warbanner" then continue end

            local radius = wep.BannerRadius or 150
            local pos = ply:GetPos()
            pos.z = pos.z + 5

            local tr = util.TraceLine({
                start = EyePos(),
                endpos = pos,
                filter = lp,
                mask = MASK_VISIBLE_AND_NPCS
            })

            if tr.Hit and tr.Entity ~= ply then continue end

            local mode = wep:GetBannerMode()

            local col = Color(255,255,255,80)
            if mode == 1 then
                col = Color(232, 64, 67, 80)
            elseif mode == 2 then
                col = Color(76, 177, 195, 80)
            elseif mode == 3 then
                col = Color(29, 243, 43, 80)
            end

            render.SetColorMaterial()
            render.DrawWireframeSphere(pos, radius, 24, 24, col, false)
        end
    end)
end

hook.Add("KeyPress","WarBanner_MarkTarget",function(ply,key)

    if key ~= IN_USE then return end

    local wep = ply:GetActiveWeapon()

    if not IsValid(wep) then return end
    if wep:GetClass() ~= "weapon_book_warbanner" then return end

    local tr = ply:GetEyeTrace()
    local ent = tr.Entity

    if not IsValid(ent) then return end
    if not (ent:IsPlayer() or ent:IsNPC()) then return end
    if ent == ply then return end

    wep.MarkedTargets = wep.MarkedTargets or {}

    if wep.MarkedTargets[ent] then
        wep.MarkedTargets[ent] = nil
        ply:EmitSound("buttons/button10.wav")
    else
        wep.MarkedTargets[ent] = true
        ply:EmitSound("buttons/button14.wav")
    end

end)

function SWEP:GetMarkedTargets()

    self.MarkedTargets = self.MarkedTargets or {}

    local result = {}

    for ent,_ in pairs(self.MarkedTargets) do

        if IsValid(ent) then
            table.insert(result,ent)
        else
            self.MarkedTargets[ent] = nil
        end

    end

    return result
end

if CLIENT then

hook.Add("PreDrawHalos","WarBanner_MarkedHalos",function()

    local ply = LocalPlayer()

    local wep = ply:GetActiveWeapon()

    if not IsValid(wep) then return end
    if wep:GetClass() ~= "weapon_book_warbanner" then return end

    local targets = wep:GetBuffTargets()

    halo.Add(
        targets,
        Color(0,255,100),
        2,2,1,
        true,
        true
    )

end)

end

function SWEP:GetBuffTargets()

    local targets = self:GetMarkedTargets()

    local owner = self:GetOwner()

    if IsValid(owner) then
        local found = false

        for _, ent in ipairs(targets) do
            if ent == owner then
                found = true
                break
            end
        end

        if not found then
            table.insert(targets, owner)
        end
    end

    return targets
end
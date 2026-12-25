AddCSLuaFile()

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(125, 255, 105, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name66"] = { type = "Model", model = "models/props_lab/cactus.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name6666"] = { type = "Model", model = "models/props_junk/Wheebarrow01a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name66", pos = Vector(-1, 0, 3), angle = Angle(-2.264, 95.094, 99.623), size = Vector(0.07, 0.07, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(6.283, 12.977, -1.27), angle = Angle(119.021, 176.883, 28.089), size = Vector(0, 0, 0), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(125, 255, 105, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name66"] = { type = "Model", model = "models/props_lab/cactus.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 1), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name6666"] = { type = "Model", model = "models/props_junk/Wheebarrow01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name66", pos = Vector(-2, 0, 0), angle = Angle(-2.264, 95.094, 99.623), size = Vector(0.07, 0.07, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}



SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Earthmover"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to dive into earth - become freezed in it for 3 seconds while regenerating armor and health. Then, get back to surface and receive speed boost for 2 seconds. Has a 5.5 seconds cooldown."

SWEP.SubCategory = "Agility"
SWEP.ReadSound = "ambient/machines/thumper_hit.wav"
SWEP.DiveDuration = 1      
SWEP.UndergroundDuration = 3 
SWEP.SpeedBonusDuration = 2
SWEP.SpeedMultiplier = 2
SWEP.ManaCost = 4
SWEP.Primary.DefaultClip 	= 4

SWEP.Cooldown = 5.5
SWEP.NextUseTime = 0


function SWEP:PrimaryAttack()
    if not SERVER then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if CurTime() < (self.NextUseTime or 0) then
        return
    end
    if GetConVar("lotb_mana_system"):GetBool() == true then

    if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then
        return
    end
end
    self:ApplyBookAbilityEffect(ply)
end




function SWEP:ApplyBookAbilityEffect(ply)
    if not IsValid(ply) then return end
	if ply.BookBurrow then return end	
    if CurTime() < (self.NextUseTime or 0) then return end
	    if GetConVar("lotb_mana_system"):GetBool() == true then

    if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then return end

    ply:RemoveAmmo(self.ManaCost, self.AmmoType)
end
    self.NextUseTime = CurTime() + self.Cooldown

  

    timer.Simple(self.Cooldown, function()
        if IsValid(ply) then
            RemoveBookEffect(ply, "earthcd")
        end
    end)
	
	
	
	
    ply:EmitSound(self.ReadSound, 75, 100)
	ApplyBookEffect(ply, "earth1", "Digging in...", 1, Color(59, 39, 6,255))
    local originalPos = ply:GetPos()
    local undergroundPos = originalPos - Vector(0, 0, 150) 

    ply:SetMoveType(MOVETYPE_NOCLIP)
    ply:Freeze(true) 

    
    local diveTime = CurTime() + self.DiveDuration
    timer.Create("BookBurrowDive_"..ply:SteamID64(), 0.01, 0, function()
        if not IsValid(ply) then timer.Remove("BookBurrowDive_"..ply:SteamID64()) return end
        local frac = math.min(1, (CurTime() + 0.01 - (diveTime - self.DiveDuration)) / self.DiveDuration)
        ply:SetPos(LerpVector(frac, originalPos, undergroundPos))
		
		
        if frac >= 1 then
            timer.Remove("BookBurrowDive_"..ply:SteamID64())
			RemoveBookEffect(ply, "earth1")
			ApplyBookEffect(ply, "earth2", "Regenerating...", 3, Color(104, 153, 2,255))
			ply:GodEnable()
            ply.BookBurrow = {
                EndTime = CurTime() + self.UndergroundDuration,
                OriginalHealth = ply:Health(),
                OriginalArmor = ply:Armor()
				
            }

            timer.Create("BookBurrowUnderground_"..ply:SteamID64(), 0.1, 0, function()
                if not IsValid(ply) or not ply.BookBurrow then
                    timer.Remove("BookBurrowUnderground_"..ply:SteamID64())
					
                    return
                end

                if CurTime() > ply.BookBurrow.EndTime then
			 RemoveBookEffect(ply, "earth2")
			 ply:GodDisable()
ply:SetPos(originalPos)
ply:SetMoveType(MOVETYPE_WALK)
ply:Freeze(false)

local ed = EffectData()
ed:SetOrigin(ply:GetPos())
util.Effect("cball_explode", ed)
ply:EmitSound("ambient/explosions/explode_4.wav", 75, 100)

local speedDuration = self.SpeedBonusDuration or 2
local speedMultiplier = self.SpeedMultiplier or 1
ApplyBookEffect(ply, "earth3", "Speed", 2, Color(46, 197, 205,255))
ApplyBookEffect(ply, "earthcd", "Earthmover Cooldown", 1.5, Color(46, 127, 46,255))
ply.BookSpeed = {
    EndTime = CurTime() + speedDuration
}

if EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier then
    ply.BookSpeedUsesDotaSpeed = true
    EQUIPMENT.SetExternalSpeedMultiplier(ply, "book_earthmover", speedMultiplier)
else
    ply.BookSpeedUsesDotaSpeed = false
    ply:SetWalkSpeed(ply:GetWalkSpeed() * speedMultiplier)
    ply:SetRunSpeed(ply:GetRunSpeed() * speedMultiplier)
end

local pushRadius = 300
local pushForce = 400
for _, ent in ipairs(ents.FindInSphere(ply:GetPos(), pushRadius)) do
    if ent == ply then continue end
    if (ent:IsPlayer() and ent:Alive()) or (ent:IsNPC() and ent:Health() > 0) then
        local dir = (ent:GetPos() - ply:GetPos()):GetNormalized()
        ent:SetVelocity(dir * pushForce + Vector(0,0,200)) 
    end
end


timer.Simple(speedDuration, function()
    if not IsValid(ply) then return end

    if ply.BookSpeedUsesDotaSpeed then
        if EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier then
            EQUIPMENT.SetExternalSpeedMultiplier(ply, "book_earthmover", nil)
        end
    else
        ply:SetWalkSpeed(ply:GetWalkSpeed() / speedMultiplier)
        ply:SetRunSpeed(ply:GetRunSpeed() / speedMultiplier)
    end
    ply.BookSpeedUsesDotaSpeed = nil
    ply.BookSpeed = nil
    RemoveBookEffect(ply, "earth3")
end)

                    timer.Remove("BookBurrowUnderground_"..ply:SteamID64())
                    ply.BookBurrow = nil
                    return
                end

                local health = ply:Health()
                local armor = ply:Armor()
                local targetHealth = ply.BookBurrow.OriginalHealth * 6
                local targetArmor = ply.BookBurrow.OriginalArmor * 6

                if health < targetHealth then
                    ply:SetHealth(math.min(targetHealth, health + 1))
                end
                if armor < targetArmor then
                    ply:SetArmor(math.min(targetArmor, armor + 1))
                end
            end)
        end
    end)
end
AddCSLuaFile()

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/hunter/misc/cone2x05.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.5, 0, 1), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/hunter/misc/cone2x05.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.5, 0, 0.88), angle = Angle(0, 0, 0), size = Vector(0.045, 0.045, 0.045), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/tprings_globe", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/hunter/misc/cone2x05.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.5, 0, 1.6), angle = Angle(0, 0, 0), size = Vector(0.025, 0.025, 0.025), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shadertest/shader4", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(7.365, 13.55649, -1.69), angle = Angle(103.396, 154.367, 59.506), size = Vector(0, 0, 0), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/hunter/misc/cone2x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.5, 0, 1), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/hunter/misc/cone2x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.5, 0, 0.88), angle = Angle(0, 0, 0), size = Vector(0.045, 0.045, 0.045), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/tprings_globe", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/hunter/misc/cone2x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.5, 0, 1.6), angle = Angle(0, 0, 0), size = Vector(0.025, 0.025, 0.025), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shadertest/shader4", skin = 0, bodygroup = {} }
}





SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Demonic Transfusion"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to transmute 42 health into 16 mana, 18 armor, and 24 Blood Leech."


SWEP.SubCategory = "Support"
SWEP.Primary.DefaultClip 	= 1

SWEP.HealthCost = 42
SWEP.ManaGain   = 16
SWEP.ArmorGain  = 18
SWEP.LeechGain  = 24
SWEP.ManaCost  = -6

SWEP.ReadSound  = "ambient/levels/labs/teleport_preblast_suckin1.wav"

function SWEP:ApplyBookAbilityEffect(ply)
    if not SERVER or not IsValid(ply) then return end


    if ply:Health() <= self.HealthCost then
        ply:EmitSound("vo/ravenholm/monk_pain06.wav", 75, 120)
        return
    end

 
    ply:SetHealth(ply:Health() - self.HealthCost)


    local currentMana = ply:GetAmmoCount(self.AmmoType)

    ply:SetAmmo(currentMana + self.ManaGain, self.AmmoType)

	
local armor = ply:Armor()


  
    ply:EmitSound(self.ReadSound, 75, 100)

if armor < 100 then
    ply:SetArmor(math.min(armor + self.ArmorGain, 100))
end

if self.LeechGain > 0 then
    if AddBloodLeech then
        AddBloodLeech(ply, self.LeechGain)
    else
        local current = ply:GetNWFloat("BloodLeech", 0)
        local maximum = BLOOD_LEECH_MAX or 50
        ply:SetNWFloat("BloodLeech", math.min(current + self.LeechGain, maximum))
    end
end
end

function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self:ApplyBookAbilityEffect(ply)
end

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
	["element_name55"] = { type = "Model", model = "models/props_junk/Shoe001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.5, 1, 1), angle = Angle(90.566, 88.302, 99.623), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name55+"] = { type = "Model", model = "models/props_junk/Shoe001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.5, -1, 1), angle = Angle(97.358, 15.849, 151.698), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name556"] = { type = "Model", model = "models/props_c17/oildrum001_explosive.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name55", pos = Vector(1, 0, -3), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name556+"] = { type = "Model", model = "models/props_c17/oildrum001_explosive.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name55", pos = Vector(1, 2.5, -2.9), angle = Angle(-4.528, 29.434, -2.264), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(5.044, 9.809, -11.534), angle = Angle(-179.49899, 177.228, 70.804), size = Vector(0, 0, 0), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name55"] = { type = "Model", model = "models/props_junk/Shoe001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.5, 1, 1), angle = Angle(90.566, 88.302, 99.623), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name55+"] = { type = "Model", model = "models/props_junk/Shoe001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.5, -1, 1), angle = Angle(97.358, 15.849, 151.698), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name556"] = { type = "Model", model = "models/props_c17/oildrum001_explosive.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name55", pos = Vector(1, 0, -3), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name556+"] = { type = "Model", model = "models/props_c17/oildrum001_explosive.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name55", pos = Vector(1, 2.5, -2.9), angle = Angle(-4.528, 29.434, -2.264), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}



SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Bomb-Y-Hopping"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to receive massive jump boost and ability to quickly land and damage enemies on the earth for 10 seconds."
SWEP.ReadSound = "npc/antlion_guard/angry1.wav"
SWEP.SubCategory = "Combat"
SWEP.JumpMultiplier = 3
SWEP.Duration = 10
SWEP.LandRadius = 150
SWEP.LandDamage = 35
SWEP.ManaCost = 6
SWEP.Primary.DefaultClip 	= 6
function SWEP:ApplyBookAbilityEffect(ply)
    if not IsValid(ply) then return end
	ApplyBookEffect(ply, "bunny", "Boom-y-Hoop", 10, Color(147, 231, 0,255))
    ply:EmitSound(self.ReadSound, 75, 100)

    if ply.BookHighJump then
        ply:SetJumpPower(ply.BookHighJump.OriginalJump)
    end

    ply.BookHighJump = {
        OriginalJump = ply:GetJumpPower(),
        EndTime = CurTime() + self.Duration,

        LandRadius = self.LandRadius,
        LandDamage = self.LandDamage,

        InAir = not ply:OnGround(),
        LastVelZ = 0
    }

    ply:SetJumpPower(ply:GetJumpPower() * self.JumpMultiplier)

    

    local tname = "BookHighJump_End_" .. ply:SteamID64()
    timer.Remove(tname)

    timer.Create(tname, self.Duration, 1, function()
        if not IsValid(ply) then return end
        if ply.BookHighJump then
            ply:SetJumpPower(ply.BookHighJump.OriginalJump)
            ply.BookHighJump = nil
        end
		RemoveBookEffect(ply, "bunny")
       ply:EmitSound("physics/surfaces/underwater_impact_bullet1.wav", 75, 200)
    end)
end

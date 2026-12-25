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
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name55"] = { type = "Model", model = "models/hunter/blocks/cube025x125x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-1.5, -0.4, 0), angle = Angle(0.528, 90.038, 0), size = Vector(0.07, 0.05, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/rendertarget", skin = 0, bodygroup = {} },
	["element_name555"] = { type = "Model", model = "models/hunter/blocks/cube025x075x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name55", pos = Vector(-1.65, 1.75, 0), angle = Angle(0, 90.83, 0), size = Vector(0.07, 0.07, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/rendertarget", skin = 0, bodygroup = {} },
	["element_name5556"] = { type = "Model", model = "models/hunter/tubes/tube4x4x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name555", pos = Vector(-1.7, 1.25, 0.1), angle = Angle(0, 0, 0), size = Vector(0.014, 0.009, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/rendertarget", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },	
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name55"] = { type = "Model", model = "models/hunter/blocks/cube025x125x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.5, -0.4, 0), angle = Angle(0.528, 90.038, 0), size = Vector(0.07, 0.05, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/rendertarget", skin = 0, bodygroup = {} },
	["element_name555"] = { type = "Model", model = "models/hunter/blocks/cube025x075x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name55", pos = Vector(-1.65, 1.75, 0), angle = Angle(0, 90.83, 0), size = Vector(0.07, 0.07, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/rendertarget", skin = 0, bodygroup = {} },
	["element_name5556"] = { type = "Model", model = "models/hunter/tubes/tube4x4x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name555", pos = Vector(-1.7, 1.25, 0.1), angle = Angle(0, 0, 0), size = Vector(0.014, 0.009, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/rendertarget", skin = 0, bodygroup = {} }
}



SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Ankh Protection"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to receive an Ankh buff that protects you from lethal hit for 30 seconds. After receiving lethal hit Ankh breaks and grants you invincibility for 2 seconds. Has a 25 seconds cooldown."
SWEP.SubCategory = "Support"

SWEP.Primary.DefaultClip 	= 9
SWEP.ManaCost = 9
SWEP.Duration = 30
SWEP.InvulnTime = 2
	
SWEP.Cooldown = 25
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
	
    if CurTime() < (self.NextUseTime or 0) then return end
	    if GetConVar("lotb_mana_system"):GetBool() == true then

    if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then return end

    ply:RemoveAmmo(self.ManaCost, self.AmmoType)
end
    self.NextUseTime = CurTime() + self.Cooldown

  

    timer.Simple(self.Cooldown, function()
        if IsValid(ply) then
            RemoveBookEffect(ply, "ankhkd")
        end
    end)




    ply.BookSecondChance = ply.BookSecondChance or {}
	ply:EmitSound("ambient/misc/metal8.wav", 75, 100)	
    ply.BookSecondChance.Active = true
    ply.BookSecondChance.Used = false
    ply.BookSecondChance.EndTime = CurTime() + self.Duration
	ApplyBookEffect(ply, "second_chance", "Ankh Protection", 30, Color(8, 189, 34,255))
	ApplyBookEffect(ply, "ankhkd", "Ankh Cooldown", 25, Color(8, 129, 34,255))
    timer.Create("BookSecondChanceExpire_" .. ply:SteamID64(), self.Duration, 1, function()
        if not IsValid(ply) then return end
		ply:EmitSound("physics/surfaces/underwater_impact_bullet1.wav", 75, 200)
		RemoveBookEffect(ply, "second_chance")
        ply.BookSecondChance = nil
		ply:SetNWBool("AnkhActive", false)
    end)
	ply:SetNWBool("AnkhActive", true)
end

if CLIENT then

    local ankhModel = "models/hunter/blocks/cube025x125x025.mdl"

    hook.Add("PostPlayerDraw", "DrawAnkhAbovePlayer", function(ply)

        if not ply:GetNWBool("AnkhActive", false) then return end
        if not IsValid(ply) then return end

        local pos = ply:GetPos() + Vector(0, 0, 90)

        local ang = Angle(0, CurTime() * 120 % 360, 0)

        cam.Start3D2D(pos, ang, 0.4)

            render.SetColorMaterial()
            render.DrawBox(
                Vector(0,0,0),
                Angle(0,0,0),
                Vector(-1, -1, -20),
                Vector(1, 1, 20),
                Color(0,0,0)
            )

            render.DrawBox(
                Vector(0,0,10),
                Angle(0,0,0),
                Vector(-10, -1, -1),
                Vector(10, 1, 1),
                Color(0,0,0)
            )

        cam.End3D2D()

    end)

end
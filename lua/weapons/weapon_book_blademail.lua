AddCSLuaFile()

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name1515"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 1), angle = Angle(110.943, 180, 180), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(-1.097, 12.907, -2.174), angle = Angle(174.039, 147.513, 13.066), size = Vector(0, 0, 0), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name1515"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 1), angle = Angle(110.943, 180, 180), size = Vector(0.1, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} }
}



SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Crimson Thorns"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to start Crimson Thorns Growth. After 1 seconds they fully grow, granting you 100% damage reflection for 3 seconds, while this buff is active all received damage is set 6. 3 seconds cooldown after reflection ends."

SWEP.SubCategory = "Combat"
SWEP.Primary.DefaultClip = 3
SWEP.Primary.TakeAmmo = 0 
SWEP.AmmoType = "book_mana"
SWEP.ManaCost = 3
SWEP.ReadSound = "npc/zombie/zombie_pain3.wav"
SWEP.PrepareTime = 1
SWEP.EffectDuration = 3
SWEP.Cooldown = 7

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
    if not SERVER or not IsValid(ply) then return end

    if CurTime() < (self.NextUseTime or 0) then return end
	    if GetConVar("lotb_mana_system"):GetBool() == true then

    if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then return end

    ply:RemoveAmmo(self.ManaCost, self.AmmoType)
end
    self.NextUseTime = CurTime() + self.Cooldown

  

    timer.Simple(self.Cooldown, function()
        if IsValid(ply) then
            RemoveBookEffect(ply, "blademailcd")
        end
    end)


    ply:EmitSound(self.ReadSound, 75, 80)
    ApplyBookEffect(
        ply,
        "blademailR",
        "Crimson Thorns Growth",
        self.PrepareTime,
        Color(37, 0, 0, 255)
    )

    timer.Simple(self.PrepareTime, function()
        if not IsValid(ply) then return end

        if ply.BookReflect then
            if IsValid(ply.BookReflect.Dome) then
                ply.BookReflect.Dome:Remove()
            end
            ply.BookReflect = nil
        end

    
        ply.BookReflect = { Active = true }

        local dome = ents.Create("prop_dynamic")
        if IsValid(dome) then
            dome:SetModel("models/hunter/tubes/tube1x1x2.mdl")
            dome:SetParent(ply)
            dome:SetLocalPos(Vector(0, 0, 0))
            dome:SetLocalAngles(Angle(0, 0, 0))
            dome:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
            dome:SetRenderMode(RENDERMODE_TRANSALPHA)
            dome:SetColor(Color(255, 0, 0, 255))
            dome:SetMaterial("Models/effects/comball_sphere")
            dome:Spawn()
        end

        ply.BookReflect.Dome = dome

        ply:EmitSound("npc/zombie/zombie_pain4.wav", 75, 80)

        RemoveBookEffect(ply, "blademailR")
        ApplyBookEffect(
            ply,
            "blademail",
            "Crimson Thorns",
            3,
            Color(172, 5, 5, 255)
        )

        
        local timerName = "BookReflect_End_" .. ply:SteamID64()
        timer.Remove(timerName)

        timer.Create(timerName, 3, 1, function()
            if not IsValid(ply) then return end

            if ply.BookReflect then
                if IsValid(ply.BookReflect.Dome) then
                    ply.BookReflect.Dome:Remove()
                end
                ply.BookReflect = nil
            end
		
            ply:EmitSound("npc/scanner/scanner_pain2.wav", 75, 80)
            RemoveBookEffect(ply, "blademail")
			  ApplyBookEffect(
        ply,
        "blademailcd",
        "Crimson Thorns Cooldown",
        3,
        Color(132, 5, 5, 255)
    )
        end)
    end)
end
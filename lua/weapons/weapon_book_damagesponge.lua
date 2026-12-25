if SERVER then
    AddCSLuaFile()
    include("weapon_book_base.lua")
end

SWEP.HoldType = "slam"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(25.868, -21.557, 0) },
	["ValveBiped.Bip01_L_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-25.868, -25.868, -40.958) },
	["ValveBiped.Bip01_L_Finger11"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 51.737, 0) },
	["ValveBiped.Bip01_L_Finger12"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -38.802, 0) },
	["ValveBiped.Bip01_L_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-19.401, 10.778, -19.401) },
	["ValveBiped.Bip01_L_Finger21"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 60.359, 0) },
	["ValveBiped.Bip01_L_Finger22"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 10.778, 0) },
	["ValveBiped.Bip01_L_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-10.778, 23.713, 0) },
	["ValveBiped.Bip01_L_Finger31"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 58.204, 0) },
	["ValveBiped.Bip01_L_Finger32"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 12.934, 0) },
	["ValveBiped.Bip01_L_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 30.18, 0) },
	["ValveBiped.Bip01_L_Finger41"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 101.317, 0) },
	["ValveBiped.Bip01_L_Finger42"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 6.467, 0) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 2.156, -8.623) },
	["ValveBiped.Bip01_R_Finger01"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(28.024, -25.868, 0) },
	["ValveBiped.Bip01_R_Finger02"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-21.557, 47.425, 0) },
	["ValveBiped.Bip01_R_Finger11"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 8.623, 0) },
	["ValveBiped.Bip01_R_Finger12"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 12.934, 0) },
	["ValveBiped.Bip01_R_Finger21"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 21.557, 0) },
	["ValveBiped.Bip01_R_Finger22"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 19.401, 0) },
	["ValveBiped.Bip01_R_Finger32"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 45.269, 0) },
	["ValveBiped.Bip01_R_Finger41"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 51.737, 0) },
	["ValveBiped.Bip01_R_Finger42"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 45.269, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0, 0, 0.04)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.5, 0, 1), angle = Angle(90, -36.226, 0), size = Vector(0.4, 0.4, 0.4), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.5, 0, 1), angle = Angle(90, -36.226, 0), size = Vector(0.4, 0.4, 0.4), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}



function SWEP:Deploy()
self:SetWeaponHoldType( self.HoldType )
self.Weapon:SendWeaponAnim( ACT_SLAM_THROW_DRAW )
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
return true
end

SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Marrow Sorbent"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to accumulate all damage you take for 7 seconds. Then, receive it all at once. Has a 7.5 seconds cooldown."
SWEP.SubCategory = "Combat"
SWEP.ReadSound = "ambient/levels/labs/electric_explosion1.wav"
SWEP.Duration = 7
SWEP.ManaCost = 5
SWEP.Primary.DefaultClip 	= 5
SWEP.Cooldown = 7.5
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
            RemoveBookEffect(ply, "spongecd")
        end
    end)
	
    ply:EmitSound(self.ReadSound, 75, 100)
    ply.DamageAbsorb = { EndTime = CurTime() + self.Duration, AccumulatedDamage = 0 }
	ApplyBookEffect(ply, "sponge", "Marrow Sorbent", 7, Color(110, 61, 67,255))
    ply:SetNWFloat("DamageAbsorb_EndTime", CurTime() + self.Duration)
    ply:SetNWFloat("DamageAbsorb_Accum", 0)

    if SERVER then
        local sphere = ents.Create("prop_dynamic")
        if not IsValid(sphere) then return end
        sphere:SetModel("models/props_phx/construct/glass/glass_curve360x2.mdl")
        sphere:SetPos(ply:GetPos())
        sphere:SetParent(ply)
        sphere:SetSolid(SOLID_NONE)
        sphere:SetMoveType(MOVETYPE_NONE)
        sphere:SetRenderMode(RENDERMODE_TRANSCOLOR)
        sphere:SetColor(Color(255, 0, 0, 20)) 
		sphere:SetMaterial("models/props_combine/tprings_globe")
        sphere:Spawn()

        ply.DamageAbsorb.Sphere = sphere
    end


    local tname = "BookDamageAbsorb_"..ply:SteamID64()
    timer.Remove(tname)
    timer.Create(tname, self.Duration, 1, function()
        if not IsValid(ply) then return end
        if not ply.DamageAbsorb then return end

        local totalDamage = ply.DamageAbsorb.AccumulatedDamage
		if IsValid(ply.DamageAbsorb.Sphere) then
            ply.DamageAbsorb.Sphere:Remove()
        end
		ply.DamageAbsorb = nil
       if totalDamage > 0 then

    if ply:HasFlag("under_vision") and totalDamage >= ply:Health() then

        ply:SetFlag("final_ready", true)
        ply:SetFlag("under_vision", false)

        ply:StripWeapons()
        ply:RemoveAllAmmo()

        ply:Give("weapon_book_darkarts")
		ply:Give("weapon_book_scriptures")
		ply:Give("weapon_book_skull")
		
		ply:SetHealth(100)
		ply:SetArmor(75)
		    RemoveBookEffect(ply, "banished_vision")

        ply:EmitSound("ambient/voices/playground_memory.wav", 100, 50)

        ply:ChatPrint("The Banished witnessed your defiance of death.")

    else

        local dmginfo = DamageInfo()
        dmginfo:SetDamage(totalDamage)
        dmginfo:SetAttacker(ply)
        dmginfo:SetInflictor(ply)
        dmginfo:SetDamageType(DMG_GENERIC)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmginfo, LOTB_DAMAGE_TYPES.MAGICAL) end

        ply:TakeDamageInfo(dmginfo)

    end
end

        ply:EmitSound("ambient/explosions/explode_4.wav", 75, 100)
		RemoveBookEffect(ply, "sponge")
		ApplyBookEffect(ply, "spongecd", "Marrow Sorbent Cooldown", 0.5, Color(77, 61, 67,255))
    end)
end

if CLIENT then

hook.Add("Think", "BookDamageAbsorb_EffectSphere", function()
    for _, ply in ipairs(player.GetAll()) do
        if not IsValid(ply) then continue end
        local endTime = ply:GetNWFloat("DamageAbsorb_EndTime", 0)
        if CurTime() > endTime then continue end

        local ed = EffectData()
        ed:SetOrigin(ply:GetPos() + Vector(0,0,40))
        ed:SetScale(1)
        ed:SetMagnitude(1)
        util.Effect("ThumperDust", ed, true, true)
    end
end)

hook.Add("HUDPaint", "BookDamageAbsorb_HUD", function()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end

    local endTime = ply:GetNWFloat("DamageAbsorb_EndTime", 0)
    if CurTime() > endTime then return end

    local dmg = math.floor(ply:GetNWFloat("DamageAbsorb_Accum", 0))

    draw.SimpleText(
        "ABSRORBED DAMAGE: " .. dmg,
        "DermaLarge",
        ScrW() * 0.5,
        ScrH() * 0.3,
        Color(255, 100, 100),
        TEXT_ALIGN_CENTER,
        TEXT_ALIGN_CENTER
    )
end)


end
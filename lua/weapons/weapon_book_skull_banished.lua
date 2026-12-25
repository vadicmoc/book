AddCSLuaFile()

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name2525"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.5, 0, 0.5), angle = Angle(65.66, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name252511"] = { type = "Model", model = "models/props_phx/construct/wood/wood_dome360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name2525", pos = Vector(1.2, 0.6, 0.35), angle = Angle(-72.453, 0, 0), size = Vector(0.004, 0.004, 0.004), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name252511+"] = { type = "Model", model = "models/props_phx/construct/wood/wood_dome360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name2525", pos = Vector(1.2, -0.6, 0.35), angle = Angle(-72.453, 0, 0), size = Vector(0.004, 0.004, 0.004), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
		["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name2525"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.5, 0, 0.9), angle = Angle(65.66, 180, 0), size = Vector(0.3, 0.4, 0.4), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name252511"] = { type = "Model", model = "models/props_phx/construct/wood/wood_dome360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name2525", pos = Vector(0.9, 0.6, 0.35), angle = Angle(-72.453, 0, 0), size = Vector(0.004, 0.004, 0.004), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name252511+"] = { type = "Model", model = "models/props_phx/construct/wood/wood_dome360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name2525", pos = Vector(0.9, -0.6, 0.35), angle = Angle(-72.453, 0, 0), size = Vector(0.004, 0.004, 0.004), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_namer"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(4.81, -2.151, 0.12), angle = Angle(-38.562, 18.462, -80.799), size = Vector(1.25, 1.25, 1.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(-7.292, 0.642, 0.788), angle = Angle(19.595, -154.021, 89.81), size = Vector(1.25, 1.25, 1.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++"] = { type = "Model", model = "models/props_combine/combine_ballsocket.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(11.323, -2.338, -0.451), angle = Angle(0, -4.528, 89.81), size = Vector(0.075, 0.075, 0.075), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+++"] = { type = "Model", model = "models/props_junk/garbage_bag001a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-6.493, -2.968, 3.985), angle = Angle(18.113, -108.679, 58.868), size = Vector(0.5, 0.5, 0.5), color = Color(255, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++++"] = { type = "Model", model = "models/props_junk/garbage_bag001a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(2.101, -3.333, 6.533), angle = Angle(49.811, -108.679, 2.264), size = Vector(0.5, 0.5, 0.5), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+++++"] = { type = "Model", model = "models/props_junk/garbage_bag001a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(8.276, -5.083, -0.772), angle = Angle(6.115, -52.131, -104.151), size = Vector(0.5, 0.5, 0.5), color = Color(255, 144, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++++++"] = { type = "Model", model = "models/props_combine/stasisvortex.mdl", bone = "ValveBiped.Bip01_Spine1", rel = "", pos = Vector(-30.122, -5.977, 7.123), angle = Angle(92.83, 0, 0), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+++++++"] = { type = "Model", model = "models/props_combine/portalball.mdl", bone = "ValveBiped.Bip01_Spine1", rel = "", pos = Vector(-30.661, -9.946, -1.915), angle = Angle(0, 0, 0), size = Vector(5, 5, 5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++++++++"] = { type = "Model", model = "models/effects/intro_vortshield.mdl", bone = "ValveBiped.Bip01_Spine1", rel = "", pos = Vector(-27.164, -4.507, -0.923), angle = Angle(-4.528, -9.057, 0), size = Vector(5, 5, 5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["cape"] = { type = "Model", model = "models/pac/jiggle/clothing/base_cape_2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 79.245, 90), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/prtl_sky_sheet", skin = 0, bodygroup = {} }
}





SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Banished Unholy Skulls"
--SWEP.Category = "Library of the Banished"
SWEP.Spawnable = false
SWEP.AdminOnly = false
--SWEP.Purpose 			= "Activate to summon 3 skull to protect you for 45 seconds. Skulls orbit around you. Each skull nullifies any damage of one hit. Takes 30 health upon use."
--SWEP.SubCategory = "Combat"

SWEP.Primary.DefaultClip 	= 5
SWEP.ManaCost = 5
SWEP.Duration = 120
SWEP.SkullCount = 3
SWEP.DamageOnUse = 3
SWEP.ReadSound = "vo/ravenholm/madlaugh01.wav" 

function SWEP:ApplyBookAbilityEffect(ply)
    if not IsValid(ply) then return end
	if not SERVER then return end

     if ply:Health() <= self.DamageOnUse then
        ply:Kill()
		ply:EmitSound("vo/ravenholm/madlaugh03.wav", 75, 180)
		
        return
    end

    ply:SetHealth(ply:Health() - self.DamageOnUse)
	ply:EmitSound(self.ReadSound, 75, 180)
	ApplyBookEffect(ply, "skulls", "Unholy Protection", 45, Color(89, 14, 14,255))
    if ply.BookSkulls and ply.BookSkulls.SkullEnts then
        for _, ent in pairs(ply.BookSkulls.SkullEnts) do
            if IsValid(ent) then ent:Remove() end
        end
    end

    ply.BookSkulls = {
        Active = true,
        Skulls = self.SkullCount,
        EndTime = CurTime() + self.Duration,
        SkullEnts = {},
        AngleOffset = 0
    }



    for i = 1, self.SkullCount do
        local skull = ents.Create("prop_dynamic")
        if not IsValid(skull) then continue end
        skull:SetModel("models/Gibs/HGIBS.mdl")
        skull:Spawn()
        skull:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
        skull:SetRenderMode(RENDERMODE_TRANSALPHA)
        skull:SetColor(Color(255,255,255,200))
if SERVER then
        local trail = util.SpriteTrail(skull, 0, Color(255,0,0,150), false, 10, 1, 0.5, 1 / (10+1) * 0.5, "trails/laser.vmt")
        skull.Trail = trail 
    end
        ply.BookSkulls.SkullEnts[i] = skull
    end

    timer.Create("BookSkullsExpire_" .. ply:SteamID64(), self.Duration, 1, function()
        if not IsValid(ply) then return end
        if ply.BookSkulls and ply.BookSkulls.SkullEnts then
            for _, ent in pairs(ply.BookSkulls.SkullEnts) do
                if IsValid(ent) then ent:Remove() end
            end
        end
        ply.BookSkulls = nil
        ply:EmitSound("npc/antlion/distract1.wav", 75, 80)	
		RemoveBookEffect(ply, "skulls")
    end)
end

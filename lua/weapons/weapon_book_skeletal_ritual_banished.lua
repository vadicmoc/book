AddCSLuaFile()

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false

SWEP.ViewModelBoneMods = {}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.04, 0, 0.04)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 205, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(2.073, -1.128, 1), angle = Angle(90, 24.906, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-1.847, 1.264, 0.352), angle = Angle(90, 33.962, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(2.098, 1.506, 0.501), angle = Angle(90, 115.472, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-1.911, -1.052, 0.342), angle = Angle(90, 131.321, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666++++"] = { type = "Model", model = "models/props_lab/Cleaver.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-0.822, -1.395, 0.858), angle = Angle(174.892, -38.491, -84.489), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 205, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(2.073, -1.128, 1), angle = Angle(90, 24.906, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.847, 1.264, 0.352), angle = Angle(90, 33.962, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(2.098, 1.506, 0.501), angle = Angle(90, 115.472, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.911, -1.052, 0.342), angle = Angle(90, 131.321, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666++++"] = { type = "Model", model = "models/props_lab/Cleaver.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-0.822, -1.395, 0.858), angle = Angle(174.892, -38.491, -84.489), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
["element_name8585"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(4.81, -2.151, 0.12), angle = Angle(-38.562, 18.462, -80.799), size = Vector(1.25, 1.25, 1.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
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
SWEP.PrintName = "Banished Hating Flesh"
--SWEP.Category = "Library of the Banished"
SWEP.Spawnable = false
SWEP.AdminOnly = false
--SWEP.Purpose 			= "Activate to summon 4 pieces of Hating Flesh to consume everything live(except you). Cooldown/Duration - 30 seconds. Flesh consumes 15 of your health on summon."

SWEP.ManaCost = 8
SWEP.Primary.DefaultClip 	= 8
--SWEP.SubCategory = "Combat"
SWEP.ReadSound = "weapons/skeleton_lmao.ogg"
SWEP.HealthCost = 15
SWEP.NumSkeletons = 4
SWEP.Duration = 30
SWEP.Cooldown = 30 

if SERVER then
    util.AddNetworkString("BookSkeletons_Update")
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


    ApplyBookEffect(ply, "summoning", "Flesh of Hate", self.Duration, Color(140, 20, 20,255))
 

    net.Start("BookSkeletons_Update")
        net.WriteEntity(ply)
        net.WriteFloat(CurTime())
        net.WriteFloat(self.Duration)
    net.Broadcast()

    for i = 1, self.NumSkeletons do
        local pos = ply:GetPos() + Vector(math.random(-50,50), math.random(-50,50), 10)
        local skel = ents.Create("skeletal_ally")
        if IsValid(skel) then
            skel:SetPos(pos)
            skel:SetSkeletonOwner(ply)
            skel:SetDuration(self.Duration)
            skel:Spawn()
        end
    end

    ply:EmitSound("npc/fast_zombie/fz_scream1.wav", 75, 90)

    timer.Simple(self.Cooldown, function()
        if IsValid(ply) then
            RemoveBookEffect(ply, "summoning")
            ply:EmitSound("npc/fast_zombie/leap1.wav", 75, 70)
        end
    end)
end

function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self:ApplyBookAbilityEffect(ply)
end
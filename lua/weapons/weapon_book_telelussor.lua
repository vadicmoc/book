AddCSLuaFile()
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["11element_name"] = { type = "Model", model = "models/breen.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-0.5, -1.085, 0.856), angle = Angle(86.038, 99.623, 83.774), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["11element_name+"] = { type = "Model", model = "models/breen.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-1.4, 1.085, 0.856), angle = Angle(86.038, 99.623, 83.774), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shadertest/shader5", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(125, 255, 105, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["11element_name"] = { type = "Model", model = "models/breen.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-0.5, -1.085, 0.856), angle = Angle(86.038, 99.623, 83.774), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["11element_name+"] = { type = "Model", model = "models/breen.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.4, 1.085, 0.856), angle = Angle(86.038, 99.623, 83.774), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shadertest/shader5", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.114, 14.442, -0.831), angle = Angle(114.979, 173.22099, 11.676), size = Vector(0, 0, 0), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(125, 255, 105, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} }
}



SWEP.Base = "weapon_book_base"

SWEP.PrintName = "Book of Tele-Lussion"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to spawn an illusion at your location. After 5 seconds - teleport to it's location."
SWEP.SubCategory = "Agility"
SWEP.ReadSound = "ambient/levels/citadel/weapon_disintegrate1.wav"
SWEP.ReturnDelay = 5
SWEP.ManaCost = 3
SWEP.Primary.DefaultClip 	= 3
function SWEP:ApplyBookAbilityEffect(ply)
 if not SERVER then return end
    if not IsValid(ply) then return end

    ply:EmitSound(self.ReadSound, 75, 100)

    if ply.BookReturn and IsValid(ply.BookReturn.Illusion) then
        ply.BookReturn.Illusion:Remove()
    end

    local pos = ply:GetPos()
    local ang = ply:GetAngles()

    local illusion = ents.Create("prop_dynamic_override")
if IsValid(illusion) then
    illusion:SetModel(ply:GetModel())
    illusion:SetPos(pos)
    illusion:SetAngles(Angle(0, ang.y, 0))
    illusion:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
    illusion:SetRenderMode(RENDERMODE_TRANSALPHA)
    illusion:SetColor(Color(255, 255, 255, 240))
    illusion:Spawn()

    illusion:SetSequence(ply:GetSequence())
end

    ply.BookReturn = {
        Illusion = illusion,
        ReturnPos = pos,
        ReturnAng = ang
    }
	ApplyBookEffect(ply, "tele", "Teleportation...", 5, Color(86, 29, 179,255))

    local tname = "BookReturn_" .. ply:SteamID64()
    timer.Remove(tname)

 timer.Create(tname, self.ReturnDelay, 1, function()
    if not IsValid(ply) then return end

    local oldPos = ply:GetPos()

    TeleportDashEffect(oldPos)

    local dir = (pos - oldPos):GetNormalized()

    ply:SetPos(pos)
    ply:SetAngles(ang)
    ply:SetVelocity(Vector(0,0,0))

    ply:SetVelocity(dir * 600)

    TeleportDashEffect(pos)

    ply:EmitSound("beams/beamstart5.wav", 75, 110)
	RemoveBookEffect(ply, "tele")
    if ply.BookReturn and IsValid(ply.BookReturn.Illusion) then
        ply.BookReturn.Illusion:Remove()
    end
	hook.Remove("Think", "BookReturn_IllusionAnim")
    ply.BookReturn = nil
end)
end

function TeleportDashEffect(pos)
    local ed = EffectData()
    ed:SetOrigin(pos + Vector(0,0,40))
    util.Effect("cball_explode", ed)

   
end
AddCSLuaFile()

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_combine/combine_mine01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 1), angle = Angle(0, 22.642, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/Humans/Charple01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-8, 0, 2.1), angle = Angle(-90, 172.075, 180), size = Vector(0.09, 0.09, 0.09), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/Humans/Charple01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 8, 4), angle = Angle(-90, -58.868, 172.075), size = Vector(0.09, 0.09, 0.09), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/Humans/Charple01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(3.9, 0, -4.1), angle = Angle(-180, -6.792, 180), size = Vector(0.09, 0.09, 0.09), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, 
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_combine/combine_mine01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 1), angle = Angle(0, 22.642, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/Humans/Charple01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-8, 0, 2.1), angle = Angle(-90, 172.075, 180), size = Vector(0.09, 0.09, 0.09), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/Humans/Charple01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 8, 4), angle = Angle(-90, -58.868, 172.075), size = Vector(0.09, 0.09, 0.09), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/Humans/Charple01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(3.9, 0, -4.1), angle = Angle(-180, -6.792, 180), size = Vector(0.09, 0.09, 0.09), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}







SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Impending Doom"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to curse yourself with Impending Doom. Impending Doom causes to bombs spawn above you every 0.8 seconds for 15 seconds. While effect is active you will have a red skull above you."

SWEP.SubCategory = "Combat"

SWEP.Primary.DefaultClip 	= 5
SWEP.AmmoType = "book_mana" 
SWEP.ManaCost = 5
SWEP.Cooldown = 10

SWEP.NextUseTime = 0

local BUFF_DURATION = 15 
local BOMB_INTERVAL = 0.8 

local function CreateSkullOverPlayer(ply)
    if not IsValid(ply) then return end

    local skull = ents.Create("prop_dynamic")
    if not IsValid(skull) then return end

    skull:SetModel("models/Gibs/HGIBS.mdl")
    skull:SetPos(ply:GetPos() + Vector(0,0,135))
    skull:SetAngles(Angle(0,0,0)) 
    skull:SetNoDraw(false)
    skull:SetSolid(SOLID_NONE)
	skull:SetColor(Color(40,0,0,255))
	skull:SetModelScale(3,0 )
    skull:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
    skull:Spawn()

	local yaw = 0
    local timerName = "SkullPos_"..skull:EntIndex()
    timer.Create(timerName, 0, 0, function()
        if not IsValid(skull) or not IsValid(ply) then
            timer.Remove(timerName)
            if IsValid(skull) then skull:Remove() end
            return
        end
        local pos = ply:GetPos() + Vector(0,0,80)
        skull:SetPos(pos)
		yaw = (yaw + 2) % 360 
        skull:SetAngles(Angle(0, yaw, 0))
    end)

    return skull
end

local function SpawnFallingBomb(pos, owner)
    local bomb = ents.Create("grenade_ar2") 
    if not IsValid(bomb) then return end

    bomb:SetPos(pos + Vector(0, 0, 200)) 
    bomb:SetOwner(owner)
    bomb:Spawn()
    bomb:Activate()

    local phys = bomb:GetPhysicsObject()
    if IsValid(phys) then
        phys:SetVelocity(Vector(0,0,-1000)) 
    end

    bomb:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
    bomb:AddCallback("PhysicsCollide", function(ent, data)
        if not IsValid(ent) then return end

        local explodePos = ent:GetPos()
        local explode = ents.Create("env_explosion")
        if IsValid(explode) then
            explode:SetPos(explodePos)
            explode:SetOwner(owner)
            explode:Spawn()
            explode:SetKeyValue("iMagnitude", "100") 
            explode:Fire("Explode", 0, 0)
        end

        ent:Remove()
    end)
end

local function ApplyBombBuff(ply)
    if not IsValid(ply) then return end

    local endTime = CurTime() + BUFF_DURATION
    local timerName = "BombBuff_" .. ply:EntIndex()

    timer.Create(timerName, BOMB_INTERVAL, BUFF_DURATION/BOMB_INTERVAL, function()
        if not IsValid(ply) then
            timer.Remove(timerName)
            return
        end
RemoveBookEffect(ply, "impending1")
        SpawnFallingBomb(ply:GetPos(), ply)
		ApplyBookEffect(ply, "impending1", "DOOM INCOMING", 0.8, Color(180, 0, 0))
		
        if CurTime() >= endTime then
            timer.Remove(timerName)
			
        end
    end)
end

function SWEP:PrimaryAttack()
    if not SERVER then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if CurTime() < (self.NextUseTime or 0) then return end

	    if GetConVar("lotb_mana_system"):GetBool() == true then

    if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then return end
end
    self.NextUseTime = CurTime() + self.Cooldown
	    if GetConVar("lotb_mana_system"):GetBool() == true then

    ply:RemoveAmmo(self.ManaCost, self.AmmoType)
end
 

    ApplyBombBuff(ply)
	local skull = CreateSkullOverPlayer(ply)

timer.Simple(BUFF_DURATION, function()
    if IsValid(skull) then
        skull:Remove()
    end
end)
	ply:EmitSound("npc/antlion/antlion_preburst_scream1.wav", 100, 55)
				ApplyBookEffect(ply, "impending", "Impending Doom", 15, Color(140, 0, 0))
				timer.Simple(15, function()
		RemoveBookEffect(ply, "impending")
		RemoveBookEffect(ply, "impending1")
		end)
end
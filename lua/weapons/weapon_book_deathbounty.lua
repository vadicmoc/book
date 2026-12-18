AddCSLuaFile()

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 1), angle = Angle(50, 180, 0), size = Vector(0.5, 0.5, 0.5), color = Color(203, 0, 255, 233), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 1), angle = Angle(0, 180, 0), size = Vector(0.1, 0.1, 0.01), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 2), angle = Angle(0, 180, 0), size = Vector(0.05, 0.05, 0.005), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 2), angle = Angle(0, 180, 0), size = Vector(0.01, 0.01, 0.01), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
		["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 1), angle = Angle(50, 180, 0), size = Vector(0.5, 0.5, 0.5), color = Color(203, 0, 255, 233), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 1), angle = Angle(0, 180, 0), size = Vector(0.1, 0.1, 0.01), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 2), angle = Angle(0, 180, 0), size = Vector(0.05, 0.05, 0.005), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 2), angle = Angle(0, 180, 0), size = Vector(0.01, 0.01, 0.01), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} }
}






SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Reaper's Bounty"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to put a bounty on a random player alive. You get access to victim's location for 45 seconds. If you manage to kill target before mark ends you will receive mana, armor and health. Victim gets notification when hunt begins."

SWEP.SubCategory = "Combat"

SWEP.Primary.DefaultClip 	= 6
SWEP.AmmoType = "book_mana" 
SWEP.ManaCost = 6
SWEP.ReadSound = "npc/turret_floor/active.wav"
SWEP.Cooldown = 20

SWEP.NextUseTime = 0

local MARK_DURATION = 45 
local HEALTH_REWARD = 32 
local MANA_REWARD = 4 
local ARMOR_REWARD = 32 

if SERVER then
    util.AddNetworkString("HunterMarkHalo")
    util.AddNetworkString("HunterMarkNotify")
end

local function ApplyHunterMark(owner, target)
    if not IsValid(owner) or not IsValid(target) then return end
    if target.HunterMarked then return end

    target.HunterMarked = true
    target.HunterMarkOwner = owner

	if target:IsPlayer() then
    target:ChatPrint("Someone is hunting you!")
end
  
    target:EmitSound("npc/turret_floor/active.wav", 100, 100)

    local skull = ents.Create("prop_dynamic")
    if IsValid(skull) then
        skull:SetModel("models/Gibs/HGIBS.mdl")
        skull:SetPos(target:GetPos() + Vector(0,0,95))
        skull:SetAngles(Angle(0,0,0))
        skull:SetNoDraw(false)
        skull:SetSolid(SOLID_NONE)
        skull:Spawn()
        skull:SetParent(target)
		skull:SetModelScale(3,0)
		skull:SetColor(Color(200,0,200))
        skull:Fire("SetParentAttachmentMaintainOffset", "", 0)
        target.HunterMarkSkull = skull

        skull.RotationAngle = 0
        timer.Create("SkullRotate_"..skull:EntIndex(), 0.01, 0, function()
            if not IsValid(skull) then timer.Remove("SkullRotate_"..skull:EntIndex()) return end
            skull.RotationAngle = (skull.RotationAngle + 2) % 360
            local ang = skull:GetAngles()
            ang.y = skull.RotationAngle
            skull:SetAngles(ang)
        end)
    end

    net.Start("HunterMarkHalo")
    net.WriteEntity(target)
    net.Send(owner)
		
		local timerName = "markactive_" .. target:EntIndex()

timer.Remove(timerName) 

timer.Create(timerName, MARK_DURATION, 1, function()
    if not IsValid(target) then return end
    ClearHunterMark(target)
end)
 
end

local function ClearHunterMark(target)
    if not IsValid(target) then return end

    target.HunterMarked = false
    target.HunterMarkOwner = nil

    if IsValid(target.HunterMarkSkull) then
        target.HunterMarkSkull:Remove()
        target.HunterMarkSkull = nil
    end

    for _, ply in ipairs(player.GetAll()) do
        net.Start("HunterMarkHalo")
            net.WriteEntity(NULL)
        net.Send(ply)
    end
end


if CLIENT then
    local markedTarget = NULL

    net.Receive("HunterMarkHalo", function()
        markedTarget = net.ReadEntity()
    end)

    hook.Add("PreDrawHalos", "DrawHunterMarkHalo", function()
        if IsValid(markedTarget) then
            halo.Add({markedTarget}, Color(200, 0, 200), 2, 2, 2, true, true)
        end
    end)
end
hook.Add("PlayerDeath", "HunterMarkReward_Player", function(victim, inflictor, attacker)
    if not IsValid(victim) or not victim.HunterMarked then return end

    local owner = victim.HunterMarkOwner
    if IsValid(owner) and attacker == owner then
        owner:SetHealth(math.min(owner:Health() + HEALTH_REWARD, owner:GetMaxHealth()))
        owner:SetArmor(math.min(owner:Armor() + ARMOR_REWARD, 100))
        owner:GiveAmmo(MANA_REWARD, "book_mana", true)
        owner:EmitSound("bot/owned.wav", 100, 100)
        RemoveBookEffect(owner, "hunt")
    end

    timer.Remove("markactive_" .. victim:EntIndex())
    ClearHunterMark(victim)
end)
hook.Add("OnNPCKilled", "HunterMarkReward_NPC", function(npc, attacker, inflictor)
    if not IsValid(npc) or not npc.HunterMarked then return end

    local owner = npc.HunterMarkOwner
    if IsValid(owner) and attacker == owner then
        owner:SetHealth(math.min(owner:Health() + HEALTH_REWARD/2, owner:GetMaxHealth()))
        owner:SetArmor(math.min(owner:Armor() + ARMOR_REWARD/2, 100))
        owner:GiveAmmo(MANA_REWARD/2, "book_mana", true)
        owner:EmitSound("bot/owned.wav", 100, 100)
        RemoveBookEffect(owner, "hunt")
    end
	
   timer.Remove("markactive_" .. npc:EntIndex())
    ClearHunterMark(npc)
end)


function SWEP:PrimaryAttack()
    if not SERVER then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if CurTime() < (self.NextUseTime or 0) then return end
	    if GetConVar("lotb_mana_system"):GetBool() == true then

    if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then return end
end
    local candidates = {}
    for _, v in ipairs(player.GetAll()) do
        if v ~= ply and v:Alive() then
            table.insert(candidates, v)
        end
    end

    if #candidates == 0 then
        ply:ChatPrint("No valid target to mark!")
        return
    end

    local target = table.Random(candidates)

    self.NextUseTime = CurTime() + self.Cooldown
	    if GetConVar("lotb_mana_system"):GetBool() == true then

    ply:RemoveAmmo(self.ManaCost, self.AmmoType)
	end
    ply:EmitSound(self.ReadSound, 100, 100)
	ApplyBookEffect(ply, "hunt", "Reaper's Bounty Active", 45, Color(200, 0, 200))
	ApplyBookEffect(ply, "hunt1", "Reaper's Bounty Cooldown",20, Color(140, 0, 140))
				timer.Simple(20, function()
		RemoveBookEffect(ply, "hunt1")
		end)
    ApplyHunterMark(ply, target)
    ply:ChatPrint("Random player marked for hunting!")
end

function SWEP:SecondaryAttack()
    if not SERVER then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if CurTime() < (self.NextUseTime or 0) then return end

    if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then return end

    local candidates = {}
    for _, npc in ipairs(ents.GetAll()) do
        if npc:IsNPC() and npc:Health() > 0 then
            table.insert(candidates, npc)
        end
    end

    if #candidates == 0 then
        ply:ChatPrint("No valid NPC to mark!")
        return
    end

    local target = table.Random(candidates)

    self.NextUseTime = CurTime() + self.Cooldown
    ply:RemoveAmmo(self.ManaCost, self.AmmoType)

    ply:EmitSound(self.ReadSound, 100, 100)

    ApplyBookEffect(ply, "hunt", "Reaper's Bounty Active", 45, Color(200, 0, 200))
    ApplyBookEffect(ply, "hunt1", "Reaper's Bounty Cooldown", 20, Color(140, 0, 140))

    timer.Simple(20, function()
        if IsValid(ply) then
            RemoveBookEffect(ply, "hunt1")
        end
    end)

    ApplyHunterMark(ply, target)
    ply:ChatPrint("Random NPC marked for hunting!")
end
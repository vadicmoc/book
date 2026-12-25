AddCSLuaFile()
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(125, 255, 105, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/breen.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-2, 0, 1), angle = Angle(90, 180, 0), size = Vector(0.07, 0.07, 0.07), color = Color(255, 255, 255, 233), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/breen.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-1.5, 1, 1), angle = Angle(90, 180, 0), size = Vector(0.07, 0.07, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/breen.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-3, -1, 1), angle = Angle(90, 180, 0), size = Vector(0.07, 0.07, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/tprings_globe", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(125, 255, 105, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/breen.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-2, 0, 1), angle = Angle(90, 180, 0), size = Vector(0.07, 0.07, 0.07), color = Color(255, 255, 255, 233), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/breen.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.5, 1, 1), angle = Angle(90, 180, 0), size = Vector(0.07, 0.07, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/breen.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-3, -1, 1), angle = Angle(90, 180, 0), size = Vector(0.07, 0.07, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/tprings_globe", skin = 0, bodygroup = {} }
}






SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Chaos State"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to start a 0.5 second delay that leads to 10 random teleports in a big radius. Teleporting also randomly changes your health. Cooldown - 5 seconds after the last teleport."

SWEP.SubCategory = "Agility"

SWEP.Primary.DefaultClip 	= 3
SWEP.AmmoType = "book_mana"
SWEP.ManaCost = 3


SWEP.ReadSound = "npc/advisor/advisor_blast1.wav"


local TELEPORT_COUNT = 10
local TELEPORT_DELAY = 0.5
local TELEPORT_RADIUS = 12500
SWEP.Cooldown = 10

SWEP.NextUseTime = 0

if SERVER then
    util.AddNetworkString("TeleportBloom")
end

if CLIENT then
    local bloomTimers = {}

    net.Receive("TeleportBloom", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local duration = net.ReadFloat() or 0.2
        bloomTimers[ply] = CurTime() + duration 

        hook.Add("RenderScreenspaceEffects", "TeleportBloomEffect", function()
            local endTime = bloomTimers[ply]
            if not endTime then return end

            local dt = endTime - CurTime()
            if dt <= 0 then
                bloomTimers[ply] = nil
                return
            end

            local fraction = dt / duration 
            local darken = 0.55 * fraction
            local multiply = 8 * fraction
            local sizeX = 5 * fraction
            local sizeY = 5 * fraction
            local passes = 1

            DrawBloom(darken, multiply, sizeX, sizeY, passes, 0, 1, 1, 1)
        end)
    end)
end



local function TeleportPlayer(ply)
    if not IsValid(ply) then return false end

    local origin = ply:GetPos()
    local maxAttempts = 30
    local attempts = 0

    while attempts < maxAttempts do
        attempts = attempts + 1

        local offset = Vector(
            math.Rand(-TELEPORT_RADIUS, TELEPORT_RADIUS),
            math.Rand(-TELEPORT_RADIUS, TELEPORT_RADIUS),
            math.Rand(-250, 250)
        )

        local newPos = origin + offset

        if not util.IsInWorld(newPos) then
            continue
        end

        local tr = util.TraceHull({
            start  = newPos,
            endpos = newPos,
            filter = ply,
            mins   = ply:OBBMins(),
            maxs   = ply:OBBMaxs(),
            mask   = MASK_PLAYERSOLID
        })

        if tr.Hit then
            continue
        end

local oldPos = ply:GetPos()

ply:SetGroundEntity(NULL)
ply:SetPos(newPos)
ply:SetLocalVelocity(vector_origin)

if oldPos:DistToSqr(ply:GetPos()) < 100 then
    continue
end

        RemoveBookEffect(ply, "blink")
        ApplyBookEffect(ply, "blink", "Blink Incoming...", TELEPORT_DELAY, Color(0, 200, 255))

        ply:EmitSound("npc/advisor/advisor_blast1.wav", 75, 75)
        ply:SetHealth(math.Rand(11, 100))

        if SERVER then
            net.Start("TeleportBloom")
            net.WriteFloat(0.75)
            net.Send(ply)
        end

        return true
    end

    return false
end


function SWEP:ApplyBookAbilityEffect(ply)
    if not SERVER or not IsValid(ply) then return end
	
    ply:EmitSound(self.ReadSound, 75, 75)
    ApplyBookEffect(ply, "blink", "Blink Incoming...", TELEPORT_DELAY, Color(0, 200, 255))

    local teleportsDone = 0
local timerName = "BookBlink_" .. ply:EntIndex()
timer.Create(timerName, TELEPORT_DELAY, 0, function()
    if not IsValid(ply) then
        timer.Remove(timerName)
        return
    end

    if teleportsDone >= TELEPORT_COUNT then
        RemoveBookEffect(ply, "blink1")
        RemoveBookEffect(ply, "blink")

        ApplyBookEffect(ply, "blink2", "Chaotic State", 5, Color(255, 0, 0))
        timer.Simple(5, function()
            if IsValid(ply) then
                RemoveBookEffect(ply, "blink2")
            end
        end)

        timer.Remove(timerName)
        return
    end

    local success = TeleportPlayer(ply)
    if success then
        teleportsDone = teleportsDone + 1
    end
end)
end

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
	self.NextUseTime = CurTime() + self.Cooldown
    self:ApplyBookAbilityEffect(ply)
	    if GetConVar("lotb_mana_system"):GetBool() == true then

	ply:RemoveAmmo(self.ManaCost, self.AmmoType)
	end
	timer.Simple(5,function()
	        RemoveBookEffect(ply, "blink")
	      

	end)
end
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
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(125, 255, 105, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/breen.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-1.5, 1, 1), angle = Angle(90, 180, 0), size = Vector(0.07, 0.07, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/monk.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-3, -1, 1), angle = Angle(90, 180, 0), size = Vector(0.07, 0.07, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(125, 255, 105, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/monk.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.5, 1, 1), angle = Angle(90, 180, 0), size = Vector(0.07, 0.07, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/breen.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-3, -1, 1), angle = Angle(90, 180, 0), size = Vector(0.07, 0.07, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}







SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Reversed Transmission"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to change positions with NPC/Prop/Player you are looking at. Cooldown 7.5 seconds."

SWEP.SubCategory = "Agility"

SWEP.Primary.DefaultClip 	= 5
SWEP.AmmoType = "book_mana" 
SWEP.ManaCost = 5
SWEP.ReadSound = "npc/combine_gunship/gunship_missile1.wav"
SWEP.Cooldown = 7.5


SWEP.NextUseTime = 0

if SERVER then
    util.AddNetworkString("TeleportBloomR")
	util.AddNetworkString("TeleportSmokeR")
end

local function SendTeleportBloom(ply, duration)
    if not IsValid(ply) then return end
    net.Start("TeleportBloomR")
    net.WriteFloat(duration or 0.75)
    net.Send(ply)
end

local function SendTeleportSmoke(pos)
    net.Start("TeleportSmokeR")
    net.WriteVector(pos)
    net.Broadcast()
end

if CLIENT then
    local bloomTimers = {}

    net.Receive("TeleportBloomR", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local duration = net.ReadFloat() or 0.2
        bloomTimers[ply] = CurTime() + duration

        hook.Add("RenderScreenspaceEffects", "TeleportBloomEffectR", function()
            local endTime = bloomTimers[ply]
            if not endTime then return end

            local dt = endTime - CurTime()
            if dt <= 0 then
                bloomTimers[ply] = nil
                return
            end

            local fraction = dt / duration
            DrawBloom(0.55 * fraction, 8 * fraction, 5 * fraction, 5 * fraction, 1, 0, 1, 1, 1)
        end)
    end)

    net.Receive("TeleportSmokeR", function()
        local pos = net.ReadVector()
        local emitter = ParticleEmitter(pos)
        if not IsValid(emitter) then return end

        for i = 1, 10 do
            local particle = emitter:Add("particle/smokesprites_0001", pos + VectorRand()*30)
            if particle then
                particle:SetVelocity(VectorRand() * 50)
                particle:SetLifeTime(0)
                particle:SetDieTime(6)
                particle:SetStartAlpha(255)
                particle:SetEndAlpha(0)
                particle:SetStartSize(100)
                particle:SetEndSize(75)
                particle:SetColor(100, 100, 100)
                particle:SetAirResistance(50)
            end
        end

        emitter:Finish()
    end)
end

local function SwapPositionsWithBloom(ply, target)
    if not IsValid(ply) or not IsValid(target) then return end

    local plyPos = ply:GetPos()
    local targetPos = target:GetPos()

    local targetClass = target:GetClass()

    ply:SetPos(targetPos)

    if target:IsPlayer() then
        target:SetPos(plyPos)

    elseif target:IsNPC() or target:GetClass() == "prop_physics" then
        target:SetPos(plyPos)

    elseif targetClass == "book_cabinet_assault" then

		if ply:HasFlag("Cursed") then
        target:Remove()

        local secret = ents.Create("book_cabinet_other")
        if IsValid(secret) then
            secret:SetPos(plyPos+Vector(0,0,15))
            secret:SetAngles(Angle(0,0,0))
            secret:Spawn()
			ply:EmitSound("garrysmod/save_load1.wav", 100, 15)
	    ply:ScreenFade(SCREENFADE.IN, Color(120,0,0,100), 0.4, 0)
			SetGlobalBool("Cursed", false)
        end
  end
  
  if not ply:HasFlag("Cursed") then
  target:Remove()
  
  end
    end

    if SERVER then
        SendTeleportBloom(ply, 0.75)
        SendTeleportSmoke(ply:GetPos())

        if target:IsPlayer() then
            SendTeleportBloom(target, 0.75)
            SendTeleportSmoke(target:GetPos())

        elseif target:IsNPC() or target:GetClass() == "prop_physics" then
            SendTeleportSmoke(target:GetPos())
        end
    end

    ply:EmitSound("npc/assassin/ball_zap1.wav", 75, 100)

    if target:IsPlayer() then
        target:EmitSound("npc/assassin/ball_zap1.wav", 75, 100)
    end
end

function SWEP:PrimaryAttack()
    if not SERVER then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if CurTime() < (self.NextUseTime or 0) then return end
    local trace = util.TraceLine({
        start = ply:GetShootPos(),
        endpos = ply:GetShootPos() + ply:GetAimVector() * 15000,
        filter = ply
    })

    local target = trace.Entity
    if not IsValid(target) or (not target:IsPlayer() and not target:IsNPC() and target:GetClass() ~= "prop_physics" and target:GetClass() ~= "book_cabinet_assault") then
	 
	  ply:EmitSound("weapons/physcannon/physcannon_dryfire.wav", 100, 100)
        return
    end
if GetConVar("lotb_mana_system"):GetBool() == true then
    if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then
        return
    end
end
    self.NextUseTime = CurTime() + self.Cooldown
	if GetConVar("lotb_mana_system"):GetBool() == true then
    ply:RemoveAmmo(self.ManaCost, self.AmmoType)
	end
		ApplyBookEffect(ply, "rtpcd", "Reversed Chaos State", 7.5, Color(200, 100, 100))
				timer.Simple(7.5, function()
		RemoveBookEffect(ply, "rtpcd")
		end)
    SwapPositionsWithBloom(ply, target)
end
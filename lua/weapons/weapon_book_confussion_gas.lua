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
	["element_name666"] = { type = "Model", model = "models/headcrab.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, -1), angle = Angle(0, 180, 0), size = Vector(0.15, 0.15, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/combine_helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, -1.1), angle = Angle(0, 180, 0), size = Vector(0.17, 0.17, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(125, 255, 105, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/headcrab.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -1), angle = Angle(0, 180, 0), size = Vector(0.15, 0.15, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/combine_helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 0), angle = Angle(0, 180, 0), size = Vector(0.17, 0.14, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}






SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Crabby Gas Conduction"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to start gathering disorientating crabby gas for 2.5 seconds. Then, release it in a big area with 8 fast headcrabs that are friendly to you. When gas is released you are launched high into the air. Gas lasts for 8 seconds and causes screenshake."
SWEP.SubCategory = "Agility"

SWEP.Primary.DefaultClip 	= 5
SWEP.AmmoType = "book_mana"
SWEP.ManaCost = 5
SWEP.ReadSound = "npc/combine_gunship/gunship_missile1.wav"
SWEP.Cooldown = 10

SWEP.NextUseTime = 0
if SERVER then
    util.AddNetworkString("GasCloudParticles")
end

local GAS_RADIUS = 800 
local GAS_DURATION = 5 

local function ShakePlayer(ply)
    if not IsValid(ply) then return end
    local ang = Angle(
        math.sin(CurTime()*20)*10,
        math.sin(CurTime()*15)*10,
        math.sin(CurTime()*15)*10
    )
    ply:ViewPunch(ang)
end

local function FindSafeCrabPos(center, owner)
    for attempt = 1, 15 do
        local radius = math.max(40, 120 - attempt * 6) 
        local offset = VectorRand()
        offset.z = 0
        offset:Normalize()

        local testPos = center + offset * radius + Vector(0, 0, 10)

        local tr = util.TraceHull({
            start = testPos,
            endpos = testPos,
            mins = Vector(-16, -16, 0),
            maxs = Vector(16, 16, 32),
            mask = MASK_SOLID,
            filter = owner
        })

        if not tr.Hit then
            return testPos
        end
    end

    
    return owner:GetPos() + Vector(0, 0, 40)
end


local function SpawnFastHeadcrabs(pos, owner)
    for i = 1, 8 do
        local crab = ents.Create("npc_headcrab_fast")
        if not IsValid(crab) then continue end

        local safePos = FindSafeCrabPos(pos, owner)

        crab:SetPos(safePos)
        crab:SetAngles(Angle(0, math.random(0,360), 0))
        crab:SetOwner(owner)
        crab:AddRelationship("player D_LI 99") 
        crab:Spawn()
        crab:Activate()

        local phys = crab:GetPhysicsObject()
        if IsValid(phys) then
            phys:SetVelocity(VectorRand() * 200 + Vector(0,0,120))
        end
    end
end

local function CreateGasCloud(owner)
    if not IsValid(owner) then return end

    local cloud = ents.Create("prop_dynamic")
    if not IsValid(cloud) then return end

    cloud:SetModel("models/props_junk/PopCan01a.mdl")
    cloud:SetPos(owner:GetPos())
    cloud:SetNoDraw(true)
    cloud:SetSolid(SOLID_NONE)
    cloud:Spawn()
	SpawnFastHeadcrabs(owner:GetPos(), owner)
		    owner:EmitSound("ambient/explosions/explode_9.wav", 100, 145)

	
    local forward = owner:GetForward() * 500 
    local upward = Vector(0,0,800)           
    owner:SetVelocity(forward + upward)

    local startTime = CurTime()
    local timerName = "GasCloud_"..cloud:EntIndex()
    
    timer.Create(timerName, 0.1, GAS_DURATION*10, function()
        if not IsValid(cloud) then
            timer.Remove(timerName)
            return
        end

        if SERVER then
            net.Start("GasCloudParticles")
            net.WriteVector(cloud:GetPos())
            net.Broadcast()
        end

        for _, ply in pairs(player.GetAll()) do
            if ply:GetPos():Distance(cloud:GetPos()) <= GAS_RADIUS then
                ShakePlayer(ply)
            end
        end
    end)

    timer.Simple(GAS_DURATION, function()
        if IsValid(cloud) then cloud:Remove() end
        timer.Remove(timerName)
    end)
end

if CLIENT then
    net.Receive("GasCloudParticles", function()
        local pos = net.ReadVector()
        local emitter = ParticleEmitter(pos)
        if not IsValid(emitter) then return end

        local numParticles = 8 
        for i = 1, numParticles do
            local offset = VectorRand()
            offset:Normalize()
            offset = offset * math.Rand(0, GAS_RADIUS)

            local particle = emitter:Add("particle/smokesprites_0001", pos + offset)
            if particle then
                particle:SetVelocity(VectorRand() * 20)
                particle:SetLifeTime(0)
                particle:SetDieTime(5)
                particle:SetStartAlpha(100)
                particle:SetEndAlpha(0)
                particle:SetStartSize(math.Rand(30,50))
                particle:SetEndSize(math.Rand(40,70))
                particle:SetColor(140, 200, 140)
                particle:SetAirResistance(20)
                particle:SetGravity(Vector(0,0,10)) 
            end
        end

        emitter:Finish()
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
	    if GetConVar("lotb_mana_system"):GetBool() == true then

	ply:RemoveAmmo(self.ManaCost, self.AmmoType)
	end
	 ply:EmitSound("npc/zombie_poison/pz_alert1.wav", 100, 75)
		    ply:EmitSound("ambient/gas/steam2.wav", 100, 75)
				ApplyBookEffect(ply, "gas", "Gas release", 2.5, Color(0, 140, 0))

    timer.Simple(2.5, function()
        if not IsValid(ply) then return end
        CreateGasCloud(ply)
			RemoveBookEffect(ply, "gas")

		ApplyBookEffect(ply, "gas1", "Gas Cloud Duration", 8, Color(0, 180, 0))
		timer.Simple(8, function()
		RemoveBookEffect(ply, "gas1")
		end)
		ply:StopSound("ambient/gas/steam2.wav")
    end)
end
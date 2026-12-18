AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Unknown Artifact"
ENT.Author = "???"
ENT.Spawnable = false
ENT.AdminSpawnable = false


function ENT:Initialize()

	if SERVER then

		self:SetModel("models/props_combine/combine_mine01.mdl")

		self:PhysicsInit(SOLID_VPHYSICS)
		self:SetMoveType(MOVETYPE_NONE)
		self:SetSolid(SOLID_VPHYSICS)

		self:SetColor(Color(10,10,10))
		self:SetMaterial("models/debug/debugwhite")

		self.Skulls = {}

		self:SpawnSkulls()

	end

end


function ENT:SpawnSkulls()

	for i = 1,3 do

		local skull = ents.Create("prop_dynamic")
		if not IsValid(skull) then return end

		skull:SetModel("models/Gibs/HGIBS.mdl")
		skull:SetPos(self:GetPos() + Vector(0,0,40))
		skull:SetAngles(AngleRand())
		skull:Spawn()

		skull:SetParent(self)
		skull:SetMoveType(MOVETYPE_NONE)
		skull:SetSolid(SOLID_NONE)

		util.SpriteTrail(
			skull,
			0,
			Color(255,0,0),
			false,
			10,
			1,
			0.6,
			1/(10+1)*0.5,
			"trails/laser"
		)

		table.insert(self.Skulls, skull)

	end

end


function ENT:Think()

	if SERVER then

		if not self.SkullAngle then
			self.SkullAngle = 0
		end

		self.SkullAngle = self.SkullAngle + FrameTime() * 90

		local radius = 45
		local height = 45

		for k, skull in ipairs(self.Skulls) do

			if not IsValid(skull) then continue end

			local angle = self.SkullAngle + (k * 120)

			local pos = self:GetPos() +
				Vector(
					math.cos(math.rad(angle)) * radius,
					math.sin(math.rad(angle)) * radius,
					height
				)

			skull:SetPos(pos)
			skull:SetAngles(Angle(0, angle * 2, 0))

		end

		self:NextThink(CurTime())
		return true

	end

end


function ENT:OnRemove()

	if SERVER and self.Skulls then
		for _, skull in ipairs(self.Skulls) do
			if IsValid(skull) then
				skull:Remove()
			end
		end
	end

end



if CLIENT then

	function ENT:Think()

		if not self.NextSmoke then
			self.NextSmoke = CurTime() + math.Rand(0.25,1)
		end

		if CurTime() >= self.NextSmoke then
			self:EmitBlackSmoke()
			self.NextSmoke = CurTime() + math.Rand(0.25,1)
		end

	end


	function ENT:EmitBlackSmoke()

		local emitter = ParticleEmitter(self:GetPos() + Vector(0,0,10))
		if not emitter then return end

		for i = 1,12 do

			local particle = emitter:Add("particle/particle_smokegrenade", self:GetPos())

			if particle then

				particle:SetVelocity(VectorRand()*25 + Vector(0,0,50))
				particle:SetLifeTime(0)
				particle:SetDieTime(math.Rand(2,3))

				particle:SetStartAlpha(220)
				particle:SetEndAlpha(0)

				particle:SetStartSize(15)
				particle:SetEndSize(60)

				particle:SetRoll(math.Rand(0,360))

				particle:SetColor(5,5,5)

				particle:SetAirResistance(80)

			end

		end

		emitter:Finish()

	end

end

function ENT:Use(activator, caller)

	if not IsValid(activator) or not activator:IsPlayer() then return end

	if not activator.LastArtifactUse then
		activator.LastArtifactUse = 0
	end

	if CurTime() - activator.LastArtifactUse < 3 then
		return
	end
	activator.LastArtifactUse = CurTime()
	
	if activator:GetNWBool("final_ready", false) then
    self:StartFinalTrial(activator)
activator:StartLoopingSound("weapons/wave.ogg")
    return
end

	if activator:HasFlag("FifthTrialDone") and not activator:HasFlag("ritual_complete") then
		self:StartSixthTrial(activator)
		return
	end

	local wep = activator:GetActiveWeapon()

	if not IsValid(wep) then
		activator:ChatPrint("You feel like you want to give something to this artifact, but the required offering is way to unknown and banished for you...")
		return
	end

	if wep:GetClass() == "weapon_book_blank" then

		wep:Remove()

		activator:Give("weapon_book_scriptures")
		activator:EmitSound("garrysmod/save_load1.wav",100,15)

		activator:ScreenFade(SCREENFADE.IN, Color(120,0,0,100), 0.4, 0)

		activator:SetFlag("ritual_next_step", true)
		activator:SetFlag("Cursed", true)

		activator:ChatPrint("The artifact unleashes the contents of book... forbidden scriptures appear within your mind.")

	else

		activator:ChatPrint("You feel like you want to give something to this artifact, but the required offering is way to unknown and banished for you...")

	end

end



function ENT:StartSixthTrial(ply)

	if self.TrialActive == true then return end
	self.TrialActive = true
	self.TrialPlayer = ply

	ply:ChatPrint("The artifact awakens. Something awakens from the Void realm...")
	ply:EmitSound("beams/beamstart5.wav", 100, 75)
    ply:ScreenFade(SCREENFADE.IN, Color(120,0,0,100), 0.4, 0)
	ApplyBookEffect(
            ply,
            "artifacts",
            "The Trial",
            120,
            Color(200,0,200,255)
        )
		timer.Simple(10,function()
		if self.TrialActive == true then
		ply:EmitSound("friends/friend_online.wav", 100, 50)
    ply:ScreenFade(SCREENFADE.IN, Color(200,0,200,200), 1, 0)
	timer.Simple(10,function()
	if self.TrialActive == true then
	ply:EmitSound("friends/friend_online.wav", 100, 50)
    ply:ScreenFade(SCREENFADE.IN, Color(200,0,200,200), 1, 0)
	timer.Simple(10,function()
	if self.TrialActive == true then
	ply:EmitSound("friends/friend_online.wav", 100, 50)
    ply:ScreenFade(SCREENFADE.IN, Color(200,0,200,200), 1, 0)
	timer.Simple(10,function()
	if self.TrialActive == true then
	ply:EmitSound("friends/friend_online.wav", 100, 50)
    ply:ScreenFade(SCREENFADE.IN, Color(200,0,200,200), 1, 0)
	timer.Simple(10,function()
	if self.TrialActive == true then
	ply:EmitSound("friends/friend_online.wav", 100, 50)
    ply:ScreenFade(SCREENFADE.IN, Color(200,0,200,200), 1, 0)
	timer.Simple(10,function()
	if self.TrialActive == true then
	ply:EmitSound("friends/friend_online.wav", 100, 50)
    ply:ScreenFade(SCREENFADE.IN, Color(200,0,200,200), 1, 0)
	timer.Simple(10,function()
	if self.TrialActive == true then
	ply:EmitSound("friends/friend_online.wav", 100, 50)
    ply:ScreenFade(SCREENFADE.IN, Color(200,0,200,200), 1, 0)
	timer.Simple(10,function()
	if self.TrialActive == true then
	ply:EmitSound("friends/friend_online.wav", 100, 50)
    ply:ScreenFade(SCREENFADE.IN, Color(200,0,200,200), 1, 0)
	timer.Simple(10,function()
	if self.TrialActive == true then
	ply:EmitSound("friends/friend_online.wav", 100, 50)
    ply:ScreenFade(SCREENFADE.IN, Color(200,0,200,200), 1, 0)
	timer.Simple(10,function()
	if self.TrialActive == true then
	ply:EmitSound("friends/friend_online.wav", 100, 50)
    ply:ScreenFade(SCREENFADE.IN, Color(200,0,200,200), 1, 0)
	timer.Simple(10,function()
	if self.TrialActive == true then
	ply:EmitSound("friends/friend_online.wav", 100, 50)
    ply:ScreenFade(SCREENFADE.IN, Color(200,0,200,200), 1, 0)
	end
	end)
	end
	end)
	end
	end)
	end
	end)
	end
	end)
	end
	end)
	end
	end)
	end
	end)
	end
	end)
	
	end
	end)
		end
		end)
	local randomPos = ply:GetPos() + Vector(math.Rand(-4000,4000), math.Rand(-4000,4000), 500)

local trace = util.TraceLine({
	start = randomPos,
	endpos = randomPos - Vector(0,0,10000),
	mask = MASK_SOLID_BRUSHONLY
})

local spawnPos = trace.HitPos + Vector(0,0,25) 

	local target = ents.Create("sixth_trial_target")
	if not IsValid(target) then return end

	target:SetPos(spawnPos)
	target:Spawn()

	target.TrialOwner = ply
	target.ParentArtifact = self

	self.TrialTarget = target

	timer.Create("SixthTrialTimer_" .. ply:EntIndex(), 120, 1, function()

		if not IsValid(self) then return end
		if not IsValid(ply) then return end

		if IsValid(self.TrialTarget) then
		ply:EmitSound("weapons/strider_buster/strider_buster_detonate.wav", 100, 65)
    ply:ScreenFade(SCREENFADE.IN, Color(200,0,200,200), 1, 0)
			ply:Kill()
			RemoveBookEffect(ply,"artifacts")
			self.TrialActive = false
			self:Remove()
		end

	end)

end

ENT.FinalTrialWaves = {
    [1] = {
        {class = "npc_zombie", count = 3, health = 120,weapon = "none"},
		{class = "npc_zombie", count = 2, health = 70,weapon = "weapon_shotgun"},
        {class = "npc_headcrab", count = 2, health = 40,weapon = "weapon_pistol"},
    },
    [2] = {
        {class = "npc_zombie", count = 5, health = 120,weapon = "none"},
        {class = "npc_headcrab_fast", count = 3, health = 50,weapon = "weapon_pistol"},
        {class = "npc_headcrab", count = 2, health = 80,weapon = "weapon_pistol"},
    },
	[3] = {
        {class = "npc_zombie", count = 3, health = 60,weapon = "weapon_rpg"},
		{class = "npc_zombie", count = 3, health = 60,weapon = "weapon_shotgun"},
		{class = "npc_zombie", count = 3, health = 150,weapon = "none"},
        {class = "npc_fastzombie", count = 5, health = 150,weapon = "none"},
    },
    [4] = {
        {class = "npc_zombie", count = 3, health = 200,weapon = "none"},
        {class = "npc_fastzombie", count = 3, health = 120,weapon = "none"},
		{class = "npc_antlion", count = 3, health = 40,weapon = "none"},
		{class = "npc_fastzombie_torso", count = 3, health = 70,weapon = "none"},
    },
	  [5] = {
        {class = "npc_antlion", count = 5, health = 120,weapon = "none"},
		{class = "npc_antlion", count = 3, health = 40,weapon = "weapon_shotgun"},
		{class = "npc_fastzombie_torso", count = 5, health = 50,weapon = "none"},
    },
	  [6] = {
        {class = "npc_antlionguard", count = 1, health = 500,weapon = "none"},
		{class = "npc_antlion", count = 3, health = 100,weapon = "none"},
{class = "npc_antlion", count = 2, health = 75,weapon = "weapon_shotgun"},    }
}

function ENT:StartFinalTrial(ply)

	if self.FinalTrialActive then return end
	self.FinalTrialActive = true
	self.FinalPlayer = ply
	self.CurrentWave = 0

	ply:ChatPrint("The artifact trembles. The final ritual begins.")
	ply:EmitSound("ambient/levels/labs/teleport_preblast_suckin1.wav",100,80)

	timer.Create("FinalTrialWave_" .. ply:EntIndex(), 45, 0, function()

		if not IsValid(self) then return end
		if not IsValid(ply) then return end

		self:StartNextWave()

	end)

	self:StartNextWave()

end

function ENT:StartNextWave()

	self.CurrentWave = self.CurrentWave + 1

	if not IsValid(self.FinalPlayer) then return end
	local ply = self.FinalPlayer

	ply:ChatPrint("Wave "..self.CurrentWave.." approaches...")

	self:SpawnWaveNPCs(self.CurrentWave)

end

function ENT:SpawnWaveNPCs(wave)
    if not IsValid(self.FinalPlayer) then return end
    local ply = self.FinalPlayer
    local pos = ply:GetPos()

    local waveData = self.FinalTrialWaves[wave]
    if not waveData then
        ply:ChatPrint("The final trial is completed. You feel strange vibrations from the book.")
				ply:SetFlag("arg", true)
				ply:StopLoopingSound("weapons/wave.ogg")
			ply:EmitSound("garrysmod/save_load1.wav", 100, 15)
    ply:ScreenFade(SCREENFADE.IN, Color(120,0,0,100), 0.4, 0)
        timer.Remove("FinalTrialWave_"..ply:EntIndex())
        self.FinalTrialActive = false
        return
    end

    self.CurrentWaveNPCs = self.CurrentWaveNPCs or {}

    for _, npcInfo in ipairs(waveData) do
        for i = 1, npcInfo.count do

            local spawnPos = pos + Vector(
                math.Rand(-600,600),
                math.Rand(-600,600),
                0
            )

            local trace = util.TraceLine({
                start = spawnPos + Vector(0,0,200),
                endpos = spawnPos - Vector(0,0,500),
                mask = MASK_SOLID_BRUSHONLY
            })

            local npc = ents.Create(npcInfo.class)
            if not IsValid(npc) then continue end

            npc:SetPos(trace.HitPos + Vector(0,0,10))
            npc:Spawn()

            if npcInfo.health then
                npc:SetHealth(npcInfo.health)
                npc:SetMaxHealth(npcInfo.health)
            end

            if npcInfo.weapon then
                npc:Give(npcInfo.weapon)
                if npc.SetCurrentWeapon then
                    npc:SetCurrentWeapon(npcInfo.weapon)
                end
            end

      
            for _, other in ipairs(self.CurrentWaveNPCs) do
                if IsValid(other) then
                    npc:AddEntityRelationship(other, D_LI, 99)
                    other:AddEntityRelationship(npc, D_LI, 99)
                end
            end

         
            npc:AddEntityRelationship(ply, D_HT, 99)

            table.insert(self.CurrentWaveNPCs, npc)
        end
    end
end

hook.Add("PlayerDeath","FinalTrialFail",function(ply)

	local artifact = nil

	for _,ent in ipairs(ents.FindByClass("unknown_artifact")) do
		if ent.FinalPlayer == ply then
			artifact = ent
			break
		end
	end

	if not IsValid(artifact) then return end
	ply:StopLoopingSound("weapons/wave.ogg")
	timer.Remove("FinalTrialWave_"..ply:EntIndex())
	artifact.FinalTrialActive = false

end)
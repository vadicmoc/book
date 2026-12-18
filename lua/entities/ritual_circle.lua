AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Ritual Circle"
ENT.Author = "???"
ENT.Spawnable = false
ENT.AdminSpawnable = false

ENT.RequiredKills = 5
ENT.Radius = 100

function ENT:Initialize()

	if SERVER then
		self:SetModel("models/props_phx/gears/bevel36.mdl")
		self:PhysicsInit(SOLID_VPHYSICS)
		self:SetMoveType(MOVETYPE_NONE)
		self:SetSolid(SOLID_VPHYSICS)

		self:SetColor(Color(150,0,0))
		self:SetMaterial("models/flesh")

		self.KillCount = 0
		self.Stage = 1
	end

end


if SERVER then

hook.Add("OnNPCKilled","RitualCircleKillCheck",function(npc,attacker,inflictor)

	if not IsValid(attacker) then return end
	if not attacker:IsPlayer() then return end
	if not IsValid(inflictor) then return end

	if inflictor:GetClass() != "weapon_ritual_knife" then return end

	for _,circle in ipairs(ents.FindByClass("ritual_circle")) do

		if circle.Stage != 1 then continue end
		if circle:GetPos():Distance(npc:GetPos()) > circle.Radius then continue end

		circle.KillCount = circle.KillCount + 1

		if circle.KillCount >= circle.RequiredKills then
			circle:ActivateSecondStage(attacker)
		end

	end

end)

hook.Add("PlayerDeath","RitualCirclePlayerKillCheck",function(victim,inflictor,attacker)

	if not IsValid(attacker) then return end
	if not attacker:IsPlayer() then return end
	if not IsValid(inflictor) then return end

	if inflictor:GetClass() != "weapon_ritual_knife" then return end

	for _,circle in ipairs(ents.FindByClass("ritual_circle")) do

		if circle.Stage != 1 then continue end
		if circle:GetPos():Distance(victim:GetPos()) > circle.Radius then continue end

		circle.KillCount = circle.KillCount + 1

		if circle.KillCount >= circle.RequiredKills then
			circle:ActivateSecondStage(attacker)
		end

	end

end)

end


function ENT:ActivateSecondStage(owner)

	self.Stage = 2
	self.Owner = owner

	self:SetNWBool("BlackSmoke",true)

	self:EmitSound("ambient/levels/citadel/portal_beam_shoot5.wav")

end


function ENT:TryFinalRitual(ply)

	if self.Stage != 2 then return end
	if ply != self.Owner then return end

	if ply:GetPos():Distance(self:GetPos()) > self.Radius then return end

	if ply:GetAmmoCount("book_mana") < 37 then return end
	if ply:GetAmmoCount("book_mana") > 37 then return end
	ply:RemoveAmmo(37,"book_mana")

	local ent = ents.Create("further_notice")
	if not IsValid(ent) then return end

	ent:SetPos(self:GetPos() + Vector(0,0,-7))
	ent:Spawn()

	self:EmitSound("garrysmod/save_load1.wav", 100, 15)

	self:Remove()

end


if CLIENT then

	function ENT:Think()

		if not self.NextSmoke then
			self.NextSmoke = CurTime() + math.Rand(0.25,1)
		end

		if CurTime() >= self.NextSmoke then
			self:EmitSmoke()
			self.NextSmoke = CurTime() + math.Rand(0.25,1)
		end

	end


	function ENT:EmitSmoke()

		local emitter = ParticleEmitter(self:GetPos() + Vector(0,0,10))
		if not emitter then return end

		local black = self:GetNWBool("BlackSmoke",false)

		for i = 1,12 do

			local particle = emitter:Add("particle/particle_smokegrenade",self:GetPos())

			if particle then

				particle:SetVelocity(VectorRand()*25 + Vector(0,0,50))
				particle:SetLifeTime(0)
				particle:SetDieTime(math.Rand(2,3))

				particle:SetStartAlpha(220)
				particle:SetEndAlpha(0)

				particle:SetStartSize(15)
				particle:SetEndSize(60)

				particle:SetRoll(math.Rand(0,360))

				if black then
					particle:SetColor(10,10,10)
				else
					particle:SetColor(170,0,0)
				end

				particle:SetAirResistance(80)

			end

		end

		emitter:Finish()

	end

end
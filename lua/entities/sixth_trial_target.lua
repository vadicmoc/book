AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Unknown Rift"
ENT.Spawnable = false

function ENT:Initialize()

	self:SetModel("models/xqm/box5s.mdl")

	self:SetMoveType(MOVETYPE_NONE)
	self:SetSolid(SOLID_VPHYSICS)

	self:SetColor(Color(200,0,200))

end

function ENT:Use(activator)

	if not IsValid(activator) then return end
	if activator ~= self.TrialOwner then return end
	RemoveBookEffect(activator,"artifacts")
	activator:ChatPrint("When did you start being yourself?..")

	activator:EmitSound("friends/friend_online.wav", 100, 15)
    activator:ScreenFade(SCREENFADE.IN, Color(200,0,200,200), 1, 0)

activator:SetFlag("ritual_complete", true)
self.ParentArtifact.TrialActive = false
	timer.Remove("SixthTrialTimer_" .. activator:EntIndex())

	self:Remove()

end
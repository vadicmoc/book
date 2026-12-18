AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.Category = "Library of the Banished"
ENT.SubCategory = "Other"
ENT.Spawnable = true
ENT.AdminOnly = false

ENT.PrintName = "Leyline Cola Vending Machine"
ENT.Spawnable = true

function ENT:Initialize()

    if SERVER then
        self:SetModel("models/props_interiors/VendingMachineSoda01a.mdl")

        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)
		self:SetColor(Color(55,0,255,255))	
        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
        end

        self.NextUse = 0
    end

end

function ENT:Use(activator)

    if not IsValid(activator) or not activator:IsPlayer() then return end

    if CurTime() < self.NextUse then return end
    self.NextUse = CurTime() + 1

    local bottle = ents.Create("ent_mana_bottle")

    if not IsValid(bottle) then return end

    local pos = self:GetPos()
        + self:GetForward() * 28
        + self:GetUp() * -27

    bottle:SetPos(pos)
    bottle:SetAngles(self:GetAngles() + Angle(0,0,90))
    bottle:Spawn()
	
    local phys = bottle:GetPhysicsObject()

    if IsValid(phys) then
        phys:SetVelocity(
            self:GetForward() * 120 +
            Vector(0,0,40)
        )
    end

    self:EmitSound("buttons/button14.wav")

end


if CLIENT then
    function ENT:Draw()
        self:DrawModel()
        local ang = LocalPlayer():EyeAngles()
        local pos = self:GetPos() + Vector(0,0,60)
        cam.Start3D2D(pos, Angle(0, ang.y-90, 90), 0.2)
            draw.SimpleText("Leyline Cola Vending Machine", "DermaLarge", 0, 0, Color(0,0,255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        cam.End3D2D()
    end
end
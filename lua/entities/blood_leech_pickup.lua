AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Blood Milk"
ENT.Category = "Library of the Banished"
ENT.Spawnable = true
ENT.AdminOnly = false
ENT.SubCategory = "Other"

function ENT:Initialize()

    self:SetModel("models/props_junk/garbage_milkcarton002a.mdl")

    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
self:SetColor(Color(255,0,0))
    local phys = self:GetPhysicsObject()

    if IsValid(phys) then
        phys:Wake()
    end

end

function ENT:Use(activator, caller)

    if not IsValid(activator) then return end
    if not activator:IsPlayer() then return end

    local leech = activator:GetNWFloat("BloodLeech", 0)
    local maxLeech = 50

    -- Если Leech уже на максимуме — предмет не забирается
    if leech >= maxLeech then
        return
    end

    -- Не позволяет превысить максимум
    activator:SetNWFloat(
        "BloodLeech",
        math.min(leech + 10, maxLeech)
    )

    self:EmitSound("physics/flesh/flesh_bloody_break.wav")

    self:Remove()

end
if CLIENT then

    function ENT:Draw()
        self:DrawModel()

        local ang = LocalPlayer():EyeAngles()
        local pos = self:GetPos() + Vector(0,0,10)

        cam.Start3D2D(pos, Angle(0, ang.y-90, 90), 0.2)
            draw.SimpleText("Blood Milk",
                "DermaLarge",
                0,
                0,
                Color(180,40,40),
                TEXT_ALIGN_CENTER,
                TEXT_ALIGN_CENTER
            )
        cam.End3D2D()
    end

end
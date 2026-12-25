AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Snowgrave Statue"
ENT.Spawnable = false

if SERVER then

function ENT:Initialize()
    self:SetModel("models/hunter/misc/cone4x2mirrored.mdl")
    self:SetModelScale(0.4, 0)

    self:SetMaterial("models/shiny")
    self:SetColor(Color(180, 220, 255))

    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)

    self:SetCollisionGroup(COLLISION_GROUP_NONE)
self:AddSolidFlags(FSOLID_FORCE_WORLD_ALIGNED)
self:SetCustomCollisionCheck(true)
local phys = self:GetPhysicsObject()
if IsValid(phys) then
    phys:Wake()
    phys:EnableMotion(false)
    phys:EnableCollisions(true)
end
self:CollisionRulesChanged()
    self:SetUseType(SIMPLE_USE)
    self:SetHealth(50)

    timer.Simple(30, function()
        if IsValid(self) then
            self:Remove()
        end
    end)
end

function ENT:OnTakeDamage(dmg)
    self:SetHealth(self:Health() - dmg:GetDamage())

    if self:Health() <= 0 then
        self:EmitSound("physics/glass/glass_largesheet_break1.wav", 100, 120)
        self:Remove()
    end
end

end
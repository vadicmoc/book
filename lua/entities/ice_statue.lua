AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

if SERVER then

function ENT:Initialize()
    self:SetModel(self.ModelToCopy or "models/Humans/Charple01.mdl")

    self:SetMaterial("models/shiny")
    self:SetColor(Color(150, 200, 255))

    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_NONE)
    self:SetSolid(SOLID_VPHYSICS)

    self:SetHealth(64)

    self:EmitSound("weapons/freeze" .. math.random(1, 3) .. ".ogg", 90, math.random(95, 105))

    self.DieTime = CurTime() + 4
end

function ENT:Think()
    if CurTime() > self.DieTime then
        self:Shatter()
    end

    self:NextThink(CurTime())
    return true
end

function ENT:OnTakeDamage(dmg)
    self:SetHealth(self:Health() - dmg:GetDamage())

    if self:Health() <= 0 then
        self:Shatter()
    end
end

function ENT:Shatter()
    if self.Broken then return end
    self.Broken = true

    local pos = self:GetPos()

    for i = 1, 8 do
        local ang = (i / 8) * math.pi * 2
        local dir = Vector(math.cos(ang), math.sin(ang), 0)

        local shard = ents.Create("ice_shard")
        if not IsValid(shard) then continue end

        shard:SetPos(pos + Vector(0,0,40))
        shard:SetOwner(self:GetOwner())
        shard:Spawn()

        local phys = shard:GetPhysicsObject()
        if IsValid(phys) then
            phys:SetVelocity(dir * 600 + Vector(0,0,200))
        end
    end

    self:EmitSound("weapons/freeze_shatter" .. math.random(1, 3) .. ".ogg", 100, math.random(95, 105))
    self:Remove()
end

end
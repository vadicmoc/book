AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Ice Shield"
ENT.Spawnable = false
ENT.AdminOnly = false

if SERVER then
    function ENT:Initialize()
        self:SetModel("models/hunter/misc/sphere175x175.mdl")
        self:SetMaterial("models/shiny")
        self:SetColor(Color(120, 200, 255, 180))
        self:SetModelScale(1.2, 0)
        self:SetSolid(SOLID_NONE)
        self:SetMoveType(MOVETYPE_NONE)

        self.ShieldHP = 55
        self.DieTime  = CurTime() + 12

        local owner = self:GetOwner()
        if IsValid(owner) then
            -- подменяем размер под игрока
            self:SetParent(owner)
            self:SetLocalPos(Vector(0, 0, 40))
        end
    end

    function ENT:Think()
        local owner = self:GetOwner()
        if not IsValid(owner) or not owner:Alive() then
            self:Remove()
            return
        end
        if CurTime() > self.DieTime then
            self:Remove()
            return
        end
        -- следовать за владельцем
        self:SetPos(owner:GetPos() + Vector(0, 0, 40))
        self:NextThink(CurTime())
        return true
    end

    function ENT:TakeShieldDamage(amount)
        self.ShieldHP = self.ShieldHP - amount
        if self.ShieldHP <= 0 then
            self:Shatter()
            return true
        end
        return false
    end

    function ENT:Shatter()
        if self.Broken then return end
        self.Broken = true

        local pos = self:GetPos()
        local owner = self:GetOwner()

        for i = 1, 8 do
            local ang = (i / 8) * math.pi * 2
            local dir = Vector(math.cos(ang), math.sin(ang), math.Random(0.1, 0.4))
            local shard = ents.Create("ice_shard")
            if not IsValid(shard) then continue end
            shard:SetPos(pos)
            shard:SetOwner(IsValid(owner) and owner or self)
            shard:Spawn()
            shard.DieTime = CurTime() + 3
            local phys = shard:GetPhysicsObject()
            if IsValid(phys) then
                phys:SetVelocity(dir * 600 + Vector(0, 0, 200))
            end
        end

        self:EmitSound("physics/glass/glass_largesheet_break1.wav", 100, 120)
        self:Remove()
    end

    function ENT:OnRemove()
        local owner = self:GetOwner()
        if IsValid(owner) and owner._IceShield == self then
            owner._IceShield = nil
        end
    end
end

if CLIENT then
    function ENT:Draw()
        self:DrawModel()
        local dlight = DynamicLight(self:EntIndex())
        if dlight then
            dlight.pos = self:GetPos()
            dlight.r = 120
            dlight.g = 200
            dlight.b = 255
            dlight.brightness = 2
            dlight.Decay = 600
            dlight.Size = 220
            dlight.DieTime = CurTime() + 0.1
        end
    end
end
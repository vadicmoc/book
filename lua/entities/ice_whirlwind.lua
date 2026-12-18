AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Ice Whirlwind"
ENT.Spawnable = false
ENT.AdminOnly = false

if SERVER then
    function ENT:Initialize()
        self:SetSolid(SOLID_NONE)
        self:SetMoveType(MOVETYPE_NONE)
        self:SetNoDraw(true)

        self.Duration = 3
        self.EndTime  = CurTime() + self.Duration
        self.Height   = math.Rand(500, 800)
        self.AngSpeed = 260     -- медленнее
        self.Amplitude = 18     -- маленькая амплитуда
        self.Victim   = self.Victim

        if IsValid(self.Victim) then
            self.Victim:SetNWBool("BookDota_Stunned", true)
            self.Victim:Freeze(true)
            self.Victim:SetMoveType(MOVETYPE_NONE)
            self.StartPos = self.Victim:GetPos()
        end
    end

    function ENT:Think()
        if not IsValid(self.Victim) or not self.Victim:Alive() then
            self:Remove()
            return
        end
        if CurTime() > self.EndTime then
            self:Release()
            return
        end

        local progress = 1 - math.Clamp((self.EndTime - CurTime()) / self.Duration, 0, 1)
        local yaw = CurTime() * self.AngSpeed
        local offset = Vector(
            math.cos(math.rad(yaw)) * self.Amplitude,
            math.sin(math.rad(yaw)) * self.Amplitude,
            0
        )

        local newPos = self.StartPos + offset + Vector(0, 0, self.Height)
        self.Victim:SetPos(newPos)
        self.Victim:SetVelocity(Vector(0, 0, 0))
        self.Victim:SetAngles(Angle(0, yaw, 0))

        self:NextThink(CurTime())
        return true
    end

    function ENT:Release()
        local v = self.Victim
        if IsValid(v) then
            v:Freeze(false)
            v:SetMoveType(MOVETYPE_WALK)
            v:SetNWBool("BookDota_Stunned", false)
            v:SetVelocity(Vector(0, 0, -200))
        end
        self:Remove()
    end

    function ENT:OnRemove()
        if IsValid(self.Victim) then
            self.Victim:Freeze(false)
            if self.Victim:GetMoveType() ~= MOVETYPE_WALK then
                self.Victim:SetMoveType(MOVETYPE_WALK)
            end
            self.Victim:SetNWBool("BookDota_Stunned", false)
        end
    end
end
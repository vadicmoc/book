AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.Model = "models/Gibs/HGIBS.mdl" -- можешь заменить

function ENT:Initialize()
    if SERVER then
        self:SetModel("models/Gibs/HGIBS.mdl")
        self:SetNoDraw(false)
        self:DrawShadow(false)
		self.Speed = 200 -- или любое значение
		        self:SetModelScale(3, 0)
	 self:SetColor(Color(100,255,255,120))
	 self:SetRenderMode(RENDERMODE_TRANSALPHA)
self.LifeTime = CurTime() + 60
        -- важно: только SERVER
        util.SpriteTrail(
            self,            -- parent
            0,               -- attachment
            Color(150, 200, 255),
            false,
            32,              -- start width
            0,               -- end width
            5,               -- lifetime (как ты хотел)
            1 / (16 + 0),    -- texture res
            "trails/laser.vmt"
        )
    end
end

function ENT:Think()
    if not IsValid(self:GetOwner()) then self:Remove() return end

    -- если цель умерла
    if not IsValid(self.Target) then
        self:Explode()
        return
    end

    local dir = (self.Target:WorldSpaceCenter() - self:GetPos()):GetNormalized()
    self:SetPos(self:GetPos() + dir * self.Speed * FrameTime())
	local ang = dir:Angle()
self:SetAngles(ang)
    -- проверка попадания
    if self:GetPos():Distance(self.Target:GetPos()) < 50 then
        self:HitTarget()
        return
    end

    if CurTime() > self.LifeTime then
        self:Remove()
    end

    self:NextThink(CurTime())
    return true
end

function ENT:HitTarget()
    if not SERVER then return end

    local owner = self:GetOwner()
    local target = self.Target

    if IsValid(owner) and owner:IsPlayer() then
        owner:SetHealth(owner:Health() + 30)

        if owner.SetArmor then
            owner:SetArmor(owner:Armor() + 15)
        end
    end

    if IsValid(target) then
 
if target:IsPlayer() then
    target:Freeze(true)

    timer.Simple(0.8, function()
        if IsValid(target) then
            target:Freeze(false)
        end
    end)

elseif target:IsNPC() then
    -- для NPC используем другой способ
    target:SetSchedule(SCHED_NPC_FREEZE)

    timer.Simple(0.8, function()
        if IsValid(target) then
            target:SetSchedule(SCHED_NONE)
        end
    end)
end
 
    end
		self:EmitSound("npc/assassin/ball_zap1.wav")

    self:Remove()
end

function ENT:Explode()
    if not SERVER then return end

    if self.Exploded then return end
    self.Exploded = true

    local owner = self:GetOwner()

    if IsValid(owner) and owner:IsPlayer() then
        owner:SetHealth(owner:Health() + 40)

        if owner.SetArmor then
            owner:SetArmor(owner:Armor() + 20)
        end
    end
		self:EmitSound("npc/assassin/ball_zap1.wav")


    self:Remove()
end
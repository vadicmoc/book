AddCSLuaFile()

ENT.Base = "base_nextbot"
ENT.PrintName = "Clay Golem"
ENT.Spawnable = false

ENT.FollowDistance = 220
ENT.DetectionRadius = 750
ENT.AttackRange = 85
ENT.Damage = 24
ENT.AttackDelay = 2
ENT.Lifetime = 300

if CLIENT then return end

function ENT:Initialize()
    self:SetModel("models/player/soldier_stripped.mdl")
    self:SetSolid(SOLID_BBOX)
    self:SetMoveType(MOVETYPE_STEP)
    self:SetCollisionGroup(COLLISION_GROUP_NPC)
    self:SetMaterial("models/props_wasteland/dirtwall001a")
    self.WalkSpeed = 150
    self.RunSpeed = 200

    self:SetHealth(350)
    self.NextAttack = 0
    self.CurrentActivity = ACT_HL2MP_IDLE

    if IsValid(self.loco) then
        self.loco:SetDesiredSpeed(self.WalkSpeed)
        self.loco:SetAcceleration(800)
        self.loco:SetDeceleration(800)
        self.loco:SetStepHeight(22)
    end

    -- Таймер жизни
    timer.Simple(self.Lifetime, function()
        if IsValid(self) then
            self:RemoveMinion()
        end
    end)
end

-- КЛЮЧЕВОЕ ИСПРАВЛЕНИЕ: Отвечает за просчёт шагов и движение ног Playermodel
function ENT:BodyUpdate()
    local act = self:GetActivity()
    if act == ACT_HL2MP_WALK or act == ACT_HL2MP_RUN_FAST or act == ACT_HL2MP_RUN or act == ACT_WALK or act == ACT_RUN then
        self:BodyMoveXY()
    else
        self:FrameAdvance()
    end
end

function ENT:RemoveMinion()
    if IsValid(self.OwnerPlayer) and IsValid(self.OwnerPlayer.LichSkeletons) then
        table.RemoveByValue(self.OwnerPlayer.LichSkeletons, self)
    end
    self:Remove()
end

function ENT:UpdateActivity(act, speed)
    if IsValid(self.loco) then
        self.loco:SetDesiredSpeed(speed)
    end
    
    if self.CurrentActivity ~= act then
        self.CurrentActivity = act
        self:StartActivity(act)
    end
end

function ENT:OnTakeDamage(dmg)
    if not IsValid(self) then return end

    local newHealth = self:Health() - dmg:GetDamage()
    self:SetHealth(newHealth)

    if dmg:IsBulletDamage() then
        self:EmitSound("physics/body/body_medium_impact_hard1.wav", 75, 100)
    end

    if newHealth <= 0 then
        self:RemoveMinion()
    end
end

function ENT:FindEnemy()
    if not IsValid(self.OwnerPlayer) then return nil end

    local origin = self:GetPos()
    local candidates = ents.FindInSphere(origin, self.DetectionRadius)
    local closestEnemy = nil
    local closestDist = (self.DetectionRadius * self.DetectionRadius) + 1

    for _, ent in ipairs(candidates) do
        if IsValid(ent) and ent ~= self and ent ~= self.OwnerPlayer and ent:Health() > 0 then
            -- Игнорируем владельца и других скелетов того же владельца
            if ent:GetClass() == self:GetClass() and ent.OwnerPlayer == self.OwnerPlayer then
                continue
            end

            -- Ищем только игроков и NPC / NextBot
            if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
                local dist = origin:DistToSqr(ent:GetPos())
                if dist < closestDist then
                    closestDist = dist
                    closestEnemy = ent
                end
            end
        end
    end

    return closestEnemy
end

function ENT:RunBehaviour()
    while true do
        if not IsValid(self.OwnerPlayer) or not self.OwnerPlayer:Alive() then
            self:RemoveMinion()
            return
        end

        local enemy = self:FindEnemy()

        if IsValid(enemy) then
            -- ПОГОНЯ И АТАКА
            self:UpdateActivity(ACT_HL2MP_RUN_FAST, self.RunSpeed)

            local path = Path("Follow")
            path:SetMinLookAheadDistance(100)
            path:SetGoalTolerance(40)

            while IsValid(enemy) and enemy:Health() > 0 do
                local dist = self:GetPos():Distance(enemy:GetPos())

                if dist <= self.AttackRange then
                    self:DoAttack(enemy)
                else
                    path:Compute(self, enemy:GetPos())
                    path:Update(self)
                end

                if self:GetPos():Distance(self.OwnerPlayer:GetPos()) > self.DetectionRadius * 1.5 then
                    break
                end

                coroutine.yield()
            end
        else
            -- СЛЕДОВАНИЕ ЗА ВЛАДЕЛЬЦЕМ
            local ownerDist = self:GetPos():Distance(self.OwnerPlayer:GetPos())

            if ownerDist > self.FollowDistance then
                self:UpdateActivity(ACT_HL2MP_WALK, self.WalkSpeed)
                
                local path = Path("Follow")
                path:SetMinLookAheadDistance(100)
                path:SetGoalTolerance(self.FollowDistance - 20)
                path:Compute(self, self.OwnerPlayer:GetPos())
                path:Update(self)
            else
                self:UpdateActivity(ACT_HL2MP_IDLE, 0)
            end
        end

        coroutine.yield()
    end
end

function ENT:DoAttack(ent)
    if CurTime() < self.NextAttack then return end
    if not IsValid(ent) then return end

    self.NextAttack = CurTime() + self.AttackDelay

    if IsValid(self.loco) then
        self.loco:FaceTowards(ent:GetPos())
    end

    self:RestartGesture(ACT_GMOD_GESTURE_MELEE_SHOVE_1HAND)
    self:EmitSound("npc/zombie/claw_strike1.wav", 75, 120)

    timer.Simple(0.2, function()
        if IsValid(self) and IsValid(ent) and self:GetPos():Distance(ent:GetPos()) <= (self.AttackRange + 20) then
            local dmg = DamageInfo()
            dmg:SetDamage(self.Damage)
            dmg:SetAttacker(IsValid(self.OwnerPlayer) and self.OwnerPlayer or self)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_SLASH)

            ent:TakeDamageInfo(dmg)
        end
    end)
end
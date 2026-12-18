AddCSLuaFile()

ENT.Base = "base_nextbot"
ENT.PrintName = "Blademaster Clone"
ENT.Spawnable = false

ENT.FollowDistance = 120
ENT.DetectionRadius = 750
ENT.AttackRange = 75
ENT.Damage = 3
ENT.AttackDelay = 1.2
ENT.Lifetime = 10

-- Хук проверки коллизии между владельцем и его клонами (работает и на SERVERE, и на CLIENTE)
hook.Add("ShouldCollide", "BM_CloneNoOwnerCollision", function(ent1, ent2)
    if not IsValid(ent1) or not IsValid(ent2) then return end

    local ply, clone
    if ent1:IsPlayer() and ent2:GetClass() == "npc_blademaster" then
        ply, clone = ent1, ent2
    elseif ent2:IsPlayer() and ent1:GetClass() == "npc_blademaster" then
        ply, clone = ent2, ent1
    end

    if ply and clone and IsValid(clone.OwnerPlayer) then
        -- Отключаем коллизию, если клон принадлежит этому игроку
        if clone.OwnerPlayer == ply then
            return false
        end
    end
end)

if CLIENT then return end

function ENT:Initialize()
    local model = IsValid(self.OwnerPlayer) and self.OwnerPlayer:GetModel() or "models/player/phoenix.mdl"
    local colar = IsValid(self.OwnerPlayer) and self.OwnerPlayer:GetColor() or Color(255, 255, 255)
    
    self:SetModel(model)
    self:SetColor(colar)
    self:SetSolid(SOLID_BBOX)
    self:SetMoveType(MOVETYPE_STEP)
    self:SetCollisionGroup(COLLISION_GROUP_NPC)
    
    -- Включаем кастомную проверку коллизий для клона и его владельца
    self:SetCustomCollisionCheck(true)
    if IsValid(self.OwnerPlayer) then
        self.OwnerPlayer:SetCustomCollisionCheck(true)
    end

    self.WalkSpeed = 170
    self.RunSpeed = 340

    self:SetHealth(25)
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
            if IsValid(self.OwnerPlayer) then
                RemoveBookEffect(self.OwnerPlayer, "illusion")
            end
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
        if not SCK_IsValidMinionEnemy(self, ent) then continue end
        if ent.Health and ent:Health() <= 0 then continue end

        local dist = origin:DistToSqr(ent:GetPos())
        if dist < closestDist then
            closestDist = dist
            closestEnemy = ent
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
    self:EmitSound("weapons/knife/knife_hit1.wav", 75, 120)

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
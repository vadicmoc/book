AddCSLuaFile()

ENT.Base = "base_nextbot"
ENT.PrintName = "Skeleton Rocket Minion"
ENT.Spawnable = false

ENT.FollowDistance = 200
ENT.DetectionRadius = 3500
ENT.AttackRange = 3500
ENT.Damage = 24
ENT.AttackDelay = 3
ENT.Lifetime = 35
if CLIENT then return end
-- Инициализация
function ENT:Initialize()
    self:SetModel("models/player/skeleton.mdl")
    self:SetSolid(SOLID_BBOX)
	self:SetModelScale(2, 0)
	
    self:SetMoveType(MOVETYPE_STEP)
    self:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
    self:SetCustomCollisionCheck(true)
	self:SetMaterial("models/flesh")
	self:SetColor(Color(160,0,0))
	--self:SetCollisionBounds(Vector(-32, -32, 0), Vector(32, 32, 128))
    self.WalkSpeed = 210
    self.RunSpeed = 420

 --   self.MaxHealth = 10000
   -- self.Health = self.MaxHealth
	self:SetHealth(350) -- установка
--	self:Health() 
    self.NextAttack = 0
    self.CurrentSequence = nil

    -- Начальная анимация idle
    self:SetIdle()

    -- Таймер жизни
timer.Simple(self.Lifetime or 35, function()
    if not IsValid(self) then return end

    if IsValid(self.OwnerPlayer) then
        RemoveBookEffect(self.OwnerPlayer, "bonersBehe")
    end

    self:Remove()
end)
end

function ENT:GetSafeLoco()
    if not IsValid(self.loco) then
        local ok, loco = pcall(function() return self:GetLocomotor() end)
        if ok and loco then
            self.loco = loco
            self.loco:SetDesiredSpeed(self.WalkSpeed)
            self.loco:SetAcceleration(900)
            self.loco:SetDeceleration(900)
            self.loco:SetStepHeight(20)
        end
    end
    return self.loco
end

-- Анимации
function ENT:SetIdle()
    if self.CurrentSequence == "idle" then return end
    local seq = self:LookupSequence("idle_all_01")
    if seq and seq > 0 then
        self:ResetSequence(seq)
        self:SetPlaybackRate(1)
        self.CurrentSequence = "idle"
    end
    local loco = self:GetSafeLoco()
    if loco then
        loco:SetDesiredSpeed(0)
    end
end

function ENT:SetWalk()
    if self.CurrentSequence == "walk" then return end
    local seq = self:LookupSequence("menu_walk")
    if seq and seq > 0 then
        self:ResetSequence(seq)
        self:SetPlaybackRate(1)
        self.CurrentSequence = "walk"
    end
    local loco = self:GetSafeLoco()
    if loco then
        loco:SetDesiredSpeed(self.WalkSpeed)
    end
end

function ENT:SetRun()
    if self.CurrentSequence == "run" then return end
    local seq = self:LookupSequence("menu_run") -- если есть, иначе используем walk
    if seq and seq > 0 then
        self:ResetSequence(seq)
        self:SetPlaybackRate(1)
        self.CurrentSequence = "run"
    else
        self:SetWalk()
    end
    local loco = self:GetSafeLoco()
    if loco then
        loco:SetDesiredSpeed(self.RunSpeed)
    end
end

function ENT:SetAttack()
    if self.CurrentSequence == "attack" then return end
    local seq = self:LookupSequence("ACT_GMOD_GESTURE_MELEE_SHOVE_1HAND") -- любое подходящее
    if seq and seq > 0 then
        self:ResetSequence(seq)
        self:SetPlaybackRate(1)
        self.CurrentSequence = "attack"
		self:SetSequence(seq)
    end
    local loco = self:GetSafeLoco()
    if loco then
        loco:SetDesiredSpeed(0)
    end
end

-- Урон
function ENT:OnTakeDamage(dmg)
    if not IsValid(self) then return end

    local newHealth = self:Health() - dmg:GetDamage()
    self:SetHealth(newHealth)

    if dmg:IsBulletDamage() then
        self:EmitSound("physics/body/body_medium_impact_hard1.wav", 75, 100)
    end

    if newHealth <= 0 then
        if IsValid(self.OwnerPlayer) then
            RemoveBookEffect(self.OwnerPlayer, "bonersBehe")
        end
        self:Remove()
    end
end

-- Основной цикл NextBot
function ENT:RunBehaviour()
    while true do
        if not IsValid(self.OwnerPlayer) or not self.OwnerPlayer:Alive() then
            if IsValid(self.OwnerPlayer) then
                RemoveBookEffect(self.OwnerPlayer, "bonersBehe")
            end
            self:Remove()
            return
        end

        local enemy = self:FindEnemy()
        if IsValid(enemy) then
            self:ChaseEnemy(enemy)
        else
            self:FollowOwner()
        end

        coroutine.yield()
    end
end

-- Следуем за владельцем
function ENT:FollowOwner()
    if not IsValid(self.OwnerPlayer) then return end

    local targetPos = self.OwnerPlayer:GetPos() - self.OwnerPlayer:GetForward() * 80
    local dist = self:GetPos():Distance(self.OwnerPlayer:GetPos())

    if dist > self.FollowDistance then
        self:SetWalk()
       self:MoveToPos(targetPos, {
    tolerance = 60,
    filter = function(ent)
        if ent:GetClass() == "npc_necromancer_skeleton_rocket" then return false end
        if ent == self.OwnerPlayer then return false end
        return true
    end
})
    else
        self:SetIdle()
    end
end

-- Поиск врага
function ENT:ChaseEnemy(enemy)
    if not IsValid(enemy) then return end


    self:SetRun()

    while IsValid(enemy) and enemy:Health() > 0 do
        if not IsValid(self.OwnerPlayer) then return end

        local distToEnemy = self:GetRangeTo(enemy)
        

        local distToOwner = self:GetPos():Distance(self.OwnerPlayer:GetPos())
        if distToOwner > 300 then
            self:FollowOwner()

        elseif distToEnemy <= self.AttackRange then
            self.loco:FaceTowards(enemy:GetPos())
            self:Attack(enemy)
            coroutine.wait(0.5)

        else
            local idealPos = self.OwnerPlayer:GetPos() + (enemy:GetPos() - self.OwnerPlayer:GetPos()):GetNormalized() * 200
            self:MoveToPos(idealPos, {tolerance = 80})
        end

        coroutine.yield()
    end
end


-- Поиск врага с проверкой валидности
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

-- Атака
function ENT:Attack(ent)
    if CurTime() < self.NextAttack then return end
    if not IsValid(ent) then return end
    if ent == self.OwnerPlayer then return end

    self:SetAttack()
    self.loco:FaceTowards(ent:GetPos())


    local selfPos = self:GetPos()
    if not selfPos then return end
    
    local startPos = selfPos + Vector(0, 0, 50) + self:GetForward() * 20
    local targetPos = ent:WorldSpaceCenter() or ent:GetPos()
    if not targetPos then return end
    
    local dir = (targetPos - startPos):GetNormalized()

    local bone = ents.Create("behemoth_rocket_skele")
    if IsValid(bone) then
        bone:SetPos(startPos)
        bone:SetAngles(dir:Angle())
        bone.Owner = IsValid(self.OwnerPlayer) and self.OwnerPlayer or self
        bone:Spawn()
        bone:Activate()
    end

    self.NextAttack = CurTime() + self.AttackDelay
    self:EmitSound("npc/zombie/claw_strike1.wav", 75, 40)

    timer.Simple(0.3, function()
        if IsValid(self) then
            self:SetWalk()
        end
    end)
end




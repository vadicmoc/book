AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "Sling Projectile"
ENT.Spawnable = false
ENT.AdminOnly = true

local MODELS = {
    nut   = "models/hunter/misc/sphere025x025.mdl",
    stone = "models/props_junk/rock001a.mdl",
    skull = "models/Gibs/HGIBS.mdl",
    arc   = "models/hunter/misc/sphere025x025.mdl",   -- тот же шар
}

local MATERIALS = {
    nut   = "models/props_foliage/tree_deciduous_01a_trunk",
    stone = "",
    skull = "",
    arc   = "models/props_combine/stasisfield_beam",   -- светящаяся текстура
}

local SCALES = {
    nut   = 1.0,
    stone = 0.6,
    skull = 0.45,
    arc   = 0.8,
}

local AMMO_PHYS = {
    nut   = { gravity = 900,  drag = 0.998, radius = 8  },
    stone = { gravity = 1500, drag = 0.997, radius = 10 },
    skull = { gravity = 1100, drag = 0.999, radius = 12 },
    arc   = { gravity = 400,  drag = 0.999, radius = 14 },
}

-- =========================================================
-- КРИВАЯ УРОНА ОТ ДИСТАНЦИИ
-- =========================================================
local DAMAGE_CURVE = {
    minMult     = 0.25,
    sweetMult   = 1.00,
    sweetMin    = 500,
    sweetMax    = 1200,
    falloffEnd  = 2400,
    farMult     = 0.30,
}

local function GetDistanceDamageMult(dist)
    local c = DAMAGE_CURVE
    if dist <= c.sweetMin then
        local t = dist / c.sweetMin
        return c.minMult + (c.sweetMult - c.minMult) * t
    elseif dist <= c.sweetMax then
        return c.sweetMult
    elseif dist <= c.falloffEnd then
        local t = (dist - c.sweetMax) / (c.falloffEnd - c.sweetMax)
        return c.sweetMult + (c.farMult - c.sweetMult) * t
    else
        return c.farMult
    end
end

-- =========================================================
-- ЭФФЕКТЫ ПО ТИПУ СНАРЯДА
-- =========================================================
local STONE_FLAT_DAMAGE   = 8
local STONE_SLOW_DURATION = 2.5
local STONE_SLOW_FACTOR   = 0.45   -- 45% скорости на 2 сек

local NUT_RICOCHETS       = 3
local NUT_RICOCHET_FALLOFF = 0.75   -- 60% урона от предыдущего прыжка
local NUT_RICOCHET_RANGE  = 700    -- радиус поиска следующей цели
local NUT_RICOCHET_DELAY  = 0.2   -- сек между прыжками

local SKULL_AOE_RADIUS    = 155
local SKULL_AOE_MULT      = 0.65   -- 50% от урона по главной цели
local ARC_BURN_DURATION = 2.0
local ARC_BURN_TICK     = 0.5
local ARC_BURN_DPS_MULT = 0.15   -- 15% от главного урона в секунду
local LIFETIME = 10

-- =========================================================
-- ВСПОМОГАТЕЛЬНЫЕ
-- =========================================================
local function IsLivingTarget(ent, owner)
    if not IsValid(ent) then return false end
    if ent == owner then return false end
    if ent:IsWorld() then return false end

    if ent:IsPlayer() then
        return ent:Alive()
    end
    if ent:IsNPC() or ent:IsNextBot() then
        return not (ent.Health and ent:Health() <= 0)
    end
    if ent.Health and ent:Health() > 0 then
        return true
    end
    return false
end

-- Приоритет рикошета: игроки > крипы > NPC
local function GetRicochetPriority(ent)
    if not IsValid(ent) then return 0 end
    if ent:IsPlayer() then return 3 end
    if ent.CreepClass or (ent.GetClass and ent:GetClass():find("creep", 1, true)) then
        return 2
    end
    if ent:IsNPC() or ent:IsNextBot() then return 1 end
    return 0
end

if SERVER then

function ENT:Initialize()
    local ammoType = self.AmmoType or "stone"
    local phys = AMMO_PHYS[ammoType] or AMMO_PHYS.stone

    self:SetModel(MODELS[ammoType] or MODELS.stone)
    self:SetModelScale(SCALES[ammoType] or 0.3, 0)

    local mat = MATERIALS[ammoType]
    if mat and mat ~= "" then
        self:SetMaterial(mat)
    end
	    if ammoType == "arc" then
        self:SetColor(Color(180, 100, 255, 255))
        self:SetRenderMode(RENDERMODE_TRANSALPHA)


    end
    self:SetSolid(SOLID_NONE)
    self:SetMoveType(MOVETYPE_NONE)
    self:SetCollisionGroup(COLLISION_GROUP_NONE)
    self:SetNotSolid(true)
    self:DrawShadow(false)

    self.Damage   = self.Damage or 30
    self.Speed    = self.Speed or 1500
    self.Charge   = self.Charge or 0
    self.HitOnce  = false

    self.StartPos = self:GetPos()

    self.Gravity  = phys.gravity
    self.Drag     = phys.drag
    self.Radius   = phys.radius

    self.Velocity = (self.Direction or self:GetAngles():Forward()) * self.Speed
    self.Velocity:Normalize()
    self.Velocity = self.Velocity * self.Speed

    self:SetAngles(self.Velocity:Angle())

    self.IgnoreOwnerUntil = CurTime() + 0.10

    -- Орех: список уже поражённых целей (без повторов)
    self.RicochetHitList = {}
    self._ricochetWaitUntil  = nil
    self._ricochetPendingDir = nil
    if ammoType == "arc" then
        util.SpriteTrail(self, 0, Color(180, 100, 255, 180), false, 5, 1, 0.3, 1 / 30, "trails/plasma")
    else
        util.SpriteTrail(self, 0, Color(255, 255, 255, 80), false, 3, 1, 0.3, 1 / 30, "trails/smoke")
    end
    timer.Simple(LIFETIME, function()
        if IsValid(self) then self:Remove() end
    end)
end

function ENT:PhysicsUpdate(phys)
end

function ENT:Think()
    if self.HitOnce then return end

    local owner = self.OwnerPlayer
    local pos   = self:GetPos()
    local dt    = engine.TickInterval()

    -- =========================================================
    -- ПАУЗА МЕЖДУ ОТСКОКАМИ ОРЕХА
    -- =========================================================
    if self._ricochetWaitUntil then
        if CurTime() < self._ricochetWaitUntil then
            -- Снаряд «висит» на месте — только крутим модель
            self:SetAngles(self:GetAngles() + Angle(0, 720 * dt, 0))
            self:NextThink(CurTime())
            return true
        end

        -- Пауза закончилась — выпускаем к следующей цели
        local dir = self._ricochetPendingDir
        self._ricochetWaitUntil  = nil
        self._ricochetPendingDir = nil

        if dir then
            self.Velocity = dir * (self.Speed * 0.85)
        end
        -- дальше — обычный полёт
    end

    -- =========================================================
    -- ОБЫЧНЫЙ ПОЛЁТ
    -- =========================================================
    self.Velocity.z = self.Velocity.z - self.Gravity * dt
    self.Velocity = self.Velocity * self.Drag

    local step = self.Velocity * dt

    local ignoreList = self.RicochetHitList or {}

    local tr = util.TraceHull({
        start  = pos,
        endpos = pos + step,
        filter = function(ent)
            if ent == self then return false end
            if IsValid(owner) and ent == owner then return false end
            if self.AmmoType == "nut" or self.AmmoType == "arc" then
                for _, h in ipairs(ignoreList) do
                    if h == ent then return false end
                end
            end
		  return true
        end,
        mins   = Vector(-self.Radius, -self.Radius, -self.Radius),
        maxs   = Vector(self.Radius, self.Radius, self.Radius),
        mask   = MASK_SHOT,
    })

    if tr.Hit then
        self:SetPos(tr.HitPos)
        self:HandleImpact(tr)
        return
    end

    self:SetPos(pos + step)
    self:SetAngles(self.Velocity:Angle())

    self:NextThink(CurTime())
    return true
end

function ENT:HandleImpact(tr)
    local owner = self.OwnerPlayer
    local ent   = tr.Entity

    -- Орех: если попали в уже поражённую цель — игнорируем и летим дальше
    if (self.AmmoType == "nut" or self.AmmoType == "arc") and IsValid(ent) then
        for _, h in ipairs(self.RicochetHitList or {}) do
            if h == ent then return end
        end
    end
    if IsLivingTarget(ent, owner) then
        self:DoHit(ent, tr.HitPos, tr.HitNormal)
        return
    end

    -- Мир
    self.HitOnce = true
    self:EmitSound("physics/metal/metal_solid_impact_hard"
        .. math.random(1, 3) .. ".wav", 70, 100)

    local ed = EffectData()
    ed:SetOrigin(tr.HitPos)
    ed:SetNormal(tr.HitNormal)
    ed:SetMagnitude(2)
    ed:SetScale(1)
    util.Effect("Sparks", ed, true, true)

    timer.Simple(0.5, function()
        if IsValid(self) then self:Remove() end
    end)
end
-- =========================================================
-- НАНЕСЕНИЕ УРОНА
-- =========================================================
function ENT:DoHit(target, hitPos, hitNormal)
    if self.HitOnce then return end
    if not IsValid(target) then return end

    local owner = self.OwnerPlayer
    local ammoType = self.AmmoType or "stone"
	    -- =========================================================
    -- МАГИЧЕСКИЙ ШАР (УЛЬТА) — совмещает все эффекты
    -- =========================================================
    if ammoType == "arc" then
        self:ArcHit(target, hitPos, hitNormal)
        return
    end
    -- Орех: после 2 рикошетов — стоп
    if ammoType == "nut" then
        self:NutHit(target, hitPos, hitNormal)
        return
    end

    self.HitOnce = true

    -- =========================================================
    -- БАЗОВЫЙ УРОН С УЧЁТОМ ДИСТАНЦИИ
    -- =========================================================
    local dist     = self.StartPos:Distance(hitPos or target:WorldSpaceCenter())
    local distMult = GetDistanceDamageMult(dist)

    local baseDamage = self.Damage

    -- Камень: +8 плоского урона до множителей
    if ammoType == "stone" then
        baseDamage = baseDamage + STONE_FLAT_DAMAGE
    end

    -- Множитель по типу боеприпаса
    local ammoMult = (ammoType == "skull") and 1.15
                  or (ammoType == "stone") and 1.0
                  or 0.85

    local finalDamage = baseDamage * distMult * ammoMult

    -- =========================================================
    -- ПРИМЕНЕНИЕ УРОНА
    -- =========================================================
    local actualDamage = self:ApplyDamage(target, finalDamage, hitPos, hitNormal)
    -- Учёт ульты (кроме arc)
    if actualDamage > 0 and ammoType ~= "arc" then
        local wep = self.WeaponRef
        if IsValid(wep) and wep.AddUltCharge then
            wep:AddUltCharge(actualDamage)
        end
    end
    -- =========================================================
    -- ПОСТ-ЭФФЕКТЫ
    -- =========================================================
    if ammoType == "stone" then
        self:ApplyStoneSlow(target)
    elseif ammoType == "skull" then
        self:ApplySkullAoe(target, actualDamage, hitPos)
        -- Blood leech владельцу от всего урона (главная + AoE)
        if IsValid(owner) then
            local totalDmg = actualDamage + (self._skullAoeDamage or 0)
            if totalDmg > 0 and AddBloodLeechFromDamage then
                AddBloodLeechFromDamage(owner, totalDmg)
            end
        end
    end

    self:PlayHitEffects(target, hitPos, hitNormal, ammoType)

    -- Отбрасывание / view punch
    if IsValid(target) and (target:IsPlayer() or target:IsNPC() or target:IsNextBot()) then
        if target:IsPlayer() then
            target:ViewPunch(Angle(
                math.Rand(-8, 8), math.Rand(-8, 8), math.Rand(-8, 8)
            ))
        end
    end

    timer.Simple(0.1, function()
        if IsValid(self) then self:Remove() end
    end)
end

-- Единая точка нанесения урона, возвращает фактический урон
function ENT:ApplyDamage(target, damage, hitPos, hitNormal)
    if not IsValid(target) then return 0 end

    local owner = self.OwnerPlayer
    local hpBefore = target.Health and target:Health() or 0

    local dmg = DamageInfo()
    dmg:SetDamage(damage)
    dmg:SetAttacker(IsValid(owner) and owner or self)
    dmg:SetInflictor(self)
    dmg:SetDamageType(DMG_GENERIC)
    if LOTB_SetDamageType then
        LOTB_SetDamageType(dmg, self.AmmoType == "arc" and LOTB_DAMAGE_TYPES.MAGICAL or LOTB_DAMAGE_TYPES.PHYSICAL)
    end
    dmg:SetDamagePosition(hitPos or target:WorldSpaceCenter())
    dmg:SetDamageForce(self.Velocity * 0.5)
    target:TakeDamageInfo(dmg)

    local hpAfter = (IsValid(target) and target.Health) and target:Health() or 0
    local actual = math.max(hpBefore - hpAfter, 0)

    -- Начисляем ульту (кроме самого arc)
    if actual > 0 and self.AmmoType ~= "arc" then
        local wep = self.WeaponRef
        if IsValid(wep) and wep.AddUltCharge then
            wep:AddUltCharge(actual)
        end
    end

    return actual
end

-- =========================================================
-- ЭФФЕКТ ОРЕХА: РИКОШЕТ
-- =========================================================
function ENT:NutHit(target, hitPos, hitNormal)
    if not IsValid(target) then return end

    -- Защита: если цель уже поражена — не бьём
    for _, h in ipairs(self.RicochetHitList) do
        if h == target then
            -- Продолжаем полёт к следующей цели
            self:JumpToNextNutTarget(target, hitNormal)
            return
        end
    end

    -- Урон по текущей цели
    local dist     = self.StartPos:Distance(hitPos or target:WorldSpaceCenter())
    local distMult = GetDistanceDamageMult(dist)
    local ammoMult = 0.85

    local jumpIndex = #self.RicochetHitList
    local jumpMult = 1.0
    for i = 1, jumpIndex do
        jumpMult = jumpMult * NUT_RICOCHET_FALLOFF
    end

    local finalDamage = self.Damage * distMult * ammoMult * jumpMult

    self:ApplyDamage(target, finalDamage, hitPos, hitNormal)
    self:PlayHitEffects(target, hitPos, hitNormal, "nut")

    -- Добавляем цель в список СРАЗУ
    -- Добавляем цель в список СРАЗУ
    self.RicochetHitList[#self.RicochetHitList + 1] = target

    if #self.RicochetHitList > NUT_RICOCHETS then
        self.HitOnce = true
        timer.Simple(0.05, function()
            if IsValid(self) then self:Remove() end
        end)
        return
    end

    -- Если цель умерла — исключать её не нужно
    local exclude = IsValid(target) and target or nil
    self:JumpToNextNutTarget(exclude, hitNormal)
end

-- Отдельная функция для прыжка к следующей цели
function ENT:JumpToNextNutTarget(currentTarget, hitNormal)
    local exclude = IsValid(currentTarget) and currentTarget or nil
    local nextTarget = self:FindRicochetTarget(exclude, self:GetPos())

    if not nextTarget then
        -- Нет новых целей — завершаем
        self.HitOnce = true
        timer.Simple(0.05, function()
            if IsValid(self) then self:Remove() end
        end)
        return
    end

    -- Готовим направление, но НЕ выпускаем сразу — ставим паузу
    local nextPos = nextTarget:WorldSpaceCenter()
    local dir = (nextPos - self:GetPos()):GetNormalized()
    dir.z = dir.z + 0.12
    dir:Normalize()

    self.HitOnce = false

    -- Пауза между отскоками
    self._ricochetWaitUntil  = CurTime() + NUT_RICOCHET_DELAY
    self._ricochetPendingDir = dir

    -- Обновляем точку отсчёта дистанции — от текущей позиции до следующей цели
    self.StartPos = self:GetPos()

    -- Визуальный «замах»
    local ed = EffectData()
    ed:SetOrigin(self:GetPos())
    ed:SetNormal(hitNormal or Vector(0, 0, 1))
    ed:SetMagnitude(2)
    util.Effect("Sparks", ed, true, true)

    self:EmitSound("dota/Physics_damage_player_projectile0"
        .. math.random(1, 4) .. ".ogg", 70, 120)
end

-- =========================================================
-- ЭФФЕКТ МАГИЧЕСКОГО ШАРА (УЛЬТА)
-- Совмещает: рикошет + замедление + AoE + поджог + Blood Leech
-- =========================================================
function ENT:ArcHit(target, hitPos, hitNormal)
    if not IsValid(target) then return end

    -- Защита: если цель уже поражена — летим дальше
    for _, h in ipairs(self.RicochetHitList) do
        if h == target then
            self:JumpToNextArcTarget(target, hitNormal)
            return
        end
    end

    local owner = self.OwnerPlayer

    -- =========================================================
    -- 1) БАЗОВЫЙ УРОН (как у черепа — множитель 1.15)
    -- =========================================================
    local dist     = self.StartPos:Distance(hitPos or target:WorldSpaceCenter())
    local distMult = GetDistanceDamageMult(dist)
    local ammoMult = 1.15

    local jumpIndex = #self.RicochetHitList
    local jumpMult = 1.0
    for i = 1, jumpIndex do
        jumpMult = jumpMult * NUT_RICOCHET_FALLOFF
    end

    local finalDamage = self.Damage * distMult * ammoMult * jumpMult

    local actualDamage = self:ApplyDamage(target, finalDamage, hitPos, hitNormal)
    self:PlayHitEffects(target, hitPos, hitNormal, "skull")   -- визуал как у черепа

    -- =========================================================
    -- 2) ЗАМЕДЛЕНИЕ (как камень)
    -- =========================================================
    self:ApplyStoneSlow(target)

    -- =========================================================
    -- 3) AoE (как череп)
    -- =========================================================
    self:ApplySkullAoe(target, actualDamage, hitPos)

    -- =========================================================
    -- 4) ПОДЖОГ (новый эффект)
    -- =========================================================
    self:ApplyBurn(target, actualDamage)

    -- =========================================================
    -- 5) Blood Leech (главная + AoE + поджог)
    -- =========================================================
    if IsValid(owner) then
        local totalDmg = actualDamage + (self._skullAoeDamage or 0)
        if totalDmg > 0 and AddBloodLeechFromDamage then
            AddBloodLeechFromDamage(owner, totalDmg)
        end
    end

    -- =========================================================
    -- 6) Добавить в список поражённых и рикошетнуть
    -- =========================================================
    self.RicochetHitList[#self.RicochetHitList + 1] = target

    if #self.RicochetHitList > NUT_RICOCHETS then
        self.HitOnce = true
        timer.Simple(0.05, function()
            if IsValid(self) then self:Remove() end
        end)
        return
    end

    local exclude = IsValid(target) and target or nil
    self:JumpToNextArcTarget(exclude, hitNormal)
end

function ENT:JumpToNextArcTarget(currentTarget, hitNormal)
    local exclude = IsValid(currentTarget) and currentTarget or nil
    local nextTarget = self:FindRicochetTarget(exclude, self:GetPos())

    if not nextTarget then
        self.HitOnce = true
        timer.Simple(0.05, function()
            if IsValid(self) then self:Remove() end
        end)
        return
    end

    local nextPos = nextTarget:WorldSpaceCenter()
    local dir = (nextPos - self:GetPos()):GetNormalized()
    dir.z = dir.z + 0.12
    dir:Normalize()

    self.HitOnce = false
    self._ricochetWaitUntil  = CurTime() + NUT_RICOCHET_DELAY
    self._ricochetPendingDir = dir
    self.StartPos = self:GetPos()

    local ed = EffectData()
    ed:SetOrigin(self:GetPos())
    ed:SetNormal(hitNormal or Vector(0, 0, 1))
    ed:SetMagnitude(2)
    util.Effect("Sparks", ed, true, true)

    self:EmitSound("dota/Physics_damage_player_projectile0"
        .. math.random(1, 4) .. ".ogg", 70, 130)
end

-- =========================================================
-- ПОДЖОГ (эффект ульты)
-- =========================================================
function ENT:ApplyBurn(target, mainDamage)
    if not IsValid(target) then return end
    if not IsLivingTarget(target, self.OwnerPlayer) then return end

    local owner = self.OwnerPlayer
    local dps   = mainDamage * ARC_BURN_DPS_MULT
    local ticks = math.floor(ARC_BURN_DURATION / ARC_BURN_TICK)

    -- Визуал: поджигаем
    local timerName = "SlingArcBurn_" .. target:EntIndex()
    timer.Remove(timerName)

    -- Первый «всплеск» огня
    local ed = EffectData()
    ed:SetOrigin(target:WorldSpaceCenter())
    ed:SetScale(3)
    ed:SetMagnitude(3)
    util.Effect("cball_explode", ed, true, true)

    target:EmitSound("ambient/fire/ignite.wav", 75, 100)

    -- Запоминаем inflictor-кандидата: сам снаряд, если он ещё жив
    local burnAttacker = IsValid(owner) and owner or nil

    -- DoT по тикам
    timer.Create(timerName, ARC_BURN_TICK, ticks, function()
        if not IsValid(target) then return end
        if not IsLivingTarget(target, owner) then return end

        local dmg = DamageInfo()
        dmg:SetDamage(dps * ARC_BURN_TICK)
        dmg:SetAttacker(burnAttacker or game.GetWorld())
        -- Inflictor обязателен и должен быть валидным
        dmg:SetInflictor(burnAttacker or game.GetWorld())
        dmg:SetDamageType(DMG_BURN)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
        dmg:SetDamagePosition(target:WorldSpaceCenter())
        target:TakeDamageInfo(dmg)

        -- Огонь на цели
        local e = EffectData()
        e:SetOrigin(target:WorldSpaceCenter() + VectorRand() * 20)
        e:SetNormal(VectorRand():GetNormalized())
        e:SetScale(10)
        util.Effect("Fireball", e, true, true)
    end)
end
function ENT:FindRicochetTarget(exclude, origin)
    local owner = self.OwnerPlayer
    local best, bestPriority, bestDist

    for _, ent in ipairs(ents.FindInSphere(origin, NUT_RICOCHET_RANGE)) do
        if ent == self then continue end
        if exclude and ent == exclude then continue end
        if not IsValid(ent) then continue end
        if not IsLivingTarget(ent, owner) then continue end

        -- Жёсткая проверка: не бьём уже поражённых
        local already = false
        for _, h in ipairs(self.RicochetHitList) do
            if h == ent then already = true break end
        end
        if already then continue end

        local d = origin:DistToSqr(ent:WorldSpaceCenter())
        local prio = GetRicochetPriority(ent)

        if not best
            or prio > bestPriority
            or (prio == bestPriority and d < bestDist)
        then
            best = ent
            bestPriority = prio
            bestDist = d
        end
    end

    return best
end
-- =========================================================
-- ЭФФЕКТ КАМНЯ: ЗАМЕДЛЕНИЕ
-- =========================================================
function ENT:ApplyStoneSlow(target)
    if not IsValid(target) then return end
    if not (target:IsPlayer() or target:IsNPC() or target:IsNextBot()) then return end

    -- Запоминаем исходную скорость (если ещё не замедлен)
    if not target._slingOriginalSpeed then
        if target:IsPlayer() then
            target._slingOriginalSpeed = target:GetWalkSpeed()
        elseif target.loco then
            target._slingOriginalSpeed = target.loco:GetDesiredSpeed()
        end
    end

    if target:IsPlayer() then
        local base = target._slingOriginalSpeed or target:GetWalkSpeed()
        target:SetWalkSpeed(base * STONE_SLOW_FACTOR)
        target:SetRunSpeed(base * STONE_SLOW_FACTOR)

        target:EmitSound("player/suit_sprint.wav", 70, 60)
    elseif target.loco then
        local base = target._slingOriginalSpeed or target.loco:GetDesiredSpeed()
        target.loco:SetDesiredSpeed(base * STONE_SLOW_FACTOR)
    end

    -- Визуальный индикатор замедления
    local ed = EffectData()
    ed:SetOrigin(target:WorldSpaceCenter())
    ed:SetScale(2)
    ed:SetMagnitude(2)
    util.Effect("StriderBlood", ed, true, true)

    -- Убираем замедление через N секунд
    local timerName = "SlingStoneSlow_" .. target:EntIndex()
    timer.Remove(timerName)
    timer.Create(timerName, STONE_SLOW_DURATION, 1, function()
        if not IsValid(target) then return end

        if target._slingOriginalSpeed then
            if target:IsPlayer() then
                target:SetWalkSpeed(target._slingOriginalSpeed)
                target:SetRunSpeed(target._slingOriginalSpeed * 1.5)
            elseif target.loco then
                target.loco:SetDesiredSpeed(target._slingOriginalSpeed)
            end
            target._slingOriginalSpeed = nil
        end
    end)
end

-- =========================================================
-- ЭФФЕКТ ЧЕРЕПА: AoE
-- =========================================================
function ENT:ApplySkullAoe(mainTarget, mainDamage, mainHitPos)
    self._skullAoeDamage = 0
    if not IsValid(mainTarget) then return end

    local owner = self.OwnerPlayer
    local center = mainTarget:WorldSpaceCenter()
    local aoeDamage = mainDamage * SKULL_AOE_MULT

    if aoeDamage <= 0 then return end

    local alreadyHit = {}

    for _, ent in ipairs(ents.FindInSphere(center, SKULL_AOE_RADIUS)) do
        if ent == mainTarget then continue end
        if ent == self then continue end
        if ent == owner then continue end
        if alreadyHit[ent] then continue end
        if not IsLivingTarget(ent, owner) then continue end

        alreadyHit[ent] = true

        -- Не бьём своих (если у цели есть команда)
        if mainTarget.GetTeamId and ent.GetTeamId then
            local mainTeam = mainTarget:GetTeamId()
            local entTeam  = ent:GetTeamId()
            if mainTeam and entTeam and mainTeam == entTeam then
                continue
            end
        end

        local dmg = DamageInfo()
        dmg:SetDamage(aoeDamage)
        dmg:SetAttacker(IsValid(owner) and owner or self)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_GENERIC)
        dmg:SetDamagePosition(ent:WorldSpaceCenter())
        dmg:SetDamageForce((ent:WorldSpaceCenter() - center):GetNormalized() * 300)

        local hpBefore = ent.Health and ent:Health() or 0
        ent:TakeDamageInfo(dmg)
        local hpAfter = (IsValid(ent) and ent.Health) and ent:Health() or 0
        self._skullAoeDamage = self._skullAoeDamage + math.max(hpBefore - hpAfter, 0)
    if self._skullAoeDamage > 0 and self.AmmoType ~= "arc" then
        local wep = self.WeaponRef
        if IsValid(wep) and wep.AddUltCharge then
            wep:AddUltCharge(self._skullAoeDamage)
        end
    end
    end

    -- Визуальный взрыв
    local ed = EffectData()
    ed:SetOrigin(center)
    ed:SetScale(2)
    ed:SetMagnitude(3)
    util.Effect("cball_explode", ed, true, true)

    for i = 1, 12 do
        timer.Simple(i * 0.015, function()
            if not IsValid(mainTarget) then return end
            local e = EffectData()
            e:SetOrigin(center + VectorRand() * 30)
            e:SetNormal(VectorRand():GetNormalized())
            e:SetScale(14)
            util.Effect("BloodImpact", e, true, true)
        end)
    end

    self:EmitSound("npc/antlion_grub/antlion_grub_impact" .. math.random(1, 2) .. ".wav", 80, 70)
end

-- =========================================================
-- ВИЗУАЛЬНЫЕ ЭФФЕКТЫ ПОПАДАНИЯ
-- =========================================================
function ENT:PlayHitEffects(target, hitPos, hitNormal, ammoType)
    local center = target:WorldSpaceCenter()

    if ammoType == "nut" then
        for i = 1, 6 do
            timer.Simple(i * 0.02, function()
                if not IsValid(target) then return end
                local e = EffectData()
                e:SetOrigin(center + VectorRand() * 15)
                e:SetNormal(VectorRand():GetNormalized())
                e:SetScale(8)
                e:SetColor(1)
                util.Effect("BloodImpact", e, true, true)
            end)
        end
    elseif ammoType == "stone" then
        for i = 1, 8 do
            timer.Simple(i * 0.02, function()
                if not IsValid(target) then return end
                local e = EffectData()
                e:SetOrigin(center + VectorRand() * 15)
                e:SetNormal(VectorRand():GetNormalized())
                e:SetScale(10)
                util.Effect("cball_explode", e, true, true)
            end)
        end
    elseif ammoType == "skull" then
        for i = 1, 10 do
            timer.Simple(i * 0.02, function()
                if not IsValid(target) then return end
                local e = EffectData()
                e:SetOrigin(center + VectorRand() * 20)
                e:SetNormal(VectorRand():GetNormalized())
                e:SetScale(12)
                util.Effect("BloodImpact", e, true, true)
            end)
        end
        local e = EffectData()
        e:SetOrigin(hitPos or center)
        e:SetNormal(hitNormal or Vector(0, 0, 1))
        e:SetMagnitude(2)
        util.Effect("Sparks", e, true, true)
    end

    self:EmitSound("dota/Physics_damage_player_projectile0"
        .. math.random(1, 4) .. ".ogg", 75, 100)
end

end
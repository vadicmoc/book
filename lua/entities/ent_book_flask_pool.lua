AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "Flask Pool"
ENT.Spawnable = false
ENT.AdminOnly = true

local TICK_INTERVAL = 0.5
function ENT:SetupDataTables()
    self:NetworkVar("Int",   0, "ColorR")
    self:NetworkVar("Int",   1, "ColorG")
    self:NetworkVar("Int",   2, "ColorB")
    self:NetworkVar("Float", 0, "PoolRadius")
    self:NetworkVar("Float", 1, "PoolEndTime")
end
if SERVER then

function ENT:Initialize()
    -- Модель-«лужа»: плоский цилиндр/плита, которую движок сам отрисует
    self:SetModel("models/hunter/plates/plate.mdl")
    self:SetModelScale((self.Radius or 85) / 32, 0)

    self:PhysicsInit(SOLID_NONE)
    self:SetMoveType(MOVETYPE_NONE)
    self:SetSolid(SOLID_NONE)
    self:SetNotSolid(true)
    self:DrawShadow(false)
    self:SetCollisionGroup(COLLISION_GROUP_NONE)
self:SetMaterial("Models/effects/vol_light001")
    -- ВАЖНО: SetNoDraw(false) — иначе движок не вызовет ENT:Draw
    self:SetNoDraw(false)

    self.Duration = self.Duration or 4.5
    self.Radius   = self.Radius or 85
    self.EndTime  = CurTime() + self.Duration
    self.NextTick = CurTime()

    -- Прокидываем в NetworkVar (клиент должен знать цвет и радиус)
    self:SetPoolRadius(self.Radius)
    self:SetPoolEndTime(self.EndTime)

    local def = self.FlaskData
    if def and def.color then
        self:SetColorR(def.color.r)
        self:SetColorG(def.color.g)
        self:SetColorB(def.color.b)
    else
        self:SetColorR(180)
        self:SetColorG(180)
        self:SetColorB(180)
    end

    self:EmitSound("ambient/water/water_spray1.wav", 70, 100)
end

function ENT:Think()
    local now = CurTime()
    if now >= self.EndTime then
        self:Remove()
        return
    end

    if now < self.NextTick then
        self:NextThink(now)
        return true
    end
    self.NextTick = now + TICK_INTERVAL

    local def   = self.FlaskData or {}
    local owner = self.OwnerPlayer
    local center = self:GetPos()
    local wep   = self.WeaponRef
    local aDef  = wep and wep.EffectA and wep.EffectA[self.EffectAKey]
    local bDef  = wep and wep.EffectB and wep.EffectB[self.EffectBKey]
    local poolPowerMult = wep and wep.PoolPowerMult or 0.5
    local poolDurMult   = wep and wep.PoolDurationMult or 1.0

    for _, ent in ipairs(ents.FindInSphere(center, self.Radius)) do
        if not IsValid(ent) then continue end
        if ent == owner or ent == self then continue end
        if ent:IsWorld() then continue end

        local isLiving = (ent:IsPlayer() and ent:Alive())
                      or ent:IsNPC() or ent:IsNextBot()
                      or (ent.Health and ent:Health() > 0)
        if not isLiving then continue end

        -- Heal-фляска
        if def.id == "heal" then
            if IsValid(owner) and ent:IsPlayer() and ent:Team() == owner:Team() then
                ent:SetHealth(math.min(ent:Health() + 3, ent:GetMaxHealth()))
            end
            continue
        end

        -- Обычный poolDps
        if def.poolDps and def.poolDps > 0 then
            local dmg = DamageInfo()
            dmg:SetDamage(def.poolDps * TICK_INTERVAL)
            dmg:SetAttacker(IsValid(owner) and owner or game.GetWorld())
            dmg:SetInflictor(game.GetWorld())
            dmg:SetDamageType(DMG_GENERIC)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
            dmg:SetDamagePosition(ent:WorldSpaceCenter())
            ent:TakeDamageInfo(dmg)
        end

        -- =========================================================
        -- A-эффект (слабый, стакается)
        -- Если на цели УЖЕ есть этот же A-эффект от ВЗРЫВА — не накладываем.
        -- =========================================================
        if aDef and aDef.apply then
            local burstKey = "Flask_A_FromBurst_" .. self.EffectAKey .. "_" .. ent:EntIndex()
            local burstUntil = ent:GetNWFloat(burstKey, 0)

            if CurTime() >= burstUntil then
                -- A-эффект от лужи (слабый)
                aDef.apply(ent, owner, poolPowerMult, poolDurMult)
            end
        end

        -- =========================================================
        -- B-эффект (слабый, стакается)
        -- Лужа обновляет B-эффект раз в TICK_INTERVAL — но т.к. B-эффекты
        -- в основном работают через таймеры/сеттеры, повторный вызов
        -- обновляет длительность (через ApplyBookEffect/timer.Remove)
        -- =========================================================
        if bDef and bDef.apply then
            -- Специальный кейс: «лужа морозит раз в 1.5 сек на 0.5 сек»
            if self.EffectBKey == "freeze" then
                -- Не каждый тик, а раз в 1.5 сек — поэтому берём только когда прошло 1.5 сек
                if not self._nextFreezeTick or CurTime() >= self._nextFreezeTick then
                    self._nextFreezeTick = CurTime() + 1.5
                    bDef.apply(ent, owner, poolPowerMult, 0.5 / 1.5)  -- длительность 0.5 сек
                end
            else
                -- Обычные B — каждый тик обновляем
                bDef.apply(ent, owner, poolPowerMult, poolDurMult)
            end
        end
    end

    self:NextThink(now)
    return true
end
function ENT:OnRemove()
    -- Если игрок в луже был замедлен — не чистим тут, пусть таймер сам снимет
end

end

-- =========================================================
-- КЛИЕНТ: визуал лужи (полупрозрачный диск)
-- =========================================================
if CLIENT then
    -- Тёмный «плоский» материал — как в projectile_tarorb
    local POOL_MAT    = Material("tools/toolsblack")
    local POOL_GLOW   = Material("models/props_combine/stasisfield_beam", "noclamp smooth mips")
    local RENDER_OVR  = render.MaterialOverride

    -- Кэш эмиттера по позиции лужи
    local poolEmitters = {}

    function ENT:Initialize()
        self.Seed = math.Rand(0, 10)
        self.RotationSeed = math.random(720)
        self.NextEmit = 0
        self._clientInit = true
    end

    function ENT:Draw()
        local r0 = self:GetColorR() or 180
        local g0 = self:GetColorG() or 180
        local b0 = self:GetColorB() or 180

        -- =========================================================
        -- 1) Модель лужи: плоская плита, покрашенная в цвет зелья
        --    (движок рисует её сам, потому что SetNoDraw(false))
        -- =========================================================
        self:SetColor(Color(r0, g0, b0, 200))
        self:SetRenderMode(RENDERMODE_TRANSCOLOR)

        -- «Дыхание» размера
        local now   = CurTime()
        local pulse = 1 + math.sin(now * 3) * 0.03
        local baseScale = (self:GetPoolRadius() or 85) / 32
        self:SetModelScale(baseScale * pulse, 0)

        -- Лёгкое покачивание, как у тар-орба
        self:SetRenderAngles(Angle(0, now * 30, 0))

        self:DrawModel()

        -- =========================================================
        -- 2) Партикли (дымок) — визуальный «объём» лужи
        --    Работает даже если модель прозрачная/маленькая
        -- =========================================================
        if now < (self.NextEmit or 0) then return end
        self.NextEmit = now + 0.08

        local center = self:GetPos() + Vector(0, 0, 4)
        local radius = self:GetPoolRadius() or 85

        local emitter = poolEmitters[self]
        if not emitter then
            emitter = ParticleEmitter(center)
            poolEmitters[self] = emitter
        end
        if not emitter then return end

        emitter:SetPos(center)

        -- 1-2 партикла на кадр, разлёт по кругу лужи
        for _ = 1, 2 do
            local ang = math.Rand(0, math.pi * 2)
            local r   = math.Rand(radius * 0.3, radius * 0.95)
            local pos = center + Vector(math.cos(ang) * r, math.sin(ang) * r, math.Rand(0, 6))

            local p = emitter:Add("particles/smokey", pos)
            if not p then continue end

            p:SetDieTime(math.Rand(0.4, 0.9))
            p:SetStartAlpha(180)
            p:SetEndAlpha(0)
            p:SetStartSize(math.Rand(6, 14))
            p:SetEndSize(math.Rand(2, 6))
            p:SetVelocity(Vector(0, 0, math.Rand(8, 30)))
            p:SetAirResistance(60)
            p:SetGravity(Vector(0, 0, -30))
            p:SetColor(r0, g0, b0)
            p:SetLighting(false)
            p:SetRoll(math.Rand(0, 360))
            p:SetRollDelta(math.Rand(-4, 4))
        end
    end

    function ENT:OnRemove()
        -- Чистим эмиттер
        local emitter = poolEmitters[self]
        if emitter then
            emitter:Finish()
            poolEmitters[self] = nil
        end

        -- Финальный «взрыв» партиклов при исчезновении (как в projectile_tarorb)
        local center = self:GetPos()
        local r0 = self:GetColorR() or 180
        local g0 = self:GetColorG() or 180
        local b0 = self:GetColorB() or 180

        local burst = ParticleEmitter(center)
        if burst then
            for _ = 1, 12 do
                local p = burst:Add("particles/smokey", center + VectorRand() * 10)
                if not p then continue end
                p:SetVelocity(VectorRand():GetNormalized() * math.Rand(80, 200) + Vector(0, 0, 60))
                p:SetAirResistance(500)
                p:SetDieTime(math.Rand(0.4, 0.9))
                p:SetStartAlpha(200)
                p:SetEndAlpha(0)
                p:SetStartSize(math.Rand(4, 8))
                p:SetEndSize(0)
                p:SetColor(r0, g0, b0)
                p:SetLighting(false)
            end
            burst:Finish()
        end
    end
end
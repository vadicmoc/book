AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "ent_book_sck_base"
ENT.PrintName = "Throwing Knife"
ENT.Author = "Vadicmoc"
ENT.Category = "Library of the Banished"
ENT.SubCategory = "Thaumaturgy"
ENT.Spawnable = false
ENT.AdminOnly = false

ENT.Model = "models/props_junk/GlassBottle01a.mdl"
ENT.WElements = {
    ["1415141"]        = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "static_prop", rel = "element_name_c", pos = Vector(0, 0.097, 4), angle = Angle(-90, 90, 0), size = Vector(0.6, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder001", skin = 0, bodygroup = {} },
    ["1415141+"]       = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "static_prop", rel = "element_name_c", pos = Vector(0, 0.097, 4), angle = Angle(-90, 90, 0), size = Vector(0.6, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = true,  nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
    ["element_name1_c"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "static_prop", rel = "element_name_c", pos = Vector(0.064, -0.772, -1.057), angle = Angle(90, 90, 0), size = Vector(0.05, 0.05, 0.02), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_animated_breakable/smokestack/brickwall002a", skin = 0, bodygroup = {} },
    ["element_name_c"]  = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "static_prop", rel = "", pos = Vector(-0.09, 0, -3.968), angle = Angle(0, 0, 0), size = Vector(0.03, 0.03, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_animated_breakable/smokestack/brickwall002a", skin = 0, bodygroup = {} },
}

ENT.WElementsJiggle = {
    ["Base"] = true,
}

function ENT:SetupDataTables()
    self:NetworkVar("Entity", 0, "OwnerPlayer")
    self:NetworkVar("Int", 0, "KnifeDamage")
end

-- =========================================================
-- СЕРВЕР
-- =========================================================
if SERVER then

function ENT:Initialize()
    self:SetModel(self.Model)

    self:PhysicsInit(SOLID_NONE)
    self:SetMoveType(MOVETYPE_NONE)
    self:SetSolid(SOLID_NONE)
    self:SetCollisionGroup(COLLISION_GROUP_NONE)
    self:SetNotSolid(true)
    self:DrawShadow(false)
self:SetMaterial("Models/effects/vol_light001")

    self.Damage = self.Damage or 35
    self.Speed = self.Speed or 2200
    self.Gravity = self.Gravity or 0.3
    self.HitOnce = false

    self.Direction = self.Direction or self:GetAngles():Forward()
	 local ang = self.Direction:Angle()
    ang:RotateAroundAxis(ang:Up(), 180)
    self:SetAngles(ang)
    self.StartTime = CurTime()
    self.FallSpeed = 0
    self.IgnoreOwnerUntil = CurTime() + 0.15

    -- ФИКС: горлышко вперёд уже на спавне
    local ang = self.Direction:Angle()
    ang:RotateAroundAxis(ang:Right(), 90)
    self:SetAngles(ang)

    self:SetKnifeDamage(self.Damage)

    timer.Simple(10, function()
        if IsValid(self) then
            self:Remove()
        end
    end)
end
    -- Единая точка урона
    ---------------------------------------------------------
function ENT:DoHit(target, hitPos, hitNormal)
    if self.HitOnce then return end
    if not IsValid(target) then return end

    local owner = self:GetPhysicsAttacker()
    if not IsValid(owner) then owner = self:GetOwnerPlayer() end

    self.HitOnce = true

    -- =========================================================
    -- ФИШКА: если нож летит уже >= 2 сек, урон ×1.5
    -- =========================================================
    local flightTime = CurTime() - (self.StartTime or CurTime())
    local isCharged  = flightTime >= 0.33

    local finalDamage = self.Damage
    if isCharged then
        finalDamage = finalDamage * 1.5
    end
    finalDamage = math.floor(finalDamage + 0.5)

    local dmg = DamageInfo()
    dmg:SetDamage(finalDamage)
        dmg:SetAttacker(IsValid(owner) and owner or self)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_SLASH)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
        dmg:SetDamagePosition(hitPos or self:GetPos())
        dmg:SetDamageForce(self.Direction * self.Speed * 0.1)
        target:TakeDamageInfo(dmg)

        -- Кровь
        -- =========================================================
        -- ЭФФЕКТЫ ПОПАДАНИЯ
        --   Обычный нож: 1 bloodspray + стандартный звук.
        --   Усиленный: 3 bloodspray + огненная вспышка + особый звук.
        -- =========================================================
        local hitPos_   = hitPos   or target:WorldSpaceCenter()
        local hitNormal_ = hitNormal or Vector(0, 0, 1)

        if target:IsPlayer() or target:IsNPC() or target:IsNextBot() then
            local eff = EffectData()
            eff:SetOrigin(hitPos_)
            eff:SetNormal(hitNormal_)
            eff:SetScale(isCharged and 3 or 2)
            util.Effect("BloodImpact", eff, true, true)

            local eff2 = EffectData()
            eff2:SetOrigin(hitPos_)
            eff2:SetNormal(hitNormal_)
            eff2:SetScale(isCharged and 2.5 or 1.5)
            util.Effect("bloodspray", eff2, true, true)
        end

        if isCharged then
            -- Огненная вспышка в точке попадания (видна всем)
            local fireFX = EffectData()
            fireFX:SetOrigin(hitPos_)
            fireFX:SetNormal(hitNormal_)
            fireFX:SetScale(2)
            fireFX:SetColor(255)
            util.Effect("cball_explode", fireFX, true, true)

            -- Дополнительные кровавые брызги по объёму
            for i = 1, 3 do
                timer.Simple(i * 0.04, function()
                    if not IsValid(target) then return end
                    local ed = EffectData()
                    ed:SetOrigin(target:WorldSpaceCenter() + VectorRand() * 20)
                    ed:SetNormal(VectorRand():GetNormalized())
                    ed:SetScale(14)
                    util.Effect("BloodImpact", ed, true, true)
                end)
            end

            -- Особый звук: критический удар (как криты в Dota)
            self:EmitSound("weapons/knife/knife_hit" .. math.random(1, 4) .. ".wav",
                90, 60, 1.0, CHAN_WEAPON)

            -- И жертва тоже слышит (усиливает ощущение)
            if IsValid(target) then
                target:EmitSound("weapons/knife/knife_hit" .. math.random(1, 4) .. ".wav",
                    100, 60, 1.0, CHAN_WEAPON)
            end
        else
            -- Обычный звук
            self:EmitSound("weapons/knife/knife_hit" .. math.random(1, 4) .. ".wav", 80, 200)
        end
        -- Визуальный эффект попадания (fire a zero-damage bullet so the
        -- engine draws the correct impact decal / spray, as DoHitFx does in SWEP)
        if IsValid(owner) and owner.FireBullets then
            local src = self:GetPos()
            local dir = (hitPos or target:WorldSpaceCenter()) - src
            dir:Normalize()

            local bullet = {
                Num        = 1,
                Src        = src,
                Dir        = dir,
                Distance   = 200,
                Spread     = Vector(0, 0, 0),
                Tracer     = 0,
                Force      = 0,
                Damage     = 0,
                AmmoType   = "none",
                DamageType = DMG_SLASH,
            }
            owner:FireBullets(bullet)
        end
        timer.Simple(0.5, function()
            if IsValid(self) then
                self:Remove()
            end
        end)
    end

    ---------------------------------------------------------
    -- THINK — ручное движение
    ---------------------------------------------------------
function ENT:Think()
    if self.HitOnce then return end

    local owner = self:GetPhysicsAttacker()
    if not IsValid(owner) then owner = self:GetOwnerPlayer() end

    local dt = engine.TickInterval()

    local moveStep = self.Direction * (self.Speed * dt)

    self.FallSpeed = self.FallSpeed - (600 * self.Gravity * dt)
    local fallStep = Vector(0, 0, self.FallSpeed * dt)

    local newPos = self:GetPos() + moveStep + fallStep

    -- Трассировка: игнорируем владельца ВСЕГДА, плюс self
    local tr = util.TraceLine({
        start = self:GetPos(),
        endpos = newPos,
        filter = function(ent)
            if ent == self then return false end
            if IsValid(owner) and ent == owner then return false end
            return true
        end,
        mask = MASK_SHOT,
    })

    if tr.Hit then
        self:SetPos(tr.HitPos)

        if IsValid(tr.Entity) and tr.Entity ~= owner then
            self:DoHit(tr.Entity, tr.HitPos, tr.HitNormal)
            return
        end

       self.HitOnce = true
self:SetPos(tr.HitPos + tr.HitNormal * 2)

-- ФИКС: горлышко вперёд по нормали
local ang = tr.HitNormal:Angle()
ang:RotateAroundAxis(ang:Right(), 90)
self:SetAngles(ang)

        self:EmitSound("physics/metal/metal_solid_impact_hard" .. math.random(1, 3) .. ".wav", 70, 100)

        timer.Simple(3, function()
            if IsValid(self) then
                self:Remove()
            end
        end)
        return
    end

    self:SetPos(newPos)

   -- Ориентация по полёту: горлышко бутылки смотрит вперёд
local velDir = (moveStep + fallStep):GetNormalized()
if velDir:LengthSqr() > 0 then
    local ang = velDir:Angle()
    ang:RotateAroundAxis(ang:Right(), -90)  -- доворачиваем горлышко вперёд
    self:SetAngles(ang)
end

    -- Прямой контакт: не проверяем владельца и не проверяем первые 0.15 сек
    if CurTime() >= self.IgnoreOwnerUntil then
        for _, ent in ipairs(ents.FindInSphere(self:GetPos(), 10)) do
            if not IsValid(ent) then continue end
            if ent == self then continue end
            if IsValid(owner) and ent == owner then continue end
            if ent:IsWorld() then continue end
            if not (ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot()) then continue end

            local dir = (ent:WorldSpaceCenter() - self:GetPos()):GetNormalized()
            self:DoHit(ent, self:GetPos(), -dir)
            return
        end
    end

    self:NextThink(CurTime())
    return true
end
end

-- =========================================================
-- КЛИЕНТ
-- =========================================================
if CLIENT then
    ---------------------------------------------------------
    -- ТРЕЙЛ НОЖА
    --   Обычный полёт: тонкий фиолетово-белый след.
    --   После 2 секунд полёта (когда нож «усилился»): след
    --   становится оранжево-красным, шире и ярче.
    ---------------------------------------------------------
    local TRAIL_BOOST_TIME  = 2.0
    local TRAIL_LIFE        = 0.25
    local TRAIL_INTERVAL    = 0.02   -- как часто спавним партикли

    function ENT:Initialize()
        self._trailEmitter = nil
        self._nextTrailPoint = 0
    end

    function ENT:OnRemove()
        if self._trailEmitter then
            self._trailEmitter:Finish()
            self._trailEmitter = nil
        end
    end

    function ENT:Think()
        local now = CurTime()
        if now < (self._nextTrailPoint or 0) then return end
        self._nextTrailPoint = now + TRAIL_INTERVAL

        -- Ленивая инициализация эмиттера
        if not self._trailEmitter then
            self._trailEmitter = ParticleEmitter(self:GetPos())
            if not self._trailEmitter then return end
        end

        local pos       = self:GetPos()
        local dir       = self.Direction or self:GetForward()
        local boosted   = (now - (self.StartTime or now)) >= TRAIL_BOOST_TIME

        -- Сдвигаем позицию эмиттера за ножом
        self._trailEmitter:SetPos(pos)

        -- Спавним 1-2 партикла на кадр
        local count = boosted and 2 or 1
        for _ = 1, count do
            local off = VectorRand() * 6 - dir * math.Rand(2, 10)
            local p = self._trailEmitter:Add(
                boosted and "particle/fire" or "particle/particle_smokegrenade",
                pos + off
            )
            if not p then continue end

            p:SetVelocity(VectorRand() * 30 - dir * 40)
            p:SetLifeTime(0)
            p:SetDieTime(TRAIL_LIFE)
            p:SetStartAlpha(boosted and 220 or 140)
            p:SetEndAlpha(0)
            p:SetStartSize(boosted and 14 or 6)
            p:SetEndSize(boosted and 2 or 0)
            p:SetLighting(false)
            p:SetAirResistance(80)
            p:SetGravity(Vector(0, 0, boosted and 30 or 0))

            if boosted then
                -- Огненный след: оранжево-жёлтый
                p:SetColor(
                    math.random(230, 255),
                    math.random(120, 200),
                    math.random(0, 40)
                )
                p:SetRoll(math.Rand(0, 360))
                p:SetRollDelta(math.Rand(-4, 4))
            else
                -- Обычный след: бледно-фиолетовый
                p:SetColor(
                    math.random(160, 200),
                    math.random(140, 180),
                    math.random(230, 255)
                )
                p:SetRoll(math.Rand(0, 360))
                p:SetRollDelta(math.Rand(-1, 1))
            end
        end

        self:NextThink(now + 0.01)
        return true
    end

    function ENT:Draw()
        self:DrawModel()
    end

    -- Если эмиттер не успел закрыться при удалении
    hook.Add("EntityRemoved", "BookDota_ThrowKnife_CleanupEmitter", function(ent)
        if IsValid(ent) and ent._trailEmitter then
            ent._trailEmitter:Finish()
            ent._trailEmitter = nil
        end
    end)
end
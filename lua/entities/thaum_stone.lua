AddCSLuaFile()

ENT.Type = "anim"
ENT.Base        = "ent_book_sck_base"
ENT.PrintName = "Warding Stone"
ENT.Author = "Vadicmoc"
ENT.Category = "Library of the Banished"
ENT.SubCategory = "Thaumaturgy"
ENT.Spawnable = true
ENT.AdminOnly = true

ENT.Model = "models/props_phx/construct/metal_tubex2.mdl"
ENT.WElements = {

	["1element_name11"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "joint1", rel = "", pos = Vector(0, 0, 0), angle = Angle(90, 90, 0), size = Vector(1.25, 1.25, 0.1), color = Color(241, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props_wasteland/rockcliff01b.mdl", bone = "joint1", rel = "", pos = Vector(0, -33.208, 0), angle = Angle(-108.679, 0, -90), size = Vector(0.4, 0.4, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_rooftop/sign_letter02_e002.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(5.166, 2.383, 11.954), angle = Angle(-13.585, 101.887, 22.642), size = Vector(0.5, 0.2, 0.2), color = Color(223, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_lab/bigrock.mdl", bone = "joint1", rel = "", pos = Vector(28.135, -8.366, 23.888), angle = Angle(0, 99.623, 0), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11+"] = { type = "Model", model = "models/props_lab/bigrock.mdl", bone = "joint1", rel = "", pos = Vector(4.709, -7.824, -43.98243), angle = Angle(22.642, 99.623, 172.075), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11++"] = { type = "Model", model = "models/props_lab/bigrock.mdl", bone = "joint1", rel = "", pos = Vector(-47.296, -7.824, 2.013), angle = Angle(83.774, 158.491, 172.075), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
		["element_name11EL"] = { type = "Model", model = "models/props_lab/bigrock.mdl", bone = "joint1", rel = "", pos = Vector(28.135, -8.366, 23.888), angle = Angle(0, 99.623, 0), size = Vector(0.31, 0.31, 0.31), color = Color(241, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} },
	["element_name11+EL"] = { type = "Model", model = "models/props_lab/bigrock.mdl", bone = "joint1", rel = "", pos = Vector(4.709, -7.824, -43.98243), angle = Angle(22.642, 99.623, 172.075), size = Vector(0.31, 0.31, 0.31), color = Color(241, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} },
	["element_name11++EL"] = { type = "Model", model = "models/props_lab/bigrock.mdl", bone = "joint1", rel = "", pos = Vector(-47.296, -7.824, 2.013), angle = Angle(83.774, 158.491, 172.075), size = Vector(0.31, 0.31, 0.31), color = Color(241, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/alyx/emptool_glow", skin = 0, bodygroup = {} },
	["element_name11+++"] = { type = "Model", model = "models/props_lab/bigrock.mdl", bone = "joint1", rel = "", pos = Vector(-12.185, -73.326, -3.848), angle = Angle(-9.057, 49.811, 88.302), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }

}

ENT.WElementsJiggle = {
    ["Base"] = true,
}


-- =========================================================
-- НАСТРОЙКИ
-- =========================================================
ENT.MaxCharges        = 3       -- всего зарядов
ENT.ChargeInterval    = 1     -- каждые 1.5 сек +1 заряд
ENT.AttackRadius      = 450     -- радиус атаки
ENT.AttackHits          = 3     -- ударов за разряд
ENT.AttackDamagePerHit  = 13    -- урон за удар
ENT.AttackInterval      = 0.33  -- интервал между ударами (сек)
ENT.FreezeDuration      = 0.1   -- заморозка цели после удара (сек)
ENT.AttackCooldown    = 1       -- кулдаун после атаки (сек)
ENT.OwnerSearchRadius = 300     -- радиус поиска владельца при спавне через меню
-- HP / уничтожение
ENT.MaxHealth          = 300
ENT.DestroyEffect      = "cball_explode"   -- эффект при уничтожении

-- Ближний урон (толчок)
ENT.PushRadius         = 100     -- радиус ближнего действия
ENT.PushDamage         = 15      -- урон от толчка
ENT.PushForce          = 600     -- сила отталкивания
ENT.PushCooldown       = 2       -- кулдаун на игрока (сек)
-- =========================================================
-- СЕРВЕР
-- =========================================================
if SERVER then

    function ENT:Initialize()
        self:SetModel(self.Model)
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)
        self:SetMaterial("Models/effects/vol_light001")
        self:SetColor(Color(255, 255, 255, 255))
        self:SetRenderMode(1)

        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
			 phys:EnableMotion(false)
        end

        -- Синхронизация названия на клиент
        if self.CustomName then
            self:SetNWString("ThaumCustomName", self.CustomName)
        end

        -- Владелец: если задан явно — оставляем. Иначе ищем ближайшего игрока
        if not IsValid(self.OwnerPlayer) then
            local closest = nil
            local closestDist = self.OwnerSearchRadius

            for _, ply in ipairs(player.GetAll()) do
                if not IsValid(ply) then continue end

                local d = ply:GetPos():Distance(self:GetPos())
                if d < closestDist then
                    closestDist = d
                    closest = ply
                end
            end

            self.OwnerPlayer = closest
        end

        -- Заряды
            -- HP
        self:SetMaxHealth(self.MaxHealth)
        self:SetHealth(self.MaxHealth)

        -- Заряды
        self.Charges = 0
        self:SetNWInt("Charges", 0)

        -- Таймеры
        self.NextChargeTime = CurTime() + self.ChargeInterval
        self.NextAttackTime = 0

        -- Кулдаун ближнего урона на игрока
        self.PushCooldowns = {}
    end

    ---------------------------------------------------------
    -- УСТАНОВКА ВЛАДЕЛЬЦА (из исследования)
    ---------------------------------------------------------
    function ENT:SetOwnerPlayer(ply)
        self.OwnerPlayer = ply
    end

    function ENT:GetOwnerPlayer()
        return self.OwnerPlayer
    end

    ---------------------------------------------------------
    -- THINK
    ---------------------------------------------------------
    function ENT:Think()
        local now = CurTime()

        -- Копим заряды
        if self.Charges < self.MaxCharges and now >= self.NextChargeTime then
            self.Charges = self.Charges + 1
            self:SetNWInt("Charges", self.Charges)
            self.NextChargeTime = now + self.ChargeInterval

            -- Лёгкий звук при накоплении
            self:EmitSound("menus/wand" .. math.random(1, 3) .. ".ogg", 150, 100)
        end

        -- Атака, если 3 заряда и кулдаун прошёл
                -- Атака, если 3 заряда и кулдаун прошёл
        if self.Charges >= self.MaxCharges and now >= self.NextAttackTime then
            self:Attack()
        end

        -- Ближний урон и толчок
        self:CheckProximityPush()

        self:NextThink(now)
        return true
    end

    ---------------------------------------------------------
    -- ПОИСК ВРАГА
    ---------------------------------------------------------
    function ENT:FindEnemy()
        if not IsValid(self.OwnerPlayer) then return nil end

        local enemies = {}

        for _, ent in ipairs(ents.FindInSphere(self:GetPos(), self.AttackRadius)) do
            if not IsValid(ent) then continue end
            if ent == self or ent == self.OwnerPlayer then continue end

            -- Игроки
            if ent:IsPlayer() then
                if not ent:Alive() then continue end
                if ent:Team() == self.OwnerPlayer:Team() then continue end
                table.insert(enemies, ent)

            -- NPC
            elseif ent:IsNPC() then
                if ent:Health() <= 0 then continue end
                table.insert(enemies, ent)
            end
        end

        if #enemies == 0 then return nil end

        return table.Random(enemies)
    end

    ---------------------------------------------------------
    -- АТАКА
    ---------------------------------------------------------
       function ENT:Attack()
        local target = self:FindEnemy()
        if not IsValid(target) then return end

        ---------------------------------------------------------
        -- СБРОС ЗАРЯДОВ СРАЗУ (чтобы не атаковал повторно)
        ---------------------------------------------------------
        self.Charges = 0
        self:SetNWInt("Charges", 0)
        self.NextAttackTime = CurTime() + self.AttackCooldown
        self.NextChargeTime = CurTime() + self.ChargeInterval

        ---------------------------------------------------------
        -- 3 УДАРА С ИНТЕРВАЛОМ
        ---------------------------------------------------------
        local hits = self.AttackHits
        local dmgPerHit = self.AttackDamagePerHit
        local interval = self.AttackInterval
        local freezeTime = self.FreezeDuration

        for i = 1, hits do
            timer.Simple((i - 1) * interval, function()
                -- Проверки на валидность
                if not IsValid(self) then return end
                if not IsValid(target) then return end
                if target:Health() <= 0 then return end

                -------------------------------------------------
                -- УРОН
                -------------------------------------------------
                local dmg = DamageInfo()
                dmg:SetDamage(dmgPerHit)
                dmg:SetAttacker(self.OwnerPlayer or self)
                dmg:SetInflictor(self)
                dmg:SetDamageType(DMG_SHOCK)
                dmg:SetDamagePosition(target:WorldSpaceCenter())
                dmg:SetDamageForce(Vector(0, 0, 0))
                target:TakeDamageInfo(dmg)

                -------------------------------------------------
                -- ЗАМОРОЗКА НА 0.1 СЕК
                -------------------------------------------------
                if IsValid(target) then
				if target:IsPlayer() then
                    target:Freeze(true)

                    timer.Simple(freezeTime, function()
                        if IsValid(target) then
                            target:Freeze(false)
                        end
						
                    end)
					end
                end

                -------------------------------------------------
                -- ЛЕДЯНОЙ ЭФФЕКТ
                -------------------------------------------------
                local iceEff = EffectData()
                iceEff:SetOrigin(target:WorldSpaceCenter())
                iceEff:SetScale(1.5)
                iceEff:SetNormal(Vector(0, 0, 1))
                util.Effect("GlassImpact", iceEff, true, true)

                -------------------------------------------------
                -- ВИЗУАЛ: МОЛНИЯ
                -------------------------------------------------
                self:DrawLightning(target)
            end)
        end
    end

    ---------------------------------------------------------
    -- РИСОВАНИЕ МОЛНИИ (через искры вдоль линии)
    ---------------------------------------------------------
    function ENT:DrawLightning(target)
        if not IsValid(target) then return end

        local startPos = self:GetPos() + Vector(0, 0, 40)
        local endPos = target:WorldSpaceCenter()

        -- 12 сегментов молнии с разбросом
        for i = 1, 12 do
            local frac = i / 12
            local pos = LerpVector(frac, startPos, endPos)
            pos = pos + VectorRand() * 20

            local eff = EffectData()
            eff:SetOrigin(pos)
            eff:SetScale(0.5 + frac * 0.5)
            eff:SetNormal(VectorRand())
            util.Effect("StunstickImpact", eff, true, true)
        end

        -- Звук удара
        self:EmitSound("menus/shock" .. math.random(1, 2) .. ".ogg", 150, 100)

        -- Дополнительный фиолетовый шар на цели
               -- Дополнительный фиолетовый шар на цели
        local eff2 = EffectData()
        eff2:SetOrigin(endPos)
        eff2:SetScale(2)
        eff2:SetNormal(Vector(0, 0, 1))
        util.Effect("cball_explode", eff2)
    end

    ---------------------------------------------------------
    -- УРОН ПО ОБЕРЕГУ
    ---------------------------------------------------------
    function ENT:OnTakeDamage(dmg)
        if not self:IsValid() then return end

        local attacker = dmg:GetAttacker()

        -- Нельзя ломать свои же (владелец и его команда)
        if IsValid(attacker) and IsValid(self.OwnerPlayer) then
            if attacker == self.OwnerPlayer then
                return 0
            end
            if attacker:IsPlayer() and attacker:Team() == self.OwnerPlayer:Team() then
                return 0
            end
        end

        -- Стандартный урон
        local damage = dmg:GetDamage()
        local newHp = self:Health() - damage

        if newHp <= 0 then
            self:Destroy()
            return 0
        end

        self:SetHealth(newHp)

        -- Искры при ударе
        local eff = EffectData()
        eff:SetOrigin(self:GetPos() + Vector(0, 0, 40))
        eff:SetScale(1)
        eff:SetNormal(VectorRand())
        util.Effect("StunstickImpact", eff, true, true)

        return damage
    end

    ---------------------------------------------------------
    -- УНИЧТОЖЕНИЕ
    ---------------------------------------------------------
    function ENT:Destroy()
        if self._destroyed then return end
        self._destroyed = true

        local pos = self:GetPos() + Vector(0, 0, 40)

        -- Эффект
        local eff = EffectData()
        eff:SetOrigin(pos)
        eff:SetScale(3)
        eff:SetNormal(Vector(0, 0, 1))
        util.Effect(self.DestroyEffect, eff, true, true)

        -- Звук
                self:EmitSound("menus/shock" .. math.random(1, 2) .. ".ogg", 150, 100)


        -- Удаляем
        self:Remove()
    end

    ---------------------------------------------------------
    -- БЛИЖНИЙ УРОН И ТОЛЧОК
    ---------------------------------------------------------
    function ENT:CheckProximityPush()
        local now = CurTime()

        for _, ply in ipairs(player.GetAll()) do
            if not IsValid(ply) then continue end
            if not ply:Alive() then continue end
            if ply == self.OwnerPlayer then continue end
            if IsValid(self.OwnerPlayer) and ply:Team() == self.OwnerPlayer:Team() then continue end

            -- Проверка дистанции
            if ply:GetPos():DistToSqr(self:GetPos()) > self.PushRadius * self.PushRadius then
                continue
            end

            -- Кулдаун на игрока
            if (self.PushCooldowns[ply] or 0) > now then continue end
            self.PushCooldowns[ply] = now + self.PushCooldown

            -------------------------------------------------
            -- УРОН
            -------------------------------------------------
            local dmg = DamageInfo()
            dmg:SetDamage(self.PushDamage)
            dmg:SetAttacker(IsValid(self.OwnerPlayer) and self.OwnerPlayer or self)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_SHOCK)
            dmg:SetDamagePosition(ply:WorldSpaceCenter())
            ply:TakeDamageInfo(dmg)

            -------------------------------------------------
            -- ОТТАЛКИВАНИЕ
            -------------------------------------------------
            local dir = (ply:GetPos() - self:GetPos()):GetNormalized()
            dir.z = 0.3 -- немного вверх

            local phys = ply:GetPhysicsObject()
            if IsValid(phys) then
                phys:SetVelocity(dir * self.PushForce)
            end

            -------------------------------------------------
            -- ЭФФЕКТ
            -------------------------------------------------
            local eff = EffectData()
            eff:SetOrigin(ply:WorldSpaceCenter())
            eff:SetScale(1.5)
            eff:SetNormal(dir)
            util.Effect("StunstickImpact", eff, true, true)
        end
    end
end

-- =========================================================
-- КЛИЕНТ
-- =========================================================
if CLIENT then

    local ICON_SIZE = 16
    local ICON_GAP  = 6

    function ENT:Draw()
        self:DrawModel()

        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local charges = self:GetNWInt("Charges", 0)
        local maxCharges = self.MaxCharges or 3

        -- Позиция над оберегом
        local pos = self:GetPos() + Vector(0, 0, 55)
        if ply:EyePos():Distance(pos) > 800 then return end

        local ang = (ply:EyePos() - pos):Angle()
        ang:RotateAroundAxis(ang:Right(), 90)

        cam.Start3D2D(pos, ang, 0.15)
            local totalWidth = maxCharges * ICON_SIZE + (maxCharges - 1) * ICON_GAP
            local startX = -totalWidth * 0.5
           
            for i = 1, maxCharges do
                local x = startX + (i - 1) * (ICON_SIZE + ICON_GAP)

                -- Цвет: фиолетовый если заряжен, тёмно-серый если нет
                local color
                if i <= charges then
                    color = Color(200, 50, 255, 255)
                else
                    color = Color(40, 40, 40, 200)
                end

                -- Фон
                draw.RoundedBox(4, x, -ICON_SIZE * 0.5, ICON_SIZE, ICON_SIZE, color)

                -- Обводка
                surface.SetDrawColor(80, 80, 80, 200)
                surface.DrawOutlinedRect(x, -ICON_SIZE * 0.5, ICON_SIZE, ICON_SIZE)
            end
        cam.End3D2D()
    end
end

if CLIENT then

    -- Имена EL-моделей (по одной на заряд)
    local EL_NAMES = {
        "element_name11EL",
        "element_name11+EL",
        "element_name11++EL",
    }

    ---------------------------------------------------------
    -- ПЕРЕОПРЕДЕЛЯЕМ DrawTranslucent
    -- Чтобы включать/выключать EL-модели по зарядам
    ---------------------------------------------------------
    function ENT:DrawTranslucent()
        if not self:EnsureSCKModels() then return end

        -- Сколько сейчас зарядов
        local charges = self:GetNWInt("Charges", 0)

        -- Включаем ровно столько EL, сколько зарядов
        for i, name in ipairs(EL_NAMES) do
            local el = self.WElements[name]
            if el then
                el.hide = (i > charges)
            end
        end

        self:PreDrawWorldModel(1)
        self:WElementsDoJiggle()
        self:DrawSCKWorldModel()
    end

    ---------------------------------------------------------
    -- СУЩЕСТВУЮЩИЙ Draw (полоски зарядов) оставляем
    ---------------------------------------------------------
    local ICON_SIZE = 16
    local ICON_GAP  = 6

    function ENT:Draw()
        self:DrawModel()

        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local charges = self:GetNWInt("Charges", 0)
        local maxCharges = self.MaxCharges or 3

        local pos = self:GetPos() + Vector(0, 0, 95)
        if ply:EyePos():Distance(pos) > 800 then return end

        local ang = (ply:EyePos() - pos):Angle()
        ang:RotateAroundAxis(ang:Right(), 90)

        cam.Start3D2D(pos, ang, 0.15)
            local totalWidth = maxCharges * ICON_SIZE + (maxCharges - 1) * ICON_GAP
            local startX = -totalWidth * 0.5

            for i = 1, maxCharges do
                local x = startX + (i - 1) * (ICON_SIZE + ICON_GAP)

                local color
                if i <= charges then
                    color = Color(200, 50, 255, 255)
                else
                    color = Color(40, 40, 40, 200)
                end

                draw.RoundedBox(4, x, -ICON_SIZE * 0.5, ICON_SIZE, ICON_SIZE, color)
                surface.SetDrawColor(80, 80, 80, 200)
                surface.DrawOutlinedRect(x, -ICON_SIZE * 0.5, ICON_SIZE, ICON_SIZE)
            end
        cam.End3D2D()
    end
end
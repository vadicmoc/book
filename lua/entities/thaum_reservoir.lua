AddCSLuaFile()

ENT.Type = "anim"
ENT.Base        = "ent_book_sck_base"
ENT.PrintName = "Arcane Reservoir"
ENT.Author = "Vadicmoc"
ENT.Category = "Library of the Banished"
ENT.SubCategory = "Thaumaturgy"
ENT.Spawnable = true
ENT.AdminOnly = true

ENT.Model = "models/hunter/tubes/circle2x2.mdl"
ENT.WElements = {

	["element_name"] = { type = "Model", model = "models/cliffs/rocks_large01.mdl", bone = "static_prop", rel = "", pos = Vector(-48.575, -7.359, -5.089), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+"] = { type = "Model", model = "models/cliffs/rocks_large01.mdl", bone = "static_prop", rel = "", pos = Vector(-18.567, 44.005, -5.36), angle = Angle(0, 65.66, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++"] = { type = "Model", model = "models/cliffs/rocks_large02.mdl", bone = "static_prop", rel = "", pos = Vector(40.252, 33.208, -5.031), angle = Angle(0, 113.208, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+++"] = { type = "Model", model = "models/cliffs/rocks_small01_veg.mdl", bone = "static_prop", rel = "", pos = Vector(50.774, -18.988, -1.108), angle = Angle(0, 67.925, 0), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++++"] = { type = "Model", model = "models/cliffs/rocks_xlarge01.mdl", bone = "static_prop", rel = "", pos = Vector(10.063, -37.233, 0), angle = Angle(0, 67.925, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+++++"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "static_prop", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 67.925, 0), size = Vector(1, 1, 5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/stasisshield_sheet", skin = 0, bodygroup = {} }

}

ENT.WElementsJiggle = {
    ["Base"] = true,
}

-- =========================================================
-- НАСТРОЙКИ
-- =========================================================
ENT.EssenceInterval     = 10
ENT.EssenceSpawnRadius  = 50

-- Зона «стояния» на резервуаре
ENT.StandRadius         = 80     -- горизонтальный радиус
ENT.StandHeightMin      = -20    -- ниже этой Z (относительно резервуара) — не считается
ENT.StandHeightMax      = 60     -- выше этой Z — не считается

-- Регенерация (на каждого игрока)
-- Регенерация (на каждого игрока, раз в RegenInterval)
ENT.ManaRegenRate       = 2      -- сколько маны получает игрок за тик
ENT.HPRegenRate         = 3      -- сколько HP получает игрок за тик
ENT.RegenInterval       = 2      -- частота тика для игроков (сек)

-- Запас ресурсов в резервуаре
ENT.MaxMana             = 100
ENT.MaxHP               = 200
ENT.InitialMana         = 20
ENT.InitialHP           = 50

-- Самовосполнение резервуара
ENT.RefillInterval      = 10     -- раз в 10 сек
ENT.RefillMana          = 5      -- +5 маны за тик
ENT.RefillHP            = 10     -- +10 HP за тик

-- Начальные аспекты
ENT.InitialAspects      = {
    ignis = 3,
    aqua  = 3,
    terra = 3,
    aer   = 3,
    ordo  = 3,
    perditio = 3,
}

-- =========================================================
-- СЕРВЕР
-- =========================================================
if SERVER then

    function ENT:Initialize()
        self:SetModel(self.Model)
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)
        self:SetMaterial("models/props_combine/stasisshield_sheet")
        self:SetColor(Color(255, 255, 255, 255))
        self:SetRenderMode(1)

        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
			 phys:EnableMotion(false)
        end

        self.StoredAspects = table.Copy(self.InitialAspects or {})
        self.StoredMana    = self.InitialMana
        self.StoredHP      = self.InitialHP

        self.NextEssenceTime = CurTime() + math.Rand(5, self.EssenceInterval)
        self.NextRegenTime   = CurTime() + self.RegenInterval
        self.NextRefillTime  = CurTime() + self.RefillInterval
    end

    ---------------------------------------------------------
    -- МАНА
    ---------------------------------------------------------
    function ENT:AddMana(amount)
        self.StoredMana = math.min(self.StoredMana + amount, self.MaxMana)
    end

    function ENT:ConsumeMana(amount)
        if self.StoredMana < amount then return false end
        self.StoredMana = self.StoredMana - amount
        return true
    end

    ---------------------------------------------------------
    -- АСПЕКТЫ
    ---------------------------------------------------------
    function ENT:AddAspect(aspect, amount)
        self.StoredAspects[aspect] = (self.StoredAspects[aspect] or 0) + (amount or 1)
    end

    ---------------------------------------------------------
    -- ПРОВЕРКА: СТОИТ ЛИ ИГРОК НА РЕЗЕРВУАРЕ
    ---------------------------------------------------------
    function ENT:IsPlayerStandingOn(ply)
        if not IsValid(ply) then return false end
        if not ply:Alive() then return false end

        local entPos = self:GetPos()
        local plyPos = ply:GetPos()

        -- Горизонтальная дистанция
        local dx = plyPos.x - entPos.x
        local dy = plyPos.y - entPos.y
        local horizDist = math.sqrt(dx * dx + dy * dy)

        if horizDist > self.StandRadius then return false end

        -- Вертикальная дистанция
        local dz = plyPos.z - entPos.z
        if dz < self.StandHeightMin or dz > self.StandHeightMax then return false end

        -- Должен стоять на земле (не в прыжке)
        if not ply:OnGround() then return false end

        return true
    end

    ---------------------------------------------------------
    -- THINK
    ---------------------------------------------------------
    function ENT:Think()
        -- Выпуск эссенции
        if CurTime() >= self.NextEssenceTime then
            self:ReleaseEssence()
            self.NextEssenceTime = CurTime() + math.Rand(self.EssenceInterval * 0.7, self.EssenceInterval * 1.3)
        end

        -- Самовосполнение резервуара (+5 маны, +10 HP раз в 10 сек)
        if CurTime() >= self.NextRefillTime then
            self.StoredMana = math.min(self.StoredMana + self.RefillMana, self.MaxMana)
            self.StoredHP   = math.min(self.StoredHP   + self.RefillHP,   self.MaxHP)

            self.NextRefillTime = CurTime() + self.RefillInterval
        end

        -- Раздача игрокам
        if CurTime() >= self.NextRegenTime then
            self:RegenPlayers()
            self.NextRegenTime = CurTime() + self.RegenInterval
        end

        self:NextThink(CurTime())
        return true
    end

    ---------------------------------------------------------
    -- ВЫПУСК ЭССЕНЦИИ
    ---------------------------------------------------------
    function ENT:ReleaseEssence()
        local available = {}
        for aspect, count in pairs(self.StoredAspects) do
            if count > 0 then
                table.insert(available, aspect)
            end
        end

        if #available == 0 then return end

        local aspect = table.Random(available)
        self.StoredAspects[aspect] = self.StoredAspects[aspect] - 1

        local class = "thaum_essence_" .. aspect
        if not scripted_ents.GetStored(class) then
            self.StoredAspects[aspect] = self.StoredAspects[aspect] + 1
            return
        end

        local ess = ents.Create(class)
        if not IsValid(ess) then return end

        local angle = math.Rand(0, math.pi * 2)
        local offset = Vector(math.cos(angle), math.sin(angle), 0) * self.EssenceSpawnRadius

        ess:SetPos(self:GetPos() + offset + Vector(0, 0, 40))
        ess:SetAngles(Angle(0, math.Rand(0, 360), 0))
        ess:Spawn()
        ess:Activate()

        local eff = EffectData()
        eff:SetOrigin(self:GetPos() + Vector(0, 0, 30))
        eff:SetScale(2)
        eff:SetNormal(Vector(0, 0, 1))
        util.Effect("cball_explode", eff)
    end

    ---------------------------------------------------------
    -- РЕГЕНЕРАЦИЯ СТОЯЩИМ ИГРОКАМ
    ---------------------------------------------------------
    function ENT:RegenPlayers()
        -- Если нечего отдавать — выходим
        if self.StoredMana <= 0 and self.StoredHP <= 0 then return end

        for _, ply in ipairs(player.GetAll()) do
            if not self:IsPlayerStandingOn(ply) then continue end

            local gaveSomething = false

            -- МАНА
            if self.StoredMana > 0 then
                local giveMana = math.min(self.ManaRegenRate, self.StoredMana)
                ply:GiveAmmo(giveMana, "book_mana", true)
                self.StoredMana = self.StoredMana - giveMana
                gaveSomething = true
            end

            -- HP
            if self.StoredHP > 0 then
                local hp = ply:Health()
                local maxhp = ply:GetMaxHealth()

                if hp < maxhp then
                    local giveHP = math.min(self.HPRegenRate, self.StoredHP, maxhp - hp)
                    if giveHP > 0 then
                        ply:SetHealth(hp + giveHP)
                        self.StoredHP = self.StoredHP - giveHP
                        gaveSomething = true
                    end
                end
            end

            -- Эффект только если что-то дали
            if gaveSomething then
                local eff = EffectData()
                eff:SetOrigin(ply:GetPos() + Vector(0, 0, 40))
                eff:SetScale(1)
                eff:SetNormal(Vector(0, 0, 1))
                util.Effect("cball_explode", eff)
            end
			            self:EmitSound("menus/bubble" .. math.random(1, 4) .. ".ogg", 100, 100)

            -- Если всё закончилось — прекращаем
            if self.StoredMana <= 0 and self.StoredHP <= 0 then break end
        end
    end
end
-- =========================================================
-- КЛИЕНТ
-- =========================================================

if CLIENT then

    function ENT:Draw()
        self:DrawModel()

        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        -- Свечение
        local t = CurTime() * 2
        local pulse = (math.sin(t) + 1) * 0.5
        render.SetColorMaterial()
        render.DrawSphere(self:GetPos() + Vector(0, 0, 5), 20 + pulse * 5, 10, 10, Color(100, 200, 255, 30 + pulse * 40))

        -- Текст с ресурсами
        local pos = self:GetPos() + Vector(0, 0, 60)
        if ply:EyePos():Distance(pos) > 800 then return end

        local ang = (ply:EyePos() - pos):Angle()
        ang:RotateAroundAxis(ang:Right(), 90)

  
    end
end
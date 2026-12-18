AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "Thaum Essence Base"
ENT.Category = "Library of the Banished"
ENT.Spawnable = false
ENT.AdminOnly = false

ENT.Model = "models/hunter/misc/sphere025x025.mdl"

ENT.EssenceColor = Color(255, 255, 255, 255)
ENT.ParticleEffect = ""
ENT.Material = "models/props_combine/stasisfield_beam"

-- Какой аспект отображать над эссенцией
ENT.AspectId = nil

-- =========================================================
-- НАСТРОЙКИ ПАРЕНИЯ
-- =========================================================
ENT.FloatHeight   = 10
ENT.FloatSpeed    = 1.2
ENT.RotateSpeed   = 12
ENT.BobAmplitude  = 2
ENT.BobSpeed      = 2.8

-- Насколько сильно эссенция «сопротивляется» физике (0 = не двигается, 1 = обычная физика)
ENT.PhysicsDamping = 0.85

-- =========================================================
-- СЕРВЕР
-- =========================================================
if SERVER then

    function ENT:Initialize()
        self:SetModel(self.Model)
        self:SetMaterial(self.Material)

        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)

        self:SetColor(self.EssenceColor)
        self:SetRenderMode(RENDERMODE_TRANSCOLOR)

        -- Делаем физику «лёгкой», чтобы гравиган её легко двигал
        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
            phys:EnableGravity(false)       -- нет гравитации
            phys:EnableDrag(true)           -- есть сопротивление воздуха
            phys:SetDamping(5, 5)           -- быстро останавливается
            phys:SetMass(1)                 -- лёгкая
        end

        -- Базовая позиция — обновляется каждый кадр, чтобы парение было относительным
        self.BasePos = self:GetPos()

        -- Индивидуальная фаза
        self.FloatPhase = math.Rand(0, math.pi * 2)

        -- Флаг: сейчас эссенция «парит» (не двигается физикой вручную)
        self.IsFloating = true
		print("[Thaum] Essence", self.AspectId, "material:", self._iconMat, "error:", self._iconMat and self._iconMat:IsError())
    end

    function ENT:Think()
        local phys = self:GetPhysicsObject()

        if not IsValid(phys) then
            self:NextThink(CurTime())
            return true
        end

        ---------------------------------------------------------
        -- ОБНОВЛЯЕМ БАЗУ, ЕСЛИ ЭССЕНЦИЮ СДВИНУЛИ
        ---------------------------------------------------------
        local currentPos = self:GetPos()
        local velocity = phys:GetVelocity()

        -- Если эссенция движется (гравиган, толчок) — обновляем базу
        if velocity:LengthSqr() > 4 then
            self.BasePos = currentPos
            self.IsFloating = false
        else
            self.IsFloating = true
        end

        ---------------------------------------------------------
        -- ПАРЕНИЕ (только когда не движется)
        ---------------------------------------------------------
        if self.IsFloating then
            local t = CurTime() * self.FloatSpeed + self.FloatPhase

            local floatOffset = math.sin(t) * self.FloatHeight
            local bob = math.sin(CurTime() * self.BobSpeed + self.FloatPhase * 1.7) * self.BobAmplitude

            local targetPos = self.BasePos + Vector(0, 0, self.FloatHeight + floatOffset + bob)

            -- Плавно двигаем через физику, чтобы не ломать коллизии
            local delta = targetPos - currentPos
            phys:SetVelocity(delta * 2)

            -- Медленное вращение
            local ang = self:GetAngles()
            ang.y = ang.y + self.RotateSpeed * FrameTime()
            ang.p = math.sin(t * 0.7) * 4
            ang.r = math.cos(t * 0.9) * 4
            self:SetAngles(ang)
        end

        self:NextThink(CurTime())
        return true
    end
end

-- =========================================================
-- КЛИЕНТ
-- =========================================================
if CLIENT then

    local ICONS = {
        ignis    = "aspects/tile15.png",
        aqua     = "aspects/tile3.png",
        terra    = "aspects/tile40.png",
        aer      = "aspects/tile1.png",
        ordo     = "aspects/tile27.png",
        perditio = "aspects/tile29.png",
    }

    -- Создаём материалы ОДИН РАЗ при загрузке файла
    local ICON_MATS = {}
    for id, path in pairs(ICONS) do
        ICON_MATS[id] = Material(path, "noclamp smooth mips")
    end

    function ENT:Initialize()
        if self.ParticleEffect and self.ParticleEffect ~= "" then
            self.emitter = CreateParticleSystem(self, self.ParticleEffect, PATTACH_ABSORIGIN_FOLLOW)
        end

        -- Кэшируем материал для этой эссенции
        if self.AspectId and ICON_MATS[self.AspectId] then
            self._iconMat = ICON_MATS[self.AspectId]
        end
    end

    function ENT:OnRemove()
        if self.emitter and self.emitter:IsValid() then
            self.emitter:StopEmission(false, true)
            self.emitter = nil
        end
    end

    local ICON_SIZE = 8

       local BG_MAT = Material("models/effects/portalrift_sheet")

    function ENT:Draw()
        self:DrawModel()
        if not self._iconMat or self._iconMat:IsError() then return end

        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local iconPos = self:GetPos() + Vector(0, 0, 20)
        iconPos.z = iconPos.z + math.sin(CurTime() * 2 + self:EntIndex()) * 2
        if ply:EyePos():Distance(iconPos) > 600 then return end

        -- Фон
        render.SetMaterial(BG_MAT)
        render.DrawSprite(iconPos, ICON_SIZE + 6, ICON_SIZE + 6, Color(0, 0, 0, 10))

        -- Иконка
        render.SetMaterial(self._iconMat)
        render.DrawSprite(iconPos, ICON_SIZE, ICON_SIZE, Color(255, 255, 255, 255))
    end
end
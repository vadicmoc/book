if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "Healing Salve"

SWEP.Purpose      = "A small vial of restorative essence. Heals over time, but any damage interrupts the effect."
SWEP.Instructions = "LMB - drink on yourself. RMB - throw at an ally. 0.5s delay, then 5 HP every 0.5s for 6s. Damage interrupts."

SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Special"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "slam"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/c_crowbar.mdl"
SWEP.WorldModel = "models/weapons/w_pistol.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(19.401, -17.246, 2.156) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(6.467, -6.467, 6.467) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0, 0, 0)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.965, 4.181, -0.222), angle = Angle(0, 0, 0), size = Vector(0.55, 0.55, 0.55), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/weapons/v_slam/new light2", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/hunter/plates/plate.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name_c", pos = Vector(0, 0, -4.575), angle = Angle(0, 0, 0), size = Vector(0.75, 0.75, 1), color = Color(44, 44, 44, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM//WoodTexture_1", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.075, 0.075, 0.075), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM//WoodTexture_1", skin = 0, bodygroup = {} },
	["element_name_c"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.065, -0.146, -0.686), angle = Angle(0, 0, 0), size = Vector(0.555, 0.555, 0.555), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM//WoodTexture_1", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.965, 4.181, -0.222), angle = Angle(0, 0, 0), size = Vector(0.55, 0.55, 0.55), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/weapons/v_slam/new light2", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/hunter/plates/plate.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name_c", pos = Vector(0, 0, -4.575), angle = Angle(0, 0, 0), size = Vector(0.75, 0.75, 1), color = Color(44, 44, 44, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM//WoodTexture_1", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.075, 0.075, 0.075), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM//WoodTexture_1", skin = 0, bodygroup = {} },
	["element_name_c"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.065, -0.146, -0.686), angle = Angle(0, 0, 0), size = Vector(0.555, 0.555, 0.555), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM//WoodTexture_1", skin = 0, bodygroup = {} }
}

SWEP.Primary.ClipSize    = 5
SWEP.Primary.DefaultClip = 1
SWEP.Primary.Ammo        = "none"
SWEP.Primary.Automatic   = false
SWEP.Secondary.Ammo      = "none"
SWEP.DrawHUD = true
SWEP.RemoveWhenEmpty = true   -- удалять оружие, когда патроны = 0


SWEP.DrawAmmo = true
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = false

-- Настройки
SWEP.CastTime      = 0.5
SWEP.HealDuration  = 6.0
SWEP.HealInterval  = 0.5
SWEP.HealPercent   = 0.66   -- 50% от max HP за всё действие
SWEP.Cooldown      = 8.0
SWEP.MaxRange      = 800

-- =========================================================
-- ОБЩЕЕ
-- =========================================================
local EFFECT_ID = "healing_flask"

function SWEP:GetHealTarget()
    return self:GetNWEntity("HealTarget")
end

function SWEP:SetHealTarget(ent)
    self:SetNWEntity("HealTarget", ent)
end


    function SWEP:Initialize()
        self.BaseClass.Initialize(self)
        self.NextUse = 0
        self:SetHealTarget(NULL)
    end

function SWEP:Deploy()
    local ret = self.BaseClass.Deploy(self)

    -- Если патронов 0 (только что выдали) — ставим DefaultClip
    if self:Clip1() <= 0 and self.Primary and self.Primary.DefaultClip > 0 then
        self:SetClip1(self.Primary.DefaultClip)
    end

    self:SetHealTarget(NULL)
    return ret
end

    function SWEP:Holster()
        self:SetHealTarget(NULL)
        return self.BaseClass.Holster(self)
    end
function SWEP:Equip(ply)
    if not SERVER then return end
    if not IsValid(ply) then return end

    -- При подборе второй фласки — добавляем патрон
    if self:Clip1() <= 0 and self.Primary and self.Primary.DefaultClip > 0 then
        self:SetClip1(self.Primary.DefaultClip)
    end
end
    ---------------------------------------------------------
    -- Проверка: можно ли использовать на цели
    ---------------------------------------------------------
    function SWEP:CanApplyTo(ply, target)
        if not IsValid(target) then return false, "No target" end
        if not target:Alive() then return false, "Target is dead" end
        if target:Health() >= target:GetMaxHealth() then return false, "Target is at full health" end
        if target:GetNWBool("FlaskHealing", false) then return false, "Target is already healing" end
        return true
    end
function SWEP:CheckEmpty(ply)
    if self:Clip1() > 0 then return end
    if not self.RemoveWhenEmpty then return end

    timer.Simple(0.1, function()
        if not IsValid(ply) then return end
        if not IsValid(self) then return end
        if self:Clip1() > 0 then return end
if SERVER then
        ply:StripWeapon(self:GetClass())
		end
    end)
end
    ---------------------------------------------------------
    -- ЛКМ — на себя
    ---------------------------------------------------------
function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if not IsFirstTimePredicted() then return end

    if self:Clip1() <= 0 then
        ply:ChatPrint("[Flask] No charges left.")
        ply:EmitSound("buttons/button10.wav", 70, 70)
        return
    end

    if CurTime() < self.NextUse then
        ply:EmitSound("buttons/button10.wav", 70, 70)
        return
    end

    local ok, err = self:CanApplyTo(ply, ply)
    if not ok then
    --    ply:ChatPrint("[Flask] " .. err)
        return
    end

    -- Тратим патрон
    self:SetClip1(self:Clip1() - 1)

    self:StartHeal(ply, ply)
    self:SetNextPrimaryFire(CurTime() + self.Cooldown)
    self:SetNextSecondaryFire(CurTime() + self.Cooldown)

    self:CheckEmpty(ply)
end

    ---------------------------------------------------------
    -- ПКМ — на цель
    ---------------------------------------------------------
    function SWEP:SecondaryAttack()
        local ply = self:GetOwner()
        if not IsValid(ply) then return end
        if not IsFirstTimePredicted() then return end

        if CurTime() < self.NextUse then
            ply:EmitSound("buttons/button10.wav", 70, 70)
            return
        end

        -- Ищем цель
        local tr = util.TraceLine({
            start = ply:EyePos(),
            endpos = ply:EyePos() + ply:GetAimVector() * self.MaxRange,
            filter = ply,
            mask = MASK_SHOT,
        })

        local target = tr.Entity

        -- Если попали в мир — ищем ближайшего игрока/NPC в радиусе
        if not IsValid(target) or (not target:IsPlayer() and not target:IsNPC()) then
            local best = nil
            local bestDist = 200 * 200
            for _, ent in ipairs(ents.FindInSphere(tr.HitPos, 200)) do
                if not IsValid(ent) then continue end
                if ent == ply then continue end
                if not ent:IsPlayer() and not ent:IsNPC() then continue end
                local d = ent:GetPos():DistToSqr(tr.HitPos)
                if d < bestDist then
                    bestDist = d
                    best = ent
                end
            end
            target = best
        end

        if not IsValid(target) then
      --      ply:ChatPrint("[Flask] No valid target in sight.")
            return
        end

        local ok, err = self:CanApplyTo(ply, target)
        if not ok then
      --      ply:ChatPrint("[Flask] " .. err)
            return
        end
   -- Тратим патрон
        self:SetClip1(self:Clip1() - 1)

        self:StartHeal(ply, target)
        self:SetNextPrimaryFire(CurTime() + self.Cooldown)
        self:SetNextSecondaryFire(CurTime() + self.Cooldown)

        self:CheckEmpty(ply)
    end

    ---------------------------------------------------------
    -- Запуск лечения
    ---------------------------------------------------------
function SWEP:StartHeal(ply, target)
    self.NextUse = CurTime() + self.Cooldown
    self:SetHealTarget(target)

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)

    local owner = ply
    local targetEnt = target

    local castTime     = self.CastTime
    local healDuration = self.HealDuration
    local healInterval = self.HealInterval
    local healPercent  = self.HealPercent or 0.50

    timer.Simple(castTime, function()
        if not IsValid(owner) then return end
        if not IsValid(targetEnt) then return end
        if not targetEnt:Alive() then return end

        targetEnt:SetNWBool("FlaskHealing", true)
        targetEnt.FlaskHealOwner = owner

        local eff = EffectData()
        eff:SetOrigin(targetEnt:WorldSpaceCenter())
        eff:SetScale(1.5)
        eff:SetColor(100)
        util.Effect("cball_explode", eff, true, true)

        targetEnt:EmitSound("dota/healingsalve.ogg", 100, 100)

        -- Считаем реальное лечение из max HP цели
        local ticks      = math.max(1, math.floor(healDuration / healInterval))
        local maxHp      = math.max(targetEnt:GetMaxHealth(), 1)
        local totalHeal  = math.floor(maxHp * healPercent)

        -- Распределяем поровну, остаток докидываем в первый тик
        local baseHeal   = math.floor(totalHeal / ticks)
        local remainder  = totalHeal - baseHeal * ticks

        local tick = 0

        local function HealTick()
            if not IsValid(targetEnt) then return end
            if not targetEnt:Alive() then
                targetEnt:SetNWBool("FlaskHealing", false)
                return
            end
            if not targetEnt:GetNWBool("FlaskHealing", false) then
                return
            end

            -- В первом тике добавляем остаток, чтобы сумма была ровно 50%
            local amount = baseHeal
            if tick == 0 then
                amount = amount + remainder
            end

            targetEnt:SetHealth(math.min(targetEnt:Health() + amount, targetEnt:GetMaxHealth()))

            local eff2 = EffectData()
            eff2:SetOrigin(targetEnt:WorldSpaceCenter() + VectorRand() * 10)
            eff2:SetScale(0.5)
            util.Effect("cball_explode", eff2, true, true)

            tick = tick + 1
            if tick >= ticks then
                targetEnt:SetNWBool("FlaskHealing", false)
                targetEnt.FlaskHealOwner = nil
            else
                timer.Simple(healInterval, HealTick)
            end
        end

        HealTick()
    end)
end
    -- Прерывание лечения при уроне
    ---------------------------------------------------------
    hook.Add("EntityTakeDamage", "Flask_InterruptOnDamage", function(target, dmginfo)
        if not IsValid(target) then return end
        if not target:GetNWBool("FlaskHealing", false) then return end
        if dmginfo:GetDamage() <= 0 then return end

        target:SetNWBool("FlaskHealing", false)
        target.FlaskHealOwner = nil

        -- Эффект прерывания
        local eff = EffectData()
        eff:SetOrigin(target:WorldSpaceCenter())
        eff:SetScale(1)
        util.Effect("GlassImpact", eff, true, true)

        if target:IsPlayer() then
      --      target:ChatPrint("[Flask] Healing interrupted by damage!")
        end
    end)

    ---------------------------------------------------------
    -- Сброс при смерти
    ---------------------------------------------------------
    hook.Add("PlayerDeath", "Flask_ResetOnDeath", function(ply)
        ply:SetNWBool("FlaskHealing", false)
        ply.FlaskHealOwner = nil
    end)

    ---------------------------------------------------------
    -- THINK (сервер) — базовая idle-анимация
    ---------------------------------------------------------
    function SWEP:Think()
        local vm = IsValid(self.Owner) and self.Owner:GetViewModel()
        if IsValid(vm) then
            self.BaseClass.Think(self)
        end

        -- Сброс цели, если она умерла или далеко
        local target = self:GetHealTarget()
        if IsValid(target) then
            local ply = self:GetOwner()
            if not target:Alive() or (IsValid(ply) and ply:GetPos():DistToSqr(target:GetPos()) > 1500 * 1500) then
                self:SetHealTarget(NULL)
            end
        end
    end



-- =========================================================
-- КЛИЕНТ
-- =========================================================
if CLIENT then



    ---------------------------------------------------------
    -- HUD: цель лечения + кулдаун
    ---------------------------------------------------------
    hook.Add("HUDPaint", "Flask_HUD", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_flask" then return end

        local x = ScrW() * 0.5
        local y = ScrH() * 0.85

        -- Цель
        local target = wep:GetHealTarget()
        if IsValid(target) then
            local name = target:IsPlayer() and target:Nick() or target:GetClass()
            draw.SimpleText(
                "Healing: " .. name,
                "DermaDefaultBold",
                x, y,
                Color(100, 255, 100),
                TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
            )
        end

        -- Кулдаун
        local nextUse = wep.NextUse or 0
        if CurTime() < nextUse then
            local remaining = nextUse - CurTime()
            draw.SimpleText(
                "Flask cooldown: " .. string.format("%.1f", remaining) .. "s",
                "DermaDefaultBold",
                x, y + 24,
                Color(200, 180, 120),
                TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
            )
        end
    end)

    ---------------------------------------------------------
    -- Визуальный эффект лечения на цели
    ---------------------------------------------------------
    hook.Add("PostDrawTranslucentRenderables", "Flask_HealEffect", function()
        for _, ent in ipairs(player.GetAll()) do
            if not IsValid(ent) then continue end
            if not ent:GetNWBool("FlaskHealing", false) then continue end

            local pos = ent:WorldSpaceCenter() + Vector(0, 0, 30)
            render.SetColorMaterial()
            render.DrawSphere(pos, 20 + math.sin(CurTime() * 4) * 4, 12, 12, Color(100, 255, 100, 40))
        end
    end)

end
if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "Clarity"

SWEP.Purpose      = "A vial of crystalline focus. Restores mana over time, but any damage interrupts the effect."
SWEP.Instructions = "LMB - drink on yourself. RMB - throw at an ally. 0.5s delay, then 2 mana per second for 12s. Damage interrupts."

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
	["element_name"] = { type = "Model", model = "models/hunter/misc/cone1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.965, 4.181, -0.222), angle = Angle(180, 0, 0), size = Vector(0.12, 0.12, 0.12), color = Color(0, 255, 245, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/combine_interface_disp", skin = 0, bodygroup = {} },
	["element_name_c"] = { type = "Model", model = "models/hunter/misc/cone1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 0.839), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.15), color = Color(22, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/metal_combinebridge001", skin = 0, bodygroup = {} },
	["element_name_c+"] = { type = "Model", model = "models/hunter/misc/cone1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 8.05), angle = Angle(180, 0, 0), size = Vector(0.075, 0.075, 0.075), color = Color(22, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_junk/plasticcrate01c", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/hunter/misc/cone1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.965, 4.181, -0.222), angle = Angle(180, 0, 0), size = Vector(0.12, 0.12, 0.12), color = Color(0, 255, 245, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/combine_interface_disp", skin = 0, bodygroup = {} },
	["element_name_c"] = { type = "Model", model = "models/hunter/misc/cone1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 0.839), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.15), color = Color(22, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/metal_combinebridge001", skin = 0, bodygroup = {} },
	["element_name_c+"] = { type = "Model", model = "models/hunter/misc/cone1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 8.05), angle = Angle(180, 0, 0), size = Vector(0.075, 0.075, 0.075), color = Color(22, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_junk/plasticcrate01c", skin = 0, bodygroup = {} }
}

SWEP.Primary.ClipSize    = 1
SWEP.Primary.DefaultClip = 1
SWEP.Primary.Ammo        = "none"
SWEP.Primary.Automatic   = false
SWEP.Secondary.Ammo      = "none"
SWEP.RemoveWhenEmpty = true

SWEP.DrawAmmo = true
SWEP.DrawCrosshair = true

-- Настройки
SWEP.CastTime      = 0.5      -- задержка перед применением
SWEP.RestoreDuration = 12.0   -- длительность восстановления маны
SWEP.RestoreInterval = 1.0    -- интервал тика (1 сек)
SWEP.RestoreAmount   = 3      -- маны за тик
SWEP.Cooldown      = 8.0
SWEP.MaxRange      = 800
SWEP.ManaAmmoType  = "book_mana"   -- тип патронов маны

-- =========================================================
-- ОБЩЕЕ
-- =========================================================
function SWEP:GetHealTarget()
    return self:GetNWEntity("HealTarget")
end

function SWEP:SetHealTarget(ent)
    self:SetNWEntity("HealTarget", ent)
end

-- =========================================================
-- СЕРВЕР
-- =========================================================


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

        if self:Clip1() <= 0 and self.Primary and self.Primary.DefaultClip > 0 then
            self:SetClip1(self.Primary.DefaultClip)
        end
    end

    ---------------------------------------------------------
    -- Проверка цели
    ---------------------------------------------------------
    function SWEP:CanApplyTo(ply, target)
        if not IsValid(target) then return false, "No target" end
        if not target:Alive() then return false, "Target is dead" end
        if target:GetNWBool("ClarityRestoring", false) then return false, "Target is already restoring mana" end
        -- Проверка: у цели есть мана-патроны (не полный запас)
        if target:GetAmmoCount(self.ManaAmmoType) >= 200 then
            return false, "Mana is already full"
        end
        return true
    end

    function SWEP:CheckEmpty(ply)
        if self:Clip1() > 0 then return end
        if not self.RemoveWhenEmpty then return end

        local class = self:GetClass()
        timer.Simple(0.1, function()
            if not IsValid(ply) then return end
            local wep = ply:GetWeapon(class)
            if not IsValid(wep) then return end
            if wep:Clip1() > 0 then return end
			if SERVER then
            ply:StripWeapon(class)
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
            ply:ChatPrint("[Clarity] No charges left.")
            ply:EmitSound("buttons/button10.wav", 70, 70)
            return
        end

        if CurTime() < self.NextUse then
            ply:EmitSound("buttons/button10.wav", 70, 70)
            return
        end

        local ok, err = self:CanApplyTo(ply, ply)
        if not ok then
            ply:ChatPrint("[Clarity] " .. err)
            return
        end

        self:SetClip1(self:Clip1() - 1)

        self:StartRestore(ply, ply)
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

        if self:Clip1() <= 0 then
            ply:ChatPrint("[Clarity] No charges left.")
            return
        end

        if CurTime() < self.NextUse then
            ply:EmitSound("buttons/button10.wav", 70, 70)
            return
        end

        local tr = util.TraceLine({
            start = ply:EyePos(),
            endpos = ply:EyePos() + ply:GetAimVector() * self.MaxRange,
            filter = ply,
            mask = MASK_SHOT,
        })

        local target = tr.Entity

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

        if not IsValid(target) then return end

        local ok, err = self:CanApplyTo(ply, target)
        if not ok then return end

        self:SetClip1(self:Clip1() - 1)

        self:StartRestore(ply, target)
        self:SetNextPrimaryFire(CurTime() + self.Cooldown)
        self:SetNextSecondaryFire(CurTime() + self.Cooldown)

        self:CheckEmpty(ply)
    end

    ---------------------------------------------------------
    -- Запуск восстановления маны
    ---------------------------------------------------------
    function SWEP:StartRestore(ply, target)
        self.NextUse = CurTime() + self.Cooldown
        self:SetHealTarget(target)

        ply:SetAnimation(PLAYER_ATTACK1)
        self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
    --    ply:EmitSound("items/smallmedkit1.wav", 75, 100)

        local owner = ply
        local targetEnt = target

        -- Кешируем значения
        local castTime        = self.CastTime
        local restoreDuration = self.RestoreDuration
        local restoreInterval = self.RestoreInterval
        local restoreAmount   = self.RestoreAmount
        local ammoType        = self.ManaAmmoType

        timer.Simple(castTime, function()
            if not IsValid(owner) then return end
            if not IsValid(targetEnt) then return end
            if not targetEnt:Alive() then return end

            targetEnt:SetNWBool("ClarityRestoring", true)
            targetEnt.ClarityOwner = owner

            local eff = EffectData()
            eff:SetOrigin(targetEnt:WorldSpaceCenter())
            eff:SetScale(1.5)
            eff:SetColor(100)
            util.Effect("cball_explode", eff, true, true)

             targetEnt:EmitSound("dota/clarity.ogg", 100, 100)

            local ticks = math.floor(restoreDuration / restoreInterval)
            local tick = 0

            local function RestoreTick()
                if not IsValid(targetEnt) then return end
                if not targetEnt:Alive() then
                    targetEnt:SetNWBool("ClarityRestoring", false)
                    return
                end
                if not targetEnt:GetNWBool("ClarityRestoring", false) then
                    return
                end

                -- Добавляем ману
                local current = targetEnt:GetAmmoCount(ammoType)
                targetEnt:SetAmmo(current + restoreAmount, ammoType)

                local eff2 = EffectData()
                eff2:SetOrigin(targetEnt:WorldSpaceCenter() + VectorRand() * 10)
                eff2:SetScale(0.5)
                util.Effect("cball_explode", eff2, true, true)

                tick = tick + 1
                if tick >= ticks then
                    targetEnt:SetNWBool("ClarityRestoring", false)
                    targetEnt.ClarityOwner = nil
                else
                    timer.Simple(restoreInterval, RestoreTick)
                end
            end

            RestoreTick()
        end)
    end

    ---------------------------------------------------------
    -- Прерывание при уроне
    ---------------------------------------------------------
    hook.Add("EntityTakeDamage", "Clarity_InterruptOnDamage", function(target, dmginfo)
        if not IsValid(target) then return end
        if not target:GetNWBool("ClarityRestoring", false) then return end
        if dmginfo:GetDamage() <= 0 then return end

        target:SetNWBool("ClarityRestoring", false)
        target.ClarityOwner = nil

        local eff = EffectData()
        eff:SetOrigin(target:WorldSpaceCenter())
        eff:SetScale(1)
        util.Effect("GlassImpact", eff, true, true)
    end)

    hook.Add("PlayerDeath", "Clarity_ResetOnDeath", function(ply)
        ply:SetNWBool("ClarityRestoring", false)
        ply.ClarityOwner = nil
    end)

    ---------------------------------------------------------
    -- THINK (сервер)
    ---------------------------------------------------------
    function SWEP:Think()
        local vm = IsValid(self.Owner) and self.Owner:GetViewModel()
        if IsValid(vm) then
            self.BaseClass.Think(self)
        end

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
    -- HUD
    ---------------------------------------------------------
    hook.Add("HUDPaint", "Clarity_HUD", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_clarity" then return end

        local x = ScrW() * 0.5
        local y = ScrH() * 0.85

        local target = wep:GetHealTarget()
        if IsValid(target) then
            local name = target:IsPlayer() and target:Nick() or target:GetClass()
            draw.SimpleText(
                "Restoring mana: " .. name,
                "DermaDefaultBold",
                x, y,
                Color(100, 200, 255),
                TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
            )
        end

        local nextUse = wep.NextUse or 0
        if CurTime() < nextUse then
            local remaining = nextUse - CurTime()
            draw.SimpleText(
                "Clarity cooldown: " .. string.format("%.1f", remaining) .. "s",
                "DermaDefaultBold",
                x, y + 24,
                Color(200, 180, 120),
                TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
            )
        end
    end)

    ---------------------------------------------------------
    -- Визуальный эффект (голубая сфера)
    ---------------------------------------------------------
    hook.Add("PostDrawTranslucentRenderables", "Clarity_Effect", function()
        for _, ent in ipairs(player.GetAll()) do
            if not IsValid(ent) then continue end
            if not ent:GetNWBool("ClarityRestoring", false) then continue end

            local pos = ent:WorldSpaceCenter() + Vector(0, 0, 30)
            render.SetColorMaterial()
            render.DrawSphere(pos, 20 + math.sin(CurTime() * 4) * 4, 12, 12, Color(100, 200, 255, 40))
        end
    end)

end
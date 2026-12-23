if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "Glimmer Cape"

SWEP.Purpose      = "A shimmering cloak woven from moonlight and shadow. When activated, it bends light around its wearer, rendering them nearly invisible."
SWEP.Instructions = "LMB - Glimmer self. RMB - Glimmer ally (aim + range). 1s delay, 4.5s invisibility, 60-point magical shield, 9s cooldown. Breaks when the invisible target deals damage or dies."
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Special"

SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"

SWEP.HoldType = "slam"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/W_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
    ["ValveBiped.Bip01_L_Hand"]    = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0),     angle = Angle(-4.311, -23.713, -40.958) },
    ["ValveBiped.Bip01_R_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0),     angle = Angle(0, -12.934, 0) },
    ["ValveBiped.Bip01_R_Hand"]    = { scale = Vector(1, 1, 1), pos = Vector(0, -1.437, 0), angle = Angle(-4.311, 40.958, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0, 0, 0)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
    ["element_name"]   = { type = "Model", model = "models/props_phx/construct/metal_dome180.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "",            pos = Vector(3.796, 8.628, 10.94),  angle = Angle(-180, 18.113, 0),        size = Vector(0.2, 0.2, 0.4),    color = Color(163, 0, 167, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_lab/warp_sheet",       skin = 0, bodygroup = {} },
    ["element_name+"]  = { type = "Model", model = "models/props_phx/construct/metal_dome180.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 0),               angle = Angle(0, 0, 0),                size = Vector(0.21, 0.21, 0.41), color = Color(163, 0, 167, 255), surpresslightning = false, bonemerge = false, highrender = true,  nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
    ["element_name_c"] = { type = "Model", model = "models/props_phx/construct/metal_dome180.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "",            pos = Vector(4.477, 8.495, -3.724), angle = Angle(113.208, 0, 0),          size = Vector(0.1, 0.1, 0.2),    color = Color(163, 0, 167, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_lab/warp_sheet",       skin = 0, bodygroup = {} },
    ["element_name_c+"] = { type = "Model", model = "models/props_phx/construct/metal_dome180.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "",            pos = Vector(4.137, 8.478, -4.163), angle = Angle(67.925, -180, 180),      size = Vector(0.1, 0.1, 0.2),    color = Color(163, 0, 167, 255), surpresslightning = false, bonemerge = false, highrender = true,  nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
    ["element_name"]   = { type = "Model", model = "models/props_phx/construct/metal_dome180.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "",            pos = Vector(-24.014, -3.764, -3.311), angle = Angle(2.264, 83.774, 83.774),  size = Vector(0.25, 0.25, 0.8),    color = Color(163, 0, 167, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_lab/warp_sheet",       skin = 0, bodygroup = {} },
    ["element_name+"]  = { type = "Model", model = "models/props_phx/construct/metal_dome180.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 0),                 angle = Angle(0, 0, 0),                size = Vector(0.26, 0.26, 0.81),   color = Color(163, 0, 167, 255), surpresslightning = false, bonemerge = false, highrender = true,  nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
    ["element_name_c"] = { type = "Model", model = "models/props_phx/construct/metal_dome180.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "",            pos = Vector(5.75, -5.855, 0.581),     angle = Angle(1.811, 74.522, 92.893),  size = Vector(0.26, 0.135, 0.23),  color = Color(163, 0, 167, 255), surpresslightning = false, bonemerge = false, highrender = true,  nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
    ["element_name_c+"] = { type = "Model", model = "models/props_phx/construct/metal_dome180.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "",            pos = Vector(5.75, -5.855, 0.581),     angle = Angle(1.811, 74.522, 92.893),  size = Vector(0.25, 0.125, 0.22),  color = Color(163, 0, 167, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_lab/warp_sheet",       skin = 0, bodygroup = {} }
}

SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = true
SWEP.Secondary.Automatic = true
SWEP.ChargeTime     = 1.0
SWEP.InvisDuration  = 4.5
SWEP.FadeTime       = 0.5
SWEP.Cooldown       = 9.0
SWEP.InvisAlpha     = 15

-- Радиус применения на союзника и максимальный угол (0.95 ≈ ±18°)
SWEP.AllyRange      = 400
SWEP.AllyConeDot    = 0.95

-- ID эффекта для системы BookEffects
local EFFECT_ID = "glimmer_cape"

-- =========================================================
-- СЕРВЕР
-- =========================================================
if SERVER then

    function SWEP:Initialize()
        self.BaseClass.Initialize(self)

        local owner = self:GetOwner()
        self.NextAbility = IsValid(owner) and (tonumber(owner._GlimmerCapeNextAbility) or 0) or 0
        self.State = "idle"
        self.StateStart = 0

        -- TargetIsAlly distinguishes an invalid ally reference from a self-cast.
        self.TargetIsAlly = false
        self.AllyTarget = nil
        -- Оригинальный цвет цели (для восстановления альфы)
        self.TargetOriginalColor = nil
        -- Оригинальный цвет владельца (на случай self-cast)
        self.OwnerOriginalColor = nil

        self:SetNWString("GlimmerState", "idle")
        self:SetNWFloat("GlimmerStateStart", 0)
        self:SetNWFloat("GlimmerNextAbility", self.NextAbility or 0)
    end

    local function GetCooldownEnd(wep)
        local ply = wep:GetOwner()
        local weaponEnd = tonumber(wep.NextAbility) or 0
        local playerEnd = IsValid(ply) and (tonumber(ply._GlimmerCapeNextAbility) or 0) or 0
        return math.max(weaponEnd, playerEnd)
    end

    local function GetCooldownRemaining(wep)
        return math.max(GetCooldownEnd(wep) - CurTime(), 0)
    end

    function SWEP:SyncState()
        self:SetNWString("GlimmerState", self.State or "idle")
        self:SetNWFloat("GlimmerStateStart", self.StateStart or 0)
        self:SetNWFloat("GlimmerNextAbility", GetCooldownEnd(self))
    end

    function SWEP:UpdateCooldownEffect()
        local ply = self:GetOwner()
        if not IsValid(ply) then return end

        local remaining = GetCooldownRemaining(self)
        if remaining > 0 then
            self:SetEffect(ply, "Glimmer (Cooldown)", remaining, Color(200, 100, 100))
        else
            self:ClearEffect(ply)
        end
    end

    function SWEP:PlayCooldownDeniedSound()
        -- Play only once during the current cooldown, even if LMB/RMB is held.
        local cooldownEnd = GetCooldownEnd(self)
        local ply = self:GetOwner()
        if not IsValid(ply) then return end
        if ply._GlimmerCapeLastDeniedSoundEnd == cooldownEnd then return end

        ply._GlimmerCapeLastDeniedSoundEnd = cooldownEnd
        ply:EmitSound("dota/ui_deny_cooldown.ogg", 70, 100)
    end

    ---------------------------------------------------------
    -- АЛЬФА ЦЕЛИ
    ---------------------------------------------------------
    local function ApplyAlpha(target, origColRef, alpha)
        if not IsValid(target) then return end
        local col = origColRef[1] or Color(255, 255, 255, 255)
        target:SetColor(Color(col.r, col.g, col.b, alpha))
        target:SetRenderMode(RENDERMODE_TRANSCOLOR)
    end

    local function RestoreAlpha(target, origColRef, originalRenderMode)
        if not IsValid(target) then return end
        target:SetColor(origColRef[1] or Color(255, 255, 255, 255))
        if originalRenderMode ~= nil then
            target:SetRenderMode(originalRenderMode)
        end
    end

    ---------------------------------------------------------
    -- СИСТЕМА ЭФФЕКТОВ
    ---------------------------------------------------------
    function SWEP:SetEffect(ply, name, duration, color)
        if not IsValid(ply) then return end
        if ApplyBookEffect then
            ApplyBookEffect(ply, EFFECT_ID, name, duration, color)
        end
    end

    function SWEP:ClearEffect(ply)
        if not IsValid(ply) then return end
        if RemoveBookEffect then
            RemoveBookEffect(ply, EFFECT_ID)
        end
    end

    ---------------------------------------------------------
    -- КТО ПОЛУЧАЕТ ЭФФЕКТ
    ---------------------------------------------------------
    function SWEP:GetTarget()
        -- Never fall back to the caster if an ally target became invalid.
        if self.TargetIsAlly then
            if IsValid(self.AllyTarget) then return self.AllyTarget end
            return nil
        end

        local owner = self:GetOwner()
        return IsValid(owner) and owner or nil
    end

    ---------------------------------------------------------
    -- DEPLOY / HOLSTER / REMOVE
    ---------------------------------------------------------
    function SWEP:Deploy()
        local ret = self.BaseClass.Deploy(self)
        local ply = self:GetOwner()
        if IsValid(ply) then
            self.NextAbility = tonumber(ply._GlimmerCapeNextAbility) or 0
        end
        self:SendWeaponAnim(ACT_SLAM_DETONATOR_THROW_DRAW)
        self:SyncState()
        return ret
    end

    function SWEP:Holster()
        -- Glimmer remains active when another weapon is selected.
        return self.BaseClass.Holster(self)
    end

    function SWEP:OnDrop()
        -- A dropped weapon must not leave its previous target invisible.
        self:CancelInvisibility()
        -- Cooldown belongs to the player, not to the dropped weapon entity.
        self.NextAbility = 0
    end

    function SWEP:OnRemove()
        self:CancelInvisibility()
        self.BaseClass.OnRemove(self)
    end

    ---------------------------------------------------------
    -- ОТМЕНА (снимаем эффект с текущей цели)
    ---------------------------------------------------------
    local function ClearMagicShield(target, source)
        if not IsValid(target) then return end
        if source and target._GlimmerMagicShieldSource ~= source then return end

        target._GlimmerMagicShield = nil
        target._GlimmerMagicShieldUntil = nil
        target._GlimmerMagicShieldSource = nil
    end

    local function IsGlimmerMagicalDamage(dmg)
        if BOOK_DOTA and BOOK_DOTA.GetDamageType and BOOK_DOTA.DAMAGE_TYPES then
            return BOOK_DOTA.GetDamageType(dmg) == BOOK_DOTA.DAMAGE_TYPES.MAGICAL
        end

        if not LOTB_DAMAGE_TYPES then return false end
        local custom = dmg:GetDamageCustom() or 0
        return bit.band(custom, 3) == LOTB_DAMAGE_TYPES.MAGICAL
    end

    function SWEP:CancelInvisibility()
        if self.State == "idle" then
            ClearMagicShield(self:GetTarget(), self)
            return
        end

        local target = self:GetTarget()
        local origRef
        local originalRenderMode

        if self.TargetIsAlly then
            origRef = { self.TargetOriginalColor }
            originalRenderMode = self.TargetOriginalRenderMode
        else
            origRef = { self.OwnerOriginalColor }
            originalRenderMode = self.OwnerOriginalRenderMode
        end

        if IsValid(target) and origRef then
            RestoreAlpha(target, origRef, originalRenderMode)
        end

        self:ClearEffect(target)
        ClearMagicShield(target, self)

        self.AllyTarget = nil
        self.TargetIsAlly = false
        self.TargetOriginalColor = nil
        self.OwnerOriginalColor = nil
        self.TargetOriginalRenderMode = nil
        self.OwnerOriginalRenderMode = nil

        self.State = "idle"
        self.StateStart = 0
        self:SyncState()
        self:UpdateCooldownEffect()
    end

    ---------------------------------------------------------
    -- ВЫБОР ЦЕЛИ ДЛЯ ПКМ (союзник под прицелом)
    ---------------------------------------------------------
    function SWEP:FindAllyTarget()
        local ply = self:GetOwner()
        if not IsValid(ply) then return nil end
        if not ply:Alive() then return nil end

        local eye = ply:EyePos()
        local dir = ply:EyeAngles():Forward()

        local best, bestDist

        for _, p in ipairs(player.GetAll()) do
            if not IsValid(p) then continue end
            if p == ply then continue end
            if not p:Alive() then continue end
            if p:GetNWBool("InLobby", false) then continue end
            if p:Team() ~= ply:Team() then continue end

            local head = p:GetPos() + Vector(0, 0, 48)
            local toTarget = head - eye
            local dist = toTarget:Length()
            if dist > self.AllyRange then continue end

            local dot = dir:Dot(toTarget:GetNormalized())
            if dot < self.AllyConeDot then continue end

            if not bestDist or dist < bestDist then
                bestDist = dist
                best = p
            end
        end

        return best
    end

    ---------------------------------------------------------
    -- ОБЩИЙ СТАРТ (self или ally)
    ---------------------------------------------------------
    function SWEP:StartGlimmer(isAlly)
        local ply = self:GetOwner()
        if not IsValid(ply) then return false end

        local now = CurTime()
        if self.State ~= "idle" or now < GetCooldownEnd(self) then return false end

        local target
        if isAlly then
            target = self:FindAllyTarget()
            if not IsValid(target) then
                ply:EmitSound("buttons/button10.wav", 70, 70)
                return false
            end
            self.TargetIsAlly = true
            self.AllyTarget = target
            self.TargetOriginalColor = target:GetColor()
            self.TargetOriginalRenderMode = target:GetRenderMode()
        else
            self.TargetIsAlly = false
            self.AllyTarget = nil
            self.OwnerOriginalColor = ply:GetColor()
            self.OwnerOriginalRenderMode = ply:GetRenderMode()
            target = ply
        end

        self.State = "charging"
        self.StateStart = now
        -- Cooldown is committed only after the cast successfully finishes.
        self:SyncState()

        self:SetEffect(target, isAlly and "Glimmer (Ally Charging)" or "Glimmer (Charging)",
            self.ChargeTime, Color(100, 200, 255))

        if not isAlly then
            ply:SetAnimation(PLAYER_ATTACK1)
        end
        self:SendWeaponAnim(ACT_SLAM_STICKWALL_ATTACH2)
        ply:EmitSound("weapons/glimmer.ogg", 100, 100)
        return true
    end

    ---------------------------------------------------------
    -- ЛКМ — на себя
    ---------------------------------------------------------
    function SWEP:PrimaryAttack()
        local ply = self:GetOwner()
        if not IsValid(ply) then return end
        if not IsFirstTimePredicted() then return end

        if self.State == "invisible" then
            self:SetNextPrimaryFire(CurTime() + 0.3)
            return
        end

        if self.State == "charging" then
            self:CancelInvisibility()
            self:SetNextPrimaryFire(CurTime() + 0.3)
            return
        end

        if CurTime() < GetCooldownEnd(self) then
            self:PlayCooldownDeniedSound()
            self:SetNextPrimaryFire(CurTime() + 0.3)
            return
        end

        self:StartGlimmer(false)
        self:SetNextPrimaryFire(CurTime() + 0.3)
    end

    ---------------------------------------------------------
    -- ПКМ — на союзника
    ---------------------------------------------------------
    function SWEP:SecondaryAttack()
        local ply = self:GetOwner()
        if not IsValid(ply) then return end
        if not IsFirstTimePredicted() then return end

        if self.State == "invisible" then
            self:SetNextSecondaryFire(CurTime() + 0.3)
            return
        end

        if self.State == "charging" then
            self:CancelInvisibility()
            self:SetNextSecondaryFire(CurTime() + 0.3)
            return
        end

        if CurTime() < GetCooldownEnd(self) then
            self:PlayCooldownDeniedSound()
            self:SetNextSecondaryFire(CurTime() + 0.3)
            return
        end

        self:StartGlimmer(true)
        self:SetNextSecondaryFire(CurTime() + 0.3)
    end

    ---------------------------------------------------------
    -- THINK (сервер)
    ---------------------------------------------------------
    function SWEP:ThinkGlimmer()
        local ply = self:GetOwner()
        if not IsValid(ply) then
            self:CancelInvisibility()
            return
        end
        if not ply:Alive() then
            self:CancelInvisibility()
            return
        end

        local now = CurTime()
        local target = self:GetTarget()

        -- An ally target must remain valid for the whole cast and invisibility.
        if self.TargetIsAlly then
            if not IsValid(target)
                or not target:Alive()
                or target:GetNWBool("InLobby", false)
            then
                self:CancelInvisibility()
                return
            end
        elseif not IsValid(target) then
            self:CancelInvisibility()
            return
        end

        local origRef
        if self.TargetIsAlly then
            origRef = { self.TargetOriginalColor }
        else
            origRef = { self.OwnerOriginalColor }
        end

        if self.State == "charging" then
            local elapsed = now - self.StateStart
            local fadeStart = self.ChargeTime - self.FadeTime

            if elapsed >= fadeStart and IsValid(target) then
                local frac = math.Clamp((elapsed - fadeStart) / self.FadeTime, 0, 1)
                local alpha = Lerp(frac, 255, self.InvisAlpha)
                ApplyAlpha(target, origRef, alpha)
            end

            if elapsed >= self.ChargeTime and IsValid(target) then
                self.State = "invisible"
                self.StateStart = now
                self.NextAbility = now + self.Cooldown
                ply._GlimmerCapeNextAbility = self.NextAbility
                ApplyAlpha(target, origRef, self.InvisAlpha)
                self:SyncState()
                self:UpdateCooldownEffect()

                target._GlimmerMagicShield = 60
                target._GlimmerMagicShieldUntil = now + self.InvisDuration
                target._GlimmerMagicShieldSource = self
                self:SetEffect(target, "Glimmer (Invisible)", self.InvisDuration, Color(100, 255, 150))
            end

        elseif self.State == "invisible" then
            local elapsed = now - self.StateStart
            local fadeStart = self.InvisDuration - self.FadeTime

            if elapsed >= fadeStart and IsValid(target) then
                local frac = math.Clamp((elapsed - fadeStart) / self.FadeTime, 0, 1)
                local alpha = Lerp(frac, self.InvisAlpha, 255)
                ApplyAlpha(target, origRef, alpha)
            end

            if elapsed >= self.InvisDuration then
                if IsValid(target) then
                    local originalRenderMode = self.TargetIsAlly
                        and self.TargetOriginalRenderMode
                        or self.OwnerOriginalRenderMode
                    RestoreAlpha(target, origRef, originalRenderMode)
                end
                self:ClearEffect(target)
                ClearMagicShield(target, self)

                self.AllyTarget = nil
                self.TargetIsAlly = false
                self.TargetOriginalColor = nil
                self.OwnerOriginalColor = nil
                self.TargetOriginalRenderMode = nil
                self.OwnerOriginalRenderMode = nil

                self.State = "idle"
                self.StateStart = 0
                self:SyncState()

                if ply:GetActiveWeapon() == self then
                    self:SendWeaponAnim(ACT_SLAM_DETONATOR_THROW_DRAW)
                end

                self:UpdateCooldownEffect()
            end
        end
    end

    -- Base SWEP Think remains active only while this weapon is held.
    function SWEP:Think()
        local vm = IsValid(self.Owner) and self.Owner:GetViewModel()
        if IsValid(vm) then
            self.BaseClass.Think(self)
        end
    end

    -- Process Glimmer independently of the active weapon, so switching weapons
    -- does not pause charging, invisibility fade, or duration.
    hook.Add("Think", "GlimmerCape_GlobalThink", function()
        for _, ply in ipairs(player.GetAll()) do
            if not IsValid(ply) then continue end
            for _, wep in ipairs(ply:GetWeapons()) do
                if not IsValid(wep) or wep:GetClass() ~= "weapon_book_mantle" then continue end
                if wep.State and wep.State ~= "idle" then
                    wep:ThinkGlimmer()
                end
            end
        end
    end)

    -- Any positive outgoing damage breaks Glimmer on the damage dealer.
    hook.Add("EntityTakeDamage", "GlimmerCape_BreakOnOutgoingDamage", function(target, dmg)
        if not dmg then return end
        if dmg:GetDamage() <= 0 then return end

        local attacker = dmg:GetAttacker()
        if not IsValid(attacker) or not attacker:IsPlayer() then return end

        for _, owner in ipairs(player.GetAll()) do
            if not IsValid(owner) then continue end
            for _, wep in ipairs(owner:GetWeapons()) do
                if not IsValid(wep) or wep:GetClass() ~= "weapon_book_mantle" then continue end
                if wep.State ~= "idle" and wep:GetTarget() == attacker then
                    wep:CancelInvisibility()
                end
            end
        end
    end)

    -- The Glimmer shield absorbs only explicitly classified magical damage.
    hook.Add("EntityTakeDamage", "GlimmerCape_MagicalShield", function(target, dmg)
        if not IsValid(target) or not target:IsPlayer() then return end

        local shield = tonumber(target._GlimmerMagicShield) or 0
        if shield <= 0 then return end

        if target._GlimmerMagicShieldUntil and CurTime() >= target._GlimmerMagicShieldUntil then
            ClearMagicShield(target)
            return
        end

        if not IsGlimmerMagicalDamage(dmg) then return end

        local incoming = math.max(dmg:GetDamage(), 0)
        if incoming <= 0 then return end

        local absorbed = math.min(shield, incoming)
        dmg:SetDamage(incoming - absorbed)
        target._GlimmerMagicShield = shield - absorbed

        if target._GlimmerMagicShield <= 0 then
            ClearMagicShield(target)
        end
    end)

    -- Очистка просроченного кулдаун-эффекта
    if not timer.Exists("GlimmerCape_CooldownClear") then
        timer.Create("GlimmerCape_CooldownClear", 1, 0, function()
            for _, ply in ipairs(player.GetAll()) do
                if IsValid(ply) then
                    local effects = ply.ActiveBookEffects
                    local data = effects and effects[EFFECT_ID]
                    if data and data.endTime and data.endTime <= CurTime() then
                        if RemoveBookEffect then
                            RemoveBookEffect(ply, EFFECT_ID)
                        end
                    end
                end
            end
        end)
    end

    -- Смерть владельца или союзника — сбрасываем каст/эффект
    hook.Add("PlayerDeath", "GlimmerCape_DeathReset", function(ply)
        for _, owner in ipairs(player.GetAll()) do
            if not IsValid(owner) then continue end
            for _, wep in ipairs(owner:GetWeapons()) do
                if not IsValid(wep) or wep:GetClass() ~= "weapon_book_mantle" then continue end
                if wep:GetOwner() == ply or wep.AllyTarget == ply then
                    wep:CancelInvisibility()
                end
            end
        end
        ClearMagicShield(ply)
    end)

end

-- =========================================================
-- КЛИЕНТ
-- =========================================================
if CLIENT then

    function SWEP:Initialize()
        self.BaseClass.Initialize(self)
        self._prevState = "idle"
    end

    function SWEP:GetState()       return self:GetNWString("GlimmerState", "idle") end
    function SWEP:GetStateStart()  return self:GetNWFloat("GlimmerStateStart", 0) end
    function SWEP:GetNextAbility() return self:GetNWFloat("GlimmerNextAbility", 0) end

    ---------------------------------------------------------
    -- THINK (клиент) — база + альфа / анимация viewmodel
    ---------------------------------------------------------
    function SWEP:Think()
        local ply = self:GetOwner()
        if not IsValid(ply) then return end

        local vm = ply:GetViewModel()
        if IsValid(vm) then
            self.BaseClass.Think(self)
        end

        local state = self:GetState()
        local alpha = ply:GetColor().a

        -- ViewModel владельца (виден только ему)
        if IsValid(vm) then
            if state ~= "idle" and alpha < 255 then
                vm:SetColor(Color(255, 255, 255, math.Clamp(alpha, 1, 255)))
                vm:SetMaterial("debug/debugtranslucentvertexcolor")
            else
                vm:SetColor(Color(255, 255, 255, 1))
                vm:SetMaterial("debug/debugtranslucentvertexcolor")
            end
        end

        -- VElements владельца (тоже только у владельца)
        if self.VElements then
            if not self._VElementsOriginalColors then
                self._VElementsOriginalColors = {}
                for k, v in pairs(self.VElements) do
                    if v.color then
                        self._VElementsOriginalColors[k] = v.color.a or 255
                    end
                end
            end

            for k, v in pairs(self.VElements) do
                if v.color then
                    local origA = self._VElementsOriginalColors[k] or 255
                    if state ~= "idle" and alpha < 255 then
                        v.color.a = math.Clamp(origA * (alpha / 255), 1, 255)
                    else
                        v.color.a = origA
                    end
                end
            end
        end

        if self._prevState == "invisible" and state == "idle" then
            if IsValid(vm) then
                self:SendWeaponAnim(ACT_SLAM_DETONATOR_THROW_DRAW)
            end
        end
        self._prevState = state
    end

    ---------------------------------------------------------
    -- ГЛОБАЛЬНАЯ ПРОЗРАЧНОСТЬ WELEMENTS У ВСЕХ ИГРОКОВ
    -- (чужие мантии тоже должны тускнеть, а не только своя)
    ---------------------------------------------------------
    local weaponOrigAlpha = {}

    local function ApplyGlimmerToWorldWeapon(wep, targetAlpha)
        if not IsValid(wep) then return end
        if not wep.WElements then return end

        if not weaponOrigAlpha[wep] then
            weaponOrigAlpha[wep] = {}
            for k, v in pairs(wep.WElements) do
                if v.color then
                    weaponOrigAlpha[wep][k] = v.color.a or 255
                end
            end
        end

        local orig = weaponOrigAlpha[wep]
        for k, v in pairs(wep.WElements) do
            if v.color then
                local base = orig[k] or 255
                v.color.a = math.Clamp(base * (targetAlpha / 255), 1, 255)
            end
        end
    end

    hook.Add("Think", "GlimmerCape_WorldWeaponAlpha", function()
        for _, ply in ipairs(player.GetAll()) do
            if not IsValid(ply) then continue end

            local plyAlpha = ply:GetColor().a
            if plyAlpha >= 255 then
                -- всё равно прогоняем (на случай если альфа вернулась), но не ищем оружие заново
                for _, wep in ipairs(ply:GetWeapons()) do
                    if IsValid(wep) and wep:GetClass() == "weapon_book_mantle" then
                        ApplyGlimmerToWorldWeapon(wep, 255)
                    end
                end
                continue
            end

            for _, wep in ipairs(ply:GetWeapons()) do
                if IsValid(wep) and wep:GetClass() == "weapon_book_mantle" then
                    ApplyGlimmerToWorldWeapon(wep, plyAlpha)
                end
            end
        end
    end)

    hook.Add("EntityRemoved", "GlimmerCape_ClearCache", function(ent)
        if ent and weaponOrigAlpha[ent] then
            weaponOrigAlpha[ent] = nil
        end
    end)

end
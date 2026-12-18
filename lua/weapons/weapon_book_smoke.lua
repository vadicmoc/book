if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "Smoke of Deceit"

SWEP.Purpose      = "A cloud of magical smoke that hides your allies from prying eyes."
SWEP.Instructions = "LMB - use. After 0.5s, all allies within 400 units become invisible for 30s. Invisibility breaks near enemy heroes, towers, or fountains (500 units)."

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
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(17.246, -6.467, 15.09) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(12.934, -4.311, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.04, 0, 0)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.876, 4.42, -0.533), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/player/player_chrome1", skin = 0, bodygroup = {} },
	["element_name+"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.876, 4.42, -0.533), angle = Angle(0, 0, 0), size = Vector(0.51, 0.51, 0.51), color = Color(152, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/hunter/misc/shell2x2x45.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 0), angle = Angle(27.486, 110.64, 89.686), size = Vector(0.07, 0.07, 0.07), color = Color(255, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM/boxfull_diffuse", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/hunter/misc/shell2x2x45.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 0), angle = Angle(27.486, 24.906, 89.686), size = Vector(0.07, 0.07, 0.07), color = Color(255, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM/boxfull_diffuse", skin = 0, bodygroup = {} },
	["element_name1++"] = { type = "Model", model = "models/hunter/misc/shell2x2x45.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 0), angle = Angle(27.486, 72.453, 89.686), size = Vector(0.07, 0.07, 0.07), color = Color(255, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM/boxfull_diffuse", skin = 0, bodygroup = {} },
	["element_name1+++"] = { type = "Model", model = "models/hunter/misc/shell2x2x45.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.291, 0.111, -0.129), angle = Angle(27.486, 151.698, 89.686), size = Vector(0.07, 0.07, 0.07), color = Color(255, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM/boxfull_diffuse", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -4), angle = Angle(0, 0, 0), size = Vector(0.05, 0.05, 0.025), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM/boxfull_diffuse", skin = 0, bodygroup = {} },
	["smoke"] = { type = "Model", model = "models/hunter/plates/plate.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name", pos = Vector(-9.085, 0.045, -6.663), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.476, 4.049, -0.621), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(248, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/player/player_chrome1", skin = 0, bodygroup = {} },
	["element_name+"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.476, 4.049, -0.621), angle = Angle(0, 0, 0), size = Vector(0.51, 0.51, 0.51), color = Color(153, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/hunter/misc/shell2x2x45.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 0), angle = Angle(27.486, 110.64, 89.686), size = Vector(0.07, 0.07, 0.07), color = Color(255, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM/boxfull_diffuse", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/hunter/misc/shell2x2x45.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 0), angle = Angle(27.486, 24.906, 89.686), size = Vector(0.07, 0.07, 0.07), color = Color(255, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM/boxfull_diffuse", skin = 0, bodygroup = {} },
	["element_name1++"] = { type = "Model", model = "models/hunter/misc/shell2x2x45.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 0), angle = Angle(27.486, 72.453, 89.686), size = Vector(0.07, 0.07, 0.07), color = Color(255, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM/boxfull_diffuse", skin = 0, bodygroup = {} },
	["element_name1+++"] = { type = "Model", model = "models/hunter/misc/shell2x2x45.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.291, 0.111, -0.129), angle = Angle(27.486, 151.698, 89.686), size = Vector(0.07, 0.07, 0.07), color = Color(255, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM/boxfull_diffuse", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -4), angle = Angle(0, 0, 0), size = Vector(0.05, 0.05, 0.025), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM/boxfull_diffuse", skin = 0, bodygroup = {} },
	["smoke"] = { type = "Model", model = "models/hunter/plates/plate.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-9.085, 0.045, -6.663), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 0), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}




-- Настройки
SWEP.CastTime      = 0.5
SWEP.SmokeRadius   = 400
SWEP.InvisDuration = 30
SWEP.BreakRadius   = 500
SWEP.Cooldown      = 8.0

SWEP.Primary.ClipSize    = 5
SWEP.Primary.DefaultClip = 1
SWEP.Primary.Ammo        = "none"
SWEP.Primary.Automatic   = false
SWEP.Secondary.Ammo      = "none"
SWEP.DrawHUD = true
SWEP.RemoveWhenEmpty = true

function SWEP:Initialize()
    self.BaseClass.Initialize(self)
    self.NextUse = 0
end

function SWEP:Deploy()
    local ret = self.BaseClass.Deploy(self)
    if self:Clip1() <= 0 and self.Primary and self.Primary.DefaultClip > 0 then
        self:SetClip1(self.Primary.DefaultClip)
    end
    return ret
end

function SWEP:Equip(ply)
    if not SERVER then return end
    if not IsValid(ply) then return end
    if self:Clip1() <= 0 and self.Primary and self.Primary.DefaultClip > 0 then
        self:SetClip1(self.Primary.DefaultClip)
    end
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

function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if not IsFirstTimePredicted() then return end

    if self:Clip1() <= 0 then
        ply:ChatPrint("[Smoke] No charges left.")
        ply:EmitSound("buttons/button10.wav", 70, 70)
        return
    end

    if CurTime() < self.NextUse then
        ply:EmitSound("buttons/button10.wav", 70, 70)
        return
    end

    -- Тратим патрон (ДО вызова StartSmoke)
    self:SetClip1(self:Clip1() - 1)
    
    -- Вызываем только на сервере!
    if SERVER then
        self:StartSmoke(ply)
    end

    self:SetNextPrimaryFire(CurTime() + self.Cooldown)
    self:SetNextSecondaryFire(CurTime() + self.Cooldown)

    self:CheckEmpty(ply)
end

function SWEP:SecondaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if not IsFirstTimePredicted() then return end
    
    if self:Clip1() > 0 and CurTime() >= self.NextUse then
        ply:ChatPrint("[Smoke] Right click is disabled for this item. Use LMB.")
    end
end

-- =========================================================
-- СЕРВЕР: Логика дыма и невидимости
-- =========================================================
if SERVER then

    util.AddNetworkString("BookDota_Smoke_Invis")
    util.AddNetworkString("BookDota_Smoke_Break")

    function SWEP:StartSmoke(ply)
        self.NextUse = CurTime() + self.Cooldown

        ply:SetAnimation(PLAYER_ATTACK1)
        self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
       ply:EmitSound("dota/smokeofdeceit.ogg", 100, 100)

        local owner_ply = ply -- Переименовал, чтобы не путать с self.Owner
        local radius = self.SmokeRadius
        local duration = self.InvisDuration

        timer.Simple(self.CastTime, function()
            if not IsValid(owner_ply) or not owner_ply:Alive() then return end

            -- Визуальный эффект применения
            local eff = EffectData()
            eff:SetOrigin(owner_ply:WorldSpaceCenter())
            eff:SetScale(radius / 100)
            eff:SetColor(100)
            util.Effect("cball_explode", eff, true, true)

            local allies = {}
            for _, p in ipairs(player.GetAll()) do
                if not IsValid(p) or not p:Alive() then continue end
                if p:Team() ~= owner_ply:Team() then continue end
                if p:GetPos():DistToSqr(owner_ply:GetPos()) <= (radius * radius) then
                    allies[#allies + 1] = p
                end
            end

            for _, p in ipairs(allies) do
                p:SetNWBool("SmokeInvis", true)
                p:SetNWFloat("SmokeInvisEnd", CurTime() + duration)
                
                -- Визуал
                p:SetRenderMode(RENDERMODE_TRANSALPHA)
                p:SetColor(Color(255, 255, 255, 40))
                       p:EmitSound("dota/smokeofdeceit1.ogg", 100, 100)

                
                -- Применяем эффект на HUD
                if type(ApplyBookEffect) == "function" then
                    ApplyBookEffect(p, "smoke_invis", "Smoke of Deceit", duration, Color(150, 150, 150))
                end
                
                net.Start("BookDota_Smoke_Invis")
                    net.WriteEntity(p)
                    net.WriteBool(true)
                net.Broadcast()
            end

            -- Таймер на снятие невидимости
            timer.Simple(duration, function()
                for _, p in ipairs(allies) do
                    if IsValid(p) and p:GetNWBool("SmokeInvis", false) then
                        -- Проверяем через энтити оружия, или напрямую чистим
                        local wep = p:GetWeapon("weapon_book_smoke")
                        if IsValid(wep) then
                            wep:BreakSmokeInvis(p)
                        else
                            -- Если оружие выкинули, чистим напрямую
                            p:SetNWBool("SmokeInvis", false)
                            p:SetRenderMode(RENDERMODE_NORMAL)
                            p:SetColor(Color(255, 255, 255, 255))
                            if type(RemoveBookEffect) == "function" then RemoveBookEffect(p, "smoke_invis") end
                        end
                    end
                end
            end)
        end)
    end

    function SWEP:BreakSmokeInvis(ply)
        if not IsValid(ply) then return end
        if not ply:GetNWBool("SmokeInvis", false) then return end

        ply:SetNWBool("SmokeInvis", false)
        ply:SetRenderMode(RENDERMODE_NORMAL)
        ply:SetColor(Color(255, 255, 255, 255))
        
        if type(RemoveBookEffect) == "function" then
            RemoveBookEffect(ply, "smoke_invis")
        end
        
              ply:EmitSound("dota/smokeofdeceit2.ogg", 100, 100)


        net.Start("BookDota_Smoke_Break")
            net.WriteEntity(ply)
        net.Broadcast()
    end

    -- Проверка на приближение к врагам
    hook.Add("Think", "Smoke_CheckProximity", function()
        for _, ply in ipairs(player.GetAll()) do
            if not IsValid(ply) or not ply:Alive() then continue end
            if not ply:GetNWBool("SmokeInvis", false) then continue end

            local myTeam = ply:Team()
            if myTeam ~= 2 and myTeam ~= 3 then continue end

            local shouldBreak = false

            -- 1. Вражеские герои
            for _, p in ipairs(player.GetAll()) do
                if IsValid(p) and p:Alive() and p:Team() ~= myTeam and (p:Team() == 2 or p:Team() == 3) then
                    if ply:GetPos():DistToSqr(p:GetPos()) <= (500 * 500) then
                        shouldBreak = true
                        break
                    end
                end
            end

            -- 2. Вражеские башни и фонтаны
            if not shouldBreak then
                for _, class in ipairs({"thaum_tower", "thaum_fountain"}) do
                    for _, ent in ipairs(ents.FindByClass(class)) do
                        if IsValid(ent) and ent.GetTeamId and ent:Health() > 0 then
                            local entTeam = ent:GetTeamId()
                            if entTeam ~= 0 and entTeam ~= myTeam then
                                if ply:GetPos():DistToSqr(ent:GetPos()) <= (500 * 500) then
                                    shouldBreak = true
                                    break
                                end
                            end
                        end
                    end
                    if shouldBreak then break end
                end
            end

            -- Если нужно прервать
            if shouldBreak then
                local wep = ply:GetWeapon("weapon_book_smoke")
                if IsValid(wep) and wep.BreakSmokeInvis then
                    wep:BreakSmokeInvis(ply)
                else
                    -- Фоллбэк, если оружие выброшено
                    ply:SetNWBool("SmokeInvis", false)
                    ply:SetRenderMode(RENDERMODE_NORMAL)
                    ply:SetColor(Color(255, 255, 255, 255))
                    if type(RemoveBookEffect) == "function" then RemoveBookEffect(ply, "smoke_invis") end
                end
            end
        end
    end)

    -- Очистка при смерти
    hook.Add("PlayerDeath", "Smoke_CleanupOnDeath", function(ply)
        if ply:GetNWBool("SmokeInvis", false) then
            ply:SetNWBool("SmokeInvis", false)
            ply:SetRenderMode(RENDERMODE_NORMAL)
            ply:SetColor(Color(255, 255, 255, 255))
            if type(RemoveBookEffect) == "function" then RemoveBookEffect(ply, "smoke_invis") end
        end
    end)
	
	    -- =========================================================
    -- СБРОС НЕВИДИМОСТИ ПРИ АТАКЕ / ПЕРЕЗАРЯДКЕ ЛЮБЫМ ДРУГИМ ОРУЖИЕМ
    -- =========================================================
    local function CancelSmokeForPlayer(ply, reason)
        if not IsValid(ply) then return end
        if not ply:GetNWBool("SmokeInvis", false) then return end

        local wep = ply:GetWeapon("weapon_book_smoke")
        if IsValid(wep) and wep.BreakSmokeInvis then
            wep:BreakSmokeInvis(ply)
        else
            -- фоллбэк, если оружие выброшено
            ply:SetNWBool("SmokeInvis", false)
            ply:SetRenderMode(RENDERMODE_NORMAL)
            ply:SetColor(Color(255, 255, 255, 255))
            if type(RemoveBookEffect) == "function" then
                RemoveBookEffect(ply, "smoke_invis")
            end
            net.Start("BookDota_Smoke_Break")
                net.WriteEntity(ply)
            net.Broadcast()
        end
    end

    -- LMB / RMB: сервер видит через KeyPress (клавиши IN_ATTACK / IN_ATTACK2)
    hook.Add("KeyPress", "Smoke_CancelOnAttack", function(ply, key)
        if not IsValid(ply) then return end
        if not ply:GetNWBool("SmokeInvis", false) then return end

        local active = ply:GetActiveWeapon()
        if IsValid(active) and active:GetClass() == "weapon_book_smoke" then return end

        if key == IN_ATTACK or key == IN_ATTACK2 then
            CancelSmokeForPlayer(ply, "attack")
        end
    end)

    -- Reload: надёжнее через PlayerButtonDown (IN_RELOAD)
    hook.Add("PlayerButtonDown", "Smoke_CancelOnReload", function(ply, button)
        if not IsValid(ply) then return end
        if not ply:GetNWBool("SmokeInvis", false) then return end
        if button ~= IN_RELOAD then return end

        local active = ply:GetActiveWeapon()
        if IsValid(active) and active:GetClass() == "weapon_book_smoke" then return end

        CancelSmokeForPlayer(ply, "reload")
    end)
end

-- =========================================================
-- КЛИЕНТ: HUD и Визуал
-- =========================================================
if CLIENT then
    -- =========================================================
    -- ПРОСТО: дым из modelEnt элемента "smoke"
    --   VElements["smoke"]  — 1-е лицо
    --   WElements["smoke"]  — 3-е лицо
    --   Каждый подгоняется отдельно своим pos.
    -- =========================================================

    local SMOKE_COLOR   = Color(140, 60, 220)
    local SMOKE_COLOR_2 = Color(90, 30, 170)
    local EMIT_INTERVAL = 0.03
    local PARTICLE_LIFE = 1.2

    local lastEmit = 0

    local function EmitSmokeAt(pos)
        if not pos then return end
        if pos:LengthSqr() < 1 then return end

        local emitter = ParticleEmitter(pos)
        if not emitter then return end

        for i = 1, 3 do
            local p = emitter:Add("particle/particle_smokegrenade", pos + VectorRand() * 2)
            if p then
                p:SetVelocity(Vector(
                    math.Rand(-12, 12),
                    math.Rand(-12, 12),
                    math.Rand(15, 35)
                ))
                local c = (math.random() < 0.5) and SMOKE_COLOR or SMOKE_COLOR_2
                p:SetColor(c.r, c.g, c.b)
                p:SetStartAlpha(120)
                p:SetEndAlpha(0)
                p:SetStartSize(math.Rand(3, 6))
                p:SetEndSize(math.Rand(10, 18))
                p:SetLifeTime(0)
                p:SetDieTime(PARTICLE_LIFE * math.Rand(0.7, 1.2))
                p:SetGravity(Vector(0, 0, 5))
                p:SetAirResistance(60)
                p:SetLighting(false)
                p:SetRoll(math.Rand(0, 360))
                p:SetRollDelta(math.Rand(-45, 45))
            end
        end

        emitter:Finish()
    end

    -- Позиция modelEnt элемента "smoke" из указанной таблицы
    local function GetSmokePos(wep, tableName)
        if not IsValid(wep) then return nil end
        local tab = wep[tableName]
        if not tab then return nil end
        local marker = tab["smoke"]
        if not marker or not IsValid(marker.modelEnt) then return nil end

        local pos = marker.modelEnt:GetPos()
        if pos:LengthSqr() < 1 then return nil end
        return pos
    end

    -- =========================================================
    -- THINK
    -- =========================================================
    hook.Add("Think", "Smoke_DustParticles", function()
        if CurTime() < lastEmit + EMIT_INTERVAL then return end
        lastEmit = CurTime()

        local lp = LocalPlayer()
        if not IsValid(lp) then return end

        -- 1-е лицо — свой смок
        local wep = lp:GetActiveWeapon()
        if IsValid(wep) and wep:GetClass() == "weapon_book_smoke" then
            local pos = GetSmokePos(wep, "VElements")
            if pos then EmitSmokeAt(pos) end
        end

        -- 3-е лицо — чужие смоки
        for _, ply in ipairs(player.GetAll()) do
            if not IsValid(ply) or not ply:Alive() or ply == lp then continue end
            local w = ply:GetActiveWeapon()
            if IsValid(w) and w:GetClass() == "weapon_book_smoke" then
                local pos = GetSmokePos(w, "WElements")
                if pos then EmitSmokeAt(pos) end
            end
        end
    end)

    hook.Add("ShutDown", "Smoke_DustParticles_Shutdown", function()
        hook.Remove("Think", "Smoke_DustParticles")
    end)
end
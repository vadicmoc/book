-- shared_pact_core.lua
if not SERVER then return end

PACT = PACT or {}

-- ═══════════════════════════════════════════════════════════════════
-- СОХРАНЕНИЕ / ВОССТАНОВЛЕНИЕ СТАТОВ И МОДЕЛИ
-- ═══════════════════════════════════════════════════════════════════
local function SaveOriginalStats(ply)
    if ply.GrimOldWalk then return end
    ply.GrimOldWalk = ply:GetWalkSpeed()
    ply.GrimOldRun  = ply:GetRunSpeed()
    ply.GrimOldJump = ply:GetJumpPower()
    ply.GrimOldGrav = ply:GetGravity()
end

local function SaveOriginalModel(ply)
    if ply.GrimOldModel then return end
    ply.GrimOldModel = ply:GetModel()
end

local function RestoreStats(ply)
    if ply.GrimOldWalk then ply:SetWalkSpeed(ply.GrimOldWalk) end
    if ply.GrimOldRun  then ply:SetRunSpeed(ply.GrimOldRun)  end
    if ply.GrimOldJump then ply:SetJumpPower(ply.GrimOldJump) end
    if ply.GrimOldGrav then ply:SetGravity(ply.GrimOldGrav)  end
end

local function RestoreVisuals(ply)
    ply:SetColor(Color(255, 255, 255, 255))
    ply:SetRenderMode(RENDERMODE_NORMAL)
    ply:SetMaterial("")
end

-- ═══════════════════════════════════════════════════════════════════
-- СНАПШОТ ИНВЕНТАРЯ
-- ═══════════════════════════════════════════════════════════════════
local SNAPSHOT_AMMO_TYPES = {
    "book_mana", "Buckshot", "SMG1", "AR2", "Pistol",
    "357", "XAR", "RPG_Round", "SniperRound", "SniperPenetratedRound",
    "Grenade", "SMG1_Grenade", "CombineCannon", "StriderMinigun",
}

local function SnapshotLoadout(ply)
    if not IsValid(ply) then return end

    local snap = { weapons = {}, ammo = {}, active = nil, fistsOnly = false }

    for _, w in ipairs(ply:GetWeapons()) do
        if IsValid(w) then
            table.insert(snap.weapons, {
                class = w:GetClass(),
                clip1 = (w.Clip1 and w:Clip1())  or -1,
                clip2 = (w.Clip2 and w:Clip2())  or -1,
                ammo1 = (w.GetPrimaryAmmoType and w:GetPrimaryAmmoType()) or -1,
                ammo2 = (w.GetSecondaryAmmoType and w:GetSecondaryAmmoType()) or -1,
            })
        end
    end

    for _, ammoType in ipairs(SNAPSHOT_AMMO_TYPES) do
        local c = ply:GetAmmoCount(ammoType)
        if c > 0 then snap.ammo[ammoType] = c end
    end

    local active = ply:GetActiveWeapon()
    if IsValid(active) then snap.active = active:GetClass() end

    snap.fistsOnly = (#snap.weapons == 0)
    ply.PactLoadoutSnapshot = snap
end

local function RestoreLoadout(ply)
    if not IsValid(ply) then return end
    local snap = ply.PactLoadoutSnapshot
    ply.PactLoadoutSnapshot = nil

    ply:StripWeapons()
    ply:RemoveAllAmmo()

    if not snap then
        ply:Give("weapon_fists")
        return
    end

    local manaBaseline = ply:GetAmmoCount("book_mana")

    for _, w in ipairs(snap.weapons) do
        if w.class and not ply:HasWeapon(w.class) then
            ply:Give(w.class)
        end
    end

    timer.Simple(0, function()
        if not IsValid(ply) then return end

        local gained = ply:GetAmmoCount("book_mana") - manaBaseline
        if gained > 0 then
            ply:RemoveAmmo(gained, "book_mana")
        end

        for ammoType, count in pairs(snap.ammo) do
            local have = ply:GetAmmoCount(ammoType)
            local need = count - have
            if need > 0 then
                ply:GiveAmmo(need, ammoType, true)
            end
        end

        if snap.active and ply:HasWeapon(snap.active) then
            ply:SelectWeapon(snap.active)
        end

        local any = false
        for _, w in ipairs(ply:GetWeapons()) do
            if IsValid(w) then any = true; break end
        end
        if not any then ply:Give("weapon_fists") end
    end)
end

-- ═══════════════════════════════════════════════════════════════════
-- ПРИМЕНЕНИЕ
-- ═══════════════════════════════════════════════════════════════════
function PACT.Apply(ply, pact)
    if not IsValid(ply) or not pact then return end
    if pact.activeVar and ply[pact.activeVar] then return end

    timer.Remove(pact.id .. "Prep" .. ply:SteamID64())

    SnapshotLoadout(ply)

    if pact.onPrepare then pact.onPrepare(ply) end

    ply:EmitSound("npc/fast_zombie/fz_scream1.wav", 125, 70)

    timer.Simple(pact.prepareTime or 3, function()
        if not IsValid(ply) then return end

        if pact.onApplyExtra then pact.onApplyExtra(ply) end

        SaveOriginalModel(ply)
        SaveOriginalStats(ply)

        ply:SetHealth(pact.health or 100)
        ply:SetArmor(pact.armor or 0)

        if pact.model then ply:SetModel(pact.model) end
        if pact.color then
            ply:SetRenderMode(RENDERMODE_TRANSCOLOR)
            ply:SetColor(pact.color)
        end
        if pact.material then ply:SetMaterial(pact.material) end

        if pact.walkMul then
            ply:SetWalkSpeed((ply.GrimOldWalk or ply:GetWalkSpeed()) * pact.walkMul)
        end
        if pact.runMul then
            ply:SetRunSpeed((ply.GrimOldRun or ply:GetRunSpeed()) * pact.runMul)
        end
        if pact.jumpMul then
            ply:SetJumpPower((ply.GrimOldJump or ply:GetJumpPower()) * pact.jumpMul)
        end
        if pact.gravity then ply:SetGravity(pact.gravity) end

        ply:StripWeapons()
        ply:RemoveAllAmmo()

        for _, cls in ipairs(pact.weapons or {}) do
            ply:Give(cls)
        end
        if not ply:HasWeapon("weapon_book_pactbreaker") then
            ply:Give("weapon_book_pactbreaker")
        end

        if pact.activeVar then ply[pact.activeVar] = true end

        ApplyBookEffect(ply, "grim_active",
            pact.displayName or "Death Pact",
            -1,
            pact.activeColor)

        RemoveBookEffect(ply, "grim_prep")
    end)
end

-- ═══════════════════════════════════════════════════════════════════
-- СНЯТИЕ
-- ═══════════════════════════════════════════════════════════════════
function PACT.End(ply, pact)
    if not IsValid(ply) or not pact then return end
    if pact.activeVar and not ply[pact.activeVar] then return end

    timer.Remove(pact.id .. ply:SteamID64())
    timer.Remove(pact.id .. "Prep" .. ply:SteamID64())

    RemoveBookEffect(ply, "grim_active")

    if pact.endExtra then pact.endExtra(ply) end

    RestoreVisuals(ply)
    RestoreStats(ply)

    if ply.GrimOldModel then ply:SetModel(ply.GrimOldModel) end

    ApplyBookEffect(ply, "grim_decay",
        pact.decayName or "Soul Starve", 5, Color(120, 0, 0))

    ply:EmitSound("npc/fast_zombie/fz_alert_far1.wav", 75, 70)

    if pact.activeVar then ply[pact.activeVar] = false end
    if pact.weakVar   then ply[pact.weakVar]   = true  end

    -- 🔑 восстановление инвентаря и патронов
    RestoreLoadout(ply)

    -- ослабление: только скорости/HP/armor, БЕЗ потери оружия
    local wmul = pact.speedMulWeak or 0.4
    ply:SetWalkSpeed((ply.GrimOldWalk or 100) * wmul)
    ply:SetRunSpeed ((ply.GrimOldRun  or 200) * wmul)
    ply:SetHealth(25)
    ply:SetArmor(0)

    timer.Simple(pact.weakTime or 5, function()
        if not IsValid(ply) then return end
        ply:SetWalkSpeed(ply.GrimOldWalk or 200)
        ply:SetRunSpeed (ply.GrimOldRun  or 400)
        RemoveBookEffect(ply, "grim_decay")
        if pact.weakVar then ply[pact.weakVar] = false end
    end)
end

-- ═══════════════════════════════════════════════════════════════════
-- ХУКИ
-- ═══════════════════════════════════════════════════════════════════

-- Смерть / отмена при фатальном уроне
hook.Add("EntityTakeDamage", "PACT_PreventDeath", function(ent, dmg)
    if not ent:IsPlayer() then return end
    local pact = PACT.GetActive(ent)
    if not pact then return end
    if dmg:GetDamage() < ent:Health() then return end

    dmg:SetDamage(0)
    timer.Simple(0, function()
        if IsValid(ent) then PACT.End(ent, pact) end
    end)
    return true
end)

-- Очистка при смерти
hook.Add("PlayerDeath", "PACT_DeathCleanup", function(ply)
    local pact = PACT.GetActive(ply)
    if pact then PACT.End(ply, pact) end
end)

-- Блокировка смены оружия во время морфа
hook.Add("PlayerSwitchWeapon", "PACT_WeaponLock", function(ply, _, newWep)
    local pact = PACT.GetActive(ply)
    if not pact or not IsValid(newWep) then return end
    if not pact.weaponLock[newWep:GetClass()] then return true end
end)

-- Звуки боли
hook.Add("EntityTakeDamage", "PACT_PainSounds", function(ent, dmg)
    if not ent:IsPlayer() then return end
    local pact = PACT.GetActive(ent)
    if not pact then return end
    if dmg:GetDamage() <= 0 then return end

    ent.NextPactPainSound = ent.NextPactPainSound or 0
    if CurTime() < ent.NextPactPainSound then return end
    ent.NextPactPainSound = CurTime() + 0.5

    local tbl = (dmg:GetDamage() >= 50 and pact.heavyPainSounds)
                or pact.painSounds
    if tbl and #tbl > 0 then
        ent:EmitSound(tbl[math.random(#tbl)], 90, math.random(95, 105))
    end
end)

-- Шаги
hook.Add("PlayerFootstep", "PACT_Footsteps", function(ply)
    local pact = PACT.GetActive(ply)
    if not pact or not pact.stepSounds or #pact.stepSounds == 0 then return end
    ply:EmitSound(pact.stepSounds[math.random(#pact.stepSounds)],
        75, math.random(85, 95))
    return true
end)

-- 🔑 Отмена fall damage — ЭТОГО У ТЕБЯ НЕ БЫЛО
hook.Add("GetFallDamage", "PACT_NoFallDamage", function(ply)
    local pact = PACT.GetActive(ply)
    if pact and pact.noFallDamage then return 0 end
end)
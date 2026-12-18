-- pact_specials.lua
-- Уникальные механики отдельных Death Pact'ов.
-- Требует: shared_pact_registry.lua, shared_pact_core.lua
if not SERVER then return end

local function IsActive(ply, var)
    return IsValid(ply) and ply[var] == true
end

-- ═══════════════════════════════════════════════════════════════════
-- 1. CRUSH-АТАКА ПРИ ПАДЕНИИ (Pursuer, Behemoth)
-- ═══════════════════════════════════════════════════════════════════
local CRUSH_LIST = {
    {
        activeVar = "GrimActivePursuer",
        airStart  = "PursAirStart",
        nextVar   = "NextPursCrush",
        minAir    = 0.66,
        radius    = 32,
        dmgMul    = 20,
        dmgMin    = 22,
        dmgMax    = 66,
    },
    {
        activeVar = "GrimActive1", -- Behemoth
        airStart  = "BeheAirStart",
        nextVar   = "NextBeheCrush",
        minAir    = 0.9,
        radius    = 28,
        dmgMul    = 50,
        dmgMin    = 10,
        dmgMax    = 50,
    },
	{
    activeVar = "GrimActive2",       -- Violator
    airStart  = "ViolAirStart",
    nextVar   = "NextViolCrush",
    minAir    = 0.2,
    radius    = 48,
    dmgMul    = 15,
    dmgMin    = 11,
    dmgMax    = 33,
},
}

hook.Add("Think", "PACT_TrackAirTime", function()
    for _, ply in ipairs(player.GetAll()) do
        if not IsValid(ply) then continue end
        for _, c in ipairs(CRUSH_LIST) do
            if ply[c.activeVar] then
                if not ply:IsOnGround() then
                    ply[c.airStart] = ply[c.airStart] or CurTime()
                else
                    ply[c.airStart] = nil
                end
            elseif ply[c.airStart] then
                ply[c.airStart] = nil
            end
        end
    end
end)

hook.Add("OnPlayerHitGround", "PACT_CrushAttack", function(ply, inWater)
    if not IsValid(ply) then return end
    if inWater then return end

    for _, c in ipairs(CRUSH_LIST) do
        if not ply[c.activeVar] then continue end

        local airtime = CurTime() - (ply[c.airStart] or CurTime())
        if airtime < c.minAir then continue end
        if CurTime() < (ply[c.nextVar] or 0) then continue end
        ply[c.nextVar] = CurTime() + 0.5

        local victim
        for _, ent in ipairs(ents.FindInSphere(ply:GetPos(), c.radius)) do
            if not IsValid(ent) then continue end
            if ent == ply then continue end
            if ent:IsPlayer() or ent:IsNPC() then
                victim = ent
                break
            end
        end
        if not IsValid(victim) then continue end

        local dmg = math.Clamp(airtime * c.dmgMul, c.dmgMin, c.dmgMax)

        local di = DamageInfo()
        di:SetAttacker(ply)
        di:SetInflictor(ply)
        di:SetDamage(dmg)
        di:SetDamageType(DMG_CRUSH)
        victim:TakeDamageInfo(di)

        victim:SetVelocity(Vector(0, 0, -600))
        victim:EmitSound("physics/body/body_medium_impact_hard6.wav", 100, 50)
        ply:EmitSound("npc/antlion_guard/foot_heavy1.wav", 100, 50)
        util.ScreenShake(ply:GetPos(), 8, 8, 0.7, 350)
        break -- только один пакт за раз, дальше не идём
    end
end)

-- ═══════════════════════════════════════════════════════════════════
-- 2. BEHEMOTH: "гиб" врагов в RPG-снаряды при попадании RPG
--    В исходнике это делал сам weapon_book_behemoth_rpg,
--    но на случай, если ты хочешь централизовать —
--    хук ниже просто начисляет буст от каждого убийства.
-- ═══════════════════════════════════════════════════════════════════
hook.Add("OnNPCKilled", "PACT_BeheKillRefill", function(npc, attacker, inflictor)
    if not IsValid(attacker) then return end
    local killer = attacker
    if killer:IsWeapon() then killer = killer:GetOwner() end
    if not IsActive(killer, "GrimActive1") then return end

    -- +1 ракета за каждое убийство из RPG
    if IsValid(inflictor) and inflictor:GetClass() == "weapon_book_behemoth_rpg" then
        killer:GiveAmmo(1, "RPG_Round", true)
    end
end)

hook.Add("PlayerDeath", "PACT_BeheKillRefillPlayer", function(victim, inflictor, attacker)
    if not IsValid(attacker) then return end
    local killer = attacker
    if killer:IsWeapon() then killer = killer:GetOwner() end
    if not IsActive(killer, "GrimActive1") then return end
    if killer == victim then return end

    if IsValid(inflictor) and inflictor:GetClass() == "weapon_book_behemoth_rpg" then
        killer:GiveAmmo(1, "RPG_Round", true)
    end
end)

-- ═══════════════════════════════════════════════════════════════════
-- 3. LICH: превращение убитых в скелетов-миньонов
-- ═══════════════════════════════════════════════════════════════════
local LICH_MAX_SKELETONS = 5

local function SpawnLichSkeleton(ply, deathPos)
    if not IsValid(ply) then return end

    ply.LichSkeletons = ply.LichSkeletons or {}

    -- чистка мёртвых
    for i = #ply.LichSkeletons, 1, -1 do
        local s = ply.LichSkeletons[i]
        if not IsValid(s) or (s.Health and s:Health() <= 0) then
            table.remove(ply.LichSkeletons, i)
        end
    end

    if #ply.LichSkeletons >= LICH_MAX_SKELETONS then return end

    local skel = ents.Create("npc_necromancer_skeleton")
    if not IsValid(skel) then return end

    skel:SetPos(deathPos + Vector(0, 0, 5))
    skel:SetAngles(Angle(0, ply:EyeAngles().y, 0))
    skel.OwnerPlayer = ply

    skel:Spawn()
    skel:Activate()

    table.insert(ply.LichSkeletons, skel)
    return skel
end

local function ResolveKiller(attacker, inflictor)
    if not IsValid(attacker) then return nil end
    local k = attacker
    if k:IsWeapon() then k = k:GetOwner() end
    if IsValid(k) and IsValid(k.OwnerPlayer) then k = k.OwnerPlayer end
    if not IsValid(k) or not k:IsPlayer() then return nil end
    return k
end

hook.Add("PlayerDeath", "PACT_LichSpawnOnPlayerKill",
function(victim, inflictor, attacker)
    local killer = ResolveKiller(attacker, inflictor)
    if not killer then return end
    if not killer.GrimActiveLL then return end
    if killer == victim then return end

    SpawnLichSkeleton(killer, victim:GetPos())
end)

hook.Add("OnNPCKilled", "PACT_LichSpawnOnNPCKill",
function(npc, attacker, inflictor)
    local killer = ResolveKiller(attacker, inflictor)
    if not killer then return end
    if not killer.GrimActiveLL then return end

    SpawnLichSkeleton(killer, npc:GetPos())
end)

-- очистка скелетов при снятии пакта
hook.Add("EntityTakeDamage", "PACT_LichCleanupOnEnd", function(ent)
    -- этот хук на самом деле не нужен — PACT.End сам всё снимет,
    -- но если хочешь чтобы скелеты сами умирали — раскомментируй блок ниже
end)

-- Заставляем скелетов умирать, когда Lich снимает пакт.
-- Используем post-hook на PlayerSwitchWeapon/потерю флага — проще всего
-- в Think раз в секунду чистить осиротевших скелетов.
timer.Create("PACT_LichOrphanCleanup", 1, 0, function()
    for _, ply in ipairs(player.GetAll()) do
        if not IsValid(ply) then continue end
        if ply.GrimActiveLL then continue end
        if not ply.LichSkeletons then continue end

        for _, s in ipairs(ply.LichSkeletons) do
            if IsValid(s) then s:Remove() end
        end
        ply.LichSkeletons = nil
    end
end)

-- ═══════════════════════════════════════════════════════════════════
-- 4. STALKER: прозрачность в зависимости от скорости
--    (уже есть в самом weapon_book_stalker.lua, но если хочешь
--     централизовано — вот отдельная копия с защитой от двойного хука)
-- ═══════════════════════════════════════════════════════════════════
if not hook.GetTable()["Think"]["PACT_StalkerVisibility"] then
    hook.Add("Think", "PACT_StalkerVisibility", function()
        for _, ply in ipairs(player.GetAll()) do
            if not IsValid(ply) then continue end
            if not ply.GrimActiveST then
                if ply.ST_CurrentAlpha then
                    ply:SetRenderMode(RENDERMODE_NORMAL)
                    ply:SetColor(Color(255, 255, 255, 255))
                    ply.ST_CurrentAlpha = nil
                end
                continue
            end

            local vel = ply:GetVelocity()
            vel.z = 0
            local speed = vel:Length()

            local targetAlpha
            if speed < 200 then targetAlpha = 20
            elseif speed < 440 then targetAlpha = 80
            else targetAlpha = 200 end

            ply.ST_CurrentAlpha = ply.ST_CurrentAlpha or 255
            ply.ST_CurrentAlpha = Lerp(FrameTime() * 6, ply.ST_CurrentAlpha, targetAlpha)

            ply:SetRenderMode(RENDERMODE_TRANSCOLOR)
            ply:SetColor(Color(0, 0, 0, ply.ST_CurrentAlpha))
        end
    end)
end

-- ═══════════════════════════════════════════════════════════════════
-- 5. DEATH KNIGHT: "Rune Drain" — небольшой пассивный вампиризм
--    Уникальная фишка "Maw of the Damned" — пусть DK отхиливается
--    на 15% от нанесённого урона.
-- ═══════════════════════════════════════════════════════════════════
local DK_LIFESTEAL = 0.15

hook.Add("EntityTakeDamage", "PACT_DKLifesteal", function(ent, dmg)
    if not IsValid(ent) then return end
    if ent:IsPlayer() and ent.GrimActiveDK then return end -- защита от самохила
    if dmg:GetDamage() <= 0 then return end

    local attacker = dmg:GetAttacker()
    if not IsValid(attacker) then return end

    local owner = attacker
    if owner:IsWeapon() then owner = owner:GetOwner() end
    if not IsValid(owner) or not owner:IsPlayer() then return end
    if not owner.GrimActiveDK then return end
    if owner == ent then return end

    local heal = math.max(1, math.floor(dmg:GetDamage() * DK_LIFESTEAL))
    if owner:Health() < owner:GetMaxHealth() then
        owner:SetHealth(math.min(owner:Health() + heal, owner:GetMaxHealth()))
    end
end)

-- ═══════════════════════════════════════════════════════════════════
-- 6. SKELETON WARRIOR: блок щитом (шанс парировать удар)
-- ═══════════════════════════════════════════════════════════════════
local SW_BLOCK_CHANCE = 0.25

hook.Add("EntityTakeDamage", "PACT_SWBlock", function(ent, dmg)
    if not IsValid(ent) or not ent:IsPlayer() then return end
    if not ent.GrimActive then return end
    if dmg:GetDamage() <= 0 then return end

    -- блок только с фронта
    local attacker = dmg:GetAttacker()
    if not IsValid(attacker) then return end
    if not (attacker:IsPlayer() or attacker:IsNPC()) then return end

    local toAttacker = (attacker:GetPos() - ent:GetPos()):GetNormalized()
    local forward = ent:GetForward()
    if toAttacker:Dot(forward) < 0.3 then return end -- удар не спереди

    if math.random() < SW_BLOCK_CHANCE then
        dmg:ScaleDamage(0.25) -- 75% поглощается
        ent:EmitSound("physics/metal/metal_box_impact_hard" .. math.random(1, 3) .. ".wav", 75, 100)
        util.ScreenShake(ent:GetPos(), 2, 2, 0.2, 150)
    end
end)

-- ═══════════════════════════════════════════════════════════════════
-- 7. SKELETON CAPTAIN: аура командира — союзные NPC рядом
--    получают +25% скорости и +25% урона, пока Captain жив
-- ═══════════════════════════════════════════════════════════════════
local SC_AURA_RADIUS = 400
local SC_AURA_BUFF   = 1.25

hook.Add("Think", "PACT_SCAura", function()
    for _, ply in ipairs(player.GetAll()) do
        if not IsValid(ply) then continue end
        if not ply.GrimActiveCap then continue end

        for _, ent in ipairs(ents.FindInSphere(ply:GetPos(), SC_AURA_RADIUS)) do
            if not IsValid(ent) or ent == ply then continue end
            if not (ent:IsNPC() or ent:IsNextBot()) then continue end

            ent.PactCaptainBuffedUntil = CurTime() + 0.5
        end
    end
end)

hook.Add("EntityTakeDamage", "PACT_SCAuraDamage", function(ent, dmg)
    local attacker = dmg:GetAttacker()
    if not IsValid(attacker) then return end
    if not (attacker:IsNPC() or attacker:IsNextBot()) then return end

    local until_ = attacker.PactCaptainBuffedUntil or 0
    if CurTime() > until_ then return end

    dmg:ScaleDamage(SC_AURA_BUFF)
end)

-- ═══════════════════════════════════════════════════════════════════
-- 8. SKELETON EXECUTIONER: сбор душ
--    При убийстве — растёт "soul charge". При достижении 10 —
--    следующий удар = критический (x2 урона). Сбрасывается.
-- ═══════════════════════════════════════════════════════════════════
local SE_SOULS_TO_CRIT = 10

local function SE_AddSoul(ply)
    if not IsValid(ply) then return end
    ply.SESouls = (ply.SESouls or 0) + 1

    -- визуальный фидбек
    if ply.SESouls >= SE_SOULS_TO_CRIT then
        ply:EmitSound("ambient/levels/citadel/strange_talk4.wav", 75, 130)
        ApplyBookEffect(ply, "se_ready", "SOULS READY - Next hit crits!", 8, Color(180, 0, 220))
    end
end

hook.Add("OnNPCKilled", "PACT_SESouls", function(npc, attacker)
    local k = attacker
    if IsValid(k) and k:IsWeapon() then k = k:GetOwner() end
    if IsValid(k) and k:IsPlayer() and k.GrimActiveExe then
        SE_AddSoul(k)
    end
end)

hook.Add("PlayerDeath", "PACT_SESoulsPlayer", function(victim, inflictor, attacker)
    local k = attacker
    if IsValid(k) and k:IsWeapon() then k = k:GetOwner() end
    if IsValid(k) and k:IsPlayer() and k.GrimActiveExe and k ~= victim then
        SE_AddSoul(k)
    end
end)

hook.Add("EntityTakeDamage", "PACT_SECrit", function(ent, dmg)
    local attacker = dmg:GetAttacker()
    if not IsValid(attacker) then return end
    local owner = attacker
    if owner:IsWeapon() then owner = owner:GetOwner() end
    if not IsValid(owner) or not owner:IsPlayer() then return end
    if not owner.GrimActiveExe then return end
    if (owner.SESouls or 0) < SE_SOULS_TO_CRIT then return end

    dmg:ScaleDamage(2)
    owner.SESouls = 0
    RemoveBookEffect(owner, "se_ready")
    owner:EmitSound("ambient/energy/newspark04.wav", 90, 90)

    local eff = EffectData()
    eff:SetOrigin(ent:WorldSpaceCenter())
    eff:SetScale(3)
    util.Effect("cball_explode", eff, true, true)
end)

-- сброс душ при снятии пакта
hook.Add("Think", "PACT_SESoulsReset", function()
    for _, ply in ipairs(player.GetAll()) do
        if not IsValid(ply) then continue end
        if not ply.GrimActiveExe and (ply.SESouls or 0) > 0 then
            ply.SESouls = 0
            RemoveBookEffect(ply, "se_ready")
        end
    end
end)

-- ═══════════════════════════════════════════════════════════════════
-- 9. DEVOURER: пожирание трупов рядом (восстановление HP)
-- ═══════════════════════════════════════════════════════════════════
local DE_FEED_RADIUS  = 64
local DE_FEED_COOLDOWN = 1.5
local DE_FEED_HEAL    = 25

hook.Add("Think", "PACT_DevourerFeed", function()
    for _, ply in ipairs(player.GetAll()) do
        if not IsValid(ply) then continue end
        if not ply.GrimActiveDE then continue end
        if ply:Health() >= ply:GetMaxHealth() then continue end
        if CurTime() < (ply.NextDevourFeed or 0) then continue end

        local victims = ents.FindInSphere(ply:GetPos(), DE_FEED_RADIUS)
        for _, ent in ipairs(victims) do
            if not IsValid(ent) then continue end
            if ent == ply then continue end
            if ent:IsPlayer() and ent:Alive() then continue end

            local isCorpse =
                (ent:IsPlayer() and not ent:Alive()) or
                (ent:IsNPC() and (ent:Health() or 1) <= 0) or
                (ent:GetClass() == "prop_ragdoll")

            if not isCorpse then continue end

            ply:SetHealth(math.min(ply:GetMaxHealth(), ply:Health() + DE_FEED_HEAL))
            ply.NextDevourFeed = CurTime() + DE_FEED_COOLDOWN

            ply:EmitSound("physics/flesh/flesh_squishy_impact_hard1.wav", 75, 100)
            if SERVER then ent:Remove() end
            break
        end
    end
end)

-- ═══════════════════════════════════════════════════════════════════
-- 10. BANISHED TYRANT: некротическая аура — жжёт живых рядом
--     кроме самого Tyrant'а и его союзников (если у тебя есть команды)
-- ═══════════════════════════════════════════════════════════════════
local BN_AURA_RADIUS  = 200
local BN_AURA_DPS     = 5
local BN_AURA_TICK    = 1

timer.Create("PACT_BanishedAura", BN_AURA_TICK, 0, function()
    for _, ply in ipairs(player.GetAll()) do
        if not IsValid(ply) then continue end
        if not ply.GrimActiveBani then continue end

        for _, ent in ipairs(ents.FindInSphere(ply:GetPos(), BN_AURA_RADIUS)) do
            if not IsValid(ent) or ent == ply then continue end
            if not (ent:IsPlayer() or ent:IsNPC()) then continue end
            if ent:IsPlayer() and not ent:Alive() then continue end
            if ent.Health and ent:Health() <= 0 then continue end

            -- не бьём союзников Tyrant'а (по команде, если есть)
            if ent:IsPlayer() and ply:Team() == ent:Team() then continue end

            local di = DamageInfo()
            di:SetAttacker(ply)
            di:SetInflictor(ply)
            di:SetDamage(BN_AURA_DPS)
            di:SetDamageType(DMG_POISON)
            ent:TakeDamageInfo(di)

            local eff = EffectData()
            eff:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 10)
            eff:SetScale(0.5)
            util.Effect("striderbuster_poison", eff, true, true)
        end
    end
end)

-- ═══════════════════════════════════════════════════════════════════
-- 11. PURSUER: рёв 
-- ═══════════════════════════════════════════════════════════════════


timer.Create("PACT_PursuerRoarWatch", 0.5, 0, function()
    for _, ply in ipairs(player.GetAll()) do
        if not IsValid(ply) then continue end

        local was = ply.PactWasPursuer
        local now = ply.GrimActivePursuer and true or false

        if now and not was then
            util.ScreenShake(ply:GetPos(), 6, 6, 0.5, 500)
            ply:EmitSound("npc/fast_zombie/fz_alert_far1.wav", 120, 60)
        end

        ply.PactWasPursuer = now
    end
end)
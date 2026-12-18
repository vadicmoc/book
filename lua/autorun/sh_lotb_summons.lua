if SERVER then
    AddCSLuaFile()
end
-- ОБЩАЯ ФУНКЦИЯ: является ли ent врагом для саммона
--
-- Возвращает true, только если:
--   1. ent ≠ self, ent ≠ owner, ent валиден и жив.
--   2. ent не принадлежит owner (нет OwnerPlayer == owner,
--      или OwnerPlayer == self).
--   3. У ent определена команда (Player: Team() 2/3,
--      NextBot: TeamIdAssign ~= 0, или GetTeamId()).
--   4. Эта команда ≠ команде owner.
--
-- Если у ent нет команды — НЕ ВРАГ (защита от «битья
-- других существ владельца» и пропов).
-- =========================================================
function SCK_IsValidMinionEnemy(self, ent)
    if not IsValid(self) or not IsValid(ent) then return false end
    if ent == self then return false end
    if ent:IsWorld() then return false end

    local owner = self.OwnerPlayer
    if not IsValid(owner) then return false end
    if ent == owner then return false end

    -- Всё, что принадлежит владельцу (другие саммоны,
    -- скелеты, блейдмастеры, иллюзии) — не враг.
    if ent.OwnerPlayer == owner then return false end
    if IsValid(ent.OwnerPlayer) and ent.OwnerPlayer == owner then return false end

    -- Определяем команду цели и владельца
    local function ResolveTeam(e)
        if not IsValid(e) then return nil end
        if e:IsPlayer() then
            local t = e:Team()
            if t == 2 or t == 3 then return t end
            return nil
        end
        if e.TeamIdAssign ~= nil and e.TeamIdAssign ~= 0 then
            return e.TeamIdAssign
        end
        if e.GetTeamId then
            local t = e:GetTeamId()
            if t and t ~= 0 then return t end
        end
        if IsValid(e.OwnerPlayer) then
            return ResolveTeam(e.OwnerPlayer)
        end
        return nil
    end

    local entTeam   = ResolveTeam(ent)
    local ownerTeam = ResolveTeam(owner)

    -- =========================================================
    -- НЕЙТРАЛЬНЫЕ КРИПЫ BookDota
    -- =========================================================
    local isNeutralCreep = ent.CreepClass ~= nil
        and (not entTeam or entTeam == 0)

    if isNeutralCreep then
        if ownerTeam and ownerTeam ~= 0
           and ent.TeamIdAssign == ownerTeam then
            return false
        end
        return true
    end

    -- =========================================================
    -- ФОЛЛБЭК: у владельца нет команды (Sandbox / тест)
    --   Тогда саммон считает врагами всех подряд: игроков,
    --   NPC, NextBot'ов и любые сущности с Health > 0,
    --   кроме себя и своих.
    -- =========================================================
    if not ownerTeam or ownerTeam == 0 then
        -- Крипов без команды уже поймали выше.
        if not entTeam or entTeam == 0 then
            -- Игрок в Sandbox → Team() = 0 → не поймали в ResolveTeam
            if ent:IsPlayer() then
                return ent:Alive()   -- живого игрока бьём
            end

            -- NPC / NextBot без команды → бьём, если жив
            if ent:IsNPC() or ent:IsNextBot() then
                return not (ent.Health and ent:Health() <= 0)
            end

            -- Постройки и прочее без команды — не бьём (декор)
            return false
        end

        -- У цели есть команда, но у владельца нет — бьём
        return true
    end

    -- =========================================================
    -- Обычный BookDota-режим: обе стороны с командой 2/3
    -- =========================================================
    if not entTeam or entTeam == 0 then
        return false
    end
    return entTeam ~= ownerTeam
end
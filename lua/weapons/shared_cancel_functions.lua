-- shared_cancel_functions.lua
-- Унифицированные функции снятия Death Pact'ов.
-- Работает поверх PACT (shared_pact_registry.lua + shared_pact_core.lua).
-- Сохраняет старый API: EndGrimCovenantPursuer, EndGrimCovenantSkele и т.д.

if not SERVER then return end

-- =========================================================
-- БАЗОВАЯ ФУНКЦИЯ (новая)
-- =========================================================
-- Снимает пакт по id ("pursuer", "behe", "skele" и т.д.)
function EndPact(ply, id)
    if not IsValid(ply) then return end
    local pact = PACT and PACT.Get(id)
    if not pact then return end
    PACT.End(ply, pact)
end

-- Снимает ЛЮБОЙ активный пакт у игрока (если вдруг несколько — снимает первый)
function EndAnyPact(ply)
    if not IsValid(ply) then return end
    local pact = PACT and PACT.GetActive(ply)
    if pact then PACT.End(ply, pact) end
end

-- Проверка: активен ли у игрока хоть какой-то пакт
function HasAnyPact(ply)
    if not IsValid(ply) then return false end
    return (PACT and PACT.GetActive(ply)) ~= nil
end

-- Проверка: ослаблен ли игрок любым пактом
function IsPactWeak(ply)
    if not IsValid(ply) then return true end
    return PACT and PACT.AnyWeak(ply) or false
end

-- =========================================================
-- СТАРЫЙ API (обратная совместимость)
-- =========================================================

function EndGrimCovenantPursuer(ply)
    EndPact(ply, "pursuer")
end

function EndGrimCovenantLL(ply)
    EndPact(ply, "lich")
end

function EndGrimCovenantST(ply)
    EndPact(ply, "stalker")
end

function EndGrimCovenantDK(ply)
    EndPact(ply, "deathknight")
end

function EndGrimCovenantSkele(ply)
    EndPact(ply, "skele")
end

function EndGrimCovenantDE(ply)
    EndPact(ply, "devourer")
end

function EndGrimCovenantSkeleCap(ply)
    EndPact(ply, "skelecap")
end

function EndGrimCovenantSkeleExe(ply)
    EndPact(ply, "skeleexe")
end

function EndGrimCovenantBani(ply)
    EndPact(ply, "banished")
end

function EndGrimCovenantBehe(ply)
    EndPact(ply, "behe")
end

function EndGrimCovenantViol(ply)
    EndPact(ply, "violator")
end

-- =========================================================
-- УТИЛИТЫ ДЛЯ ТАЙМЕРОВ
-- =========================================================
-- Старый код чистил таймеры по префиксу "Pursuer"..SteamID и т.д.
-- С реестром это делает PACT.End (удаляет pact.id..SteamID и pact.id.."Prep"..SteamID).
-- Если остались легаси-таймеры с другими именами — удалим их тут же.

function ClearAllPactTimers(ply)
    if not IsValid(ply) then return end
    local sid = ply:SteamID64()

    -- Легаси-префиксы из старых файлов
    local legacy = {
        "Pursuer", "LL", "ST", "DK", "SW", "SC", "SE",
        "DE", "Behemoth", "Viol", "BN",
    }
    for _, p in ipairs(legacy) do
        timer.Remove(p .. sid)
        timer.Remove(p .. "Prep" .. sid)
        timer.Remove(p .. "_Prepare" .. sid)
        timer.Remove(p .. "_Slow" .. sid)
    end

    -- Таймеры, созданные новым движком (по всем зарегистрированным пактам)
    if PACT and PACT.List then
        for id, pact in pairs(PACT.List) do
            timer.Remove(id .. sid)
            timer.Remove(id .. "Prep" .. sid)
        end
    end
end

-- =========================================================
-- ОБЩАЯ ОЧИСТКА ПРИ СМЕРТИ (на случай, если PlayerDeath
-- в shared_pact_core.lua не подключён — дублируем безопасно)
-- =========================================================
hook.Add("PlayerDeath", "PACT_LegacyDeathCleanup", function(ply)
    if not IsValid(ply) then return end
    ClearAllPactTimers(ply)
    EndAnyPact(ply)
end)
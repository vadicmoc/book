-- shared_pact_registry.lua
PACT = PACT or {}
PACT.List = PACT.List or {}
PACT.ByActiveVar = PACT.ByActiveVar or {}

-- id       : уникальный строковый id
-- activeVar: имя поля на игроке (ply.GrimActivePursuer и т.д.) — оставляем для совместимости
-- weakVar  : имя поля "ослабленного" состояния
-- timerKey : префикс таймера
-- model    : модель превращения
-- health, armor
-- walkMul, runMul, jumpMul, gravity
-- speedMulWeak : множитель скорости в состоянии Weak (0.4 по умолчанию)
-- weapons  : список классов оружия, которые выдаются при превращении
-- weaponLock : таблица { [class]=true } для блокировки смены
-- color, material, renderMode — визуал (опционально)
-- painSounds / heavyPainSounds / stepSounds — звуки
-- prepareTime, cooldown — параметры
-- applyExtra(ply) — доп. логика при применении (спавн могилы, выдача аммуниции и т.д.)
-- endExtra(ply)   — доп. логика при снятии (удаление могилы, реген и т.д.)
-- canUse(ply)     — доп. условие (например, HasFlag("ritual_complete"))
-- onPrepare(ply)  — что сделать в момент чтения книги (до превращения)
function PACT.Register(tbl)
    assert(tbl.id, "PACT.Register: id required")
    PACT.List[tbl.id] = tbl

    if tbl.activeVar then
        PACT.ByActiveVar[tbl.activeVar] = tbl
    end

    -- дефолты
    tbl.prepareTime   = tbl.prepareTime   or 3
    tbl.cooldown      = tbl.cooldown      or 130
    tbl.speedMulWeak  = tbl.speedMulWeak  or 0.4
    tbl.weakTime      = tbl.weakTime      or 5
    tbl.effectColor   = tbl.effectColor   or Color(150, 0, 150)
    tbl.activeColor   = tbl.activeColor   or Color(165, 125, 125)
    tbl.weaponLock    = tbl.weaponLock    or {}
    return tbl
end

function PACT.Get(id) return PACT.List[id] end

function PACT.GetActive(ply)
    if not IsValid(ply) then return nil end
    for id, p in pairs(PACT.List) do
        if p.activeVar and ply[p.activeVar] then return p end
    end
end

function PACT.AnyWeak(ply)
    if not IsValid(ply) then return true end
    for _, p in pairs(PACT.List) do
        if p.weakVar and ply[p.weakVar] then return true end
    end
    return false
end

function PACT.GetActiveWeaponClasses()
    local t = {}
    for _, p in pairs(PACT.List) do
        for cls in pairs(p.weaponLock or {}) do t[cls] = true end
    end
    return t
end
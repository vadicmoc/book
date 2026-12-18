--[[
LOTB_LANG = LOTB_LANG or {}

CreateClientConVar(
    "lotb_language",
    "en",
    true,
    false,
    "Library of the Banished language"
)

LOTB_LANG.en = {
    blademaster_name = "'Blademaster' Sword",
    blademaster_purpose = "Blademaster sword once belonged to a great warrior.",
    blademaster_instr = "LMB - Main Attack, RMB - Wind Walk, R - Mirror Image"
}

LOTB_LANG.ru = {
    blademaster_name = "Меч 'Мастера Клинка'",
    blademaster_purpose = "Этот меч когда-то принадлежал великому воину.",
    blademaster_instr = "ЛКМ - Атака, ПКМ - Шаг Ветра, R - Зеркальные Образы"
}

function LOTB_GetText(key)
    local lang = GetConVar("lotb_language"):GetString()

    if LOTB_LANG[lang] and LOTB_LANG[lang][key] then
        return LOTB_LANG[lang][key]
    end

    return LOTB_LANG.en[key] or key
end

concommand.Add("lotb_setlang", function(_, _, args)

    local lang = string.lower(args[1] or "")

    if not LOTB_LANG[lang] then
        print("[LOTB] Available languages:")
        for k in pairs(LOTB_LANG) do
            print(" - " .. k)
        end
        return
    end

    RunConsoleCommand("lotb_language", lang)

    chat.AddText(
        Color(100,255,100),
        "[LOTB] Language changed to ",
        Color(255,255,255),
        lang
    )
end)
]]--
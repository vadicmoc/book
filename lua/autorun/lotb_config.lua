concommand.Add("lotb_clear_effects", function(ply)
    if IsValid(ply) then
        RemoveAllBookEffects(ply)
        ply:ChatPrint("All HUD book effects cleared.")
    end
end)

CreateConVar(
    "lotb_custom_hud",
    "1",
    FCVAR_ARCHIVE + FCVAR_REPLICATED,
    "Enable custom Ammo HUD for Library of the Banished books (1 = enabled, 0 = default HL2 Ammo HUD). Requires Map Restart or typing console command: lua_refresh_file weapons/weapon_book_base_flesh.lua and lua_refresh_file weapons/weapon_book_base.lua"
)

if SERVER then
    -- =========================================================
    -- lotb_mana_system
    --   Без FCVAR_CHEAT — чтобы значение можно было менять
    --   без sv_cheats. Защита от изменений обычными игроками
    --   реализована через lotb_set_mana_system (только суперадмин)
    --   и откат в OnConVarChanged (см. sv_lotb_compat.lua).
    -- =========================================================
    CreateConVar(
        "lotb_mana_system",
        "1",
        { FCVAR_ARCHIVE, FCVAR_REPLICATED, FCVAR_PROTECTED },
        "Enable the Mana System (1 = on, 0 = off). Change via lotb_set_mana_system (superadmin only)."
    )

    cvars.AddChangeCallback("lotb_mana_system", function(name, old, new)
        -- Заглушка: реальная логика реакции на изменение,
        -- если нужна, добавляй здесь.
    end)

    -- =========================================================
    -- Изменение только суперадмином
    -- =========================================================
    concommand.Add("lotb_set_mana_system", function(ply, cmd, args)
        -- Если команда вызвана из серверной консоли — разрешаем
        if not IsValid(ply) then
            local val = tonumber(args[1])
            if val ~= 0 and val ~= 1 then
                print("[LOTB] Invalid value! Use 0 or 1.")
                return
            end
            RunConsoleCommand("lotb_mana_system", tostring(val))
            print("[LOTB] Mana system changed to " .. val .. " by server console")
            return
        end

        -- Игроки — только суперадмин
        if not ply:IsSuperAdmin() then
            ply:PrintMessage(HUD_PRINTTALK, "[LOTB] Only superadmins can change this ConVar!")
            return
        end

        local val = tonumber(args[1])
        if val ~= 0 and val ~= 1 then
            ply:PrintMessage(HUD_PRINTTALK, "[LOTB] Invalid value! Use 0 or 1.")
            return
        end

        RunConsoleCommand("lotb_mana_system", tostring(val))
        print("[LOTB] Mana system changed to " .. val .. " by " .. ply:Nick())
    end)
end
if SERVER then

    ------------------------------------------------------------
    -- AVALANCHE ICE / FROST SYSTEM
    ------------------------------------------------------------

    AvalancheIce = AvalancheIce or {}

    AvalancheIce.MaxFrost = 50
    AvalancheIce.FrostPerDamage = 1.25
    AvalancheIce.FreezeDuration = 1.5
	AvalancheIce.FreezeImmunityDuration = 1.5
    -- Сколько мороза снимается каждую секунду
    AvalancheIce.FrostDecay = 3


    ------------------------------------------------------------
    -- Звук заморозки
    ------------------------------------------------------------

    AvalancheIce.FreezeSound =
        "physics/glass/glass_impact_bullet4.wav"


    ------------------------------------------------------------
    -- Получить количество мороза
    ------------------------------------------------------------

    function AvalancheIce.GetFrost(ent)

        if not IsValid(ent) then
            return 0
        end

        return ent:GetNWFloat(
            "AvalancheIceFrost",
            0
        )

    end


    ------------------------------------------------------------
    -- Установить количество мороза
    ------------------------------------------------------------

    function AvalancheIce.SetFrost(ent, amount)

        if not IsValid(ent) then return end

        amount = math.Clamp(
            amount,
            0,
            AvalancheIce.MaxFrost
        )

        ent:SetNWFloat(
            "AvalancheIceFrost",
            amount
        )

    end


    ------------------------------------------------------------
    -- Сбросить мороз
    ------------------------------------------------------------

    function AvalancheIce.ClearFrost(ent)

        if not IsValid(ent) then return end

        AvalancheIce.SetFrost(
            ent,
            0
        )

    end


    ------------------------------------------------------------
    -- Заморозка существа
    ------------------------------------------------------------
function AvalancheIce.Freeze(ent)

    if not IsValid(ent) then
        return
    end

    if ent.AvalancheIceFrozen then
        return
    end

    ent.AvalancheIceFrozen = true

    ------------------------------------------------------------
    -- Сообщаем клиенту, что цель заморожена
    ------------------------------------------------------------

    ent:SetNWBool(
        "AvalancheIceFrozen",
        true
    )

    ------------------------------------------------------------
    -- Запоминаем исходное состояние
    ------------------------------------------------------------

    ent.AvalancheIceOldColor =
        ent:GetColor()

    ent.AvalancheIceOldMoveType =
        ent:GetMoveType()

    ------------------------------------------------------------
    -- NPC:
    -- полностью отключаем AI на время заморозки
    ------------------------------------------------------------

  

    ------------------------------------------------------------
    -- Синий цвет
    ------------------------------------------------------------

    ent:SetRenderMode(
        RENDERMODE_TRANSCOLOR
    )

    ent:SetColor(
        Color(
            120,
            200,
            255,
            ent.AvalancheIceOldColor.a
        )
    )

    ------------------------------------------------------------
    -- Эффект Frozen! только для игроков
    ------------------------------------------------------------

    if ent:IsPlayer() then

        ApplyBookEffect(
            ent,
            "iced",
            "Frozen!",
            1.5,
            Color(120,200,255,255)
        )

        timer.Simple(
            1.5,
            function()

                if not IsValid(ent) then
                    return
                end

                RemoveBookEffect(
                    ent,
                    "iced"
                )

            end
        )

    end

    ------------------------------------------------------------
    -- Полностью останавливаем движение
    ------------------------------------------------------------

    ent:SetMoveType(
        MOVETYPE_NONE
    )

    ------------------------------------------------------------
    -- Для NPC дополнительно останавливаем текущую скорость
    ------------------------------------------------------------

    if ent:IsNPC() then

        ent:SetVelocity(
            -ent:GetVelocity()
        )

    end

    ------------------------------------------------------------
    -- ЗВУК ЗАМОРОЗКИ
    ------------------------------------------------------------

    ent:EmitSound(
        AvalancheIce.FreezeSound,
        75,
        100,
        1
    )

    ------------------------------------------------------------
    -- Через 1.5 секунды разморозить
    ------------------------------------------------------------

    timer.Simple(
        AvalancheIce.FreezeDuration,
        function()

            if not IsValid(ent) then
                return
            end

            ent.AvalancheIceFrozen = false

            ----------------------------------------------------
            -- Выключаем клиентский эффект
            ----------------------------------------------------

            ent:SetNWBool(
                "AvalancheIceFrozen",
                false
            )

            ----------------------------------------------------
            -- Возвращаем цвет
            ----------------------------------------------------

            if ent.AvalancheIceOldColor then

                ent:SetColor(
                    ent.AvalancheIceOldColor
                )

            else

                ent:SetColor(
                    Color(
                        255,
                        255,
                        255,
                        255
                    )
                )

            end

            ----------------------------------------------------
            -- Возвращаем движение
            ----------------------------------------------------

            if ent.AvalancheIceOldMoveType then

                ent:SetMoveType(
                    ent.AvalancheIceOldMoveType
                )

            elseif ent:IsPlayer() then

                ent:SetMoveType(
                    MOVETYPE_WALK
                )

            elseif ent:IsNPC() then

                ent:SetMoveType(
                    MOVETYPE_STEP
                )

            end

            ----------------------------------------------------
            -- Возвращаем AI NPC
            ----------------------------------------------------

          

            ----------------------------------------------------
            -- Сбрасываем мороз
            ----------------------------------------------------

            AvalancheIce.ClearFrost(
                ent
            )

            ent.AvalancheIceOldColor = nil
            ent.AvalancheIceOldMoveType = nil

            ----------------------------------------------------
            -- ИММУНИТЕТ ПОСЛЕ РАЗМОРОЗКИ
            ----------------------------------------------------

            ent.AvalancheIceImmuneUntil =
                CurTime() +
                AvalancheIce.FreezeImmunityDuration

        end
    )

end
  
------------------------------------------------------------
-- ПРИНУДИТЕЛЬНАЯ ФИКСАЦИЯ ЗАМОРОЖЕННЫХ NPC
------------------------------------------------------------

hook.Add(
    "Think",
    "AvalancheIceFrozenNPCControl",
    function()

        for _, ent in ipairs(ents.GetAll()) do

            if not IsValid(ent) then
                continue
            end

            if not ent:IsNPC() then
                continue
            end

            if not ent.AvalancheIceFrozen then
                continue
            end

            ------------------------------------------------
            -- Полностью останавливаем NPC
            ------------------------------------------------

            if ent:GetMoveType() ~= MOVETYPE_NONE then

                ent:SetMoveType(
                    MOVETYPE_NONE
                )

            end

            ------------------------------------------------
            -- Убираем любую скорость
            ------------------------------------------------

            local velocity =
                ent:GetVelocity()

            if velocity:LengthSqr() > 0 then

                ent:SetVelocity(
                    -velocity
                )

            end

            ------------------------------------------------
            -- Останавливаем текущий AI schedule
            ------------------------------------------------

            ent:SetSchedule(
                SCHED_NONE
            )

        end

    end
)

  ------------------------------------------------------------
    -- ДОБАВИТЬ МОРОЗ ОТ УРОНА
    --
    -- ent    = кому наносим урон
    -- damage = количество нанесённого урона
    --
    -- 1 damage = 2 frost
    ------------------------------------------------------------

    function AddIceDamage(ent, damage)

        if not IsValid(ent) then
            return
        end

        --------------------------------------------------------
        -- Поддерживаем игроков и NPC
        --------------------------------------------------------

        if not ent:IsPlayer()
        and not ent:IsNPC()
        and ent.CreepClass == nil then
            return
        end

        --------------------------------------------------------
        -- Если уже заморожен —
        -- мороз не добавляем
        --------------------------------------------------------

        if ent.AvalancheIceFrozen then
            return
        end
		--------------------------------------------------------
-- После разморозки действует короткий иммунитет
--------------------------------------------------------

if ent.AvalancheIceImmuneUntil
and CurTime() < ent.AvalancheIceImmuneUntil then

    return

end

        damage = tonumber(damage) or 0

        if damage <= 0 then
            return
        end

        --------------------------------------------------------
        -- Получаем текущий мороз
        --------------------------------------------------------

        local frost =
            AvalancheIce.GetFrost(ent)

        --------------------------------------------------------
        -- Урон -> мороз
        --------------------------------------------------------

        frost =
            frost +
            damage * AvalancheIce.FrostPerDamage

        --------------------------------------------------------
        -- Максимум 50
        --------------------------------------------------------

        frost =
            math.min(
                frost,
                AvalancheIce.MaxFrost
            )

        AvalancheIce.SetFrost(
            ent,
            frost
        )

        --------------------------------------------------------
        -- Достигли 50 -> заморозка
        --------------------------------------------------------

        if frost >= AvalancheIce.MaxFrost then

            AvalancheIce.Freeze(ent)

        end

    end


    ------------------------------------------------------------
    -- ПРЯМОЕ ДОБАВЛЕНИЕ СТАКОВ МОРОЗА
    --
    -- ent    = кому добавляем мороз
    -- amount = количество стаков мороза
    ------------------------------------------------------------

    function AddDirectFrostStack(ent, amount)

        if not IsValid(ent) then
            return
        end

        --------------------------------------------------------
        -- Поддерживаем игроков и NPC
        --------------------------------------------------------

        if not ent:IsPlayer()
        and not ent:IsNPC()
        and ent.CreepClass == nil then
            return
        end

        --------------------------------------------------------
        -- Если уже заморожен —
        -- мороз не добавляем
        --------------------------------------------------------

        if ent.AvalancheIceFrozen then
            return
        end

        --------------------------------------------------------
        -- После разморозки действует иммунитет
        --------------------------------------------------------

        if ent.AvalancheIceImmuneUntil
        and CurTime() < ent.AvalancheIceImmuneUntil then
            return
        end

        amount = tonumber(amount) or 0

        if amount <= 0 then
            return
        end

        --------------------------------------------------------
        -- Получаем текущий мороз и прибавляем напрямую
        --------------------------------------------------------

        local frost = AvalancheIce.GetFrost(ent)
        frost = math.min(frost + amount, AvalancheIce.MaxFrost)

        AvalancheIce.SetFrost(ent, frost)

        --------------------------------------------------------
        -- Достигли максимума -> заморозка
        --------------------------------------------------------

        if frost >= AvalancheIce.MaxFrost then
            AvalancheIce.Freeze(ent)
        end

    end

    -- Дублируем в таблицу AvalancheIce для удобства вызова
    AvalancheIce.AddDirectFrostStack = AddDirectFrostStack

    function AddIceDamageFromDamageInfo(ent, dmginfo)

        if not IsValid(dmginfo) then
            return
        end

        local damage =
            dmginfo:GetDamage()

        AddIceDamage(
            ent,
            damage
        )

    end


    ------------------------------------------------------------
    -- ПАССИВНОЕ УМЕНЬШЕНИЕ МОРОЗА
    --
    -- Каждую секунду:
    -- 50 -> 45 -> 40 -> 35 ...
    --
    -- Замороженные цели не теряют мороз,
    -- потому что после разморозки он всё равно
    -- полностью сбрасывается.
    ------------------------------------------------------------

    timer.Create(
        "AvalancheIceFrostDecay",
        1,
        0,
        function()

            ----------------------------------------------------
            -- Игроки
            ----------------------------------------------------

            for _, ent in ipairs(player.GetAll()) do

                if IsValid(ent)
                and not ent.AvalancheIceFrozen then

                    local frost =
                        AvalancheIce.GetFrost(ent)

                    if frost > 0 then

                        frost =
                            math.max(
                                frost - AvalancheIce.FrostDecay,
                                0
                            )

                        AvalancheIce.SetFrost(
                            ent,
                            frost
                        )

                    end

                end

            end


            ----------------------------------------------------
            -- NPC
            ----------------------------------------------------

            for _, ent in ipairs(ents.GetAll()) do

                if IsValid(ent)
                and (ent:IsNPC() or ent.CreepClass ~= nil)
                and not ent.AvalancheIceFrozen then

                    local frost =
                        AvalancheIce.GetFrost(ent)

                    if frost > 0 then

                        frost =
                            math.max(
                                frost - AvalancheIce.FrostDecay,
                                0
                            )

                        AvalancheIce.SetFrost(
                            ent,
                            frost
                        )

                    end

                end

            end

        end
    )


    ------------------------------------------------------------
    -- Очистка при удалении существа
    ------------------------------------------------------------

    hook.Add(
        "EntityRemoved",
        "AvalancheIceSystemCleanup",
        function(ent)

            if not IsValid(ent) then
                return
            end

            ent.AvalancheIceFrozen = nil
ent.AvalancheIceOldColor = nil
ent.AvalancheIceOldMoveType = nil
ent.AvalancheIceImmuneUntil = nil

        end
    )

end


----------------------------------------------------------------
-- CLIENT
-- СИНИЙ ЭКРАН ПРИ ЗАМОРОЗКЕ
----------------------------------------------------------------

if CLIENT then

    hook.Add(
        "RenderScreenspaceEffects",
        "AvalancheIceScreenEffect",
        function()

            local ply = LocalPlayer()

            if not IsValid(ply) then
                return
            end

            ----------------------------------------------------
            -- Эффект только для игрока
            --
            -- У NPC этот код вообще не создаёт экранный эффект.
            ----------------------------------------------------

            if not ply:IsPlayer() then
                return
            end

            ----------------------------------------------------
            -- Проверяем состояние заморозки
            ----------------------------------------------------

            if not ply:GetNWBool(
                "AvalancheIceFrozen",
                false
            ) then

                return

            end

            ----------------------------------------------------
            -- Синий экран
            ----------------------------------------------------

            local colorModify = {

                ["$pp_colour_addr"] = 0.02,
                ["$pp_colour_addg"] = 0.08,
                ["$pp_colour_addb"] = 0.20,

                ["$pp_colour_brightness"] = 0.02,

                ["$pp_colour_contrast"] = 1.05,

                ["$pp_colour_colour"] = 0.65,

                ["$pp_colour_mulr"] = 0.00,
                ["$pp_colour_mulg"] = 0.02,
                ["$pp_colour_mulb"] = 0.10

            }

            DrawColorModify(
                colorModify
            )

        end
    )

    ------------------------------------------------------------
    -- СНЕЖИНКА НА HUD ПРИ ЗАМОРОЗКЕ
    ------------------------------------------------------------

    surface.CreateFont(
        "AvalancheIceSnowflake",
        {
            font = "Arial",
            size = 500,
            weight = 500,
            antialias = true,
            additive = false
        }
    )

    hook.Add(
        "HUDPaint",
        "AvalancheIceSnowflakeHUD",
        function()

            local ply = LocalPlayer()

            if not IsValid(ply) then
                return
            end

            ----------------------------------------------------
            -- Только игрок
            ----------------------------------------------------

            if not ply:IsPlayer() then
                return
            end

            ----------------------------------------------------
            -- Проверяем заморозку
            ----------------------------------------------------

            if not ply:GetNWBool(
                "AvalancheIceFrozen",
                false
            ) then
                return
            end

            ----------------------------------------------------
            -- Центр экрана
            ----------------------------------------------------

            local x =
                ScrW() * 0.5

            local y =
                ScrH() * 0.5

            ----------------------------------------------------
            -- Лёгкая пульсация
            ----------------------------------------------------

            local pulse =
                math.sin(CurTime() * 5) * 0.5 + 0.5

            local alpha =
                150 + pulse * 70

            local size =
                88 + pulse * 8

            ----------------------------------------------------
            -- Свечение
            ----------------------------------------------------

            draw.SimpleText(
                "❄",
                "AvalancheIceSnowflake",
                x,
                y,
                Color(
                    100,
                    200,
                    255,
                    alpha * 0.35
                ),
                TEXT_ALIGN_CENTER,
                TEXT_ALIGN_CENTER
            )

            ----------------------------------------------------
            -- Основная снежинка
            ----------------------------------------------------

            draw.SimpleText(
                "❄",
                "AvalancheIceSnowflake",
                x,
                y,
                Color(
                    220,
                    245,
                    255,
                    alpha
                ),
                TEXT_ALIGN_CENTER,
                TEXT_ALIGN_CENTER
            )

        end
    )
end
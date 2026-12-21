if SERVER then
    AddCSLuaFile()
end


---------------------------------------------------------
-- НАСТРОЙКИ
---------------------------------------------------------

BLOOD_ARMOR_MAX = 100
BLOOD_LEECH_MAX = 50

BLOOD_LEECH_PER_DAMAGE = 0.4

BLOOD_LEECH_TO_ARMOR_RATE = 10

BLOOD_LEECH_DECAY_TIME = 15

BLOOD_ARMOR_DAMAGE_MULTIPLIER = 1.75


---------------------------------------------------------
-- ИНИЦИАЛИЗАЦИЯ
---------------------------------------------------------


hook.Add("PlayerInitialSpawn", "BloodArmor_InitializePlayer", function(ply)

    ply:SetNWFloat("BloodLeech", 0)
    ply:SetNWFloat("BloodArmor", 0)

end)

---------------------------------------------------------
-- BLOOD LEECH VISUAL
---------------------------------------------------------

local function StartBloodLeechEffect(ply)

    if not SERVER then return end
    if not IsValid(ply) then return end

    local timerName =
        "BloodLeechParticles_" .. ply:EntIndex()

    -- Уже запущен
    if timer.Exists(timerName) then
        return
    end

    timer.Create(
        timerName,
        0.12,
        0,
        function()

            if not IsValid(ply) then
                timer.Remove(timerName)
                return
            end

            if not ply:Alive() then
                timer.Remove(timerName)
                return
            end

            local leech =
                ply:GetNWFloat("BloodLeech", 0)

            -- Leech закончился
            if leech <= 0 then
                timer.Remove(timerName)
                return
            end

            -------------------------------------------------
            -- BLOOD PARTICLE
            -------------------------------------------------

            local effectdata = EffectData()

            local pos =
                ply:GetPos() +
                Vector(
                    math.Rand(-18, 18),
                    math.Rand(-18, 18),
                    math.Rand(10, 75)
                )

            effectdata:SetOrigin(pos)

            effectdata:SetNormal(
                Vector(
                    math.Rand(-0.5, 0.5),
                    math.Rand(-0.5, 0.5),
                    math.Rand(0.2, 1)
                ):GetNormalized()
            )

            effectdata:SetScale(
                math.Rand(0.5, 1.2)
            )

            util.Effect(
                "BloodImpact",
                effectdata,
                true,
                true
            )

        end
    )

end


local function StopBloodLeechEffect(ply)

    if not SERVER then return end
    if not IsValid(ply) then return end

    local timerName =
        "BloodLeechParticles_" .. ply:EntIndex()

    timer.Remove(timerName)

end
---------------------------------------------------------
-- ПОЛУЧЕНИЕ LEECH
---------------------------------------------------------

function AddBloodLeech(ply, amount)

    if not SERVER then return end
    if not IsValid(ply) then return end
    if not ply:IsPlayer() then return end
    if amount <= 0 then return end

    local current = ply:GetNWFloat("BloodLeech", 0)

    local newValue = math.min(
        current + amount,
        BLOOD_LEECH_MAX
    )

    ply:SetNWFloat("BloodLeech", newValue)

---------------------------------------------------------
-- BLOOD LEECH VISUAL
---------------------------------------------------------

if newValue > 0 then
    StartBloodLeechEffect(ply)
end

-- Обновляем время жизни Leech
ply.BloodLeechExpireTime =
    CurTime() + BLOOD_LEECH_DECAY_TIME

end


---------------------------------------------------------
-- ДОБАВЛЕНИЕ LEECH ОТ УРОНА
---------------------------------------------------------

function AddBloodLeechFromDamage(ply, damage)

    if damage <= 0 then return end

    AddBloodLeech(
        ply,
        damage * BLOOD_LEECH_PER_DAMAGE
    )

end


---------------------------------------------------------
-- LEECH -> BLOOD ARMOR
---------------------------------------------------------

hook.Add("Think", "BloodArmor_Conversion", function()

    local ft = FrameTime()

    for _, ply in ipairs(player.GetAll()) do

        if not IsValid(ply) then continue end

        local leech = ply:GetNWFloat("BloodLeech", 0)
        local armor = ply:GetNWFloat("BloodArmor", 0)

        -------------------------------------------------
        -- Конвертация
        -------------------------------------------------

        if leech > 0 and armor < BLOOD_ARMOR_MAX then

            local converted =
                BLOOD_LEECH_TO_ARMOR_RATE * ft

            converted = math.min(
                converted,
                leech
            )

            local armorSpace =
                BLOOD_ARMOR_MAX - armor

            local armorGain =
                math.min(converted, armorSpace)

            ply:SetNWFloat(
                "BloodArmor",
                armor + armorGain
            )

            ply:SetNWFloat(
                "BloodLeech",
                leech - armorGain
            )

        end


        -------------------------------------------------
        -- Исчезновение Leech через 15 секунд
        -------------------------------------------------

        if leech > 0
and ply.BloodLeechExpireTime
and CurTime() >= ply.BloodLeechExpireTime then

    ply:SetNWFloat("BloodLeech", 0)

    ply.BloodLeechExpireTime = nil

    StopBloodLeechEffect(ply)

end

    end

end)


---------------------------------------------------------
-- BLOOD ARMOR ПОГЛОЩАЕТ УРОН
---------------------------------------------------------

hook.Add("EntityTakeDamage", "BloodArmor_DamageAbsorption", function(target, dmg)

    if not IsValid(target) then return end
    if not target:IsPlayer() then return end

    local armor =
        target:GetNWFloat("BloodArmor", 0)

    if armor <= 0 then return end

    local damage = dmg:GetDamage()

    if damage <= 0 then return end


    -----------------------------------------------------
    -- Сколько брони требуется
    -----------------------------------------------------

    local requiredArmor =
        damage * BLOOD_ARMOR_DAMAGE_MULTIPLIER


    -----------------------------------------------------
    -- Брони хватает на весь удар
    -----------------------------------------------------

    if armor >= requiredArmor then

        target:SetNWFloat(
            "BloodArmor",
            armor - requiredArmor
        )

        dmg:SetDamage(0)

        return

    end


    -----------------------------------------------------
    -- Брони не хватает
    -----------------------------------------------------

    local absorbedDamage =
        armor / BLOOD_ARMOR_DAMAGE_MULTIPLIER

    local remainingDamage =
        damage - absorbedDamage

    target:SetNWFloat("BloodArmor", 0)

    dmg:SetDamage(math.max(remainingDamage, 0))

end)

if CLIENT then

    surface.CreateFont("BloodArmor_HUD", {
        font = "Segoe UI",
        size = 20,
        weight = 900,
        antialias = true
    })

    surface.CreateFont("BloodArmor_Leech", {
        font = "Segoe UI",
        size = 16,
        weight = 900,
        antialias = true
    })

    surface.CreateFont("BloodArmor_Label", {
        font = "Segoe UI",
        size = 13,
        weight = 800,
        antialias = true
    })

    hook.Add("HUDPaint", "BloodArmor_HUD", function()

        local ply = LocalPlayer()
        if not IsValid(ply) or not ply:Alive() then return end

        local armor = ply:GetNWFloat("BloodArmor", 0)
        local leech = ply:GetNWFloat("BloodLeech", 0)

        -- Скрываем индикатор только если нет ни брони, ни Leech.
        -- Leech должен оставаться видимым даже при нулевой Blood Armor.
        if armor <= 0 and leech <= 0 then return end

        local maxArmor = BLOOD_ARMOR_MAX or 100

        local armorFrac = math.Clamp(
            armor / math.max(maxArmor, 1),
            0,
            1
        )

        ----------------------------------------------------------------
        -- POSITION / SIZE
        ----------------------------------------------------------------

        local barW = 270
        local barH = 20
        local defaultX = 20
        local defaultArmorY = ScrH() - 141
        local x, armorY = defaultX, defaultArmorY

        -- В Dota используем тот же элемент HUDLayout, что и редактор
        -- полос здоровья/брони. Вне Dota остаётся исходное положение Book.
        if engine.ActiveGamemode() == "book_dota"
            and BOOK_DOTA and BOOK_DOTA.HUDLayout
            and BOOK_DOTA.HUDLayout.GetPosition then
            x, armorY = BOOK_DOTA.HUDLayout.GetPosition(
                "bloodarmor",
                defaultX,
                defaultArmorY
            )
        end

        ----------------------------------------------------------------
        -- MAIN DARK SHADOW
        ----------------------------------------------------------------

        draw.RoundedBox(
            3,
            x - 3,
            armorY - 3,
            barW + 6,
            barH + 6,
            Color(0, 0, 0, 180)
        )

        ----------------------------------------------------------------
        -- OUTER METAL FRAME
        ----------------------------------------------------------------

        draw.RoundedBox(
            2,
            x - 1,
            armorY - 1,
            barW + 2,
            barH + 2,
            Color(65, 20, 20, 255)
        )

        ----------------------------------------------------------------
        -- DARK INNER BACKGROUND
        ----------------------------------------------------------------

        draw.RoundedBox(
            1,
            x + 2,
            armorY + 2,
            barW - 4,
            barH - 4,
            Color(18, 7, 7, 245)
        )

        ----------------------------------------------------------------
        -- BLOOD BAR
        ----------------------------------------------------------------

        local fillW = (barW - 4) * armorFrac

        if fillW > 0 then

            draw.RoundedBox(
                1,
                x + 2,
                armorY + 2,
                fillW,
                barH - 4,
                Color(125, 8, 12, 245)
            )

            -- Более светлая верхняя линия крови
            draw.RoundedBox(
                1,
                x + 3,
                armorY + 3,
                math.max(fillW - 2, 0),
                3,
                Color(210, 35, 35, 180)
            )

            -- Тёмная нижняя часть
            draw.RoundedBox(
                0,
                x + 3,
                armorY + barH - 6,
                math.max(fillW - 2, 0),
                2,
                Color(65, 0, 0, 170)
            )

        end

        ----------------------------------------------------------------
        -- RAGGED / BLOOD MARKS
        ----------------------------------------------------------------

        if fillW > 8 then

            -- Неровные "пузырьковые" прожилки внутри заполненной части.
            -- Позиции меняются плавно, но не мерцают случайным образом каждый кадр.
            local t = CurTime()
            for i = 1, 7 do
                local seed = i * 17.31
                local markX = x + 5 + ((i * 37 + math.sin(t * 0.7 + seed) * 5) % math.max(fillW - 8, 1))
                local markY = armorY + 4 + math.abs(math.sin(t * 0.45 + seed)) * 8
                local markH = 3 + math.abs(math.cos(t * 0.8 + seed)) * 5
                surface.SetDrawColor(235, 75, 75, 65 + math.abs(math.sin(t + seed)) * 45)
                surface.DrawRect(markX, markY, 1 + (i % 2), markH)
                if i % 2 == 0 then
                    surface.DrawRect(markX + 3, markY + 2, 2, 1)
                end
            end

        end

        ----------------------------------------------------------------
        -- TOP / BOTTOM FRAME LINES
        ----------------------------------------------------------------

        surface.SetDrawColor(150, 45, 45, 220)

        surface.DrawRect(
            x,
            armorY,
            barW,
            1
        )

        surface.SetDrawColor(55, 5, 5, 255)

        surface.DrawRect(
            x,
            armorY + barH - 1,
            barW,
            1
        )

        ----------------------------------------------------------------
        -- SIDE NOTCHES
        ----------------------------------------------------------------

        surface.SetDrawColor(110, 30, 30, 230)

        surface.DrawRect(
            x - 5,
            armorY + 4,
            3,
            barH - 8
        )

        surface.DrawRect(
            x + barW + 2,
            armorY + 4,
            3,
            barH - 8
        )

        ----------------------------------------------------------------
        -- BLOOD ARMOR LABEL
        ----------------------------------------------------------------

        draw.SimpleTextOutlined(
            "BLOOD ARMOR",
            "BloodArmor_Label",
            x + 9,
            armorY - 9,
            Color(190, 65, 65, 230),
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_CENTER,
            1,
            Color(0, 0, 0, 255)
        )

        ----------------------------------------------------------------
        -- ARMOR VALUE
        ----------------------------------------------------------------

        draw.SimpleTextOutlined(
            math.ceil(armor) .. " / " .. maxArmor,
            "BloodArmor_HUD",
            x + barW / 2,
            armorY + barH / 2 + 1,
            Color(245, 215, 215, 255),
            TEXT_ALIGN_CENTER,
            TEXT_ALIGN_CENTER,
            1,
            Color(0, 0, 0, 255)
        )

        ----------------------------------------------------------------
        -- LEECH INDICATOR
        ----------------------------------------------------------------

        if leech > 0 then

            local leechMax = BLOOD_LEECH_MAX or 50
            local leechFrac = math.Clamp(
                leech / leechMax,
                0,
                1
            )

            local leechW = 75
            local leechH = 20

            local leechX = x + barW + 14
            local leechY = armorY

            ----------------------------------------------------------------
            -- LEECH BACKGROUND
            ----------------------------------------------------------------

            draw.RoundedBox(
                3,
                leechX - 2,
                leechY - 2,
                leechW + 4,
                leechH + 4,
                Color(0, 0, 0, 170)
            )

            draw.RoundedBox(
                2,
                leechX,
                leechY,
                leechW,
                leechH,
                Color(35, 8, 8, 235)
            )

            ----------------------------------------------------------------
            -- LEECH FILL
            ----------------------------------------------------------------

            draw.RoundedBox(
                2,
                leechX + 2,
                leechY + 2,
                (leechW - 4) * leechFrac,
                leechH - 4,
                Color(105, 10, 15, 230)
            )

            ----------------------------------------------------------------
            -- LEECH TEXT
            ----------------------------------------------------------------

            draw.SimpleText(
                "LEECH",
                "BloodArmor_Label",
                leechX + 7,
                leechY + 4,
                Color(205, 65, 65, 240),
                TEXT_ALIGN_LEFT,
                TEXT_ALIGN_TOP
            )

            draw.SimpleText(
                math.ceil(leech),
                "BloodArmor_Leech",
                leechX + leechW - 7,
                leechY + leechH / 2 + 1,
                Color(255, 220, 220, 255),
                TEXT_ALIGN_RIGHT,
                TEXT_ALIGN_CENTER
            )

        end

    end)

end

hook.Add("PlayerDeath", "BloodArmor_ResetOnDeath", function(ply)

    if not IsValid(ply) then return end

    -- Кровавая броня
    ply:SetNWFloat("BloodArmor", 0)

    -- Стаки Leech
    ply:SetNWFloat("BloodLeech", 0)

    -- Сбрасываем таймер исчезновения Leech
    ply.BloodLeechExpireTime = nil
StopBloodLeechEffect(ply)
end)


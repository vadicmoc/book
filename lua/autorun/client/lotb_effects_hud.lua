local effects = {}

net.Receive("BookEffectUpdate", function()
    local received = net.ReadTable() or {}
    effects = {}

    for id, data in pairs(received) do
        if istable(data) then
            local duration = tonumber(data.duration)
            if duration == nil then duration = 5 end

            local rawColor = data.color
            local color = Color(80, 160, 255, 255)

            if istable(rawColor) then
                color = Color(
                    tonumber(rawColor.r) or 80,
                    tonumber(rawColor.g) or 160,
                    tonumber(rawColor.b) or 255,
                    tonumber(rawColor.a) or 255
                )
            end

            effects[id] = {
                name = data.name or "Effect",
                duration = duration,
                endTime = tonumber(data.endTime) or 0,
                color = color,
                permanent = duration <= 0
            }
        end
    end
end)

hook.Add("HUDPaint", "BookEffectsHUD", function()
    if not effects or table.IsEmpty(effects) then return end

    local x = 50
    local y = ScrH() * 0.6
    local w = 240
    local h = 26
    local spacing = 6

    for _, data in pairs(effects) do
        local permanent = data.permanent or (data.duration or 5) <= 0
        local timeLeft = 0
        local frac = 1

        if not permanent then
            timeLeft = math.max(0, (data.endTime or 0) - CurTime())
            frac = math.Clamp(timeLeft / data.duration, 0, 1)
        end

        local col = data.color or Color(80, 160, 255, 255)

        draw.RoundedBox(6, x, y, w, h, Color(20, 20, 20, 200))
        draw.RoundedBox(6, x + 2, y + 2, (w - 4) * frac, h - 4, col)

        local label = data.name or "Effect"
        if not permanent then
            label = label .. " (" .. math.ceil(timeLeft) .. " sec)"
        end

        draw.SimpleText(
            label,
            "DermaDefaultBold",
            x + 8, y + h / 2,
            color_white,
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_CENTER
        )

        y = y + h + spacing
    end
end)

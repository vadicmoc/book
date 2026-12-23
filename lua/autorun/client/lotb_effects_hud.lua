local effects = {}

net.Receive("BookEffectUpdate", function()
    effects = {}

    local count = net.ReadUInt(16)

    for i = 1, count do
        local id = net.ReadString()
        local name = net.ReadString()
        local endTime = net.ReadFloat()
        local duration = net.ReadFloat()

        local color = Color(
            net.ReadUInt(8),
            net.ReadUInt(8),
            net.ReadUInt(8),
            net.ReadUInt(8)
        )

        effects[id] = {
            name = name ~= "" and name or "Effect",
            duration = duration,
            endTime = endTime,
            color = color,
            permanent = duration <= 0
        }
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
        local timeLeft
        local frac

        if permanent then
            frac = 1
        else
            timeLeft = math.max(0, (data.endTime or (CurTime() + data.duration)) - CurTime())
            frac = math.Clamp(timeLeft / data.duration, 0, 1)
        end

        local col = data.color or Color(80, 160, 255)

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

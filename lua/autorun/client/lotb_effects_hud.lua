local effects = {}

net.Receive("BookEffectUpdate", function()
    local tbl = net.ReadTable() or {}
    effects = {}

    for k, v in pairs(tbl) do
        effects[k] = v
        if v.color then
            effects[k].color = Color(v.color.r, v.color.g, v.color.b, v.color.a)
        else
            effects[k].color = Color(80,160,255) 
        end

        effects[k].duration = v.duration or 5
        effects[k].endTime = v.endTime or (CurTime() + effects[k].duration)
        effects[k].name = v.name or "Effect"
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
        local duration = data.duration
        local timeLeft = math.max(0, (data.endTime or (CurTime() + duration)) - CurTime())
        local frac = math.Clamp(timeLeft / duration, 0, 1)
        local col = data.color

        draw.RoundedBox(6, x, y, w, h, Color(20,20,20,200))

        draw.RoundedBox(6, x+2, y+2, (w-4)*frac, h-4, col)

        draw.SimpleText(
            data.name .. " (" .. math.ceil(timeLeft) .. " sec)",
            "DermaDefaultBold",
            x+8, y+h/2,
            color_white,
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_CENTER
        )

        y = y + h + spacing
    end
end)
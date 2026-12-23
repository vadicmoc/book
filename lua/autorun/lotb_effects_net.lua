if SERVER then
    util.AddNetworkString("BookEffectUpdate")

    local function SendEffectsToPlayer(ply)
        local effects = ply.ActiveBookEffects or {}
        local payload = {}

        for id, data in pairs(effects) do
            local col = data.color or Color(80, 160, 255, 255)

            payload[id] = {
                name = data.name or "Effect",
                duration = tonumber(data.duration) or 5,
                endTime = tonumber(data.endTime) or 0,
                color = {
                    r = col.r,
                    g = col.g,
                    b = col.b,
                    a = col.a
                }
            }
        end

        net.Start("BookEffectUpdate")
            net.WriteTable(payload)
        net.Send(ply)
    end

    function ApplyBookEffect(ply, id, name, duration, color)
        if not IsValid(ply) then return end

        ply.ActiveBookEffects = ply.ActiveBookEffects or {}

        duration = tonumber(duration)
        if duration == nil then
            duration = 5
        end

        color = color or Color(80, 160, 255, 255)

        ply.ActiveBookEffects[id] = {
            name = name or "Effect",
            duration = duration,
            endTime = duration > 0 and (CurTime() + duration) or 0,
            color = color
        }

        SendEffectsToPlayer(ply)
    end

    function RemoveBookEffect(ply, id)
        if not IsValid(ply) or not ply.ActiveBookEffects then return end

        ply.ActiveBookEffects[id] = nil
        SendEffectsToPlayer(ply)
    end

    function RemoveAllBookEffects(ply)
        if not IsValid(ply) then return end

        ply.ActiveBookEffects = {}
        SendEffectsToPlayer(ply)
    end
end

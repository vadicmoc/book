if SERVER then
    util.AddNetworkString("BookEffectUpdate")

    local function SendEffectsToPlayer(ply)
        local effects = ply.ActiveBookEffects or {}

        net.Start("BookEffectUpdate")
            net.WriteUInt(table.Count(effects), 16)

            for id, data in pairs(effects) do
                net.WriteString(id)
                net.WriteString(data.name or "")
                net.WriteFloat(data.endTime or 0)
                net.WriteFloat(data.duration or 5)

                local col = data.color or Color(80, 160, 255)
                net.WriteUInt(col.r, 8)
                net.WriteUInt(col.g, 8)
                net.WriteUInt(col.b, 8)
                net.WriteUInt(col.a, 8)
            end
        net.Send(ply)
    end

    function ApplyBookEffect(ply, id, name, duration, color)
        if not IsValid(ply) then return end

        ply.ActiveBookEffects = ply.ActiveBookEffects or {}

        duration = tonumber(duration)
        if duration == nil then
            duration = 5
        end

        color = color or Color(80, 160, 255)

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

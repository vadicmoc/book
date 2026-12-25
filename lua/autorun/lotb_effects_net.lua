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

    -- Fallback expiration: removes timed effects even if their creator
    -- forgot to call RemoveBookEffect when the duration runs out.
    local nextExpirationCheck = 0

    hook.Add("Think", "LOTB_AutoExpireBookEffects", function()
        if CurTime() < nextExpirationCheck then return end
        nextExpirationCheck = CurTime() + 0.1

        for _, ply in ipairs(player.GetAll()) do
            local effects = IsValid(ply) and ply.ActiveBookEffects
            if not effects then continue end

            local changed = false
            local now = CurTime()

            for id, data in pairs(effects) do
                if istable(data) then
                    local duration = tonumber(data.duration) or 0
                    local endTime = tonumber(data.endTime) or 0

                    -- Zero/negative durations are passive and must remain.
                    if duration > 0 and endTime > 0 and now >= endTime then
                        effects[id] = nil
                        changed = true
                    end
                end
            end

            if changed then
                SendEffectsToPlayer(ply)
            end
        end
    end)
end

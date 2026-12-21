-- Optional damage-type metadata shared with Library of the Banished: DOTA.
-- This file has no gameplay hooks and is safe when the DOTA gamemode is absent.
LOTB_DAMAGE_TYPES = LOTB_DAMAGE_TYPES or {
    PHYSICAL = 1,
    MAGICAL = 2,
    PURE = 3,
}

function LOTB_SetDamageType(dmgInfo, damageType)
    if not dmgInfo or not damageType then return false end
    if damageType < LOTB_DAMAGE_TYPES.PHYSICAL
        or damageType > LOTB_DAMAGE_TYPES.PURE then
        return false
    end

    -- The DOTA gamemode stores its damage type in the two lowest DamageCustom bits.
    -- Preserve all other custom flags and never touch the engine DamageType.
    local custom = dmgInfo:GetDamageCustom() or 0
    local flags = bit.band(custom, bit.bnot(3))
    dmgInfo:SetDamageCustom(bit.bor(flags, damageType))
    return true
end


if SERVER then
    -- GMod's Ignite() creates its own periodic DMG_BURN DamageInfo.
    -- Remember that a book spell applied this burn so those engine-generated
    -- ticks keep the same magical classification in the DOTA gamemode.
    function LOTB_MarkMagicalBurn(target, duration)
        if not IsValid(target) then return end

        local untilTime = CurTime() + math.max(tonumber(duration) or 0, 0) + 1
        target._LOTBMagicalBurnUntil = math.max(target._LOTBMagicalBurnUntil or 0, untilTime)
    end

    hook.Add("EntityTakeDamage", "LOTB_MagicalBookBurnDamageType", function(target, dmgInfo)
        if not IsValid(target) then return end
        if not target._LOTBMagicalBurnUntil or target._LOTBMagicalBurnUntil < CurTime() then return end
        if bit.band(dmgInfo:GetDamageType() or 0, DMG_BURN) == 0 then return end

        LOTB_SetDamageType(dmgInfo, LOTB_DAMAGE_TYPES.MAGICAL)
    end)
end

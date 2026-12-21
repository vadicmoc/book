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

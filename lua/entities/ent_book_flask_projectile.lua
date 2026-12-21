AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "ent_book_sck_base"
ENT.PrintName = "Flask Projectile"
ENT.Spawnable = false
ENT.AdminOnly = true

local MODEL_FLASK  = "models/props_junk/GlassBottle01a.mdl"
local MODEL_LIQUID = "models/hunter/misc/sphere025x025.mdl"

local function GetFlaskColor(def)
    if def and def.color then return def.color end
    return Color(255, 120, 40)
end
ENT.WElements = {
 	["main"] = { type = "Model", model = "models/hunter/tubes/tube1x1x2.mdl", bone = "static_prop", rel = "", pos = Vector(0, 0, 6.038), angle = Angle(180, 0, 0), size = Vector(0.075, 0.075, 0.1), color = Color(0, 255, 8, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["main1"] = { type = "Model", model = "models/hunter/tubes/tube4x4x2to2x2.mdl", bone = "static_prop", rel = "main", pos = Vector(0, 0, 10.566), angle = Angle(180, 0, 0), size = Vector(0.04, 0.04, 0.05), color = Color(2, 255, 0, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["main2"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "static_prop", rel = "main1", pos = Vector(0, 0, -2.3), angle = Angle(0, 0, 0), size = Vector(0.08, 0.08, 0.08), color = Color(0, 255, 66, 55), surpresslightning = true, bonemerge = false, highrender = true, nocull = true, material = "models/shiny", skin = 0, bodygroup = {} },
	["main3"] = { type = "Model", model = "models/hunter/tubes/tube4x4x2to2x2.mdl", bone = "static_prop", rel = "main", pos = Vector(0, 0, 10.566), angle = Angle(180, 0, 0), size = Vector(0.039, 0.039, 0.049), color = Color(2, 255, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = true, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} }
}


-- =========================================================
-- СЕРВЕР
-- =========================================================
if SERVER then
util.AddNetworkString("FlaskSmokeFX")
function ENT:Initialize()
    self:SetModel(MODEL_FLASK)
    self:SetModelScale(0.5, 0)
    self:SetSolid(SOLID_NONE)
	self:SetMaterial("Models/effects/vol_light001")
    self:SetMoveType(MOVETYPE_NONE)
    self:SetCollisionGroup(COLLISION_GROUP_NONE)
    self:SetNotSolid(true)
    self:DrawShadow(false)

    self.Speed   = self.Speed   or 1200
    self.Gravity = self.Gravity or 0.6
    self.Charge  = self.Charge  or 0
    self.HitOnce = false

    self.StartPos = self:GetPos()
    self.Direction = self.Direction or self:GetAngles():Forward()

    self.Velocity = self.Direction * self.Speed

    if self.GroundMode then
        timer.Simple(0.05, function()
            if IsValid(self) then
                self:Explode(self:GetPos(), Vector(0, 0, 1))
            end
        end)
    end

    self.IgnoreOwnerUntil = CurTime() + 0.12

    local def = self.FlaskData
    local col = GetFlaskColor(def)

    util.SpriteTrail(self, 0, Color(col.r, col.g, col.b, 180), false, 6, 1, 0.3, 1 / 30, "trails/smoke")

    timer.Simple(10, function()
        if IsValid(self) then self:Remove() end
    end)
end

function ENT:Think()
    if self.HitOnce then return end

    local owner = self.OwnerPlayer
    local pos   = self:GetPos()
    local dt    = engine.TickInterval()

    self.Velocity.z = self.Velocity.z - (600 * self.Gravity * dt)
    local step = self.Velocity * dt

    local tr = util.TraceLine({
        start  = pos,
        endpos = pos + step,
        filter = function(ent)
            if ent == self then return false end
            if IsValid(owner) and ent == owner then return false end
            return true
        end,
        mask   = MASK_SHOT,
    })

    if tr.Hit then
        self:SetPos(tr.HitPos)
        self:HandleImpact(tr)
        return
    end

    self:SetPos(pos + step)
    self:SetAngles(self.Velocity:Angle())

    self:NextThink(CurTime())
    return true
end

function ENT:HandleImpact(tr)
    local ent = tr.Entity

    if IsValid(ent) and (ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot()) then
        self:DirectHit(ent, tr.HitPos, tr.HitNormal)
        return
    end

    self:Explode(tr.HitPos, tr.HitNormal)
end

-- =========================================================
-- Прямое попадание
-- =========================================================
function ENT:DirectHit(target, hitPos, hitNormal)
    if self.HitOnce then return end
    self.HitOnce = true
    if not IsValid(target) then
        self:Explode(hitPos, hitNormal)
        return
    end

    local owner = self.OwnerPlayer

    if IsValid(owner) and target ~= owner then
        local dmg = DamageInfo()
        dmg:SetDamage(self.BaseImpactDamage or 12)
        dmg:SetAttacker(IsValid(owner) and owner or self)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_CLUB)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
        dmg:SetDamagePosition(hitPos or target:WorldSpaceCenter())
        dmg:SetDamageForce(self.Velocity * 0.2)
        target:TakeDamageInfo(dmg)

        local eff = EffectData()
        eff:SetOrigin(hitPos or target:WorldSpaceCenter())
        eff:SetNormal(hitNormal or Vector(0, 0, 1))
        eff:SetScale(2)
        util.Effect("BloodImpact", eff, true, true)
    end

    self:EmitSound("physics/glass/glass_impact_bullet1.wav", 80, 100)

    self:Explode(hitPos or target:WorldSpaceCenter(), hitNormal or Vector(0, 0, 1))
end

-- =========================================================
-- Взрыв + A/B-эффекты (усиленные ×2)
-- =========================================================
function ENT:Explode(hitPos, hitNormal)
    if self._exploded then return end
    self._exploded = true

    local owner = self.OwnerPlayer
    local def   = self.FlaskData or {}
    local col   = GetFlaskColor(def)

    -- =========================================================
    -- 1) BURST-урон
    -- =========================================================
    local burstRadius = def.burstRadius or 100
    local burstDamage = def.burst or 0

    local efx = EffectData()
    efx:SetOrigin(hitPos)
    efx:SetScale(burstRadius / 50)
    efx:SetMagnitude(3)
    efx:SetColor(col.r)
    util.Effect("cball_explode", efx, true, true)

    for i = 1, 10 do
        timer.Simple(i * 0.02, function()
            if not hitPos then return end
            local e = EffectData()
            e:SetOrigin(hitPos + VectorRand() * 20)
            e:SetNormal(VectorRand():GetNormalized())
            e:SetScale(14)
            e:SetColor(col.r)
            util.Effect("bloodspray", e, true, true)
        end)
    end
    self:EmitSound("physics/glass/glass_largesheet_break1.wav", 90, 120)
    self:EmitSound("menus/spill.ogg", 100, 100)

    -- =========================================================
    -- ПАРТИКЛИ ЦВЕТНОГО ДЫМА (как EmitSmoke в ritual_circle)
    -- =========================================================
    if hitPos and col then
        net.Start("FlaskSmokeFX")
            net.WriteVector(hitPos)
            net.WriteColor(col)
        net.Broadcast()
    end

    local wep = self.WeaponRef
    local aDef = wep and wep.EffectA and wep.EffectA[self.EffectAKey]
    local bDef = wep and wep.EffectB and wep.EffectB[self.EffectBKey]
    local burstPowerMult = wep and wep.BurstPowerMult or 2.0
    local burstDurMult   = wep and wep.BurstDurationMult or 2.0

    for _, ent in ipairs(ents.FindInSphere(hitPos, burstRadius)) do
        if not IsValid(ent) then continue end
        if ent == owner or ent == self then continue end
        if ent:IsWorld() then continue end

        local isLiving = (ent:IsPlayer() and ent:Alive())
                      or ent:IsNPC() or ent:IsNextBot()
                      or (ent.Health and ent:Health() > 0)
        if not isLiving then continue end

        if def.id == "heal" then
            if IsValid(owner) and ent:IsPlayer() and ent:Team() == owner:Team() then
                ent:SetHealth(math.min(ent:Health() + 20, ent:GetMaxHealth()))
            end
            continue
        end

        if burstDamage > 0 then
            local dmg = DamageInfo()
            dmg:SetDamage(burstDamage)
            dmg:SetAttacker(IsValid(owner) and owner or self)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_GENERIC)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
            dmg:SetDamagePosition(ent:WorldSpaceCenter())
            dmg:SetDamageForce((ent:WorldSpaceCenter() - hitPos):GetNormalized() * 200)
            ent:TakeDamageInfo(dmg)
        end

        if aDef and aDef.apply then
            aDef.apply(ent, owner, burstPowerMult, burstDurMult)
            ent:SetNWFloat("Flask_A_FromBurst_" .. self.EffectAKey .. "_" .. ent:EntIndex(),
                CurTime() + (aDef.duration or 1) * burstDurMult)
        end

        if bDef and bDef.apply then
            bDef.apply(ent, owner, burstPowerMult, burstDurMult)
        end
    end

    -- =========================================================
    -- 2) ЛУЖА
    -- =========================================================
    local poolRadius = def.poolRadius or 85
    local poolDps    = def.poolDps or 0
    local duration   = def.duration or 4.5

    if poolDps > 0 or def.healPoolPerTick or aDef or bDef then
        local pool = ents.Create("ent_book_flask_pool")
        if IsValid(pool) then
            pool:SetPos(hitPos + Vector(0, 0, 1))
            pool:SetAngles(Angle(0, 0, 0))
            pool.FlaskData    = def
            pool.EffectAKey   = self.EffectAKey
            pool.EffectBKey   = self.EffectBKey
            pool.OwnerPlayer  = owner
            pool.WeaponRef    = wep
            pool.Duration     = duration
            pool.Radius       = poolRadius
            pool:Spawn()
            pool:Activate()
        end
    end

    timer.Simple(0.05, function()
        if IsValid(self) then self:Remove() end
    end)
end

end -- ← ЭТОГО НЕ ХВАТАЛО (закрытие if SERVER)

-- =========================================================
-- КЛИЕНТ: жидкость внутри фляги
-- =========================================================
if CLIENT then

    -- =========================================================
    -- ЭФФЕКТ: цветной дым при разбивании фляги
    -- =========================================================
    net.Receive("FlaskSmokeFX", function()
        local pos = net.ReadVector()
        local col = net.ReadColor()
        if not isvector(pos) then return end

        local emitter = ParticleEmitter(pos)
        if not emitter then return end

        for i = 1, 14 do
            local particle = emitter:Add("particle/particle_smokegrenade", pos + VectorRand() * 10)
            if not particle then continue end

            particle:SetVelocity(VectorRand() * 40 + Vector(0, 0, math.Rand(30, 80)))
            particle:SetLifeTime(0)
            particle:SetDieTime(math.Rand(0.8, 1.6))
            particle:SetStartAlpha(200)
            particle:SetEndAlpha(0)
            particle:SetStartSize(math.Rand(8, 14))
            particle:SetEndSize(math.Rand(35, 60))
            particle:SetRoll(math.Rand(0, 360))
            particle:SetRollDelta(math.Rand(-2, 2))
            particle:SetColor(col.r, col.g, col.b)
            particle:SetAirResistance(60)
            particle:SetGravity(Vector(0, 0, 15))
            particle:SetLighting(false)
        end

        emitter:Finish()
    end)

    -- =========================================================
    -- Жидкость внутри фляги (существующее)
    -- =========================================================
    function ENT:Draw()
        self:DrawModel()

        local def = self.FlaskData
        if def and def.color then
            render.SetColorMaterial()
            render.DrawSphere(self:GetPos(), 4, 8, 8, def.color)
            render.SetColorMaterial(false)
        end
    end

end
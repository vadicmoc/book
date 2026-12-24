-- entities/fire_fireball.lua
if SERVER then
    AddCSLuaFile()
    util.AddNetworkString("Fireball_ImpactFX")
end

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "Fireball"
ENT.Author = ""
ENT.Spawnable = false
ENT.AdminOnly = false
ENT.Category = "Fire Staff"

local SMOKE_MAT = "particle/particle_smokegrenade"
local FIRE_GLOW = Material("sprites/light_glow02_add")

local function SpawnSmoke(pos, duration, size, color, rate)
    if CLIENT then return end
    if not pos then return end
    duration = math.max(duration or 2, 0.5)
    size     = size or 120
    rate     = rate or 30
    color    = color or Color(200, 200, 200)

    local smoke = ents.Create("env_smokestack")
    if not IsValid(smoke) then return end
    smoke:SetPos(pos)
    smoke:SetKeyValue("InitialState", "1")
    smoke:SetKeyValue("WindAngle", "0 0 0")
    smoke:SetKeyValue("WindSpeed", "0")
    smoke:SetKeyValue("SmokeMaterial", SMOKE_MAT)
    smoke:SetKeyValue("BaseSpread", tostring(math.floor(size * 0.6)))
    smoke:SetKeyValue("SpreadSpeed", "15")
    smoke:SetKeyValue("Speed", "20")
    smoke:SetKeyValue("StartSize", tostring(size))
    smoke:SetKeyValue("EndSize", tostring(size))
    smoke:SetKeyValue("Rate", tostring(rate))
    smoke:SetKeyValue("JetLength", tostring(math.floor(size * 0.5)))
    smoke:SetKeyValue("RenderColor", string.format("%d %d %d", color.r, color.g, color.b))
    smoke:Spawn()
    smoke:Activate()

    timer.Simple(duration, function()
        if IsValid(smoke) then smoke:Remove() end
    end)

    return smoke
end

local function AttachSmokeToEntity(ent, duration, size, color)
    if not IsValid(ent) then return end
    if CLIENT then return end

    local smoke = SpawnSmoke(ent:WorldSpaceCenter(), duration, size or 80, color or Color(200, 200, 200), 20)
    if IsValid(smoke) then
        smoke:SetParent(ent)
    end
end

local function SmokeBurst(pos, scale)
    if CLIENT then return end
    if not pos then return end
    scale = scale or 1

    SpawnSmoke(pos,                      1.5, 140 * scale, Color(255, 140, 60), 40)
    SpawnSmoke(pos + Vector(0, 0, 20),   1.2, 100 * scale, Color(255, 60, 30),  30)
    SpawnSmoke(pos + Vector(0, 0, -10),  1.2, 100 * scale, Color(150, 150, 150), 25)

    net.Start("FireStaff_SmokeLight")
        net.WriteVector(pos)
        net.WriteFloat(1.5)
    net.Broadcast()
end

function ENT:Initialize()
    self:SetModel("models/hunter/misc/sphere025x025.mdl")
    self:SetMaterial("models/weapons/v_slam/new light1")
    self:SetRenderMode(RENDERMODE_TRANSALPHA)
    self:SetColor(Color(255, 255, 255, 0))
    self:SetModelScale(1, 0)

    self:PhysicsInit(SOLID_NONE)
    self:SetMoveType(MOVETYPE_NONE)
    self:SetSolid(SOLID_NONE)
    self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)

    self.Speed    = 1600
    self.DieTime  = CurTime() + 6
    self.OwnerPlayer = self:GetOwner()

    if not self.Dir then
        self.Dir = self:GetAngles():Forward()
    end
    self.Dir = self.Dir:GetNormalized()

    if CLIENT then
        self.FireEmitter = ParticleEmitter(self:GetPos())
        self.NextFireParticle = 0
        return
    end

    self:EmitSound("ambient/fire/fireball_loop.wav", 75, 100)
end

function ENT:Draw()
    -- Сам prop полностью прозрачен; отображается только процедурный огненный эффект.
    local pos = self:GetPos()
    local pulse = 1 + math.sin(CurTime() * 18) * 0.12
    render.SetMaterial(FIRE_GLOW)
    render.DrawSprite(pos, 76 * pulse, 76 * pulse, Color(255, 95, 20, 230))
    render.DrawSprite(pos, 48 * pulse, 48 * pulse, Color(255, 205, 70, 255))
    render.DrawSprite(pos, 23 * pulse, 23 * pulse, Color(255, 250, 205, 255))
end

function ENT:Think()
    if CLIENT then
        local pos = self:GetPos()
        local dlight = DynamicLight(self:EntIndex())
        if dlight then
            dlight.pos = pos
            dlight.r = 255
            dlight.g = 105
            dlight.b = 25
            dlight.brightness = 5
            dlight.Decay = 700
            dlight.Size = 260
            dlight.DieTime = CurTime() + 0.1
        end

        if self.FireEmitter and CurTime() >= (self.NextFireParticle or 0) then
            self.NextFireParticle = CurTime() + 0.012
            local back = self.Dir and -self.Dir or -self:GetForward()
            local p = self.FireEmitter:Add("sprites/light_glow02_add", pos + VectorRand() * 5)
            if p then
                p:SetVelocity(back * math.Rand(70, 190) + VectorRand() * 65)
                p:SetDieTime(math.Rand(0.18, 0.42))
                p:SetStartAlpha(230)
                p:SetEndAlpha(0)
                p:SetStartSize(math.Rand(13, 25))
                p:SetEndSize(0)
                p:SetColor(255, math.random(75, 165), 25)
                p:SetAirResistance(90)
                p:SetGravity(Vector(0, 0, math.Rand(15, 65)))
                p:SetCollide(false)
            end

            if math.random() < 0.7 then
                local ember = self.FireEmitter:Add("effects/yellowflare", pos + back * math.Rand(5, 24) + VectorRand() * 7)
                if ember then
                    ember:SetVelocity(back * math.Rand(100, 260) + VectorRand() * 90)
                    ember:SetDieTime(math.Rand(0.25, 0.65))
                    ember:SetStartAlpha(255)
                    ember:SetEndAlpha(0)
                    ember:SetStartSize(math.Rand(3, 7))
                    ember:SetEndSize(0)
                    ember:SetColor(255, math.random(100, 190), 35)
                    ember:SetAirResistance(35)
                    ember:SetGravity(Vector(0, 0, -80))
                end
            end
        end

        self:NextThink(CurTime() + 0.01)
        return true
    end

    if CurTime() > self.DieTime then
        self:Explode()
        return
    end

    local startPos = self:GetPos()
    local step     = self.Speed * FrameTime()
    local endPos   = startPos + self.Dir * step

    local tr = util.TraceLine({
        start  = startPos,
        endpos = endPos,
        filter = self,
        mask   = MASK_SHOT,
    })

    if tr.Hit then
        if IsValid(tr.Entity) and tr.Entity == self.OwnerPlayer then
            self:SetPos(endPos)
        else
            self:SetPos(tr.HitPos)
            self:Explode(tr.Entity)
            return
        end
    else
        self:SetPos(endPos)
    end

    self:SetAngles(self.Dir:Angle())

    if math.random() < 0.5 then
        SpawnSmoke(self:GetPos(), 0.5, 60, Color(255, 140, 60), 20)
    end

    self:NextThink(CurTime())
    return true
end

function ENT:OnRemove()
    if CLIENT and self.FireEmitter then
        self.FireEmitter:Finish()
    end
end

function ENT:Explode(directTarget)
    if self.Exploded then return end
    self.Exploded = true

    local pos   = self:GetPos()
    local owner = self.OwnerPlayer

    net.Start("Fireball_ImpactFX")
        net.WriteVector(pos)
    net.Broadcast()

    SmokeBurst(pos, 1.5)
    SpawnSmoke(pos, 2, 120, Color(255, 100, 40), 35)

    self:EmitSound("ambient/explosions/explode_4.wav", 100, 110)

    local targets = {}
    local added = {}

    for _, ent in ipairs(ents.FindInSphere(pos, 100)) do
        if IsValid(ent) and not added[ent] then
            targets[#targets + 1] = ent
            added[ent] = true
        end
    end

    if IsValid(directTarget) and not added[directTarget] then
        targets[#targets + 1] = directTarget
        added[directTarget] = true
    end

    for _, ent in ipairs(targets) do
        if not IsValid(ent) or ent == owner then continue end
        if ent:IsWorld() then continue end

        local damageable =
            ent:IsPlayer()
            or ent:IsNPC()
            or (ent.IsNextBot and ent:IsNextBot())
            or ent.TeamIdAssign ~= nil
            or (ent.GetTeamId and ent:GetTeamId())
            or (ent.Health and ent:Health() > 0)

        if not damageable then continue end

        local dmg = DamageInfo()
        dmg:SetDamage(15)
        dmg:SetAttacker(IsValid(owner) and owner or self)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_GENERIC)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
        dmg:SetDamagePosition(ent:WorldSpaceCenter())
        dmg:SetDamageForce((ent:WorldSpaceCenter() - pos):GetNormalized() * 400)
        ent:TakeDamageInfo(dmg)

        -- Ignite только для живых
        if ent:IsPlayer() or ent:IsNPC() or (ent.IsNextBot and ent:IsNextBot()) then
            if LOTB_MarkMagicalBurn then LOTB_MarkMagicalBurn(ent, 2) end
            ent:Ignite(2, 0)
        end

        AttachSmokeToEntity(ent, 2, 60, Color(255, 120, 40))
    end

    self:Remove()
end

if CLIENT then
    net.Receive("Fireball_ImpactFX", function()
        local pos = net.ReadVector()
        local emitter = ParticleEmitter(pos)
        if not emitter then return end

        for i = 1, 42 do
            local angle = math.Rand(0, math.pi * 2)
            local speed = math.Rand(100, 520)
            local dir = Vector(math.cos(angle), math.sin(angle), math.Rand(-0.45, 1.1)):GetNormalized()
            local particle = emitter:Add("sprites/light_glow02_add", pos + dir * 5)
            if particle then
                particle:SetVelocity(dir * speed)
                particle:SetDieTime(math.Rand(0.35, 0.9))
                particle:SetStartAlpha(255)
                particle:SetEndAlpha(0)
                particle:SetStartSize(math.Rand(12, 30))
                particle:SetEndSize(0)
                particle:SetColor(255, math.random(65, 155), math.random(10, 35))
                particle:SetGravity(Vector(0, 0, -260))
                particle:SetAirResistance(80)
            end
        end

        for i = 1, 18 do
            local dir = VectorRand():GetNormalized()
            local spark = emitter:Add("effects/yellowflare", pos + dir * 8)
            if spark then
                spark:SetVelocity(dir * math.Rand(180, 650) + Vector(0, 0, 120))
                spark:SetDieTime(math.Rand(0.25, 0.55))
                spark:SetStartAlpha(255)
                spark:SetEndAlpha(0)
                spark:SetStartSize(math.Rand(3, 6))
                spark:SetEndSize(0)
                spark:SetColor(255, math.random(130, 210), 55)
                spark:SetGravity(Vector(0, 0, -420))
                spark:SetAirResistance(30)
            end
        end

        emitter:Finish()
    end)
end

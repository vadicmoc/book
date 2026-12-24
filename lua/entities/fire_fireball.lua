-- entities/fire_fireball.lua
if SERVER then
    AddCSLuaFile()
end

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "Fireball"
ENT.Author = ""
ENT.Spawnable = false
ENT.AdminOnly = false
ENT.Category = "Fire Staff"

local SMOKE_MAT = "particle/particle_smokegrenade"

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
    self:SetColor(Color(255, 224, 0, 255))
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

    if CLIENT then return end
    self:EmitSound("ambient/fire/fireball_loop.wav", 75, 100)
end

function ENT:Think()
    if CLIENT then
        local dlight = DynamicLight(self:EntIndex())
        if dlight then
            dlight.pos = self:GetPos()
            dlight.r = 255
            dlight.g = 120
            dlight.b = 40
            dlight.brightness = 4
            dlight.Decay = 500
            dlight.Size = 200
            dlight.DieTime = CurTime() + 0.1
        end
        return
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

function ENT:Explode(directTarget)
    if self.Exploded then return end
    self.Exploded = true

    local pos   = self:GetPos()
    local owner = self.OwnerPlayer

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
-- entities/fire_meteor.lua
if SERVER then
    AddCSLuaFile()
end

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "Meteor"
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
    self:SetModel("models/hunter/misc/sphere175x175.mdl")
    self:SetColor(Color(255, 90, 30, 255))
    self:SetMaterial("models/props_lab/cornerunit_cloud")
    self:SetModelScale(3, 0)
    self:PhysicsInit(SOLID_NONE)
    self:SetMoveType(MOVETYPE_NONE)
    self:SetSolid(SOLID_NONE)
    self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)

    if not self.TargetPos then
        self.TargetPos = self:GetPos() - Vector(0, 0, 1000)
    end

    self.Speed = 400
    self.OwnerPlayer = self:GetOwner()

    if CLIENT then return end
    self:EmitSound("ambient/levels/citadel/portal_beam_shoot2.wav", 100, 80)
end

function ENT:Think()
    if CLIENT then
        local dlight = DynamicLight(self:EntIndex())
        if dlight then
            dlight.pos = self:GetPos()
            dlight.r = 255
            dlight.g = 80
            dlight.b = 20
            dlight.brightness = 5
            dlight.Decay = 500
            dlight.Size = 300
            dlight.DieTime = CurTime() + 0.1
        end
        return
    end

    local pos = self:GetPos()
    local target = self.TargetPos
    local toTarget = target - pos
    local dist = toTarget:Length()

    if dist < 40 then
        self:SetPos(target)
        self:Explode()
        return
    end

    local dir = toTarget / dist
    local step = self.Speed * FrameTime()
    if step > dist then step = dist end

    self:SetPos(pos + dir * step)
    self:SetAngles(dir:Angle())

    if math.random() < 0.5 then
        SpawnSmoke(self:GetPos(), 0.6, 80, Color(255, 120, 40), 20)
    end

    self:NextThink(CurTime())
    return true
end

function ENT:Explode()
    if self.Exploded then return end
    self.Exploded = true

    local pos   = self:GetPos()
    local owner = self.OwnerPlayer

    SmokeBurst(pos, 2.5)
    SpawnSmoke(pos, 3, 160, Color(255, 90, 30), 50)

    self:EmitSound("ambient/explosions/explode_8.wav", 120, 80)

    for _, ent in ipairs(ents.FindInSphere(pos, 180)) do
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
        dmg:SetDamage(38)
        dmg:SetAttacker(IsValid(owner) and owner or self)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_BURN)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
        dmg:SetDamagePosition(ent:WorldSpaceCenter())
        dmg:SetDamageForce((ent:WorldSpaceCenter() - pos):GetNormalized() * 800)
        ent:TakeDamageInfo(dmg)

        if ent:IsPlayer() or ent:IsNPC() or (ent.IsNextBot and ent:IsNextBot()) then
            if LOTB_MarkMagicalBurn then LOTB_MarkMagicalBurn(ent, 5) end
            ent:Ignite(5, 0)
        end

        AttachSmokeToEntity(ent, 5, 80, Color(255, 120, 40))
    end

    self:Remove()
end
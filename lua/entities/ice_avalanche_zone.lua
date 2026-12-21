AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Avalanche Zone"
ENT.Spawnable = false
ENT.AdminOnly = false

if SERVER then
    util.AddNetworkString("IceStaff_AvalancheTick")

    function ENT:Initialize()
        self:SetSolid(SOLID_NONE)
        self:SetMoveType(MOVETYPE_NONE)
        self:SetNoDraw(true)

        self.StartTime = CurTime()
        self.Duration  = 9
        self.Radius    = 220
        self.NextDrop  = 0
        self.DropInterval = 0.02
		self.NextDamageTick = 0
    end

function ENT:Think()
    if CurTime() > self.StartTime + self.Duration then
        self:Remove()
        return
    end

    -- Периодический урон по всем в радиусе
    if CurTime() >= (self.NextDamageTick or 0) then
        self.NextDamageTick = CurTime() + 0.5
        local owner = self:GetOwner()
        local center = self:GetPos()

        for _, ent in ipairs(ents.FindInSphere(center, self.Radius)) do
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
            dmg:SetDamage(3)
            dmg:SetAttacker(IsValid(owner) and owner or self)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_GENERIC)
            if LOTB_SetDamageType and LOTB_DAMAGE_TYPES then
                LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL)
            end
            dmg:SetDamagePosition(ent:WorldSpaceCenter())
            ent:TakeDamageInfo(dmg)

            if AddDirectFrostStack then
                AddDirectFrostStack(ent, 3)
            end
        end
    end

    if CurTime() >= self.NextDrop then
        self.NextDrop = CurTime() + self.DropInterval
        self:DropShard()
    end

    self:NextThink(CurTime())
    return true
end

    function ENT:DropShard()
        local owner = self:GetOwner()
        local center = self:GetPos()
        local ang = math.Rand(0, math.pi * 2)
        local r = math.sqrt(math.Rand(0, 1)) * self.Radius
        local offset = Vector(math.cos(ang) * r, math.sin(ang) * r, 0)
        local spawnPos = center + offset + Vector(0, 0, 600)

        local shard = ents.Create("ice_shard_falling")
        if not IsValid(shard) then return end
        shard:SetPos(spawnPos)
        shard:SetOwner(IsValid(owner) and owner or self)
        shard:Spawn()

        net.Start("IceStaff_AvalancheTick")
            net.WriteVector(spawnPos)
        net.Broadcast()
    end
end

if CLIENT then
    function ENT:Draw() end

    net.Receive("IceStaff_AvalancheTick", function()
        local pos = net.ReadVector()
        local emitter = ParticleEmitter(pos)
        if not emitter then return end

        for i = 1, 6 do
            local p = emitter:Add("particle/particle_smokegrenade", pos + VectorRand() * 15)
            if p then
                p:SetVelocity(Vector(math.Rand(-20, 20), math.Rand(-20, 20), -math.Rand(800, 1200)))
                p:SetDieTime(0.8)
                p:SetStartAlpha(180)
                p:SetEndAlpha(0)
                p:SetStartSize(12)
                p:SetEndSize(40)
                p:SetColor(160, 220, 255)
                p:SetLighting(false)
            end
        end
        local p = emitter:Add("effects/select_dot", pos)
        if p then
            p:SetVelocity(Vector(0, 0, -1500))
            p:SetDieTime(0.3)
            p:SetStartAlpha(255)
            p:SetEndAlpha(100)
            p:SetStartSize(10)
            p:SetEndSize(2)
            p:SetColor(220, 250, 255)
        end

        emitter:Finish()

        local dlight = DynamicLight(0)
        if dlight then
            dlight.pos = pos
            dlight.r = 120
            dlight.g = 220
            dlight.b = 255
            dlight.brightness = 3
            dlight.Size = 180
            dlight.Decay = 1500
            dlight.DieTime = CurTime() + 0.15
        end
    end)
end

AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"

ENT.PrintName = "Black Hole Core"
ENT.Spawnable = false

function ENT:Initialize()
    if SERVER then
        self:SetModel("models/maxofs2d/hover_rings.mdl")
       self:SetMoveType(MOVETYPE_FLY)
self:PhysicsInit(SOLID_NONE)
self:SetSolid(SOLID_NONE)
self:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
		self:SetRenderMode(RENDERMODE_NORMAL)
self:SetColor(Color(255, 255, 255, 255))
   self:SetModelScale(30, 11)

        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
            phys:EnableGravity(false)
			phys:EnableCollisions(false)
            phys:SetMass(1)
        end

        self.Stage = 1
        self.StartPos = self:GetPos()
        self.TargetPos = self.StartPos + self:GetForward() * 300

        self:SetMaterial("models/props_combine/stasisfield_beam")

        self.Affected = {}
    end
end

function ENT:Think()
    if SERVER then

        if self.Stage == 1 then
            self:SetPos(self:GetPos() + self:GetForward() * 15)

            if self:GetPos():DistToSqr(self.StartPos) >= 300^2 then
                self:ActivateBlackHole()
            end
        end

        if self.Stage == 2 then
            self:DoPull()
            self:Effects()
        end

    end

    self:NextThink(CurTime())
    return true
end

function ENT:ActivateBlackHole()
    self.Stage = 2
 local phys = self:GetPhysicsObject()
    if IsValid(phys) then
        phys:SetVelocity(Vector(0,0,0))
        phys:AddAngleVelocity(-phys:GetAngleVelocity()) 
        phys:EnableMotion(false) 
    end

    self:SetMoveType(MOVETYPE_NONE)
  self:SetMaterial("models/effects/portalrift_sheet")
	self:Activate()
    self.ActivateTime = CurTime()
    self.DieTime = CurTime() + 10

    self:EmitSound("ambient/atmosphere/thunder1.wav", 120, 100)
    self:EmitSound("ambient/levels/labs/teleport_preblast_suckin1.wav", 120, 100)
end

function ENT:DoPull()
    local center = self:GetPos()
    local radius = 400
    local strength = 400

    for _, ent in ipairs(ents.FindInSphere(center, radius)) do
        if ent == self then continue end
        if ent == self.Owner then continue end

        local phys = ent:GetPhysicsObject()
        local dir = (center - ent:GetPos()):GetNormalized()

        if IsValid(phys) then
            phys:ApplyForceCenter(dir * strength)
        end

        if ent:IsPlayer() then
            ent:SetVelocity(dir * 200)
        end

        if ent:IsNPC() then
            ent:SetVelocity(dir * 300)
        end

        self.Affected[ent] = true
    end

    if CurTime() >= self.DieTime then
        self:ExplodeBlackHole()
    end
end

function ENT:Effects()
    if math.random() < 0.3 then
        self:EmitSound("ambient/energy/zap"..math.random(1,9)..".wav", 90, 120)
    end

    local ed = EffectData()
    ed:SetOrigin(self:GetPos())
    util.Effect("cball_explode", ed, true, true)
	

end

function ENT:ExplodeBlackHole()
    local count = table.Count(self.Affected)

    local dmgPer = 1
    local forcePer = 600

    local center = self:GetPos()

    for ent, _ in pairs(self.Affected) do
        if not IsValid(ent) then continue end

        local dir = (ent:GetPos() - center):GetNormalized()

        local dmg = DamageInfo()
        dmg:SetDamage(dmgPer * count)
        dmg:SetAttacker(IsValid(self.Owner) and self.Owner or self)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_GENERIC)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PURE) end

        ent:TakeDamageInfo(dmg)

        local phys = ent:GetPhysicsObject()
        if IsValid(phys) then
            phys:SetVelocity(dir * forcePer * count)
        else
            ent:SetVelocity(dir * forcePer * count)
        end
    end

    local ed = EffectData()
    ed:SetOrigin(center)
    util.Effect("Explosion", ed, true, true)

    self:EmitSound("ambient/levels/labs/teleport_preblast_suckin2.wav", 130, 90)
    self:Remove()
end
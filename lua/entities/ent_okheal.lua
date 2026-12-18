AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "OKHeal"
ENT.Spawnable = false
ENT.HealLevel = 0
function ENT:Initialize()
    if SERVER then
        self:SetModel("models/hunter/misc/sphere025x025.mdl")
        self:SetNoDraw(false)
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)
		self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
			self:SetMaterial("models/effects/slimebubble_sheet")
    self:SetColor(Color(0,255, 0))
        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
            phys:EnableGravity(false)
            phys:EnableDrag(false)
			phys:SetMaterial("gmod_bouncy")
phys:SetMass(1)
phys:EnableMotion(true)
phys:AddGameFlag(FVPHYSICS_NO_IMPACT_DMG)
        end
util.SpriteTrail(
    self,
    0,
    Color(0,255,120),
    false,
    25,
    8,
    0.2,
    1/(25+8)*0.5,
    "trails/plasma"
)
        self.DieTime = CurTime() + 6
    end
	

    self.Hit = false
end

function ENT:PhysicsCollide(data, phys)
    if self.Hit then return end
    self.Hit = true

    self:Explode()
end

function ENT:StartTouch(ent)
    if self.Hit then return end
    if ent == self.Owner then return end

    self.Hit = true
    self:Explode()
end

function ENT:Think()
    if SERVER and self.DieTime < CurTime() then
        self:Remove()
        return
    end

    if CLIENT then
        local dlight = DynamicLight(self:EntIndex())
        if dlight then
            dlight.pos = self:GetPos()
            dlight.r = 0
            dlight.g = 255
            dlight.b = 0
            dlight.brightness = 2
            dlight.decay = 1000
            dlight.size = 64
            dlight.die = CurTime() + 0.1
        end
    end
end

function ENT:Explode()

    if CLIENT then return end

    local owner = self.Owner

    for _,ent in ipairs(ents.FindInSphere(self:GetPos(),150)) do

        if ent==owner then continue end

        if ent:IsPlayer() or ent:IsNPC() then
					local maxHP = ent:GetMaxHealth()
		local overhealMult = 1 + (self.HealLevel / 15) * 0.5
		local heal = 2 + self.HealLevel * 4
ent:SetHealth(math.min(ent:Health() + heal, maxHP * overhealMult))
         --   ent:SetHealth(math.min(ent:Health()+self.HealAmount,ent:GetMaxHealth()))

        end

    end

    local ed=EffectData()
    ed:SetOrigin(self:GetPos())
    util.Effect("okheal",ed,true,true)

    self:EmitSound("weapons/buster/heal_hit.wav")

    self:Remove()
end
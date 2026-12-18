AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Flesh Spire"
ENT.Spawnable = true
ENT.Author = "Library of the Banished"
ENT.Category = "Library of the Banished"
ENT.SubCategory = "Fleshcraft"

if SERVER then

function ENT:SpawnFunction(ply, tr, ClassName)
    if not tr.Hit then return end

    local ent = ents.Create(ClassName)
    ent:SetPos(tr.HitPos)
    ent:SetOwner(ply)
    ent.RealOwner = ply
    ent:Spawn()

    return ent
end

function ENT:Initialize()
    self:SetModel("models/props_phx/gears/bevel36.mdl")
    self:SetMaterial("models/flesh")
    self:SetColor(Color(120,40,40))

        self:PhysicsInit(SOLID_VPHYSICS)
self:SetMoveType(MOVETYPE_NONE)
self:SetSolid(SOLID_VPHYSICS)
self:SetCollisionGroup(COLLISION_GROUP_NONE)


    self:SetHealth(150)

    self.NextDrop = CurTime() + 5
    self.SpawnTime = CurTime()
    self.LifeTime = 60

    self.FloatOffset = math.Rand(0, 100)
    self.FloatSpeed = 2
    self.FloatHeight = 6
    self.BaseTopPos = Vector(0,0,20)

    self.TopPart = ents.Create("prop_dynamic")
    if IsValid(self.TopPart) then
        self.TopPart:SetModel("models/props_wasteland/antlionhill.mdl")
        self.TopPart:SetMaterial("models/flesh")
        self.TopPart:SetColor(Color(180,60,60))
		self.TopPart:SetPos(self:GetPos())
        self.TopPart:Spawn()
        self.TopPart:SetParent(self)
        self.TopPart:SetSolid(SOLID_NONE)
    end
end

function ENT:OnRemove()
    if IsValid(self.TopPart) then
        self.TopPart:Remove()
    end
end

function ENT:Think()
    if CurTime() > self.SpawnTime + self.LifeTime then
        self:Remove()
        return
    end

   if IsValid(self.TopPart) then
        local floatZ = math.sin(CurTime() * self.FloatSpeed + self.FloatOffset) * self.FloatHeight
        local newPos = self:GetPos() + self.BaseTopPos + Vector(0,0,floatZ)


        local scale = 0.1 + math.sin(CurTime()*2) * 0.025
        self.TopPart:SetModelScale(scale, 0)
    end

    if CurTime() >= self.NextDrop then
        self:SpawnHealOrb()
        self.NextDrop = CurTime() + 5
    end

    self:NextThink(CurTime())
    return true
end

function ENT:SpawnHealOrb()
    local orb = ents.Create("ent_flesh_heal_orb")
    if not IsValid(orb) then return end

    local pos = self:GetPos() + Vector(math.random(-60,60), math.random(-60,60), 40)

    orb:SetPos(pos)
    orb:SetOwner(self.RealOwner or self:GetOwner())
    orb.RealOwner = self.RealOwner or self:GetOwner()
    orb:Spawn()

    local phys = orb:GetPhysicsObject()
    if IsValid(phys) then
        phys:SetVelocity(VectorRand() * 80 + Vector(0,0,120))
    end

    self:EmitSound("physics/flesh/flesh_squishy_impact_hard1.wav", 70, 110)
end

end
AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Flesh Mortar"
ENT.Spawnable = true
ENT.Author = "Library of the Banished"
ENT.Category = "Library of the Banished"
ENT.AdminOnly = false
ENT.SubCategory = "Fleshcraft"

if SERVER then

function ENT:SpawnFunction(ply, tr, ClassName)
    if not tr.Hit then return end

    local ent = ents.Create(ClassName)
    ent:SetPos(tr.HitPos )
    ent:SetOwner(ply)
    ent.RealOwner = ply
    ent:Spawn()

    return ent
end

function ENT:Initialize()
    self:SetModel("models/props_phx/gears/bevel36.mdl")
    self:SetMaterial("models/flesh")
    self:SetColor(Color(120, 40, 40))

    self:PhysicsInit(SOLID_VPHYSICS)
self:SetMoveType(MOVETYPE_NONE)
self:SetSolid(SOLID_VPHYSICS)
self:SetCollisionGroup(COLLISION_GROUP_NONE)

    self:SetHealth(150)

    self.SpawnTime = CurTime()
    self.LifeTime = 60
    self.Range = 1050

    self.NextShot = 0
	self.FloatOffset = math.Rand(0, 100) 
self.FloatSpeed = 2                 
self.FloatHeight = 6              
self.BaseTopPos = Vector(0,0,-170)   
    self.TopPart = ents.Create("prop_dynamic")
    if IsValid(self.TopPart) then
        self.TopPart:SetModel("models/Gibs/Strider_Weapon.mdl")

        self.TopPart:SetColor(Color(180, 60, 60))
        self.TopPart:SetPos(self:GetPos() + Vector(0,0,-170))
        self.TopPart:SetAngles(self:GetAngles())
        self.TopPart:Spawn()
		self.TopPart:SetModelScale(0.5, 0) 

        self.TopPart:SetParent(self)
        self.TopPart:SetMoveType(MOVETYPE_NONE)
        self.TopPart:SetSolid(SOLID_NONE)
    end
end

function ENT:OnRemove()
    if IsValid(self.TopPart) then
        self.TopPart:Remove()
    end
end

function ENT:OnTakeDamage(dmg)
    self:SetHealth(self:Health() - dmg:GetDamage())

    if self:Health() <= 0 then
        self:Remove()
    end
end

function ENT:Think()
    if CurTime() > self.SpawnTime + self.LifeTime then
        self:Remove()
        return
    end

    local target = self:FindTarget()

if IsValid(self.TopPart) then
    local floatZ = math.sin(CurTime() * self.FloatSpeed + self.FloatOffset) * self.FloatHeight
    local newPos = self:GetPos() + self.BaseTopPos + Vector(0,0,floatZ)

    self.TopPart:SetPos(newPos)
		local scale = 1 + math.sin(CurTime()*3) * 0.05

    if IsValid(target) then
        local dir = (target:WorldSpaceCenter() - newPos):Angle()
        self.TopPart:SetAngles(Angle(0, dir.y, 0))
    end
end

    if IsValid(target) and self.NextShot <= CurTime() then
        self:ShootAt(target)
        self.NextShot = CurTime() + 2.5
    end

    self:NextThink(CurTime())
    return true
end

function ENT:FindTarget()
    local closest
    local dist = self.Range

    for _, ent in ipairs(ents.FindInSphere(self:GetPos(), self.Range)) do
        if (ent:IsPlayer() or ent:IsNPC()) and ent:Health() > 0 then
            if ent == self:GetOwner() or ent.RealOwner then continue end

            local d = self:GetPos():Distance(ent:GetPos())
            if d < dist then
                dist = d
                closest = ent
            end
        end
    end

    return closest
end

function ENT:ShootAt(target)
    if not IsValid(self.TopPart) then return end

    local startPos = self:GetPos() + Vector(0,0,40) 

    local targetPos = target:WorldSpaceCenter() + Vector(0,0,50)
    local dir = (targetPos - startPos):GetNormalized()

    local proj = ents.Create("ent_flesh_mortar_proj")
    if not IsValid(proj) then return end

    proj:SetPos(startPos)
    proj:SetAngles(dir:Angle())
    proj:SetOwner(self.RealOwner or self:GetOwner())
    proj.RealOwner = self.RealOwner or self:GetOwner()
    proj:Spawn()

    local phys = proj:GetPhysicsObject()
    if IsValid(phys) then
        phys:SetVelocity(dir * 400 + Vector(0,0,400))
    end

    self:EmitSound("physics/body/body_medium_break2.wav", 70, 90)
end

end
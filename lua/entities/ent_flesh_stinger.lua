AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Flesh Stinger"
ENT.Spawnable = true
ENT.Author = "Library of the Banished"
ENT.Category = "Library of the Banished"
ENT.AdminOnly = false
ENT.SubCategory = "Fleshcraft"
ENT.IsLich = 0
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
  if self.IsLich == 0 then
  self:SetColor(Color(120, 40, 40))
end
    self:PhysicsInit(SOLID_VPHYSICS)
self:SetMoveType(MOVETYPE_NONE)
self:SetSolid(SOLID_VPHYSICS)
self:SetCollisionGroup(COLLISION_GROUP_NONE)

    self:SetHealth(150)

    self.SpawnTime = CurTime()
    self.LifeTime = 60
    self.Range = 650

    self.NextShot = 0
	self.FloatOffset = math.Rand(0, 100) 
self.FloatSpeed = 2                
self.FloatHeight = 6               
self.BaseTopPos = Vector(0,0,40)    

    self.TopPart = ents.Create("prop_dynamic")
    if IsValid(self.TopPart) then
        self.TopPart:SetModel("models/zombie/classic_torso.mdl")
        self.TopPart:SetColor(Color(180, 60, 60))
        self.TopPart:SetPos(self:GetPos() + Vector(0,0,40))
        self.TopPart:SetAngles(self:GetAngles())
        self.TopPart:Spawn()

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
self.TopPart:SetModelScale(scale, 0)
    if IsValid(target) then
        local dir = (target:WorldSpaceCenter() - newPos):Angle()
        self.TopPart:SetAngles(Angle(0, dir.y, 0))
    end
end

    if IsValid(target) and self.NextShot <= CurTime() then
        self:ShootAt(target)
        self.NextShot = CurTime() + 1
    end

    self:NextThink(CurTime())
    return true
end

function ENT:FindTarget()
    local closest
    local dist = self.Range

    for _, ent in ipairs(ents.FindInSphere(self:GetPos(), self.Range)) do
        if (ent:IsPlayer() or ent:IsNPC()) and ent:Health() > 0 then
            if ent == self:GetOwner() then continue end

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

    local startPos = self.TopPart:GetPos()
    local dir = (target:WorldSpaceCenter() - startPos):GetNormalized()

    local proj = ents.Create("ent_flesh_projectile")
    if not IsValid(proj) then return end

    proj:SetPos(startPos)
    proj:SetAngles(dir:Angle())
		if self.IsLich == 1 then 
		proj:SetColor(Color(0,255,0)) 
proj.IsLich = 1
		end
		if self.IsLich == 0 then 
		proj:SetColor(Color(120, 40, 40)) 
proj.IsLich = 0
		end  
	proj:SetOwner(self.RealOwner or self:GetOwner())
    proj.RealOwner = self.RealOwner or self:GetOwner()
    proj:Spawn()
 

		local phys = proj:GetPhysicsObject()
    if IsValid(phys) then
        phys:SetVelocity(dir * 1800) 
    end

    self:EmitSound("physics/flesh/flesh_bloody_break.wav", 70, 110)
end

end
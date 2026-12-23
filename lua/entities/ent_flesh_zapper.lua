AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Flesh Zapper"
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
    self:SetColor(Color(100, 30, 30))

    self:PhysicsInit(SOLID_VPHYSICS)
self:SetMoveType(MOVETYPE_NONE)
self:SetSolid(SOLID_VPHYSICS)
self:SetCollisionGroup(COLLISION_GROUP_NONE)


    self:SetHealth(150)

    self.SpawnTime = CurTime()
    self.LifeTime = 60

    self.Range = 200
    self.Cooldown = 1
    self.NextShock = 0

    self.FloatOffset = math.Rand(0, 100)
    self.FloatSpeed = 2
    self.FloatHeight = 6
    self.BaseTopPos = Vector(0,0,40)

    self.TopPart = ents.Create("prop_dynamic")
    if IsValid(self.TopPart) then
        self.TopPart:SetModel("models/Roller.mdl")
        self.TopPart:SetMaterial("models/flesh")
        self.TopPart:SetColor(Color(180, 80, 80))
        self.TopPart:SetPos(self:GetPos() + Vector(0,0,40))
        self.TopPart:SetAngles(self:GetAngles())
        self.TopPart:Spawn()

        self.TopPart:SetParent(self)
        self.TopPart:SetMoveType(MOVETYPE_NONE)
        self.TopPart:SetSolid(SOLID_NONE)
    end
end

function ENT:IsHeadcrab(ent)
    if not IsValid(ent) or not ent:IsNPC() then return false end

    local class = ent:GetClass()

    return string.find(class, "headcrab") ~= nil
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
            local ang = (target:WorldSpaceCenter() - newPos):Angle()
            self.TopPart:SetAngles(Angle(0, ang.y, 0))
        end
    end

    if IsValid(target) and self.NextShock <= CurTime() then
        self:ShockTarget(target)
        self.NextShock = CurTime() + self.Cooldown
    end

    self:NextThink(CurTime())
    return true
end

function ENT:FindTarget()
    for _, ent in ipairs(ents.FindInSphere(self:GetPos(), self.Range)) do
        if (ent:IsPlayer() or ent:IsNPC()) and ent:Health() > 0 then
            if ent == self:GetOwner() or ent.RealOwner then continue end
            return ent
        end
    end
end

function ENT:ShockTarget(target)
    if not IsValid(target) then return end

    local isCrab = self:IsHeadcrab(target)

    if isCrab then
        local dmg = DamageInfo()
        dmg:SetDamage(9999) 
        dmg:SetAttacker(self:GetOwner() or ent.RealOwner or self)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_SHOCK)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end

        target:TakeDamageInfo(dmg)

        local effect = EffectData()
        effect:SetStart(self.TopPart:GetPos())
        effect:SetOrigin(target:WorldSpaceCenter())

        util.Effect("cball_explode", effect)

        self:EmitSound("ambient/energy/zap"..math.random(1,9)..".wav", 100, 150)

        return
    end

    local dmg = DamageInfo()
    dmg:SetDamage(8)
    dmg:SetAttacker(self:GetOwner() or ent.RealOwner or self)
    dmg:SetInflictor(self)
    dmg:SetDamageType(DMG_SHOCK)
    if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end

    target:TakeDamageInfo(dmg)

    self:ApplyShock(target)

    local effect = EffectData()
    effect:SetStart(self.TopPart:GetPos())
    effect:SetOrigin(target:WorldSpaceCenter())
			 effect:SetColor(200)

    util.Effect("ToolTracer", effect)

    self:EmitSound("ambient/energy/zap"..math.random(1,9)..".wav", 100, 200)
end

function ENT:ApplyShock(target)
    if target:IsPlayer() then
        target:Freeze(true)

        timer.Simple(0.18, function()
            if IsValid(target) then
                target:Freeze(false)
            end
        end)

    elseif target:IsNPC() then
        local oldMove = target:GetMoveType()
        target:SetMoveType(MOVETYPE_NONE)

        timer.Simple(0.18, function()
            if IsValid(target) then
                target:SetMoveType(oldMove)
            end
        end)
    end
end

end
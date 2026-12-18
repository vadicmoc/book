AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Flesh Heal Orb"
ENT.Spawnable = false

ENT.Models = {
    "models/Gibs/HGIBS_spine.mdl",
    "models/Gibs/HGIBS_rib.mdl",
    "models/Gibs/HGIBS.mdl",
    "models/Gibs/HGIBS_scapula.mdl"
}

if SERVER then

function ENT:Initialize()
    local mdl = table.Random(self.Models)
    self:SetModel(mdl)

    self:SetMaterial("models/flesh")
    self:SetColor(Color(200,80,80))

    self:SetModelScale(math.Rand(0.7, 1.2), 0)

    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)

    self:SetCollisionGroup(COLLISION_GROUP_DEBRIS_TRIGGER)
    self:SetTrigger(true)

    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
        phys:Wake()
        phys:SetMass(math.random(3, 8))

        phys:SetVelocity(VectorRand() * math.random(40, 90))
        phys:AddAngleVelocity(VectorRand() * 120)
    end

    timer.Simple(15, function()
        if IsValid(self) then
            self:Remove()
        end
    end)
end

function ENT:StartTouch(ent)
    if not IsValid(ent) then return end
    if not (ent:IsPlayer() or ent:IsNPC()) then return end

    local owner = self.RealOwner or self:GetOwner()

    if IsValid(owner) and ent == owner then
        if ent:IsPlayer() then
            ent:SetHealth(math.min(ent:Health() + 35, ent:GetMaxHealth()))
            ent:SetArmor(math.min(ent:Armor() + 15, 100))
        elseif ent:IsNPC() then
            ent:SetHealth(ent:Health() + 35)
        end

        ent:EmitSound("items/smallmedkit1.wav", 75, 110)
        self:Remove()
        return
    end

    local dmg = DamageInfo()
    dmg:SetDamage(15)
    dmg:SetAttacker(IsValid(owner) and owner or self)
    dmg:SetInflictor(self)
    dmg:SetDamageType(DMG_SLASH)

    ent:TakeDamageInfo(dmg)
    ent:EmitSound("physics/flesh/flesh_impact_bullet1.wav", 70, 100)

    self:Remove()
end

end
AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Blood Orb"
ENT.Spawnable = false

local ORBIT_RADIUS = 25
local ORBIT_SPEED = 150
local FLY_SPEED = 1200

function ENT:Initialize()
    self:SetModel("models/props_junk/watermelon01.mdl")
    self:SetMaterial("models/flesh")
    self:SetColor(Color(160, 0, 0))
    self:SetModelScale(0.4, 0)

    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_NOCLIP)
    self:SetSolid(SOLID_NONE)
	self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
    self.AngleOffset = math.random(0, 360)
    self.Flying = false
	  if SERVER then
        util.SpriteTrail(
            self,
            0,
            Color(140, 0, 0, 255),
            false,
            8,    
            0,     
            0.6,   
            1 / (8 + 0) * 0.5,
            "trails/smoke.vmt" 
        )
    end
end

function ENT:SetOwnerPlayer(ply)
    self.OwnerPlayer = ply
end

function ENT:Think()
    if not IsValid(self.OwnerPlayer) then
	if CLIENT then return end
        self:Remove()
        return
    end

    if not self.Flying then
        self.AngleOffset = self.AngleOffset + FrameTime() * ORBIT_SPEED
        local rad = math.rad(self.AngleOffset)

        local center = self.OwnerPlayer:GetPos() + Vector(0, 0, 70)
        local offset = Vector(math.cos(rad), math.sin(rad), 0) * ORBIT_RADIUS

        self:SetPos(center + offset)
    end

    self:NextThink(CurTime())
    return true
end

function ENT:Launch(dir)
    self.Flying = true
    self:SetMoveType(MOVETYPE_FLY)
    self:SetSolid(SOLID_BBOX)
    self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)

    self:SetVelocity(dir * 900)

    self:SetOwner(self.OwnerPlayer)

    timer.Simple(5, function()
        if IsValid(self) then self:Remove() end
    end)
end

function ENT:StartTouch(ent)
    if not self.Flying then return end
    if ent == self.OwnerPlayer then return end 

    local pos = self:GetPos()

    for _, target in ipairs(ents.FindInSphere(pos, 100)) do
        if target == self.OwnerPlayer then continue end -- ❗
        if target:IsPlayer() or target:IsNPC() then
            local dmg = DamageInfo()
            dmg:SetDamage(16)
            dmg:SetAttacker(self.OwnerPlayer)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_SLASH)
            target:TakeDamageInfo(dmg)

            ApplyBleeding(target, self.OwnerPlayer)
        end
    end

    local fx = EffectData()
    fx:SetOrigin(pos)
    util.Effect("BloodImpact", fx, true, true)
			    self:EmitSound("npc/antlion_grub/agrub_squish1.wav", 100, 120)
	 AddBloodLeechFromDamage(
                    self.OwnerPlayer,
                    12
                )
    self:Remove()
end
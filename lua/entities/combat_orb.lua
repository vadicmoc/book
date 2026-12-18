AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Combat Orb"
ENT.Category = "Library of the Banished"

ENT.Spawnable = false
ENT.AdminOnly = false

ENT.Model = "models/hunter/misc/sphere025x025.mdl"
ENT.STATE_IDLE = 0
ENT.STATE_ATTACK = 1
ENT.STATE_RETURN = 2
ENT.HealAmount = 6
ENT.ActivateDelay = 1
ENT.Lifetime = 8
ENT.AttackDamage = 3
ENT.FlySpeed = 600
function ENT:Recall(target)

    if not IsValid(target) then return end

    self.Target = target
    self.State = self.STATE_ATTACK

end
function ENT:Initialize()

    self:SetModel(self.Model)

    self:SetMoveType(MOVETYPE_NONE)
    self:SetSolid(SOLID_NONE)

    self:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)

    self:SetMaterial("models/props_lab/xencrystal_sheet")
    self:SetColor(Color(255,0,255))

    self.CanBeConsumed = false
	self.State = self.STATE_IDLE	
    self.SpawnTime = CurTime()
    self.FloatSeed = math.Rand(0, math.pi * 2)
		 
    if SERVER then
	     util.SpriteTrail(
            self,            -- parent
            0,               -- attachment
            Color(255, 115, 0),
            false,
            32,              -- start width
            0,               -- end width
            5,               -- lifetime (как ты хотел)
            1 / (16 + 0),    -- texture res
            "trails/electric"
        )
        timer.Simple(self.ActivateDelay,function()

            if IsValid(self) then
                self.CanBeConsumed = true
            end

        end)

        timer.Simple(self.Lifetime,function()

            if IsValid(self) then
                self:Remove()
            end

        end)

    end

end
function ENT:Think()

    if SERVER then

        local basePos = self:GetPos()

        local offset = math.sin(CurTime() * 2 + self.FloatSeed) * 0.5

        self:SetPos(Vector(
            basePos.x,
            basePos.y,
            basePos.z + offset
        ))

        -- Атака
        if self.State == self.STATE_ATTACK then

            if not IsValid(self.Target) then
                self.State = self.STATE_RETURN
            else

                local targetPos = self.Target:WorldSpaceCenter()

                local dir =
                    (targetPos - self:GetPos()):GetNormalized()

                self:SetPos(
                    self:GetPos() +
                    dir * self.FlySpeed * FrameTime()
                )

                if self:GetPos():DistToSqr(targetPos) < 25 * 25 then

                    local dmg = DamageInfo()
                    dmg:SetDamage(self.AttackDamage)
                    dmg:SetDamageType(DMG_SLASH)
                    dmg:SetAttacker(IsValid(self:GetOwner()) and self:GetOwner() or self)
                    dmg:SetInflictor(self)

                    self.Target:TakeDamageInfo(dmg)

                    self.State = self.STATE_RETURN
                end
            end
        end

        -- Возврат
        if self.State == self.STATE_RETURN then

            local owner = self:GetOwner()

            if not IsValid(owner) then
                self:Remove()
                return
            end

            local targetPos = owner:WorldSpaceCenter()

            local dir =
                (targetPos - self:GetPos()):GetNormalized()

            self:SetPos(
                self:GetPos() +
                dir * self.FlySpeed * FrameTime()
            )

            if self:GetPos():DistToSqr(targetPos) < 30 * 30 then
                self:Consume(owner)
                return
            end
        end

        -- Обычное поедание
        if self.CanBeConsumed and self.State == self.STATE_IDLE then

            local owner = self:GetOwner()

            if not IsValid(owner) then
                self:Remove()
                return
            end

            if owner:GetPos():DistToSqr(self:GetPos()) <= 80 * 80 then
                self:Consume(owner)
                return
            end
        end

        self:NextThink(CurTime())
        return true
    end
end

function ENT:Consume(ply)

    if not IsValid(ply) then
        self:Remove()
        return
    end
 if ply:GetMaxHealth() <= 100 then
    ply:SetHealth(
        math.min(
            ply:Health() + self.HealAmount,
            150
        )
    )
else
    ply:SetHealth(
        math.min(
            ply:Health() + self.HealAmount,
            ply:GetMaxHealth()
        )
    )
	end
    ply:EmitSound(
        "items/smallmedkit1.wav",
        70,
        180
    )

    local ed = EffectData()
    ed:SetOrigin(self:GetPos())
    util.Effect("cball_explode", ed, true, true)

    self:Remove()

end

if CLIENT then

    local GlowMat = Material("sprites/light_glow02_add")

    function ENT:Draw()

        self:DrawModel()

        local size =
            16 +
            math.sin(CurTime() * 6) * 4

        render.SetMaterial(GlowMat)

        render.DrawSprite(
            self:GetPos(),
            size,
            size,
            Color(255,0,255,220)
        )

    end

end

AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "Lich Grave"
ENT.Spawnable = false

function ENT:Initialize()
    self:SetModel("models/props_c17/gravestone_cross001a.mdl")

    self:SetColor(Color(120, 255, 120, 180))
    self:SetRenderMode(RENDERMODE_TRANSCOLOR)

   self:SetMoveType(MOVETYPE_NONE)
self:SetSolid(SOLID_BBOX)

self:SetCollisionBounds(Vector(-40, -40, -40), Vector(40, 40, 80))
self:SetCollisionGroup(COLLISION_GROUP_WORLD)

    self:SetNWInt("GraveHP", 100)

    self.DieTime = CurTime() + 120

    if SERVER then
        self:SetUseType(SIMPLE_USE)
    end
end

function ENT:OnTakeDamage(dmg)
    local hp = self:GetNWInt("GraveHP") - dmg:GetDamage()
    self:SetNWInt("GraveHP", hp)

    if hp <= 0 then
        self:Remove()
		local owner = self:GetOwner()
								RemoveBookEffect(owner, "lich8")

    end
end
function ENT:Think()
    local owner = self:GetOwner()
    if not IsValid(owner) or not owner:IsPlayer() then
        self:Remove()
        return
    end

    if SERVER and CurTime() > self.DieTime then
	local owner = self:GetOwner()
								RemoveBookEffect(owner, "lich8")
        self:Remove()
        return
    end

    local alpha = 120 + math.sin(CurTime() * 5) * 60
    self:SetColor(Color(120, 255, 120, alpha))

    if SERVER then
        if owner:Armor() < 50 then
            owner:SetArmor(50)
        end

        self.NextDamage = self.NextDamage or 0
        if CurTime() >= self.NextDamage then
            self.NextDamage = CurTime() + 1

            for _, ent in ipairs(ents.FindInSphere(self:GetPos(), 150)) do
                if not IsValid(ent) or ent == owner then continue end
                if not (ent:IsPlayer() or ent:IsNPC()) then continue end

                local dmg = DamageInfo()
                dmg:SetDamage(15)
                dmg:SetAttacker(owner)
                dmg:SetInflictor(self)
                dmg:SetDamageType(DMG_DISSOLVE)
                if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end

                ent:TakeDamageInfo(dmg)
ent:EmitSound("buttons/combine_button2.wav",100,70)
                local ed = EffectData()
                ed:SetOrigin(ent:GetPos())
                util.Effect("VortDispel", ed, true, true)
            end
        end
    end

    self:NextThink(CurTime())
    return true
end

function ENT:OnRemove()
    local owner = self:GetOwner()
    if IsValid(owner) then
        owner.LichGrave = nil
    end
end
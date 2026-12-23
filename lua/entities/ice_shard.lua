AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

if SERVER then

function ENT:Initialize()
    self:SetModel("models/Gibs/wood_gib01d.mdl")
   self:SetMaterial("models/shiny")
    self:SetColor(Color(180, 220, 255))

    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)

    self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
util.SpriteTrail(
    self,                      
    0,                        
    Color(180, 220, 255),       
    false,                     
    4,                         
    0,                         
    0.3,                       
    1 / (4 + 0) * 0.5,         
    "trails/laser.vmt"         
)
    self.DieTime = CurTime() + 3
end

function ENT:Think()
    if CurTime() > self.DieTime then
        self:Remove()
        return
    end

    if self.IsIceBolt and not self.NoTrail then
        net.Start("IceStaff_Trail")
            net.WriteVector(self:GetPos())
        net.Broadcast()
    end

    self:NextThink(CurTime())
    return true
end

function ENT:PhysicsCollide(data, phys)
    local hit = data.HitEntity
    local owner = self:GetOwner()

    if not IsValid(hit) or hit == owner then
        self:Remove()
        return
    end
    if hit:IsWorld() then
        self:Remove()
        return
    end

    -- Определяем, можно ли бить
    local damageable =
        hit:IsPlayer()
        or hit:IsNPC()
        or (hit.IsNextBot and hit:IsNextBot())
        or hit.TeamIdAssign ~= nil
        or (hit.GetTeamId and hit:GetTeamId())
        or (hit.Health and hit:Health() > 0)

    if damageable then
        local dmg = DamageInfo()
        dmg:SetDamage(16)
        dmg:SetAttacker(IsValid(owner) and owner or self)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_SLASH)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
        dmg:SetDamagePosition(hit:WorldSpaceCenter())
        hit:TakeDamageInfo(dmg)

        if AddIceDamageFromDamageInfo then
            AddIceDamageFromDamageInfo(hit, dmg)
        end

        -- Статуя только для игроков/NPC/nextbot
        if hit:IsPlayer() or hit:IsNPC() or (hit.IsNextBot and hit:IsNextBot()) then
            timer.Simple(0, function()
                if IsValid(hit) and hit:Health() <= 0 then
                    CreateIceStatue(hit, owner)
                end
            end)
        end
    end

    self:Remove()
end
hook.Add("EntityTakeDamage", "IceShardKillCheck", function(target, dmginfo)
    if not IsValid(target) then return end
    if not (target:IsPlayer() or target:IsNPC()) then return end

    local inflictor = dmginfo:GetInflictor()
    if not IsValid(inflictor) then return end

    if inflictor:GetClass() == "ice_shard" then
        local attacker = dmginfo:GetAttacker()
		if not IsValid(attacker) then attacker = inflictor end
        timer.Simple(0, function()
            if IsValid(target) and target:Health() <= 0 then
                CreateIceStatue(target, attacker)
            end
        end)
    end
end)
function CreateIceStatue(victim, owner)
    if not IsValid(victim) then return end

    local statue = ents.Create("ice_statue")
    if not IsValid(statue) then return end

    statue:SetPos(victim:GetPos())
    statue:SetAngles(victim:GetAngles())
    statue:SetOwner(owner)

    statue.ModelToCopy = victim:GetModel()
    statue:Spawn()

    if victim:GetSequence() then
        statue:SetSequence(victim:GetSequence())
        statue:SetCycle(victim:GetCycle())
    end
end

end
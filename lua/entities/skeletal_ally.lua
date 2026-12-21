AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Flesh of Hate"
ENT.Spawnable = false

function ENT:Initialize()
    if not SERVER then return end

    self:SetModel("models/props_junk/watermelon01.mdl") 
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
    self:SetColor(Color(140,0,0,255))
	self:SetMaterial("models/flesh")
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
        phys:Wake()
        phys:SetMass(5)
        phys:EnableGravity(true)
    end

    self.MaxHP = 550
    self.CurrentHP = self.MaxHP
    self.SkeletonDamage = 0.1
    self.SearchRadius = 750
    self.MoveSpeed = 115
    self.DieTime = CurTime() + (self.Duration or 30)
    self.NextThinkTime = 0
    self.Target = nil
end

function ENT:Think()
    if not SERVER then return true end

    if CurTime() >= self.DieTime or self.CurrentHP <= 0 then
        self:Remove()
        if IsValid(self.SkeletonOwner) then
            RemoveBookEffect(self.SkeletonOwner, "summoning")
        end
        return
    end

    if CurTime() > self.NextThinkTime then
        self.NextThinkTime = CurTime() + 0.2
        local nearest = nil
        local nearestDist = self.SearchRadius
        local myTeam = IsValid(self.SkeletonOwner) and self.SkeletonOwner:Team() or 0

        for _, ent in ipairs(ents.FindInSphere(self:GetPos(), self.SearchRadius)) do
            if ent == self.SkeletonOwner then continue end
            if not IsValid(ent) then continue end
            
            if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
                -- ПРОВЕРКА КОМАНДЫ:
                local entTeam = nil
                if ent:IsPlayer() then
                    entTeam = ent:Team()
                elseif ent.GetTeamId then
                    entTeam = ent:GetTeamId()
                end
                
                -- Пропускаем союзников
                if entTeam and entTeam == myTeam then continue end

                local dist = self:GetPos():Distance(ent:GetPos())
                if dist < nearestDist then
                    nearest = ent
                    nearestDist = dist
                end
            end
        end

        self.Target = nearest
    end

    if IsValid(self.Target) then
        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            local dir = (self.Target:GetPos() - self:GetPos()):GetNormalized()
            phys:SetVelocity(dir * self.MoveSpeed)
        end

        -- Нанесение урона при касании
        local myTeam = IsValid(self.SkeletonOwner) and self.SkeletonOwner:Team() or 0
        for _, target in ipairs(ents.FindInSphere(self:GetPos(), 50)) do
            if target == self.SkeletonOwner then continue end
            if IsValid(target) then
                if target:IsPlayer() or target:IsNPC() or target:IsNextBot() then
                    local entTeam = nil
                    if target:IsPlayer() then
                        entTeam = target:Team()
                    elseif target.GetTeamId then
                        entTeam = target:GetTeamId()
                    end
                    
                    if entTeam and entTeam == myTeam then continue end
                    
                    local dmg = DamageInfo()
                    dmg:SetDamage(self.SkeletonDamage)
                    dmg:SetAttacker(IsValid(self.SkeletonOwner) and self.SkeletonOwner or self)
                    dmg:SetInflictor(self)
                    dmg:SetDamageType(DMG_GENERIC)
                    if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
                    target:TakeDamageInfo(dmg)
                elseif target.TakeCustomDamage then
                    -- Если это постройка и у неё нет команды в GetTeamId, 
                    -- проверяем через метод (например thaum_tower)
                    if target.GetTeamId and target:GetTeamId() == myTeam then continue end
                    target:TakeCustomDamage(self.SkeletonDamage, self.SkeletonOwner)
                end
            end
        end
    end

    self:NextThink(CurTime())
    return true
end
function ENT:SetSkeletonOwner(ply) self.SkeletonOwner = ply end
function ENT:SetSkeletonDamage(dmg) self.SkeletonDamage = dmg end
function ENT:SetDuration(time) self.Duration = time end

function ENT:TakeCustomDamage(dmg, attacker)
    if not SERVER then return end
    self.CurrentHP = self.CurrentHP - dmg
    if self.CurrentHP <= 0 then
        self:Remove()
			 RemoveBookEffect(self.SkeletonOwner, "summoning")

    end
end

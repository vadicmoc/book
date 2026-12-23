if SERVER then
    AddCSLuaFile()
end

SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Frost Nova"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Purpose = "Create a floating ice orb that damages and pulls nearby enemies."
SWEP.Instructions = "LMB - Create a Frost Nova at the aimed point."

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.HoldType = "slam"
SWEP.VElements = {}
SWEP.WElements = {}
SWEP.ViewModelBoneMods = {}

SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true

SWEP.NovaRadius = 800
SWEP.NovaDamage = 12
SWEP.NovaInterval = 1.25
SWEP.NovaDuration = 15
SWEP.NovaHealth = 200
SWEP.NovaPullForce = 180
SWEP.NovaBreakRadius = 150
SWEP.NovaBreakForce = 650

SWEP.Cooldown = 15
SWEP.ManaCost = 12
SWEP.Primary.DefaultClip = 12

local function IsNovaEnemy(ent, owner)
    if not IsValid(ent) or ent == owner then return false end

    if ent:IsPlayer() then
        if not ent:Alive() then return false end

        local ownerTeam = owner:Team()
        local targetTeam = ent:Team()

        -- Sandbox is free-for-all: players on team 0 can damage each other.
        -- In team-based modes, players on the same non-zero team are allies.
        return ownerTeam == 0 or targetTeam == 0 or targetTeam ~= ownerTeam
    end

    if ent.CreepClass ~= nil then
        local creepTeam = tonumber(ent.TeamIdAssign) or 0
        return ent:Health() > 0 and (creepTeam == 0 or creepTeam ~= owner:Team())
    end

    if ent:IsNPC() then
        return ent:Health() > 0
    end

    return false
end

if SERVER then
    local function DealNovaDamage(owner, weapon, target, amount)
        if not IsNovaEnemy(target, owner) then return end

        local dmg = DamageInfo()
        dmg:SetDamage(amount)
        dmg:SetDamageType(DMG_SLASH)
        dmg:SetAttacker(IsValid(owner) and owner or game.GetWorld())
        dmg:SetInflictor(IsValid(weapon) and weapon or (IsValid(owner) and owner or game.GetWorld()))
        dmg:SetDamagePosition(target:WorldSpaceCenter())
        if LOTB_SetDamageType and LOTB_DAMAGE_TYPES then
            LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL)
        end
        target:TakeDamageInfo(dmg)

        if IsValid(target) and AddIceDamage then
            AddIceDamage(target, amount)
        end
    end

    local function NovaBurst(nova)
        if not IsValid(nova) or nova.NovaBurstDone then return end
        nova.NovaBurstDone = true

        local owner = nova.NovaOwner
        local weapon = nova.NovaWeapon
        local origin = nova:GetPos()
        local effect = EffectData()
        effect:SetOrigin(origin)
        effect:SetScale(1.5)
        util.Effect("GlassImpact", effect, true, true)
        util.Effect("cball_explode", effect, true, true)
        nova:EmitSound("physics/glass/glass_impact_bullet4.wav", 85, 75)

        for _, ent in ipairs(ents.FindInSphere(origin, 150)) do
            if not IsNovaEnemy(ent, owner) then continue end

            DealNovaDamage(owner, weapon, ent, 12)
            local direction = (ent:WorldSpaceCenter() - origin):GetNormalized()
            if direction:LengthSqr() == 0 then direction = Vector(0, 0, 1) end
            if ent.SetVelocity then
                ent:SetVelocity(direction * 650 + Vector(0, 0, 180))
            end
        end

        nova:Remove()
    end

    hook.Add("EntityTakeDamage", "LOTB_FrostNova_DamageOrb", function(ent, dmg)
        if not IsValid(ent) or not ent.IsLOTBFrostNova then return end
        if ent.NovaBurstDone then return true end

        ent.NovaHealth = (ent.NovaHealth or 200) - math.max(dmg:GetDamage(), 0)
        if ent.NovaHealth <= 0 then
            NovaBurst(ent)
        end
        return true
    end)

    local function SpawnFrostNova(owner, weapon, position)
        local nova = ents.Create("prop_physics")
        if not IsValid(nova) then return false end

        nova:SetModel("models/props_phx/misc/smallcannonball.mdl")
        nova:SetPos(position)
        nova:SetMaterial("models/shiny")
        nova:SetColor(Color(155, 225, 255, 255))
        nova:SetRenderMode(RENDERMODE_TRANSCOLOR)
        nova:SetModelScale(4.5, 0)
        nova:SetOwner(owner)
        nova:Spawn()
        nova:Activate()

        nova.IsLOTBFrostNova = true
        nova.NovaOwner = owner
        nova.NovaWeapon = weapon
        nova.NovaInterval = IsValid(weapon) and weapon.NovaInterval or 1.25
        nova.NovaHealth = 200
        nova.NovaEndTime = CurTime() + 15
        nova.NovaNextTick = CurTime() + nova.NovaInterval
        nova.NovaBaseZ = position.z
        nova:SetHealth(200)
        nova:SetMaxHealth(200)

        local phys = nova:GetPhysicsObject()
        if IsValid(phys) then
            phys:EnableMotion(false)
            phys:Wake()
        end

        nova:SetCollisionGroup(COLLISION_GROUP_WEAPON)
        nova:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 80, 65)

        local timerName = "LOTB_FrostNova_Think_" .. nova:EntIndex()
        nova:CallOnRemove("LOTB_FrostNova_Timer", function()
            timer.Remove(timerName)
        end)

        timer.Create(timerName, 0.1, 0, function()
            if not IsValid(nova) then
                timer.Remove(timerName)
                return
            end

            local now = CurTime()
            if now >= nova.NovaEndTime then
                nova:Remove()
                return
            end

            local pos = nova:GetPos()
            pos.z = nova.NovaBaseZ + math.sin(now * 2.5) * 8
            nova:SetPos(pos)
            nova:SetAngles(Angle(now * 25 % 360, now * 35 % 360, now * 20 % 360))

            if now < nova.NovaNextTick then return end
            nova.NovaNextTick = now + nova.NovaInterval

            for _, target in ipairs(ents.FindInSphere(nova:GetPos(), 800)) do
                if not IsNovaEnemy(target, nova.NovaOwner) then continue end

                DealNovaDamage(nova.NovaOwner, nova.NovaWeapon, target, 12)
                if not IsValid(target) then continue end

                local pull = nova:GetPos() - target:WorldSpaceCenter()
                pull.z = 0
                if pull:LengthSqr() > 1 and target.SetVelocity then
                    target:SetVelocity(pull:GetNormalized() * 180)
                end
            end
        end)

        return true
    end

    function SWEP:PrimaryAttack()
        local owner = self:GetOwner()
        if not IsValid(owner) or not owner:IsPlayer() or not owner:Alive() or owner.GhostActive then return end
        if CurTime() < (owner.FrostNovaNextUse or 0) then return end

        if owner:GetAmmoCount("book_mana") < 12 then
            owner:EmitSound("buttons/button10.wav", 70, 90)
            self:SetNextPrimaryFire(CurTime() + 0.2)
            return
        end

        local trace = owner:GetEyeTrace()
        if not trace.Hit or trace.HitSky then return end

        local position = trace.HitPos + trace.HitNormal * 28
        if not SpawnFrostNova(owner, self, position) then return end

        owner:RemoveAmmo(12, "book_mana")
        owner.FrostNovaNextUse = CurTime() + 15
        self:SetNextPrimaryFire(CurTime() + 15)
        owner:EmitSound("ambient/levels/citadel/portal_beam_shoot5.wav", 75, 70)
    end
else
    function SWEP:PrimaryAttack()
        self:SetNextPrimaryFire(CurTime() + 15)
    end
end

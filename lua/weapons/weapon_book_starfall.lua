if SERVER then
    AddCSLuaFile()
end

SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Starfall"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Purpose = "Call down a star on every nearby enemy, then strike the nearest enemy with a second star."
SWEP.Instructions = "LMB - Starfall. Each nearby enemy is struck by a star. After 0.5 seconds, another star strikes the nearest enemy."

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

SWEP.StarRadius = 400
SWEP.BaseStarDamage = 30
SWEP.DamagePerTarget = 3
SWEP.SecondStarDelay = 0.5
SWEP.StarFallTime = 0.45

SWEP.Cooldown = 4

SWEP.ManaCost = 8
SWEP.Primary.DefaultClip = 8

local function IsDotaCreep(ent)
    return IsValid(ent) and ent.CreepClass ~= nil
end

local function IsEnemyTarget(ent, owner)
    if not IsValid(ent) or ent == owner then return false end

    if ent:IsPlayer() then
        if not ent:Alive() then return false end

        local ownerTeam = owner:Team()
        local targetTeam = ent:Team()

        -- Sandbox is free-for-all: players on team 0 can damage each other.
        -- In team-based modes, players on the same non-zero team are allies.
        return ownerTeam == 0 or targetTeam == 0 or targetTeam ~= ownerTeam
    end

    if ent:IsNPC() then
        return ent:Health() > 0
    end

    if IsDotaCreep(ent) then
        local creepTeam = tonumber(ent.TeamIdAssign) or 0
        local ownerTeam = owner:Team()
        return ent:Health() > 0 and (creepTeam == 0 or creepTeam ~= ownerTeam)
    end

    return false
end

local function FindStarTargets(owner, radius)
    local targets = {}
    local origin = owner:GetPos()

    for _, ent in ipairs(ents.FindInSphere(origin, radius)) do
        if IsEnemyTarget(ent, owner) then
            targets[#targets + 1] = ent
        end
    end

    return targets
end

local function FindNearestEnemy(owner, radius)
    local nearest
    local nearestDist = radius * radius
    local origin = owner:GetPos()

    for _, ent in ipairs(ents.FindInSphere(origin, radius)) do
        if IsEnemyTarget(ent, owner) then
            local dist = origin:DistToSqr(ent:GetPos())
            if dist < nearestDist then
                nearest = ent
                nearestDist = dist
            end
        end
    end

    return nearest
end

if SERVER then
    local function DealStarDamage(owner, weapon, target, damage)
        if not IsEnemyTarget(target, owner) then return end

        local dmg = DamageInfo()
        dmg:SetDamage(damage)
        dmg:SetDamageType(DMG_ENERGYBEAM)
        if LOTB_SetDamageType and LOTB_DAMAGE_TYPES then
            LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL)
        end
        dmg:SetAttacker(owner)
        dmg:SetInflictor(IsValid(weapon) and weapon or owner)
        dmg:SetDamagePosition(target:WorldSpaceCenter())
        target:TakeDamageInfo(dmg)
    end

    local function SpawnFallingStar(owner, weapon, target, damage)
        if not IsEnemyTarget(target, owner) then return end

        local targetPos = target:WorldSpaceCenter()
        local spawnPos = targetPos + Vector(0, 0, 600)

        -- A glowing flare acts as the falling star; the impact is handled separately
        -- so the strike remains reliable even if the visual prop fails to collide.
        local star = ents.Create("prop_dynamic")
        if IsValid(star) then
            star:SetModel("models/props_junk/flare.mdl")
            star:SetPos(spawnPos)
            star:SetAngles(Angle(90, 0, 0))
            star:SetMaterial("models/shiny")
            star:SetColor(Color(255, 220, 100))
            star:SetRenderMode(RENDERMODE_TRANSALPHA)
            star:Spawn()

            -- Bright golden trail follows each star as it falls.
            util.SpriteTrail(
                star,
                0,
                Color(255, 175, 55),
                true,
                22,
                0,
                0.4,
                1 / 22,
                "trails/laser"
            )

            star:EmitSound("weapons/physcannon/superphys_launch1.wav", 75, math.random(105, 120))
            star:SetMoveType(MOVETYPE_FLY)
            star:SetLocalVelocity(Vector(0, 0, -1350))
            star:Fire("Kill", "", 0.65)
        end

        timer.Simple(weapon.StarFallTime or 0.45, function()
            if not IsValid(owner) or not IsValid(target) then
                if IsValid(star) then star:Remove() end
                return
            end

            local impactPos = target:WorldSpaceCenter()
            local effect = EffectData()
            effect:SetOrigin(impactPos)
            effect:SetScale(1.2)
            util.Effect("cball_explode", effect, true, true)
            util.Effect("ManhackSparks", effect, true, true)

            target:EmitSound("ambient/explosions/explode_4.wav", 85, math.random(115, 130))
            DealStarDamage(owner, weapon, target, damage)

            if IsValid(star) then star:Remove() end
        end)
    end

    function SWEP:PrimaryAttack()
        local owner = self:GetOwner()
        if not IsValid(owner) or not owner:IsPlayer() or not owner:Alive() or owner.GhostActive then return end
        if CurTime() < (owner.BookStarfallNextUse or 0) then return end

        if owner:GetAmmoCount("book_mana") < self.ManaCost then
            owner:EmitSound("buttons/button10.wav", 70, 90)
            self:SetNextPrimaryFire(CurTime() + 0.2)
            return
        end

        local targets = FindStarTargets(owner, self.StarRadius)
        if #targets == 0 then
            owner:EmitSound("buttons/button10.wav", 70, 110)
            self:SetNextPrimaryFire(CurTime() + 0.2)
            return
        end

        owner:RemoveAmmo(self.ManaCost, "book_mana")
        owner.BookStarfallNextUse = CurTime() + self.Cooldown
        self:SetNextPrimaryFire(CurTime() + self.Cooldown)
        ApplyBookEffect(owner, "starfall_cooldown", "Starfall Cooldown", self.Cooldown, Color(255, 190, 70))
        timer.Simple(self.Cooldown, function()
            if IsValid(owner) then
                RemoveBookEffect(owner, "starfall_cooldown")
            end
        end)
        owner:EmitSound("ambient/levels/citadel/portal_beam_shoot5.wav", 75, 115)

        -- Damage is calculated once from the number of enemies present at cast time.
        -- Every first star and the delayed second star uses this exact same value.
        local starDamage = self.BaseStarDamage + self.DamagePerTarget * #targets

        for _, target in ipairs(targets) do
            SpawnFallingStar(owner, self, target, starDamage)
        end

        timer.Simple(self.SecondStarDelay, function()
            if not IsValid(owner) then return end

            local nearest = FindNearestEnemy(owner, self.StarRadius)
            if IsValid(nearest) then
                SpawnFallingStar(owner, self, nearest, starDamage)
            end
        end)
    end
else
    function SWEP:PrimaryAttack()
        self:SetNextPrimaryFire(CurTime() + (self.Cooldown or 4))
    end
end

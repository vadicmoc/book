if SERVER then
    AddCSLuaFile()
end

SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Starfall"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Combat"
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
SWEP.HoldType = "slam"
SWEP.ViewModelFOV = 65
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(25.868, -21.557, 0) },
	["ValveBiped.Bip01_L_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-25.868, -25.868, -40.958) },
	["ValveBiped.Bip01_L_Finger11"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 51.737, 0) },
	["ValveBiped.Bip01_L_Finger12"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -38.802, 0) },
	["ValveBiped.Bip01_L_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-19.401, 10.778, -19.401) },
	["ValveBiped.Bip01_L_Finger21"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 60.359, 0) },
	["ValveBiped.Bip01_L_Finger22"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 10.778, 0) },
	["ValveBiped.Bip01_L_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-10.778, 23.713, 0) },
	["ValveBiped.Bip01_L_Finger31"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 58.204, 0) },
	["ValveBiped.Bip01_L_Finger32"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 12.934, 0) },
	["ValveBiped.Bip01_L_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 30.18, 0) },
	["ValveBiped.Bip01_L_Finger41"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 101.317, 0) },
	["ValveBiped.Bip01_L_Finger42"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 6.467, 0) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 2.156, -8.623) },
	["ValveBiped.Bip01_R_Finger01"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(28.024, -25.868, 0) },
	["ValveBiped.Bip01_R_Finger02"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-21.557, 47.425, 0) },
	["ValveBiped.Bip01_R_Finger11"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 8.623, 0) },
	["ValveBiped.Bip01_R_Finger12"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 12.934, 0) },
	["ValveBiped.Bip01_R_Finger21"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 21.557, 0) },
	["ValveBiped.Bip01_R_Finger22"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 19.401, 0) },
	["ValveBiped.Bip01_R_Finger32"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 45.269, 0) },
	["ValveBiped.Bip01_R_Finger41"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 51.737, 0) },
	["ValveBiped.Bip01_R_Finger42"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 45.269, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.08, 0, -0.04)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name1451"] = { type = "Model", model = "models/balloons/balloon_star.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(1.287, -1.088, 0.646), angle = Angle(90, 15.849, 0), size = Vector(0.01, 0.05, 0.05), color = Color(255, 192, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1451+"] = { type = "Model", model = "models/balloons/balloon_star.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 1.006, 0.646), angle = Angle(90, 15.849, 0), size = Vector(0.01, 0.05, 0.05), color = Color(255, 192, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1451++"] = { type = "Model", model = "models/balloons/balloon_star.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-1.006, -1.006, 0.646), angle = Angle(90, 15.849, 0), size = Vector(0.01, 0.05, 0.05), color = Color(255, 192, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1451+++"] = { type = "Model", model = "models/balloons/balloon_star.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(2.013, 1.006, 0.646), angle = Angle(90, 15.849, 0), size = Vector(0.01, 0.05, 0.05), color = Color(255, 192, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(3.559, 1.988, -1.174), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name1451"] = { type = "Model", model = "models/balloons/balloon_star.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(1.287, -1.088, 0.646), angle = Angle(90, 15.849, 0), size = Vector(0.01, 0.05, 0.05), color = Color(255, 192, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1451+"] = { type = "Model", model = "models/balloons/balloon_star.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 1.006, 0.646), angle = Angle(90, 15.849, 0), size = Vector(0.01, 0.05, 0.05), color = Color(255, 192, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1451++"] = { type = "Model", model = "models/balloons/balloon_star.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.006, -1.006, 0.646), angle = Angle(90, 15.849, 0), size = Vector(0.01, 0.05, 0.05), color = Color(255, 192, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1451+++"] = { type = "Model", model = "models/balloons/balloon_star.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(2.013, 1.006, 0.646), angle = Angle(90, 15.849, 0), size = Vector(0.01, 0.05, 0.05), color = Color(255, 192, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}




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
            star:SetModel("models/balloons/balloon_star.mdl")
            star:SetPos(spawnPos)
            star:SetAngles(Angle(90, 0, 0))
            star:SetMaterial("models/shiny")
            star:SetColor(Color(255, 215, 0))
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

            target:EmitSound("weapons/light_bolt_0" .. math.random(1, 4) .. ".ogg", 85, math.random(115, 130))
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

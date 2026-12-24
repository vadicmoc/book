-- weapon_book_firestaff.lua
if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
    util.AddNetworkString("FireStaff_PyroblastFX")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Tri-Solar' Fire Staff"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Ranged"

local function IsValidTarget(ent, self)
    if not IsValid(ent) then return false end
    if ent == self:GetOwner() then return false end
    if ent:IsWorld() then return false end

    if ent:IsPlayer() then return ent:Alive() end

    if ent:IsNPC() or (ent.IsNextBot and ent:IsNextBot()) then
        return not (ent.Health and ent:Health() <= 0)
    end

    if ent.TeamIdAssign ~= nil or (ent.GetTeamId and ent:GetTeamId()) then
        return not (ent.Health and ent:Health() <= 0)
    end

    if ent.Health and ent:Health() > 0 then
        return true
    end

    return false
end


SWEP.HoldType = "melee2"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 18.305, 0) },
	["ValveBiped.Bip01_L_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 28.475, 0) },
	["ValveBiped.Bip01_L_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 32.542, 0) },
	["ValveBiped.Bip01_L_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 8.136, 0) },
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(-8.814, -6.78, 0), angle = Angle(14.237, -8.136, -38.644) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 2.712, 0), angle = Angle(0, -6.467, -2.034) },
	["ValveBiped.Bip01_L_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, -13.559, 0), angle = Angle(0, 32.542, 2.034) },
	["ValveBiped.Bip01_R_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(12.203, -23.713, 56.949) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(2.373, 7.797, 0), angle = Angle(2.034, 26.441, 97.627) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -4.068, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(-1.68, 0, 0.72)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["151element_name"] = { type = "Sprite", sprite = "decals/burn03", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 0), size = { x = 50, y = 50 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["151element_name++"] = { type = "Sprite", sprite = "effects/glowball", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 0), size = { x = 50, y = 50 }, color = Color(255, 252, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["151element_name+++"] = { type = "Sprite", sprite = "decals/burn03", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 0), size = { x = 50, y = 50 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(-1.409, 4.396, 5.2), angle = Angle(36.901, -1.739, 10.666), size = Vector(2, 0.9, 6), color = Color(255, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/potato", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-5.243, -14.759, -40.917), angle = Angle(-36.565, -39.366, 12.784), size = Vector(2, 1, 3), color = Color(255, 162, 162, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/potato", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-9.875, 1.636, -57.145), angle = Angle(135.849, 167.547, 99.623), size = Vector(2, 1, 3), color = Color(218, 109, 109, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/potato", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-7.531, 1.842, -44.099), angle = Angle(135.849, 180, 0), size = Vector(3.01, 3.01, 3.01), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shadertest/shader4", skin = 0, bodygroup = {} },
	["element_name11+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-7.531, 1.842, -44.099), angle = Angle(135.849, 180, 0), size = Vector(3, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/effects/splode1_sheet", skin = 0, bodygroup = {} },
	["element_name11++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-7.531, 1.842, -44.099), angle = Angle(135.849, 180, 0), size = Vector(3, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/effects/splode_sheet", skin = 0, bodygroup = {} },
	["element_name11+++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-7.531, 1.842, -44.099), angle = Angle(135.849, 180, 0), size = Vector(3, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/effects/splode_sheet", skin = 0, bodygroup = {} },
	["element_name11++++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-7.531, 1.842, -44.099), angle = Angle(135.849, 180, 0), size = Vector(3, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/effects/splode1_sheet", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["151element_name"] = { type = "Sprite", sprite = "decals/burn03", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 0), size = { x = 50, y = 50 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["151element_name++"] = { type = "Sprite", sprite = "effects/glowball", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 0), size = { x = 50, y = 50 }, color = Color(255, 252, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["151element_name+++"] = { type = "Sprite", sprite = "decals/burn03", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 0), size = { x = 50, y = 50 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.953, 2.757, -10.382), angle = Angle(10.806, 1.134, -9.707), size = Vector(2, 1, 6), color = Color(255, 138, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/potato", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-5.243, -14.759, -40.917), angle = Angle(-36.565, -39.366, 12.784), size = Vector(2, 1, 3), color = Color(255, 162, 162, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/potato", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-9.875, 1.636, -57.145), angle = Angle(135.849, 167.547, 99.623), size = Vector(2, 1, 3), color = Color(218, 109, 109, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/potato", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-7.531, 1.842, -44.099), angle = Angle(135.849, 180, 0), size = Vector(3.01, 3.01, 3.01), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shadertest/shader4", skin = 0, bodygroup = {} },
	["element_name11+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-7.531, 1.842, -44.099), angle = Angle(135.849, 180, 0), size = Vector(3, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/effects/splode1_sheet", skin = 0, bodygroup = {} },
	["element_name11++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-7.531, 1.842, -44.099), angle = Angle(135.849, 180, 0), size = Vector(3, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/effects/splode_sheet", skin = 0, bodygroup = {} },
	["element_name11+++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-7.531, 1.842, -44.099), angle = Angle(135.849, 180, 0), size = Vector(3, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/effects/splode_sheet", skin = 0, bodygroup = {} },
	["element_name11++++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-7.531, 1.842, -44.099), angle = Angle(135.849, 180, 0), size = Vector(3, 3, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/effects/splode1_sheet", skin = 0, bodygroup = {} }
}



SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Purpose = "Staff of fire magic. Conjures various flame spells."
SWEP.Instructions = "LMB - Shove; RMB - Use Selected Spell; Hold R - Spell Selection"

SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "book_mana"
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1

SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"

SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true

SWEP.Damage = 18
SWEP.Range = 85
SWEP.Angle = math.cos(math.rad(45))
SWEP.PushForce = 650

SWEP.Abilities = {
    "Fireball",
    "Flame Guard",
    "Pyroblast",
    "Flamestrike",
    "Crushing Meteor"
}

SWEP.AbilityCooldowns = {
    ["Fireball"] = 0,
    ["Flame Guard"] = 12,
    ["Pyroblast"] = 12,
    ["Flamestrike"] = 6,
    ["Crushing Meteor"] = 15
}

SWEP.ManaCost = {
    ["Fireball"] = 2,
    ["Flame Guard"] = 5,
    ["Pyroblast"] = 3,
    ["Flamestrike"] = 6,
    ["Crushing Meteor"] = 9
}

SWEP.SelectedAbility = 1
SWEP.NextAbilityUse = {}
SWEP.FireMenuFrame = nil
SWEP.FireMenuAlpha = 0
SWEP.FireMenuTargetAlpha = 0
SWEP.FireMenuOpen = false

-- =========================================================
-- ДЫМОВЫЕ ПАРТИКЛИ (замена всем огненным эффектам)
-- =========================================================
-- =========================================================
-- ДЫМ ЧЕРЕЗ env_smokestack (материал particle/particle_smokegrenade)
-- =========================================================
local SMOKE_MAT = "particle/particle_smokegrenade"

-- color: Color(r,g,b) — оранжевый/красный/серый
local function SpawnSmoke(pos, duration, size, color, rate, alpha)
    if CLIENT then return end
    if not pos then return end
    duration = math.max(duration or 2, 0.5)
    size     = size or 80
    rate     = rate or 15
    color    = color or Color(200, 200, 200)
    alpha    = alpha or 100  -- 0 = полностью прозрачный, 255 = плотный

    local smoke = ents.Create("env_smokestack")
    if not IsValid(smoke) then return end
    smoke:SetPos(pos)
    smoke:SetKeyValue("InitialState", "1")
    smoke:SetKeyValue("WindAngle", "0 0 0")
    smoke:SetKeyValue("WindSpeed", "0")
    smoke:SetKeyValue("SmokeMaterial", SMOKE_MAT)
    smoke:SetKeyValue("BaseSpread", tostring(math.floor(size * 0.6)))
    smoke:SetKeyValue("SpreadSpeed", "10")
    smoke:SetKeyValue("Speed", "15")
    smoke:SetKeyValue("StartSize", tostring(size))
    smoke:SetKeyValue("EndSize", tostring(size))
    smoke:SetKeyValue("Rate", tostring(rate))
    smoke:SetKeyValue("JetLength", tostring(math.floor(size * 0.5)))
    smoke:SetKeyValue("RenderColor", string.format("%d %d %d", color.r, color.g, color.b))
    smoke:SetKeyValue("renderamt", tostring(alpha))  -- прозрачность
    smoke:Spawn()
    smoke:Activate()

    timer.Simple(duration, function()
        if IsValid(smoke) then smoke:Remove() end
    end)

    return smoke
end
-- Дым, привязанный к энтити
local function AttachSmokeToEntity(ent, duration, size, color)
    if not IsValid(ent) then return end
    if CLIENT then return end

    local smoke = SpawnSmoke(ent:WorldSpaceCenter(), duration, size or 80, color or Color(200, 200, 200), 20)
    if IsValid(smoke) then
        smoke:SetParent(ent)
    end
end

-- Взрыв дыма (несколько коротких эмиттеров)
local function SmokeBurst(pos, scale)
    if CLIENT then return end
    if not pos then return end
    scale = scale or 1

    -- было: 40 rate, 140 size; стало: 15 rate, 70 size, alpha 100
    SpawnSmoke(pos,                      1.5, 70 * scale,  Color(255, 140, 60), 15, 100)
    SpawnSmoke(pos + Vector(0, 0, 15),   1.2, 55 * scale,  Color(255, 60, 30),  12, 90)
    SpawnSmoke(pos + Vector(0, 0, -10),  1.2, 55 * scale,  Color(150, 150, 150), 10, 80)

    net.Start("FireStaff_SmokeLight")
        net.WriteVector(pos)
        net.WriteFloat(1.5)
    net.Broadcast()
end

local function OrangeLight(pos, size, bright)
    if not CLIENT then return end
    local dl = DynamicLight(math.random(1, 1000000))
    if dl then
        dl.pos = pos
        dl.r = 255
        dl.g = 120
        dl.b = 40
        dl.brightness = bright or 4
        dl.Decay = 800
        dl.Size = size or 250
        dl.DieTime = CurTime() + 0.3
    end
end

local function RedLight(pos, size, bright)
    if not CLIENT then return end
    local dl = DynamicLight(math.random(1, 1000000))
    if dl then
        dl.pos = pos
        dl.r = 255
        dl.g = 40
        dl.b = 20
        dl.brightness = bright or 4
        dl.Decay = 800
        dl.Size = size or 250
        dl.DieTime = CurTime() + 0.3
    end
end


-- ===== LMB: ТОЛЧОК =====
function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self:SetNextPrimaryFire(CurTime() + 1.2)
    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_MISSCENTER)
    self.Idle = 0
    self.IdleTimer = CurTime() + ply:GetViewModel():SequenceDuration()
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 75, 60)
    ply:ViewPunch(Angle(math.Rand(-15,15), math.Rand(-15,15), math.Rand(-15,15)))

    if SERVER then self:DoLightAttack() end
end

function SWEP:DoLightAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    local pos = ply:GetShootPos()
    local forward = ply:GetAimVector()

for _, ent in ipairs(ents.FindInSphere(pos + forward * 50, self.Range)) do
    if not IsValidTarget(ent, self) then continue end
    local dir = (ent:WorldSpaceCenter() - pos):GetNormalized()
    if dir:Dot(forward) < self.Angle then continue end

    local dmg = DamageInfo()
    dmg:SetDamage(self.Damage)
    dmg:SetAttacker(ply)
    dmg:SetInflictor(self)
    dmg:SetDamageType(DMG_CLUB)
    if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
    dmg:SetDamageForce(dir * self.PushForce)
    ent:TakeDamageInfo(dmg)

    -- Пуш только для тех, у кого есть физика / это игрок/NPC/nextbot
    if ent:IsPlayer() or ent:IsNPC() or (ent.IsNextBot and ent:IsNextBot()) then
        ent:SetVelocity(dir * self.PushForce)
    else
        local phys = ent:GetPhysicsObject()
        if IsValid(phys) then
            phys:ApplyForceCenter(dir * self.PushForce * 10)
        end
    end
    ent:EmitSound("physics/body/body_medium_impact_soft"..math.random(1,5)..".wav")
end
end

-- ===== RMB: КАСТ =====
SWEP.FireballInterval = 0.7

function SWEP:FireFireballShot(ply)
    if not SERVER or not IsValid(ply) or not ply:Alive() then return false end
    if ply:GetAmmoCount("book_mana") < 2 then return false end

    local ent = ents.Create("fire_fireball")
    if not IsValid(ent) then return false end

    ply:RemoveAmmo(2, "book_mana")
    ent.Dir = ply:GetAimVector():GetNormalized()
    ent:SetPos(ply:GetShootPos() + ent.Dir * 20)
    ent:SetAngles(ent.Dir:Angle())
    ent:SetOwner(ply)
    ent:Spawn()

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
    ply:EmitSound("weapons/deathknight_deathpactcaster.ogg", 100, 110)
    ply:ViewPunch(Angle(math.Rand(-2, 2), math.Rand(-2, 2), math.Rand(-2, 2)))
    return true
end

function SWEP:SecondaryAttack()
    if not IsFirstTimePredicted() then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local ability = self.Abilities[self.SelectedAbility]
    if SERVER and ability == "Fireball" then
        self.FireballChanneling = true
        self.NextFireballShot = CurTime()
    elseif SERVER then
        self:UseAbility(ability)
    end

    self:SetNextSecondaryFire(CurTime() + 0.1)
end

function SWEP:CanUseAbility(name)
    local ply = self:GetOwner()
    if not IsValid(ply) then return false end

    self.NextAbilityUse[name] = self.NextAbilityUse[name] or 0
    if CurTime() < self.NextAbilityUse[name] then return false end

    local cost = self.ManaCost[name] or 0
    if cost > 0 and ply:GetAmmoCount("book_mana") < cost then
        ply:PrintMessage(HUD_PRINTCENTER, "Not enough mana!")
        return false
    end
    return true
end

function SWEP:ConsumeMana(name)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    local cost = self.ManaCost[name] or 0
    if cost > 0 then ply:RemoveAmmo(cost, "book_mana") end
    self.NextAbilityUse[name] = CurTime() + (self.AbilityCooldowns[name] or 1)
end

function SWEP:UseAbility(name)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if not self:CanUseAbility(name) then return end

    self:ConsumeMana(name)

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
    self.Idle = 0
    self.IdleTimer = CurTime() + ply:GetViewModel():SequenceDuration()

    if name == "Fireball" then
        -- Fireball is now cast continuously while RMB is held.

    elseif name == "Flame Guard" then
        if SERVER then
            ply.FireGuardUntil = CurTime() + 8
            ApplyBookEffect(ply, "fire2", "Flame Guard", 8, Color(255,120,60,255))
            timer.Simple(8, function()
                if IsValid(ply) then RemoveBookEffect(ply, "fire2") end
            end)
        end
        ply:EmitSound("weapons/deathknight_bloodstrike3.ogg", 100, 90)
        ApplyBookEffect(ply, "fire2c", "Flame Guard Cooldown", 12, Color(255,140,80,255))
        timer.Simple(12, function()
            if IsValid(ply) then RemoveBookEffect(ply, "fire2c") end
        end)

    elseif name == "Pyroblast" then
        if SERVER then
            ply:SetMoveType(MOVETYPE_NONE)
            ply:SetAnimation(PLAYER_ATTACK1)
            ApplyBookEffect(ply, "fire3", "Pyroblast Charging", 1, Color(255,90,40,255))
            net.Start("FireStaff_PyroblastFX")
                net.WriteUInt(0, 2)
                net.WriteEntity(ply)
                net.WriteVector(ply:GetPos() + Vector(0, 0, 40))
            net.Broadcast()

            timer.Simple(1, function()
                if not IsValid(ply) then return end
                ply:SetMoveType(MOVETYPE_WALK)
                RemoveBookEffect(ply, "fire3")

                local blastPos = ply:GetPos() + Vector(0, 0, 40)
                net.Start("FireStaff_PyroblastFX")
                    net.WriteUInt(1, 2)
                    net.WriteEntity(ply)
                    net.WriteVector(blastPos)
                net.Broadcast()
                SmokeBurst(blastPos, 3)

for _, ent in ipairs(ents.FindInSphere(ply:GetPos(), 350)) do
    if not IsValidTarget(ent, self) then continue end

    local dir = (ent:WorldSpaceCenter() - ply:GetPos()):GetNormalized()
    local dmg = DamageInfo()
    dmg:SetDamage(12)
    dmg:SetAttacker(ply)
    dmg:SetInflictor(self)
    dmg:SetDamageType(DMG_BURN)
    if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
    dmg:SetDamageForce(dir * 900)
    ent:TakeDamageInfo(dmg)

    if ent:IsPlayer() or ent:IsNPC() or (ent.IsNextBot and ent:IsNextBot()) then
        ent:SetVelocity(dir * 900)
        if LOTB_MarkMagicalBurn then LOTB_MarkMagicalBurn(ent, 3) end
        ent:Ignite(3, 0)  -- Ignite работает только на игроках/NPC/nextbot
    else
        local phys = ent:GetPhysicsObject()
        if IsValid(phys) then
            phys:ApplyForceCenter(dir * 900 * 10)
        end
        -- для деревьев/построек Ignite не сработает, но урон пройдёт
    end

    AttachSmokeToEntity(ent, 3, 1)
    ent:EmitSound("ambient/fire/ignite.wav", 75, 120)
end

                ply:EmitSound("ambient/explosions/explode_4.wav", 100, 90)
            end)
        end
        ApplyBookEffect(ply, "fire3c", "Pyroblast Cooldown", 12, Color(255,110,50,255))
        timer.Simple(12, function()
            if IsValid(ply) then RemoveBookEffect(ply, "fire3c") end
        end)

    elseif name == "Flamestrike" then
        if SERVER then
            local tr = ply:GetEyeTrace()
            local hitPos = tr.HitPos
            ApplyBookEffect(ply, "fire4", "Flamestrike Incoming", 1, Color(255,140,70,255))

            timer.Simple(1, function()
                if not IsValid(ply) then return end
                RemoveBookEffect(ply, "fire4")

                SmokeBurst(hitPos + Vector(0, 0, 20), 2.5)
                SpawnSmoke(hitPos, 2, 160, Color(255, 90, 30), 50)

                local duration = 2
                local interval = 0.25
                local ticks = math.floor(duration / interval)

                for i = 1, ticks do
                    timer.Simple(i * interval, function()
                        if not IsValid(ply) then return end
                        SmokeBurst(hitPos + Vector(0, 0, 10), 1.2)
for _, ent in ipairs(ents.FindInSphere(hitPos, 50)) do
    if not IsValidTarget(ent, self) then continue end

    local dmg = DamageInfo()
    dmg:SetDamage(10)
    dmg:SetAttacker(ply)
    dmg:SetInflictor(self)
    dmg:SetDamageType(DMG_BURN)
    if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
    ent:TakeDamageInfo(dmg)

    if ent:IsPlayer() or ent:IsNPC() or (ent.IsNextBot and ent:IsNextBot()) then
        if LOTB_MarkMagicalBurn then LOTB_MarkMagicalBurn(ent, 1) end
        ent:Ignite(1, 0)
    end
end
				 end)
                end
                ply:EmitSound("ambient/fire/fireball_loop.wav", 100, 100)
            end)
        end
        ApplyBookEffect(ply, "fire4c", "Flamestrike Cooldown", 6, Color(255,130,60,255))
        timer.Simple(6, function()
            if IsValid(ply) then RemoveBookEffect(ply, "fire4c") end
        end)

    elseif name == "Crushing Meteor" then
        if SERVER then
            local tr = ply:GetEyeTrace()
            local targetPos = tr.HitPos

            if tr.HitSky or targetPos == vector_origin then
                local down = util.TraceLine({
                    start  = tr.HitPos,
                    endpos = tr.HitPos - Vector(0, 0, 2000),
                    filter = ply,
                    mask   = MASK_SOLID_BRUSHONLY,
                })
                targetPos = down.HitPos
            end

            local meteor = ents.Create("fire_meteor")
            if not IsValid(meteor) then return end

            meteor.TargetPos = targetPos
            meteor:SetPos(targetPos + Vector(0, 0, 600))
            meteor:SetAngles(Angle(0, 0, 0))
            meteor:SetOwner(ply)
            meteor:Spawn()

            ply:EmitSound("weapons/dkw.ogg", 100, 90)
        end
        ApplyBookEffect(ply, "fire5", "Crushing Meteor Cooldown", 15, Color(255,100,40,255))
        timer.Simple(15, function()
            if IsValid(ply) then RemoveBookEffect(ply, "fire5") end
        end)
    end
end

-- ===== THINK =====
function SWEP:Think()
    local ply = self:GetOwner()

    if SERVER and self.FireballChanneling then
        if not IsValid(ply) or not ply:Alive() or ply:GetActiveWeapon() ~= self
            or self.Abilities[self.SelectedAbility] ~= "Fireball"
            or not ply:KeyDown(IN_ATTACK2) then
            self.FireballChanneling = false
        elseif CurTime() >= (self.NextFireballShot or 0) then
            if self:FireFireballShot(ply) then
                self.NextFireballShot = CurTime() + self.FireballInterval
            else
                self.FireballChanneling = false
            end
        end
    end

    if CLIENT and IsValid(ply) and ply.FireGuardUntil and ply.FireGuardUntil > CurTime() then
        local dlight = DynamicLight(ply:EntIndex())
        if dlight then
            dlight.pos = ply:GetPos() + Vector(0, 0, 50)
            dlight.r = 255
            dlight.g = 120
            dlight.b = 40
            dlight.brightness = 3
            dlight.Decay = 600
            dlight.Size = 250
            dlight.DieTime = CurTime() + 0.2
        end
        if math.random() < 0.3 then
if math.random() < 0.15 then
    SpawnSmoke(ply:GetPos() + Vector(math.Rand(-25,25), math.Rand(-25,25), math.Rand(0,70)),
        0.6, 60, Color(255, 140, 60), 15)
end
	 end
    end

    if self.IdleTimer <= CurTime() then
        if self.Idle == 0 then self.Idle = 1 end
        if SERVER and self.Idle == 1 then
            self.Weapon:SendWeaponAnim(ACT_VM_IDLE)
        end
        self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    end
end

-- ===== FLAME GUARD =====
if SERVER then
    hook.Add("EntityTakeDamage", "FireStaff_FlameGuard", function(target, dmg)
        if not target:IsPlayer() then return end
        if not target.FireGuardUntil or target.FireGuardUntil < CurTime() then return end

        local attacker = dmg:GetAttacker()
        if not IsValid(attacker) or attacker == target then return end

        if math.random() < 0.33 then
            dmg:SetDamage(0)
            target:EmitSound("ambient/fire/ignite.wav", 75, 120)
        else
            if attacker:IsPlayer() or attacker:IsNPC() then
                local burn = DamageInfo()
                burn:SetDamage(5)
                burn:SetAttacker(target)
                burn:SetInflictor(target)
                burn:SetDamageType(DMG_BURN)
                attacker:TakeDamageInfo(burn)
                if LOTB_MarkMagicalBurn then LOTB_MarkMagicalBurn(attacker, 1) end
                attacker:Ignite(1, 0)
            end
        end
    end)
end

-- ===== PYROBLAST VISUAL EFFECTS (CLIENT) =====
if CLIENT then
    local activePyroblast = {}
    local fireMat = Material("sprites/fire1")
    local glowMat = Material("sprites/light_glow02_add")

    net.Receive("FireStaff_PyroblastFX", function()
        local event = net.ReadUInt(2)
        local owner = net.ReadEntity()
        local pos = net.ReadVector()

        if event == 0 then
            if IsValid(owner) then
                activePyroblast[owner] = {NextParticle = 0}
            end
            return
        end

        activePyroblast[owner] = nil

        local emitter = ParticleEmitter(pos)
        if not emitter then return end

        for i = 1, 110 do
            local angle = math.Rand(0, math.pi * 2)
            local radius = math.Rand(8, 55)
            local spawnPos = pos + Vector(math.cos(angle) * radius, math.sin(angle) * radius, math.Rand(-12, 45))
            local particle = emitter:Add(i % 3 == 0 and "particle/particle_smokegrenade" or "effects/fire_cloud1", spawnPos)
            if particle then
                local direction = Vector(math.cos(angle), math.sin(angle), math.Rand(-0.15, 1.1)):GetNormalized()
                particle:SetVelocity(direction * math.Rand(180, 650) + Vector(0, 0, math.Rand(80, 260)))
                particle:SetDieTime(math.Rand(0.55, 1.25))
                particle:SetStartAlpha(math.Rand(210, 255))
                particle:SetEndAlpha(0)
                particle:SetStartSize(math.Rand(35, 85))
                particle:SetEndSize(math.Rand(100, 180))
                particle:SetRoll(math.Rand(0, 360))
                particle:SetRollDelta(math.Rand(-3, 3))
                particle:SetColor(math.random(255, 255), math.random(75, 155), math.random(15, 45))
                particle:SetAirResistance(180)
                particle:SetGravity(Vector(0, 0, -180))
            end
        end

        for i = 1, 55 do
            local angle = math.Rand(0, math.pi * 2)
            local direction = Vector(math.cos(angle), math.sin(angle), math.Rand(-0.35, 1.25)):GetNormalized()
            local particle = emitter:Add("effects/yellowflare", pos + Vector(0, 0, 12))
            if particle then
                particle:SetVelocity(direction * math.Rand(350, 950))
                particle:SetDieTime(math.Rand(0.25, 0.7))
                particle:SetStartAlpha(255)
                particle:SetEndAlpha(0)
                particle:SetStartSize(math.Rand(5, 12))
                particle:SetEndSize(0)
                particle:SetColor(255, math.random(110, 210), 45)
                particle:SetGravity(Vector(0, 0, -450))
                particle:SetAirResistance(80)
            end
        end

        emitter:Finish()

        local dlight = DynamicLight(IsValid(owner) and owner:EntIndex() or 0)
        if dlight then
            dlight.pos = pos
            dlight.r = 255
            dlight.g = 105
            dlight.b = 25
            dlight.brightness = 8
            dlight.Decay = 1800
            dlight.Size = 650
            dlight.DieTime = CurTime() + 0.45
        end

        util.ScreenShake(pos, 8, 180, 0.55, 700)
    end)

    hook.Add("Think", "FireStaff_PyroblastChargeFX", function()
        local now = CurTime()
        for owner, data in pairs(activePyroblast) do
            if not IsValid(owner) or not owner:Alive() then
                activePyroblast[owner] = nil
                continue
            end

            if now < data.NextParticle then continue end
            data.NextParticle = now + 0.025

            local center = owner:WorldSpaceCenter()
            local emitter = ParticleEmitter(center)
            if not emitter then continue end

            for i = 1, 4 do
                local angle = math.Rand(0, math.pi * 2)
                local radius = math.Rand(95, 175)
                local spawnPos = center + Vector(math.cos(angle) * radius, math.sin(angle) * radius, math.Rand(-20, 85))
                local particle = emitter:Add(i % 2 == 0 and "effects/yellowflare" or "sprites/light_glow02_add", spawnPos)
                if particle then
                    local toCenter = center - spawnPos
                    particle:SetVelocity(toCenter * math.Rand(1.8, 2.8) + Vector(0, 0, math.Rand(35, 90)))
                    particle:SetDieTime(math.Rand(0.35, 0.65))
                    particle:SetStartAlpha(math.Rand(190, 255))
                    particle:SetEndAlpha(0)
                    particle:SetStartSize(math.Rand(14, 26))
                    particle:SetEndSize(math.Rand(2, 8))
                    particle:SetColor(255, math.random(85, 165), 25)
                    particle:SetRoll(math.Rand(0, 360))
                    particle:SetRollDelta(math.Rand(-5, 5))
                    particle:SetAirResistance(35)
                end
            end

            emitter:Finish()

            local dlight = DynamicLight(owner:EntIndex())
            if dlight then
                dlight.pos = center
                dlight.r = 255
                dlight.g = 85
                dlight.b = 15
                dlight.brightness = 2.5
                dlight.Decay = 700
                dlight.Size = 210
                dlight.DieTime = now + 0.08
            end
        end
    end)
end

-- ===== РАДИАЛЬНОЕ МЕНЮ (CLIENT) =====
if CLIENT then
    surface.CreateFont("FireStaff_HUD", {
        font = "Trebuchet24",
        size = 28,
        weight = 800,
        antialias = true
    })

    local function InAngleRange(a, start, endang)
        a = (a + 360) % 360
        start = (start + 360) % 360
        endang = (endang + 360) % 360
        if start < endang then return a >= start and a <= endang
        else return a >= start or a <= endang end
    end

    local function GenerateArc(cx, cy, radius, startAng, endAng)
        local poly = { {x = cx, y = cy} }
        for a = startAng, endAng, 2 do
            local rad = math.rad(a)
            table.insert(poly, {
                x = cx + math.cos(rad) * radius,
                y = cy + math.sin(rad) * radius
            })
        end
        return poly
    end

    net.Receive("FireStaff_Menu", function()
        local ply = LocalPlayer()
        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) then return end
        if IsValid(wep.FireMenuFrame) then return end

        local frame = vgui.Create("DFrame")
        wep.FireMenuFrame = frame
        frame:SetSize(ScrW(), ScrH())
        frame:SetPos(0, 0)
        frame:SetTitle("")
        frame:ShowCloseButton(false)
        frame:SetDraggable(false)
        frame:MakePopup()
        frame:SetAlpha(0)

        local centerX, centerY = ScrW() / 2, ScrH() / 2 + 100
        local radius = 400

        frame.Paint = function(_, w, h)
            local alpha = wep.FireMenuAlpha or 0
            draw.RoundedBox(0, 0, 0, w, h, Color(0, 0, 0, alpha * 0.6))

            local mx, my = gui.MousePos()
            local ang = math.deg(math.atan2(my - centerY, mx - centerX))
            ang = (ang + 360) % 360

            local count = #wep.Abilities
            local step = 180 / count
            local startBase = 180

            for i, name in ipairs(wep.Abilities) do
                local startAng = startBase + (i - 1) * step
                local endAng = startAng + step
                local hovered = InAngleRange(ang, startAng, endAng)
                local poly = GenerateArc(centerX, centerY, radius, startAng, endAng)

                surface.SetDrawColor(Color(40, 40, 40, math.max(alpha * 0.13, 2)))
                draw.NoTexture()
                surface.DrawPoly(poly)

                if hovered then
                    surface.SetDrawColor(255, 120, 40, alpha * 0.35)
                    surface.DrawPoly(poly)
                    surface.SetDrawColor(255, 160, 80, alpha * 0.25)
                    surface.DrawPoly(poly)
                end

                local midAng = math.rad(startBase + (i - 1) * step + step * 0.5)
                local tx = centerX + math.cos(midAng) * (radius * 0.6)
                local ty = centerY + math.sin(midAng) * (radius * 0.6)
                draw.SimpleText(name, "DermaDefault", tx, ty,
                    Color(255, 255, 255, alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
        end

        frame.OnMousePressed = function(self)
            local mx, my = gui.MousePos()
            local ang = math.deg(math.atan2(my - centerY, mx - centerX))
            ang = (ang + 360) % 360

            local count = #wep.Abilities
            local step = 180 / count
            local startBase = 180

            for i = 1, count do
                local startAng = startBase + (i - 1) * step
                local endAng = startAng + step
                if InAngleRange(ang, startAng, endAng) then
                    net.Start("FireStaff_Select")
                    net.WriteEntity(wep)
                    net.WriteUInt(i, 8)
                    net.SendToServer()
                    self:Remove()
                    break
                end
            end
        end
    end)

    hook.Add("Think", "FireStaff_ReloadHoldMenu", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end
        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_firestaff" then return end

        wep.FireMenuFrame = wep.FireMenuFrame or nil
        wep.FireMenuAlpha = wep.FireMenuAlpha or 0
        wep.FireMenuTargetAlpha = wep.FireMenuTargetAlpha or 0
        wep.FireMenuOpen = wep.FireMenuOpen or false

        local holding = ply:KeyDown(IN_RELOAD)
        if holding then
            if not wep.FireMenuOpen then
                wep.FireMenuOpen = true
                net.Start("FireStaff_Menu")
                net.SendToServer()
            end
            wep.FireMenuTargetAlpha = 220
        else
            wep.FireMenuTargetAlpha = 0
            if wep.FireMenuOpen and wep.FireMenuAlpha < 10 then
                wep.FireMenuOpen = false
                if IsValid(wep.FireMenuFrame) then
                    wep.FireMenuFrame:Remove()
                    wep.FireMenuFrame = nil
                end
            end
        end

        wep.FireMenuAlpha = Lerp(FrameTime() * 12, wep.FireMenuAlpha, wep.FireMenuTargetAlpha)
        if IsValid(wep.FireMenuFrame) then
            wep.FireMenuFrame:SetAlpha(wep.FireMenuAlpha)
        end
    end)

    function SWEP:DrawHUD()
        local ply = self:GetOwner()
        if not IsValid(ply) then return end

        local idx = self:GetNWInt("SelectedAbility", 1)
        local ability = self.Abilities and self.Abilities[idx] or "Unknown"
        local cost = self.ManaCost[ability] or 0
        local mana = ply:GetAmmoCount("book_mana")
        local hasMana = mana >= cost

        -- Шире панель, чтобы влезло "Название     N MP"
        local w, h = 340, 44
        local x = ScrW() - 40
        local y = ScrH() - 60

        -- Панель заклинания
        draw.RoundedBox(8, x - w, y - h/2, w, h, Color(0, 0, 0, 180))
        draw.RoundedBox(8, x - w, y - h/2, 6, h, Color(255, 120, 40, 220))

        draw.SimpleText(
            ability,
            "FireStaff_HUD",
            x - w + 18,
            y,
            Color(255, 200, 160, 255),
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_CENTER
        )

        local costColor = hasMana and Color(200, 255, 200, 255) or Color(255, 80, 80, 255)
        draw.SimpleText(
            cost .. " MP",
            "FireStaff_HUD",
            x - 14,
            y,
            costColor,
            TEXT_ALIGN_RIGHT,
            TEXT_ALIGN_CENTER
        )

        -- Бар текущей маны (без максимума)
        local barW, barH = w, 20
        local barX = x - barW
        local barY = y - h/2 - barH - 6

        draw.RoundedBox(6, barX, barY, barW, barH, Color(0, 0, 0, 180))

        -- Заполнение: условно 100 единиц = полный бар (только визуал)
        local fill = math.Clamp(mana / 100, 0, 1)
        local fillColor = Color(255, 140, 40, 230)
        if mana < cost then
            fillColor = Color(255, 60, 40, 230)
        elseif fill < 0.25 then
            fillColor = Color(255, 180, 60, 230)
        end

        if fill > 0 then
            draw.RoundedBox(6, barX, barY, barW * fill, barH, fillColor)
        end

        -- Текст маны по центру бара
        draw.SimpleText(
            mana .. " Mana",
            "DermaDefault",
            barX + barW / 2,
            barY + barH / 2,
            Color(255, 255, 255, 240),
            TEXT_ALIGN_CENTER,
            TEXT_ALIGN_CENTER
        )
    end
end

-- ===== СЕТЬ =====
if SERVER then
    util.AddNetworkString("FireStaff_Menu")
    util.AddNetworkString("FireStaff_Select")
    util.AddNetworkString("FireStaff_SmokeLight")

    net.Receive("FireStaff_Menu", function(_, ply)
        if not IsValid(ply) then return end
        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_firestaff" then return end
        net.Start("FireStaff_Menu")
        net.Send(ply)
    end)

    net.Receive("FireStaff_Select", function(_, ply)
        local wep = net.ReadEntity()
        local id = net.ReadUInt(8)
        if not IsValid(wep) or wep:GetOwner() ~= ply then return end
        wep.SelectedAbility = id
        wep:SetNWInt("SelectedAbility", id)
        ply:EmitSound("ui/buttonclick.wav", 75, 120)
    end)


end

if CLIENT then
    net.Receive("FireStaff_SmokeLight", function()
        local pos = net.ReadVector()
        local dur = net.ReadFloat()
        OrangeLight(pos, 300, 4)
        RedLight(pos, 200, 3)
    end)
end

function SWEP:Equip(ply)
    if not SERVER or not IsValid(ply) or not ply:IsPlayer() then return end
    if ply.LOTB_FireStaffManaGranted then return end

    ply:GiveAmmo(24, "book_mana")
    ply.LOTB_FireStaffManaGranted = true
end

function SWEP:Initialize()
    self:SetHoldType("melee2")
    self.Idle = 0
    self.IdleTimer = CurTime() + 1

    if CLIENT then
        self.VElements = table.FullCopy(self.VElements)
        self.WElements = table.FullCopy(self.WElements)
        self.ViewModelBoneMods = table.FullCopy(self.ViewModelBoneMods)
        self:CreateModels(self.VElements)
        self:CreateModels(self.WElements)

        if IsValid(self:GetOwner()) and not self.Owner:IsNPC() then
            local vm = self:GetOwner():GetViewModel()
            if IsValid(vm) then
                self:ResetBonePositions(vm)
                if (self.ShowViewModel == nil or self.ShowViewModel) then
                    vm:SetColor(Color(255,255,255,255))
                else
                    vm:SetColor(Color(255,255,255,1))
                    vm:SetMaterial("debug/debugtranslucentvertexcolor")
                end
            end
        end
    end
end
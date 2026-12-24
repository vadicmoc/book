-- weapon_book_icestaff.lua
if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
    util.AddNetworkString("IceStaff_FX")
    util.AddNetworkString("IceStaff_Menu")
    util.AddNetworkString("IceStaff_Select")
	util.AddNetworkString("IceStaff_Trail")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Winter's Grasp' Ice Staff"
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
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(2.156, 5.03, -1.078), angle = Angle(8.623, -2.156, 30.18) },
	["ValveBiped.Bip01_L_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, -13.559, 0), angle = Angle(0, 32.542, 2.034) },
	["ValveBiped.Bip01_R_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(12.203, -23.713, 56.949) },
	["ValveBiped.Bip01_R_Finger01"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -36.647, 0) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(2.373, 7.797, 0), angle = Angle(2.034, 26.441, 97.627) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -4.068, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(-1.68, 0, 0.72)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props_c17/column02a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(0.384, 1.06, 22.936), angle = Angle(174.629, 105.83, 3.053), size = Vector(0.06, 0.06, 0.06), color = Color(159, 216, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_office/snowmana", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.248, 2.361, 5.953), angle = Angle(180, 180, 0)},
	["element_name11"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.128, 5.5, 45.66), angle = Angle(180, 0, 0), size = Vector(2, 2, 2), color = Color(168, 220, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_office/snowmana", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/props_phx/gears/spur9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 3.019, -25.17), angle = Angle(90, 0, 0), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name111+"] = { type = "Model", model = "models/props_phx/gears/spur9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-2.204, 0.782, -25.758), angle = Angle(90, 90, 0), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name111++"] = { type = "Model", model = "models/props_phx/gears/spur9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-2.204, 0.782, -25.758), angle = Angle(90, 90, 0), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
	["element_name111+++"] = { type = "Model", model = "models/props_phx/gears/spur9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 3.019, -25.17), angle = Angle(90, 0, 0), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.098, -0.06, 1.562), angle = Angle(-88.302, -83.774, 0), size = Vector(1, 1, 1), color = Color(0, 153, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111151"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1.172, 1.084, 3.869), angle = Angle(0, 0, 0)},
	["element_name1111511"] = { type = "Model", model = "models/props_phx/gears/bevel12.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 4.025), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(145, 198, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_office/snowmana", skin = 0, bodygroup = {} },
	["element_name1111511+"] = { type = "Model", model = "models/props_phx/gears/bevel12.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 36.226), angle = Angle(0, 0, 0), size = Vector(1, 1, 1), color = Color(145, 198, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_office/snowmana", skin = 0, bodygroup = {} },
	["element_name1111511++"] = { type = "Model", model = "models/props_phx/gears/bevel12.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 37.5), angle = Angle(180, 0, 0), size = Vector(0.75, 0.75, 0.75), color = Color(145, 198, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_office/snowmana", skin = 0, bodygroup = {} },
	["element_name1111511+++"] = { type = "Model", model = "models/props_phx/gears/bevel12.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 39), angle = Angle(0, 0, 0), size = Vector(0.65, 0.65, 0.65), color = Color(145, 198, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_office/snowmana", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props_c17/column02a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.302, 1.247, 25.197), angle = Angle(180, 110.943, 0), size = Vector(0.06, 0.06, 0.06), color = Color(159, 216, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_office/snowmana", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.248, 2.361, 5.953), angle = Angle(180, 180, 0)},
	["element_name11"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.128, 5.5, 45.66), angle = Angle(180, 0, 0), size = Vector(2, 2, 2), color = Color(168, 220, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_office/snowmana", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/props_phx/gears/spur9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 3.019, -25.17), angle = Angle(90, 0, 0), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name111+"] = { type = "Model", model = "models/props_phx/gears/spur9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-2.204, 0.782, -25.758), angle = Angle(90, 90, 0), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name111++"] = { type = "Model", model = "models/props_phx/gears/spur9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-2.204, 0.782, -25.758), angle = Angle(90, 90, 0), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
	["element_name111+++"] = { type = "Model", model = "models/props_phx/gears/spur9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 3.019, -25.17), angle = Angle(90, 0, 0), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.098, -0.06, 1.562), angle = Angle(-88.302, -83.774, 0), size = Vector(1, 1, 1), color = Color(0, 153, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111151"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1.172, 1.084, 3.869), angle = Angle(0, 0, 0)},
	["element_name1111511"] = { type = "Model", model = "models/props_phx/gears/bevel12.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 4.025), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(145, 198, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_office/snowmana", skin = 0, bodygroup = {} },
	["element_name1111511+"] = { type = "Model", model = "models/props_phx/gears/bevel12.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 36.226), angle = Angle(0, 0, 0), size = Vector(1, 1, 1), color = Color(145, 198, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_office/snowmana", skin = 0, bodygroup = {} },
	["element_name1111511++"] = { type = "Model", model = "models/props_phx/gears/bevel12.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 37.5), angle = Angle(180, 0, 0), size = Vector(0.75, 0.75, 0.75), color = Color(145, 198, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_office/snowmana", skin = 0, bodygroup = {} },
	["element_name1111511+++"] = { type = "Model", model = "models/props_phx/gears/bevel12.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 39), angle = Angle(0, 0, 0), size = Vector(0.65, 0.65, 0.65), color = Color(145, 198, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_office/snowmana", skin = 0, bodygroup = {} },
}



SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Purpose = "Staff of ice magic. Frost stacks freeze enemies; kills leave ice statues."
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
    "Ice Bolt",
    "Ice Shield",
    "Avalanche",
    "Whirlwind",
    "Ice Spire"
}

SWEP.AbilityCooldowns = {
    ["Ice Bolt"]   = 0,
    ["Ice Shield"] = 15,
    ["Avalanche"]  = 16,
    ["Whirlwind"]  = 12,
    ["Ice Spire"]  = 20
}

SWEP.ManaCost = {
    ["Ice Bolt"]   = 2,
    ["Ice Shield"] = 5,
    ["Avalanche"]  = 6,
    ["Whirlwind"]  = 6,
    ["Ice Spire"]  = 8
}

SWEP.SelectedAbility = 1
SWEP.NextAbilityUse = {}
SWEP.IceMenuFrame = nil
SWEP.IceMenuAlpha = 0
SWEP.IceMenuTargetAlpha = 0
SWEP.IceMenuOpen = false

-- =========================================================
-- FX helpers (синие частицы, как в iceshock/snowgrave)
-- =========================================================
local function IceBurst(pos, scale)
    if CLIENT then return end
    net.Start("IceStaff_FX")
        net.WriteVector(pos)
        net.WriteFloat(scale or 1)
        net.WriteUInt(1, 2) -- тип 1 = burst
    net.Broadcast()
end

local function IceTrail(pos, scale)
    if CLIENT then return end
    net.Start("IceStaff_FX")
        net.WriteVector(pos)
        net.WriteFloat(scale or 1)
        net.WriteUInt(2, 2) -- тип 2 = маленький trail
    net.Broadcast()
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
SWEP.IceBoltInterval = 0.4

function SWEP:FireIceBoltShot(ply)
    if not SERVER or not IsValid(ply) or not ply:Alive() then return false end
    if ply:GetAmmoCount("book_mana") < 2 then return false end

    local ent = ents.Create("ice_shard")
    if not IsValid(ent) then return false end

    ply:RemoveAmmo(2, "book_mana")
    local aim = ply:GetAimVector()
    ent:SetPos(ply:GetShootPos() + aim * 30)
    ent:SetOwner(ply)
    ent:Spawn()
    ent.DieTime = CurTime() + 3
    ent.IsIceBolt = true
    local phys = ent:GetPhysicsObject()
    if IsValid(phys) then
        phys:EnableGravity(false)
        phys:SetVelocity(aim * 9000)
    end

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
    ply:EmitSound("menus/ice" .. math.random(1, 3) .. ".ogg", 100, 100)
    return true
end

function SWEP:SecondaryAttack()
    if not IsFirstTimePredicted() then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local ability = self.Abilities[self.SelectedAbility]
    if SERVER and ability == "Ice Bolt" then
        self.IceBoltChanneling = true
        self.NextIceBoltShot = CurTime()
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
   --     ply:PrintMessage(HUD_PRINTCENTER, "Not enough mana!")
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

    if name == "Ice Bolt" then
        -- Ice Bolt is now cast continuously while RMB is held.

    elseif name == "Ice Shield" then
        if SERVER then
            ply._IceShieldHP = 55
            ply._IceShieldEnd = CurTime() + 12
                ply:EmitSound("menus/ice" .. math.random(1, 3) .. ".ogg", 100, 100)

        end
        ApplyBookEffect(ply, "ice2", "Ice Shield", 12, Color(140,220,255,255))
        timer.Simple(12, function()
            if IsValid(ply) then
                RemoveBookEffect(ply, "ice2")
                if ply._IceShieldHP and ply._IceShieldHP > 0 then
                    ply._IceShieldHP = nil
                    ply._IceShieldEnd = nil
                    -- без разбития, просто истёк
                end
            end
        end)
        ApplyBookEffect(ply, "ice2c", "Ice Shield Cooldown", 15, Color(100,180,240,255))
        timer.Simple(15, function()
            if IsValid(ply) then RemoveBookEffect(ply, "ice2c") end
        end)

    elseif name == "Avalanche" then
        if SERVER then
            local tr = ply:GetEyeTrace()
            local targetPos = tr.HitPos
            if tr.HitSky then
                local down = util.TraceLine({
                    start  = tr.HitPos,
                    endpos = tr.HitPos - Vector(0, 0, 2000),
                    filter = ply,
                    mask   = MASK_SOLID_BRUSHONLY,
                })
                targetPos = down.HitPos
            end

            local zone = ents.Create("ice_avalanche_zone")
            if not IsValid(zone) then return end
            zone:SetPos(targetPos)
            zone:SetOwner(ply)
            zone:Spawn()
                ply:EmitSound("menus/ice" .. math.random(1, 3) .. ".ogg", 100, 100)

        end
        ApplyBookEffect(ply, "ice3", "Avalanche Cooldown", 16, Color(120,200,255,255))
        timer.Simple(16, function()
            if IsValid(ply) then RemoveBookEffect(ply, "ice3") end
        end)

    elseif name == "Whirlwind" then
        if SERVER then
            local eyePos = ply:GetShootPos()
            local aim = ply:GetAimVector()
            local target

            -- При взгляде под ноги вихрь поднимает самого владельца.
            if aim.z < -0.5 then
                target = ply
            else
                local tr = util.TraceLine({
                    start  = eyePos,
                    endpos = eyePos + aim * 900,
                    filter = ply,
                    mask   = MASK_SHOT,
                })
                target = tr.Entity
            end

            if not IsValid(target) or not target:IsPlayer() or not target:Alive() then
                ply:ChatPrint("No enemy in sight.")
                -- возвращаем ману и КД, т.к. промах
                ply:SetAmmo(ply:GetAmmoCount("book_mana") + (self.ManaCost["Whirlwind"] or 0), "book_mana")
                self.NextAbilityUse["Whirlwind"] = CurTime()
                return
            end

            local whirl = ents.Create("ice_whirlwind")
            if not IsValid(whirl) then return end
            whirl:SetPos(target:GetPos() + Vector(0, 0, 40))
            whirl:SetOwner(ply)
            whirl.Victim = target
            whirl:Spawn()

            target:SetNWBool("BookDota_Stunned", true)
            AddDirectFrostStack(target, 25)
            IceBurst(target:GetPos(), 2)
            ply:EmitSound("menus/ice" .. math.random(1, 3) .. ".ogg", 100, 100)

        end
        ApplyBookEffect(ply, "ice4", "Whirlwind Cooldown", 12, Color(120,200,255,255))
        timer.Simple(12, function()
            if IsValid(ply) then RemoveBookEffect(ply, "ice4") end
        end)

  elseif name == "Ice Spire" then
        if SERVER then
            local center = ply:GetPos()
for _, ent in ipairs(ents.FindInSphere(center, 250)) do
    if not IsValidTarget(ent, self) then continue end
    local dir = (ent:GetPos() - center)
    dir.z = 0
    if dir:LengthSqr() < 1e-4 then dir = Vector(1, 0, 0) end
    dir:Normalize()
    if ent:IsPlayer() or ent:IsNPC() or (ent.IsNextBot and ent:IsNextBot()) then
        ent:SetVelocity(dir * 500 + Vector(0, 0, 200))
    end
    AddDirectFrostStack(ent, 25)
end
            IceBurst(center + Vector(0, 0, 40), 3)

            local spire = ents.Create("ice_spire")
            if not IsValid(spire) then return end
            spire:SetPos(ply:GetPos())
            spire:SetAngles(Angle(0, ply:EyeAngles().y, 0))
        --    spire:SetOwner(ply)
          spire.Holder = ply
            spire:Spawn()
                ply:EmitSound("menus/ice" .. math.random(1, 3) .. ".ogg", 100, 100)

        end
        ApplyBookEffect(ply, "ice5", "Ice Spire", 10, Color(120,200,255,255))
        timer.Simple(10, function()
            if IsValid(ply) then RemoveBookEffect(ply, "ice5") end
        end)
        ApplyBookEffect(ply, "ice5c", "Ice Spire Cooldown", 20, Color(100,180,240,255))
        timer.Simple(20, function()
            if IsValid(ply) then RemoveBookEffect(ply, "ice5c") end
        end)
    end
end

-- ===== THINK =====
function SWEP:Think()
    local ply = self:GetOwner()

    if SERVER and self.IceBoltChanneling then
        if not IsValid(ply) or not ply:Alive() or ply:GetActiveWeapon() ~= self
            or self.Abilities[self.SelectedAbility] ~= "Ice Bolt"
            or not ply:KeyDown(IN_ATTACK2) then
            self.IceBoltChanneling = false
        elseif CurTime() >= (self.NextIceBoltShot or 0) then
            if self:FireIceBoltShot(ply) then
                self.NextIceBoltShot = CurTime() + self.IceBoltInterval
            else
                self.IceBoltChanneling = false
            end
        end
    end

    if CLIENT and IsValid(ply) and ply._IceShield and IsValid(ply._IceShield) then
        local dlight = DynamicLight(ply:EntIndex())
        if dlight then
            dlight.pos = ply:GetPos() + Vector(0, 0, 50)
            dlight.r = 120
            dlight.g = 200
            dlight.b = 255
            dlight.brightness = 3
            dlight.Decay = 600
            dlight.Size = 250
            dlight.DieTime = CurTime() + 0.2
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

-- ===== РАДИАЛЬНОЕ МЕНЮ =====
if CLIENT then
    surface.CreateFont("IceStaff_HUD", {
        font = "Trebuchet24", size = 28, weight = 800, antialias = true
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

    net.Receive("IceStaff_Menu", function()
        local ply = LocalPlayer()
        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) then return end
        if IsValid(wep.IceMenuFrame) then return end

        local frame = vgui.Create("DFrame")
        wep.IceMenuFrame = frame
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
            local alpha = wep.IceMenuAlpha or 0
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
                    surface.SetDrawColor(120, 200, 255, alpha * 0.35)
                    surface.DrawPoly(poly)
                    surface.SetDrawColor(180, 230, 255, alpha * 0.25)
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
                    net.Start("IceStaff_Select")
                    net.WriteEntity(wep)
                    net.WriteUInt(i, 8)
                    net.SendToServer()
                    self:Remove()
                    break
                end
            end
        end
    end)

    hook.Add("Think", "IceStaff_ReloadHoldMenu", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end
        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_icestaff" then return end

        wep.IceMenuFrame = wep.IceMenuFrame or nil
        wep.IceMenuAlpha = wep.IceMenuAlpha or 0
        wep.IceMenuTargetAlpha = wep.IceMenuTargetAlpha or 0
        wep.IceMenuOpen = wep.IceMenuOpen or false

        local holding = ply:KeyDown(IN_RELOAD)
        if holding then
            if not wep.IceMenuOpen then
                wep.IceMenuOpen = true
                net.Start("IceStaff_Menu")
                net.SendToServer()
            end
            wep.IceMenuTargetAlpha = 220
        else
            wep.IceMenuTargetAlpha = 0
            if wep.IceMenuOpen and wep.IceMenuAlpha < 10 then
                wep.IceMenuOpen = false
                if IsValid(wep.IceMenuFrame) then
                    wep.IceMenuFrame:Remove()
                    wep.IceMenuFrame = nil
                end
            end
        end

        wep.IceMenuAlpha = Lerp(FrameTime() * 12, wep.IceMenuAlpha, wep.IceMenuTargetAlpha)
        if IsValid(wep.IceMenuFrame) then
            wep.IceMenuFrame:SetAlpha(wep.IceMenuAlpha)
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

        local w, h = 340, 44
        local x = ScrW() - 40
        local y = ScrH() - 60

        draw.RoundedBox(8, x - w, y - h/2, w, h, Color(0, 0, 0, 180))
        draw.RoundedBox(8, x - w, y - h/2, 6, h, Color(120, 200, 255, 220))

        draw.SimpleText(ability, "IceStaff_HUD", x - w + 18, y,
            Color(200, 235, 255, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        local costColor = hasMana and Color(200, 255, 200, 255) or Color(255, 80, 80, 255)
        draw.SimpleText(cost .. " MP", "IceStaff_HUD", x - 14, y,
            costColor, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)

        local barW, barH = w, 20
        local barX = x - barW
        local barY = y - h/2 - barH - 6
        draw.RoundedBox(6, barX, barY, barW, barH, Color(0, 0, 0, 180))

        local fill = math.Clamp(mana / 100, 0, 1)
        local fillColor = Color(120, 200, 255, 230)
        if mana < cost then fillColor = Color(255, 60, 40, 230)
        elseif fill < 0.25 then fillColor = Color(255, 180, 60, 230) end

        if fill > 0 then
            draw.RoundedBox(6, barX, barY, barW * fill, barH, fillColor)
        end

        draw.SimpleText(mana .. " Mana", "DermaDefault", barX + barW / 2, barY + barH / 2,
            Color(255, 255, 255, 240), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
end

-- ===== СЕТЬ =====
if SERVER then
    net.Receive("IceStaff_Menu", function(_, ply)
        if not IsValid(ply) then return end
        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_icestaff" then return end
        net.Start("IceStaff_Menu")
        net.Send(ply)
    end)

    net.Receive("IceStaff_Select", function(_, ply)
        local wep = net.ReadEntity()
        local id = net.ReadUInt(8)
        if not IsValid(wep) or wep:GetOwner() ~= ply then return end
        wep.SelectedAbility = id
        wep:SetNWInt("SelectedAbility", id)
        ply:EmitSound("ui/buttonclick.wav", 75, 120)
    end)
end

if CLIENT then
    net.Receive("IceStaff_Trail", function()
        local pos = net.ReadVector()

        local emitter = ParticleEmitter(pos)
        if not emitter then return end

        -- маленький шлейф из снежинок/кристаллов
        for i = 1, 2 do
            local p = emitter:Add("effects/select_dot", pos + VectorRand() * 3)
            if p then
                p:SetVelocity(VectorRand() * 20)
                p:SetDieTime(math.Rand(0.3, 0.5))
                p:SetStartAlpha(220)
                p:SetEndAlpha(0)
                p:SetStartSize(math.Rand(4, 7))
                p:SetEndSize(0)
                p:SetColor(200, 240, 255)
            end
        end
        local p2 = emitter:Add("particle/particle_smokegrenade", pos)
        if p2 then
            p2:SetVelocity(VectorRand() * 10 + Vector(0, 0, 10))
            p2:SetDieTime(0.5)
            p2:SetStartAlpha(120)
            p2:SetEndAlpha(0)
            p2:SetStartSize(10)
            p2:SetEndSize(30)
            p2:SetColor(160, 220, 255)
            p2:SetLighting(false)
        end

        emitter:Finish()
    end)
    net.Receive("IceStaff_FX", function()
        local pos = net.ReadVector()
        local scale = net.ReadFloat()
        local typ = net.ReadUInt(2)

        local emitter = ParticleEmitter(pos)
        if not emitter then return end

        if typ == 1 then
            -- burst
            local flash = emitter:Add("effects/blueflare1", pos)
            if flash then
                flash:SetDieTime(0.25)
                flash:SetStartAlpha(255)
                flash:SetEndAlpha(0)
                flash:SetStartSize(10 * scale)
                flash:SetEndSize(180 * scale)
                flash:SetColor(150, 220, 255)
            end
            for i = 1, math.ceil(10 * scale) do
                local p = emitter:Add("particle/particle_smokegrenade", pos + VectorRand() * 25)
                if p then
                    p:SetVelocity(VectorRand() * 40 + Vector(0, 0, 30))
                    p:SetDieTime(math.Rand(0.6, 0.9))
                    p:SetStartAlpha(200)
                    p:SetEndAlpha(0)
                    p:SetStartSize(40)
                    p:SetEndSize(140)
                    p:SetRoll(math.Rand(0, 360))
                    p:SetRollDelta(math.Rand(-60, 60))
                    p:SetColor(140, 210, 255)
                    p:SetLighting(false)
                end
            end
            for i = 1, math.ceil(25 * scale) do
                local vel = VectorRand():GetNormalized() * math.Rand(100, 250)
                vel.z = vel.z + math.Rand(20, 60)
                local p = emitter:Add("effects/select_dot", pos + VectorRand() * 10)
                if p then
                    p:SetVelocity(vel)
                    p:SetAirResistance(150)
                    p:SetGravity(Vector(0, 0, -200))
                    p:SetDieTime(math.Rand(0.5, 1.2))
                    p:SetStartAlpha(255)
                    p:SetEndAlpha(0)
                    p:SetStartSize(math.Rand(4, 8))
                    p:SetEndSize(0)
                    p:SetRoll(math.Rand(0, 360))
                    p:SetRollDelta(math.Rand(-200, 200))
                    p:SetColor(200, 240, 255)
                end
            end
            for i = 1, math.ceil(12 * scale) do
                local p = emitter:Add("effects/spark", pos)
                if p then
                    p:SetVelocity(VectorRand() * 200 + Vector(0, 0, 50))
                    p:SetDieTime(math.Rand(0.2, 0.4))
                    p:SetStartAlpha(255)
                    p:SetEndAlpha(0)
                    p:SetStartLength(15)
                    p:SetEndLength(0)
                    p:SetStartSize(2)
                    p:SetEndSize(0)
                    p:SetColor(180, 230, 255)
                end
            end
        else
            -- trail
            for i = 1, 3 do
                local p = emitter:Add("effects/select_dot", pos + VectorRand() * 4)
                if p then
                    p:SetVelocity(VectorRand() * 30)
                    p:SetDieTime(math.Rand(0.2, 0.4))
                    p:SetStartAlpha(200)
                    p:SetEndAlpha(0)
                    p:SetStartSize(math.Rand(3, 6) * scale)
                    p:SetEndSize(0)
                    p:SetColor(180, 230, 255)
                end
            end
        end

        emitter:Finish()
    end)
end

function SWEP:Equip(ply)
    if not SERVER or not IsValid(ply) or not ply:IsPlayer() then return end
    if ply.LOTB_IceStaffManaGranted then return end

    ply:GiveAmmo(24, "book_mana")
    ply.LOTB_IceStaffManaGranted = true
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
    end
end

if SERVER then
    hook.Add("EntityTakeDamage", "IceStaff_ShieldAbsorb", function(target, dmg)
        if not IsValid(target) or not target:IsPlayer() then return end
        if not target._IceShieldHP or target._IceShieldHP <= 0 then return end
        if target._IceShieldEnd and CurTime() > target._IceShieldEnd then
            target._IceShieldHP = nil
            target._IceShieldEnd = nil
            return
        end

        local amount = dmg:GetDamage()
        if amount <= 0 then return end

        local absorbed = math.min(target._IceShieldHP, amount)
        target._IceShieldHP = target._IceShieldHP - absorbed
        dmg:SetDamage(amount - absorbed)

        if target._IceShieldHP <= 0 then
            target._IceShieldHP = nil
            target._IceShieldEnd = nil

            -- 8 осколков из игрока
            local pos = target:GetPos() + Vector(0, 0, 40)
            for i = 1, 8 do
                local ang = (i / 8) * math.pi * 2
                local dir = Vector(math.cos(ang), math.sin(ang), math.random() * 0.3 + 0.1)
                local shard = ents.Create("ice_shard")
                if not IsValid(shard) then continue end
                shard:SetPos(pos)
                shard:SetOwner(target)
                shard:Spawn()
                shard.DieTime = CurTime() + 3
                local phys = shard:GetPhysicsObject()
                if IsValid(phys) then
                    phys:SetVelocity(dir * 600 + Vector(0, 0, 200))
                end
            end
            target:EmitSound("physics/glass/glass_largesheet_break1.wav", 100, 120)
        end
    end)
end
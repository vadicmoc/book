if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.Base = "weapon_base"
SWEP.PrintName = "'Darker Arts' Ritual Sword"
--SWEP.Category = "Library of the Banished"
--SWEP.SubCategory = "Artifacts"

SWEP.Spawnable = false
SWEP.AdminOnly = false

SWEP.HoldType = "melee2"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(8.263, 1.078, 0), angle = Angle(17.246, -4.311, -38.802) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(2.156, 51.737, 45.269) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-2.156, 0, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.28, 0, -0.6)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props_canal/bridge_pillar02.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.753, 0.302, -4.581), angle = Angle(-2.264, -38.491, 22.642), size = Vector(0.03, 0.03, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1, 0, 1), angle = Angle(0, 0, 0), size = Vector(0.02, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1, 0, 1), angle = Angle(0, 180, 0), size = Vector(0.02, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_c17/gravestone_cross001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -11), angle = Angle(180, 90, 0), size = Vector(0.05, 0.05, 0.125), color = Color(0, 255, 17, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -11), angle = Angle(-90, 0, 0), size = Vector(3, 0.2, 0.1), color = Color(8, 44, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/tree_deciduous_01a_trunk", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade002a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -16), angle = Angle(90, 180, 0), size = Vector(0.04, 0.04, 0.04), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/dome", skin = 0, bodygroup = {} },
	["element_name11111"] = { type = "Model", model = "models/props_junk/garbage_bag001a.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(5.078, 2.276, 3.012), angle = Angle(-56.604, -92.83, 33.962), size = Vector(0.5, 0.5, 0.5), color = Color(48, 0, 48, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111", pos = Vector(-1.489, 3.215, -0.404), angle = Angle(36.226, 18.113, -2.264), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111", pos = Vector(-2.856, 0.988, -0.221), angle = Angle(61.132, 40.755, -2.264), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111+++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111", pos = Vector(-3.169, -1.283, -0.682), angle = Angle(24.906, 70.189, -56.604), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props_canal/bridge_pillar02.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.335, 1.104, -4.511), angle = Angle(0, 0, 0), size = Vector(0.03, 0.03, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1, 0, 1), angle = Angle(0, 0, 0), size = Vector(0.02, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1, 0, 1), angle = Angle(0, 180, 0), size = Vector(0.02, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_c17/gravestone_cross001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -11), angle = Angle(180, 90, 0), size = Vector(0.05, 0.05, 0.125), color = Color(0, 255, 17, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/hunter/triangles/025x025mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -11), angle = Angle(-90, 0, 0), size = Vector(3, 0.2, 0.1), color = Color(8, 44, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/tree_deciduous_01a_trunk", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade002a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -16), angle = Angle(90, 180, 0), size = Vector(0.04, 0.04, 0.04), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/dome", skin = 0, bodygroup = {} },
	["element_name11111"] = { type = "Model", model = "models/props_junk/garbage_bag001a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(10.002, -0.058, 1.475), angle = Angle(-2.264, -79.245, -63.396), size = Vector(0.5, 0.5, 0.5), color = Color(48, 0, 48, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "element_name11111", pos = Vector(-1.489, 3.215, -0.404), angle = Angle(36.226, 18.113, -2.264), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "element_name11111", pos = Vector(-2.856, 0.988, -0.221), angle = Angle(61.132, 40.755, -2.264), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111+++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "element_name11111", pos = Vector(-3.169, -1.283, -0.682), angle = Angle(24.906, 70.189, -56.604), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111++++"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "element_name11111", pos = Vector(0.861, 8.13, -18.189), angle = Angle(24.906, 38.491, -29.434), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111+++++"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "element_name11111", pos = Vector(1.338, 6.842, -18.262), angle = Angle(36.226, 63.396, -29.434), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111++++++"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "element_name11111", pos = Vector(1.369, 8.673, -18.33), angle = Angle(18.113, 56.604, -43.019), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}











SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = false

SWEP.LMB_Damage   = 32
SWEP.LMB_Range    = 42
SWEP.LMB_Angle    = math.cos(math.rad(20))
SWEP.LMB_Cooldown = 0.9

SWEP.RMB_DashPower    = 2500
SWEP.RMB_Cooldown     = 12
SWEP.RMB_UpBoost      = 10
SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"
function SWEP:DoSimpleSlash()

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local startPos = ply:GetShootPos()
    local forward = ply:GetAimVector()

    local range = self.LMB_Range

    local hitEnts = {}

    for i = 1, 5 do

        local tr = util.TraceHull({
            start  = startPos,
            endpos = startPos + forward * range,
            filter = function(ent)
                return ent ~= ply and not hitEnts[ent]
            end,
            mins   = Vector(-12, -12, -12),
            maxs   = Vector(12, 12, 12),
            mask   = MASK_SHOT_HULL
        })

        local ent = tr.Entity

        if not IsValid(ent) or (not ent:IsPlayer() and not ent:IsNPC()) then
            break
        end

        hitEnts[ent] = true

        local dir = forward

        local dmg = DamageInfo()
        dmg:SetDamage(self.LMB_Damage * (1 - (i - 1) * 0.2)) 
        dmg:SetAttacker(ply)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_SLASH)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
        dmg:SetDamageForce(dir * 600)
for с = 1, 4 do
                    timer.Simple(с * 0.03, function()

                        if not IsValid(ent) then return end

                        local effectdata = EffectData()
                        effectdata:SetOrigin(
                            ent:WorldSpaceCenter() +
                            VectorRand() * 20
                        )
                        effectdata:SetNormal(VectorRand():GetNormalized())
                        effectdata:SetScale(12)

                        util.Effect("BloodImpact", effectdata, true, true)

                    end)
                end
        ent:TakeDamageInfo(dmg)
local bullet = {}
bullet.Num = 1
bullet.Src = self.Owner:GetShootPos()
bullet.Dir = self.Owner:GetAimVector()
bullet.Distance = self.Primary.Distance
bullet.Spread = Vector( 0, 0, 0 )
bullet.Tracer = 0
bullet.Force = self.Primary.Force
bullet.Damage = 0
bullet.AmmoType = "none"
self.Owner:FireBullets(bullet)	
        if ent:IsPlayer() then
            ent:ViewPunch(Angle(
                math.Rand(-15,15),
                math.Rand(-15,15),
                math.Rand(-15,15)
            ))
        end

        ent:EmitSound("weapons/knife/knife_hit1.wav", 90, 70)

        startPos = tr.HitPos + forward * 10
        range = self.LMB_Range - (startPos - ply:GetShootPos()):Length()

        if range <= 0 then break end
    end

    self.Idle = 0
    self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end

function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end
    if CurTime() < self:GetNextPrimaryFire() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end
	if ply.GhostActive then return end
    self:SetNextPrimaryFire(CurTime() + self.LMB_Cooldown)

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 90, 70)
						                        ply:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-10,10), math.Rand(-10,10)))

    if SERVER then
        self:DoSimpleSlash()
    end
end

function SWEP:SecondaryAttack()
    if not IsFirstTimePredicted() then return end
    if CurTime() < self:GetNextSecondaryFire() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self:SetNextSecondaryFire(CurTime() + 1)

    if ply.GhostActive then
        self:DeactivateGhost(true)
        return
    end



    if SERVER then
        ply:SetHealth(10)
    end
					                        ply:ViewPunch(Angle(math.Rand(-40,10), math.Rand(-10,10), math.Rand(-10,10)))

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_HITCENTER)
	ply:ScreenFade(SCREENFADE.IN, Color(120,0,0,100), 1, 0)
    ply:EmitSound("weapons/knife/knife_hitwall1.wav", 75, 80)
end

if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end


SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "Reaper's Scythe"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Other"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "melee2"
SWEP.ViewModelFOV = 50
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(-26.587, -10.06, -30), angle = Angle(19.401, 12.934, -10.778) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(1.437, 0, 0), angle = Angle(17.246, 19.401, -15.09) },
	["ValveBiped.Bip01_L_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(-6.108, -14.012, 0), angle = Angle(0, 0, 0) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(9.341, 3.593, 6.108), angle = Angle(-8.623, 17.246, 75.449) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(2.156, -0.719, 0.719), angle = Angle(2.156, 2.156, 66.826) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(-5.389, -1.437, -2.515), angle = Angle(0, 0, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.49, 10.732, -4.54)
SWEP.IronSightsAng = Vector(6.829, -37.073, 80)

SWEP.VElements = {
	["11"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1+", pos = Vector(-2.556, 8.808, 3.267), angle = Angle(0, 73.293, 103.473)},
	["11111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name9111", pos = Vector(0, 0, 24), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(223, 120, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(-0.481, -0.021, -0.672), angle = Angle(-77.605, 0, 0)},
	["1111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1+", pos = Vector(2.046, 31.674, 3.642), angle = Angle(75.449, -97.006, -66.826)},
	["111111111"] = { type = "Sprite", sprite = "effects/arc9_lensflare", bone = "ValveBiped.Bip01_R_Hand", rel = "11111", pos = Vector(1.254, 0.724, 0.406), size = { x = 1, y = 1 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["111111111+"] = { type = "Sprite", sprite = "effects/arc9_lensflare", bone = "ValveBiped.Bip01_R_Hand", rel = "11111", pos = Vector(1.156, -0.718, 0.415), size = { x = 1, y = 1 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["111111111++"] = { type = "Sprite", sprite = "effects/arc9_lensflare", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(3.74, -28.574, -0.098), size = { x = 5, y = 7.5 }, color = Color(246, 166, 243, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["11111111111"] = { type = "Model", model = "models/hunter/triangles/025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name9111", pos = Vector(4.516, -33.752, 18.413), angle = Angle(0, 81, -90), size = Vector(1.2, 0.2, 0.05), color = Color(216, 61, 655, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["111111111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "11111111111", pos = Vector(15.149, -1.727, 8.201), angle = Angle(0, 21.557, -99.162)},
	["1111111111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(1.021, -21.252, -13.895), angle = Angle(0, 66.826, 90)},
	["element_name1"] = { type = "Model", model = "models/hunter/triangles/075x075mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name9111", pos = Vector(2.609, -19.664, 22.409), angle = Angle(-90, -8.2, 0), size = Vector(0.07, 0.7, 0.05), color = Color(230, 134, 555, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/hunter/triangles/075x075mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name9111", pos = Vector(0.451, -3.119, 23.477), angle = Angle(-86.038, 153.96201, -18.113), size = Vector(0.1, 1, 0.01), color = Color(355, 205, 355, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["element_name9111"] = { type = "Model", model = "models/props_docks/channelmarker_gib01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(5.134, 1.727, -10.206), angle = Angle(180, -120, -11.321), size = Vector(0.15, 0.15, 0.9), color = Color(121, 121, 121, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1121+"] = { type = "Model", model = "models/props_docks/channelmarker_gib01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.037, -1.651, 7.073), angle = Angle(-140.377, 156.226, 86.038), size = Vector(0.1, 0.1, 0.15), color = Color(121, 121, 121, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["11"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1+", pos = Vector(-2.556, 8.808, 3.267), angle = Angle(0, 73.293, 103.473)},
	["11111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name9111", pos = Vector(0, 0, 24), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(223, 120, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(-0.481, -0.021, -0.672), angle = Angle(-77.605, 0, 0)},
	["1111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1+", pos = Vector(2.046, 31.674, 3.642), angle = Angle(75.449, -97.006, -66.826)},
	["111111111"] = { type = "Sprite", sprite = "effects/arc9_lensflare", bone = "ValveBiped.Bip01_R_Hand", rel = "11111", pos = Vector(1.254, 0.724, 0.406), size = { x = 1, y = 1 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["111111111+"] = { type = "Sprite", sprite = "effects/arc9_lensflare", bone = "ValveBiped.Bip01_R_Hand", rel = "11111", pos = Vector(1.156, -0.718, 0.415), size = { x = 1, y = 1 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["111111111++"] = { type = "Sprite", sprite = "effects/arc9_lensflare", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(3.846, -28.444, 0.168), size = { x = 5, y = 7.5 }, color = Color(214, 124, 242, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["11111111111"] = { type = "Model", model = "models/hunter/triangles/025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name9111", pos = Vector(4.516, -33.752, 18.413), angle = Angle(0, 81, -90), size = Vector(1.2, 0.2, 0.05), color = Color(216, 61, 655, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["111111111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "11111111111", pos = Vector(15.149, -1.727, 8.201), angle = Angle(0, 21.557, -99.162)},
	["1111111111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(1.021, -21.252, -13.895), angle = Angle(0, 66.826, 90)},
	["element_name1"] = { type = "Model", model = "models/hunter/triangles/075x075mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name9111", pos = Vector(2.609, -19.664, 22.409), angle = Angle(-90, -8.2, 0), size = Vector(0.07, 0.7, 0.05), color = Color(230, 134, 455, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/hunter/triangles/075x075mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name9111", pos = Vector(0.451, -3.119, 23.477), angle = Angle(-86.038, 153.96201, -18.113), size = Vector(0.1, 1, 0.01), color = Color(355, 205, 355, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["element_name9111"] = { type = "Model", model = "models/props_docks/channelmarker_gib01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(5.443, 2.065, -9.984), angle = Angle(180, -120, -11.321), size = Vector(0.15, 0.15, 0.9), color = Color(121, 121, 121, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1121+"] = { type = "Model", model = "models/props_docks/channelmarker_gib01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.436, -1.912, 6.55), angle = Angle(-140.377, 156.226, 86.038), size = Vector(0.1, 0.1, 0.15), color = Color(121, 121, 121, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },

	["element_name"] = { type = "Model", model = "models/props_c17/gravestone_cross001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(-4.466, -0.183, -0.336), angle = Angle(15.849, 65.66, 90), size = Vector(0.3, 0.3, 0.3), color = Color(229, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name17"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(5.233, -0.528, 1.247), angle = Angle(0, 90, 0), size = Vector(0.06, 0.2, 0.2), color = Color(160, 0, 214, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1+1"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_L_Clavicle", rel = "", pos = Vector(3.743, -0.74, -0.648), angle = Angle(0, 90, 0), size = Vector(0.06, 0.2, 0.2), color = Color(160, 0, 214, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111"] = { type = "Model", model = "models/props_combine/stalkerpod_lid.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(-8.595, -8.266, -2.107), angle = Angle(2.264, -2.264, -99.623), size = Vector(1.5, 1.5, 0.5), color = Color(202, 45, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111+"] = { type = "Model", model = "models/props_combine/combine_core_tube01.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(15.753, -2.163, 0.025), angle = Angle(180, -79.245, 90), size = Vector(0.07, 0.07, 0.02), color = Color(202, 45, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1.701, 0.57, -10.95), angle = Angle(0, 0, 0)},
--	["element_name11111111"] = { type = "Model", model = "models/props_debris/metal_panel02a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11111", pos = Vector(-4.321, 2.736, 4.173), angle = Angle(63.396, 4.528, 4.528), size = Vector(0.3, 0.2, 0.2), color = Color(119, 0, 123, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1111111111"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Forearm", rel = "", pos = Vector(11.314, 0.552, -0.529), angle = Angle(129.05701, -99.623, 104.151), size = Vector(0.5, 0.5, 0.5), color = Color(191, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1111111111+"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_L_Forearm", rel = "", pos = Vector(10.203, 0.43, 2.091), angle = Angle(126.792, -67.925, 67.925), size = Vector(0.5, 0.5, 0.5), color = Color(191, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11111111111"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.328, 0.246, 14.841), angle = Angle(0, 88.302, 90.566), size = Vector(0.75, 0.75, 0.75), color = Color(246, 0, 255, 178), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_foliage/tree_deciduous_01a_trunk", skin = 0, bodygroup = {} },
	["element_name1111111111111"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Foot", rel = "", pos = Vector(5.396, 0.986, 0.494), angle = Angle(0, -20.377, 74.717), size = Vector(0.5, 0.2, 0.5), color = Color(81, 0, 93, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1111111111111+"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_L_Foot", rel = "", pos = Vector(5.396, 0.986, 0.494), angle = Angle(0, -20.377, 74.717), size = Vector(0.55, 0.3, 0.55), color = Color(81, 0, 93, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
		["cape"] = { type = "Model", model = "models/pac/jiggle/clothing/base_cape_2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 79.245, 90), size = Vector(1, 1, 1), color = Color(35, 0, 35, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/FurnitureFabric003a", skin = 0, bodygroup = {} }

}









SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = false

SWEP.LMB_Damage = 48
SWEP.LMB_Range = 75
SWEP.LMB_Angle = math.cos(math.rad(150)) 
SWEP.LMB_Cooldown = 1.5
SWEP.LMB_Lunge = 375 

SWEP.RMB_HeavyDamage = 70
SWEP.RMB_HeavyRange = 100
SWEP.RMB_HeavyAngle = math.cos(math.rad(35))
SWEP.RMB_LightDamage = 30
SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"
SWEP.Combo_Min = 0.2
SWEP.Combo_Max = 1.1
SWEP.Purpose      = "Ancient Scythe that rips armies into shreds. Main attack slashed in a wide arc. Secondary attack depends on current combo state - if you recently did a primary attack then secondary attack will make another reaping slash(if you pressed secondary attack too late - you will miss combo). Otherwise, secondary attack does a Hook Slash that swipes in a thin line and launched your target. Use Reload to start spinning attack. While spinning - take 25% damage. Killing enemies with this weapon steals their soul, granting you some health. --BUFFED VERSION OF REGULAR REAPER'S SCYTHE--"

SWEP.Instructions = "LMB - Reaping Slash, RBM - Hook Slash/Reaping Slash Combo, R - Reaper's Harvest"

function SWEP:DoScytheSlash(damage, range, dot, launch)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local pos = ply:GetShootPos()
    local forward = ply:GetAimVector()

    for _, ent in ipairs(ents.FindInSphere(pos + forward * (range * 0.5), range)) do
        if not IsValid(ent) or ent == ply then continue end
        if not (ent:IsPlayer() or ent:IsNPC()) then continue end

        local dir = (ent:WorldSpaceCenter() - pos):GetNormalized()
        if dir:Dot(forward) < dot then continue end

        local dmg = DamageInfo()
        dmg:SetDamage(damage)
        dmg:SetAttacker(ply)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_SLASH)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
        dmg:SetDamageForce(dir * 1200)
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
		ent:EmitSound("weapons/knife/knife_hit1.wav", 100, 60)
		ply:EmitSound("weapons/knife/knife_hit1.wav", 100, 60)	
        if launch then
            ent:SetVelocity(dir * 450 + Vector(0, 0, 420))
        end
if ent:IsPlayer() then
                        ent:ViewPunch(Angle(math.Rand(-45,45), math.Rand(-45,45), math.Rand(-45,45)))

        end
        sound.Play("weapons/knife/knife_hit1.wav", ent:GetPos(), 100, 90)
    end
end

function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end
    if CurTime() < self:GetNextPrimaryFire() then return end
	if self.IsUlting then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self:SetNextPrimaryFire(CurTime() + self.LMB_Cooldown)

    self.LastLMBTime = CurTime()

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 100, 80)
						                        ply:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-50,10), math.Rand(-10,10)))

self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    ply:SetVelocity(ply:GetAimVector() * self.LMB_Lunge)

    if SERVER then
        self:DoScytheSlash(
            self.LMB_Damage,
            self.LMB_Range,
            self.LMB_Angle,
            false
        )
    end
end

function SWEP:SecondaryAttack()
    if not IsFirstTimePredicted() then return end
    if CurTime() < self:GetNextSecondaryFire() then return end
	if self.IsUlting then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local dt = CurTime() - (self.LastLMBTime or -math.huge)

    if dt >= self.Combo_Min and dt <= self.Combo_Max then
        self:SetNextPrimaryFire(CurTime() + self.LMB_Cooldown)
        self:SetNextSecondaryFire(CurTime() + self.LMB_Cooldown)

        ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_MISSCENTER)
							                        ply:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-10,50), math.Rand(-10,10)))

self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 100, 130)
	    ply:SetVelocity(ply:GetAimVector() * self.LMB_Lunge * 2)

        if SERVER then
            self:DoScytheSlash(
                self.RMB_LightDamage,
                self.LMB_Range,
                self.LMB_Angle,
                false
            )
        end
        return
    end

    if dt >= self.LMB_Cooldown then
        self:SetNextPrimaryFire(CurTime() + 2)
        self:SetNextSecondaryFire(CurTime() + 2)

        ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
							                        ply:ViewPunch(Angle(math.Rand(-60,-10), math.Rand(-10,10), math.Rand(-10,10)))

self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 100, 20)

        if SERVER then
            self:DoScytheSlash(
                self.RMB_HeavyDamage,
                self.RMB_HeavyRange,
                self.RMB_HeavyAngle,
                true
            )
        end
        return
    end

    self:SetNextSecondaryFire(self:GetNextPrimaryFire())
end
SWEP.UltDuration       = 4
SWEP.UltCooldown       = 12
SWEP.UltRadius         = 170

-- УРОН
SWEP.UltDamage         = 11.8
SWEP.UltDamageTick     = 0.12

-- ВРАЩЕНИЕ
SWEP.UltSpinTick       = 0.00001
SWEP.UltSpinAngle      = 5

SWEP.UltDR             = 0.5
SWEP.IsUlting          = false
SWEP.NextUltTime       = 0
function SWEP:Reload()
    if not IsFirstTimePredicted() then return end
    if self.IsUlting then return end
    if CurTime() < self.NextUltTime then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self.IsUlting = true
	self:SetBladestormReaper(1)
    self.NextUltTime = CurTime() + self.UltCooldown
	ply:SetNWBool("ReaperThirdPersonA", true)
    self:SetNextPrimaryFire(CurTime() + self.UltDuration)
    self:SetNextSecondaryFire(CurTime() + self.UltDuration)
		    self:SetHoldType("revolver")

    ply:EmitSound("vo/npc/barney/ba_hereitcomes.wav", 100, 54)
	ply:EmitSound("vo/npc/barney/ba_hereitcomes.wav", 100, 53)
	ply:EmitSound("vo/npc/barney/ba_hereitcomes.wav", 100, 52)
	ApplyBookEffect(ply,"deathswing","Reaper's Harvest",4,Color(140,0,140,255))
	timer.Simple(4,function()
	RemoveBookEffect(ply,"deathswing")
	ApplyBookEffect(ply,"deathswingcd","Reaper's Harvest Cooldown",12,Color(100,0,100,255))

	end)
	timer.Simple(16,function()
		RemoveBookEffect(ply,"deathswingcd")

	end)
    if SERVER then
        self:StartBladeStorm()
    end
end
SWEP.UltSpinSpeed = 580 

function SWEP:Think()


    local owner = self:GetOwner()
    if not IsValid(owner) then return end

    --------------------------------------------------
    -- ПЛАВНОЕ ВРАЩЕНИЕ BLADESTORM
    --------------------------------------------------

    if self.IsUlting and self.UltStartTime then

        if CurTime() >= self.UltStartTime + self.UltDuration then
            self.UltStartTime = nil
        else

            local ang = owner:EyeAngles()

            -- Скорость в градусах/секунду
            ang.y = ang.y - self.UltSpinSpeed * FrameTime()

            owner:SetEyeAngles(ang)

        end

    end





if self.IdleTimer <= CurTime() then
if self.Idle == 0 then
self.Idle = 1
end
if SERVER and self.Idle == 1 then
self.Weapon:SendWeaponAnim( ACT_VM_IDLE )
end
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end

end


function SWEP:StartBladeStorm()

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local startTime = CurTime()
    local damageID = "BladeStorm_Damage_" .. ply:EntIndex()

    self.UltStartTime = startTime
    ply.BladestormDR = true

    --------------------------------------------------
    -- ТАЙМЕР УРОНА
    --------------------------------------------------

    timer.Create(damageID, self.UltDamageTick, 0, function()

        if not IsValid(self) or not IsValid(ply) then
            timer.Remove(damageID)
            return
        end

        if CurTime() >= startTime + self.UltDuration then
            self.IsUlting = false
            self:SetHoldType("melee2")
            self:SetBladestormReaper(0)

            ply.BladestormDR = false
            ply:SetNWBool("ReaperThirdPerson", false)

            timer.Remove(damageID)
            return
        end

        --------------------------------------------------
        -- УРОН
        --------------------------------------------------

        for _, ent in ipairs(ents.FindInSphere(
            ply:GetPos(),
            self.UltRadius
        )) do

            if not IsValid(ent) then continue end
            if ent == ply then continue end

            if not (ent:IsPlayer() or ent:IsNPC()) then
                continue
            end

            local dmg = DamageInfo()

            dmg:SetDamage(self.UltDamage)
            dmg:SetDamageType(DMG_SLASH)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
            dmg:SetAttacker(ply)
            dmg:SetInflictor(self)

            local direction = ent:GetPos() - ply:GetPos()

            if direction:LengthSqr() > 0 then
                direction:Normalize()
            else
                direction = Vector(0, 0, 1)
            end

            dmg:SetDamageForce(direction * 200)

            ent:TakeDamageInfo(dmg)

            --------------------------------------------------
            -- КРОВЬ
            --------------------------------------------------

            for c = 1, 2 do
                timer.Simple(c * 0.05, function()

                    if not IsValid(ent) then return end

                    local effectdata = EffectData()

                    effectdata:SetOrigin(
                        ent:WorldSpaceCenter() +
                        VectorRand() * 20
                    )

                    effectdata:SetNormal(
                        VectorRand():GetNormalized()
                    )

                    effectdata:SetScale(12)

                    util.Effect(
                        "BloodImpact",
                        effectdata,
                        true,
                        true
                    )

                end)
            end

            --------------------------------------------------
            -- VIEW PUNCH
            --------------------------------------------------

            if ent:IsPlayer() then
                ent:ViewPunch(
                    Angle(
                        math.Rand(-5, 5),
                        math.Rand(-5, 5),
                        math.Rand(-5, 5)
                    )
                )
            end
        end

        --------------------------------------------------
        -- АНИМАЦИЯ / ЗВУК УДАРА
        --------------------------------------------------

        ply:SetAnimation(PLAYER_ATTACK1)

        self:SendWeaponAnim(ACT_VM_DRAW)

        self.Idle = 0
        self.IdleTimer =
            CurTime() +
            self.Owner:GetViewModel():SequenceDuration()

        sound.Play(
            "weapons/knife/knife_slash1.wav",
            ply:GetPos(),
            90,
            120
        )

    end)

end

if CLIENT then

    hook.Add("CalcView", "Reaper_ThirdPersonViewA", function(ply, pos, angles, fov)

        if not ply:GetNWBool("ReaperThirdPersonA") then return end

        local view = {}

        local distance = 120
        local height = 40

        local offset = angles:Forward() * -distance + Vector(0, 0, height)

        local trace = util.TraceHull({
            start = pos,
            endpos = pos + offset,
            mins = Vector(-8,-8,-8),
            maxs = Vector(8,8,8),
            filter = ply
        })

        view.origin = trace.HitPos
        view.angles = angles
        view.fov = fov
        view.drawviewer = true

        return view
    end)

end

hook.Add("EntityTakeDamage", "BladeStormDamageResist", function(ent, dmg)
    if ent:IsPlayer() and ent.BladestormDR then
        dmg:ScaleDamage(0.35)
    end
end)
SWEP.KillHeal_Player = 45
SWEP.KillHeal_NPC    = 30
SWEP.KillHeal_MaxHP  = 400

if SERVER then

local function ReaperScytheHealExe(attacker, weapon, victim)

    if not IsValid(attacker) then return end
    if not attacker:IsPlayer() then return end
    if not IsValid(weapon) then return end
    if weapon:GetClass() ~= "weapon_book_reaperscytheexe" then return end

    local heal

    if victim:IsPlayer() then
        heal = weapon.KillHeal_Player or 20
    elseif victim:IsNPC() then
        heal = weapon.KillHeal_NPC or 10
    else
        return
    end

    local newHP = math.min(
        attacker:Health() + heal,
        weapon.KillHeal_MaxHP or 150
    )

    attacker:SetHealth(newHP)
    attacker:EmitSound("npc/antlion/attack_single3.wav", 100, 150)

end


hook.Add("OnNPCKilled", "ReaperScythe_KillHeal_NPCExe", function(npc, attacker, inflictor)

    local weapon

    if IsValid(inflictor) and inflictor:IsWeapon() then
        weapon = inflictor
    elseif IsValid(attacker) and attacker:IsPlayer() then
        weapon = attacker:GetActiveWeapon()
    end

    ReaperScytheHealExe(attacker, weapon, npc)

end)


hook.Add("PlayerDeath", "ReaperScythe_KillHeal_PlayerExe", function(victim, inflictor, attacker)

    local weapon

    if IsValid(inflictor) and inflictor:IsWeapon() then
        weapon = inflictor
    elseif IsValid(attacker) and attacker:IsPlayer() then
        weapon = attacker:GetActiveWeapon()
    end

    ReaperScytheHealExe(attacker, weapon, victim)

end)

end

if CLIENT then

    local AngsMode = {
        [0] = Angle(180, -120, -15),
        [1] = Angle(-104, -120, -15)
    }

    local PosMode = {
        [0] = Vector(5, 2, -10),
        [1] = Vector(-5, 23, -5)
    }

    hook.Add("Think", "SCK_reaperscytheexe", function()

        for _, ply in ipairs(player.GetAll()) do

            if not IsValid(ply) then continue end

            local wep = ply:GetActiveWeapon()
            if not IsValid(wep) then continue end

            if wep:GetClass() ~= "weapon_book_reaperscytheexe" then continue end

            if not wep.VElements then continue end
            if not wep.WElements then continue end

            local mode = wep:GetBladestormReaper()

            local angu = AngsMode[mode]
            local posi = PosMode[mode]

            if not angu or not posi then continue end

            -- ViewModel
            for name, el in pairs(wep.VElements) do

                if string.find(name, "element_name9111", 1, true) then

                    el.angle = Angle(
                        angu.p,
                        angu.y,
                        angu.r
                    )

                    el.pos = Vector(
                        posi.x,
                        posi.y,
                        posi.z
                    )

                end
            end

            -- WorldModel
            for name, el in pairs(wep.WElements) do

                if string.find(name, "element_name9111", 1, true) then

                    el.angle = Angle(
                        angu.p,
                        angu.y,
                        angu.r
                    )

                    el.pos = Vector(
                        posi.x,
                        posi.y,
                        posi.z
                    )

                end
            end

        end

    end)

end


function SWEP:SetupDataTables()

    self:NetworkVar("Int", 0, "BladestormReaper")

end

function SWEP:Initialize()
if SERVER then
    self:SetBladestormReaper(0)
end
	self.LastLMBTime = -math.huge
    self:SetHoldType("melee2")
   self.Idle = 0
self.IdleTimer = CurTime() + 1
	-- other initialize code goes here

	if CLIENT then
		-- Create a new table for every weapon instance
		self.VElements = table.FullCopy( self.VElements )
		self.WElements = table.FullCopy( self.WElements )
		self.ViewModelBoneMods = table.FullCopy( self.ViewModelBoneMods )

		self:CreateModels(self.VElements) -- create viewmodels
		self:CreateModels(self.WElements) -- create worldmodels

		-- init view model bone build function
		if IsValid(self:GetOwner()) and (!self.Owner:IsNPC()) then
			local vm = self:GetOwner():GetViewModel()
			if IsValid(vm) then
				self:ResetBonePositions(vm)

				-- Necrossin: Beware, this is old and terrible! Please use PostDrawViewModel and stuff to handle this
				
				-- Init viewmodel visibility
				if (self.ShowViewModel == nil or self.ShowViewModel) then
					vm:SetColor(Color(255,255,255,255))
				else
					-- we set the alpha to 1 instead of 0 because else ViewModelDrawn stops being called
					vm:SetColor(Color(255,255,255,1))
					-- ^ stopped working in GMod 13 because you have to do Entity:SetRenderMode(1) for translucency to kick in
					-- however for some reason the view model resets to render mode 0 every frame so we just apply a debug material to prevent it from drawing
					vm:SetMaterial("debug/debugtranslucentvertexcolor") -- swapped from "debug/hsv" because that doesn't work for some reason???
				end
			end
		end

	end

end

if SERVER then
    hook.Add("PlayerDeath", "ReaperScythe_DisableThirdPerson", function(victim)

        victim:SetNWBool("ReaperThirdPersonA", false)
        victim.BladestormDR = false

        local wep = victim:GetWeapon("weapon_book_reaperscytheexe")

        if IsValid(wep) then
            wep.IsUlting = false
			wep:SetBladestormReaper(0)
        end

        timer.Remove("BladeStorm_" .. victim:EntIndex())

    end)
end

function SWEP:Holster()
    local ply = self:GetOwner()

    if IsValid(ply) then
        ply:SetNWBool("ReaperThirdPersonA", false)
        ply.BladestormDR = false
    end

    self.IsUlting = false
			self:SetBladestormReaper(0)
		
			if CLIENT and IsValid(self:GetOwner()) then
		local vm = self:GetOwner():GetViewModel()
		if IsValid(vm) then
			self:ResetBonePositions(vm)
		end
	end
self.Idle = 0
self.IdleTimer = CurTime() + 1
    return true
end

function SWEP:OnRemove()
    local ply = self:GetOwner()

    if IsValid(ply) then
        ply:SetNWBool("ReaperThirdPersonA", false)
        ply.BladestormDR = false
    end
		self:Holster()
end
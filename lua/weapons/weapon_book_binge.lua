if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Binge Eater' Combat Culinary Kit"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.AutoSwitchTo = true
SWEP.AutoSwitchFrom = true
SWEP.HoldType = "melee"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(-0.719, 0, 0), angle = Angle(0, 0, 0) },
	["ValveBiped.Bip01_L_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-8.623, 21.557, -47.425) },
	["ValveBiped.Bip01_L_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 21.557, 0) },
	["ValveBiped.Bip01_L_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 28.024, 0) },
	["ValveBiped.Bip01_L_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 43.114, 0) },
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(8.263, 1.078, 0), angle = Angle(17.246, -4.311, -38.802) },
	["ValveBiped.Bip01_R_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-15.09, -6.467, 0) },
	["ValveBiped.Bip01_R_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 86.228, 0) },
	["ValveBiped.Bip01_R_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 88.383, 0) },
	["ValveBiped.Bip01_R_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 103.473, 0) },
	["ValveBiped.Bip01_R_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 45.269, 0) },
	["ValveBiped.Bip01_R_Finger42"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 148.743, 0) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(2.156, 51.737, 45.269) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(23.713, -17.246, 40.958) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-2.156, 0, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(-0.48, 0, 0.4)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["1element_name"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1.247, -0.13, -22.932), angle = Angle(0, 0, 0), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder003", skin = 0, bodygroup = {} },
	["1element_name+"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.768, 0.664, -22.196), angle = Angle(0, 0, 0), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder003", skin = 0, bodygroup = {} },
	["1element_name1"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.382, -1.182, 3.437), angle = Angle(-165.283, -106.415, 180), size = Vector(0.7, 0.7, 1.7), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["1element_name1111"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-7.901, 2.821, -5.609), angle = Angle(0, 36.226, 0), size = Vector(1, 1, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111+"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-7.425, 0.532, 1.149), angle = Angle(0, 36.226, 0), size = Vector(1, 1, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111++"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-5.858, -2.001, 7.137), angle = Angle(0, 36.226, 0), size = Vector(1, 1, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111+++"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(4.146, 9.632, 1.394), angle = Angle(176.604, 180, -18.113), size = Vector(1, 1, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111++++"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(3.142, 7.747, 7.562), angle = Angle(176.604, 180, -18.113), size = Vector(1, 1, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111+++++"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1.619, 5.254, 13.86), angle = Angle(176.604, 180, -18.113), size = Vector(1, 1, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props_docks/channelmarker_gib01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.823, 1.773, -19.228), angle = Angle(180, 22.642, 0), size = Vector(0.2, 0.2, 0.8), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder003", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_junk/garbage_plasticbottle003a.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(4.401, 1.87, 1.633), angle = Angle(-15.573, -23.761, -26.876), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["1element_name"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1.247, -0.13, -22.932), angle = Angle(0, 0, 0), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder003", skin = 0, bodygroup = {} },
	["1element_name+"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.768, 0.664, -22.196), angle = Angle(0, 0, 0), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder003", skin = 0, bodygroup = {} },
	["1element_name1"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.382, -1.182, 3.437), angle = Angle(-165.283, -106.415, 180), size = Vector(0.7, 0.7, 1.7), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["1element_name1111"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-7.901, 2.821, -5.609), angle = Angle(0, 36.226, 0), size = Vector(1, 1, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111+"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-7.425, 0.532, 1.149), angle = Angle(0, 36.226, 0), size = Vector(1, 1, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111++"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-5.858, -2.001, 7.137), angle = Angle(0, 36.226, 0), size = Vector(1, 1, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111+++"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(4.146, 9.632, 1.394), angle = Angle(176.604, 180, -18.113), size = Vector(1, 1, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111++++"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(3.142, 7.747, 7.562), angle = Angle(176.604, 180, -18.113), size = Vector(1, 1, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111+++++"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(1.619, 5.254, 13.86), angle = Angle(176.604, 180, -18.113), size = Vector(1, 1, 3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name11111"] = { type = "Model", model = "models/props_junk/garbage_plasticbottle003a.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(3.572, 1.839, 1.676), angle = Angle(-15.915, 16.76, -20.473), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name111111"] = { type = "Model", model = "models/props_junk/garbage_milkcarton002a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-8.355, 0.316, -2.835), angle = Angle(-81.509, 67.925, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name111111+"] = { type = "Model", model = "models/props_junk/garbage_metalcan001a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-7.777, 0.927, 1.422), angle = Angle(-77.542, 82.407, 1.885), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name111111++"] = { type = "Model", model = "models/props_lab/Cleaver.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-6.633, -1.803, 1.016), angle = Angle(115.251, -96.383, -16.44), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name111111+++"] = { type = "Model", model = "models/props_lab/Ladel.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(8.887, 3.384, -0.867), angle = Angle(58.868, -43.019, -16.44), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111111"] = { type = "Model", model = "models/props_junk/garbage_takeoutcarton001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name111111+++", pos = Vector(0.98, -2.034, 4.17), angle = Angle(63.396, -40.755, 0), size = Vector(0.7, 0.7, 0.7), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111111+"] = { type = "Model", model = "models/props_junk/PopCan01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name111111+++", pos = Vector(-0.115, 0.255, 0.862), angle = Angle(57.18, -5.843, -13.328), size = Vector(0.7, 0.7, 0.7), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111111++"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name111111+++", pos = Vector(1.358, 0.722, -0.238), angle = Angle(4.012, 104.151, -29.434), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name111111111"] = { type = "Model", model = "models/props_c17/FurnitureFridge001a.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(0.344, 1.948, -0.796), angle = Angle(-9.057, -101.887, -90), size = Vector(0.4, 0.4, 0.4), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props_docks/channelmarker_gib01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.703, 1.189, -15.486), angle = Angle(180, 0, 0), size = Vector(0.2, 0.2, 0.8), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/metalladder003", skin = 0, bodygroup = {} }
}












SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = false

SWEP.LMB_Range = 80        
SWEP.LMB_Cooldown = 1
SWEP.LMB_MinDamage = 19
SWEP.LMB_MaxDamage = 49
SWEP.LMB_ChargeTime = 2       
SWEP.LMB_MaxForce = 1200      
SWEP.LMB_Angle    = math.cos(math.rad(30))

SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"
SWEP.Purpose      = "Combat culinary set of true master chiefs. Great Bone extracted from the last specimen of mana-griffin."
SWEP.Instructions = "LMB - Charge up smash, RMB - Fridge Blast, R - Culinary Rampage, Passive - killing enemies has a 50% chance to obtain random food."
function SWEP:Think()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end



    if ply:KeyDown(IN_ATTACK) and CurTime() > self:GetNextPrimaryFire() then
        if not self.LMB_HoldStart then
            self.LMB_HoldStart = CurTime()
        end

        local chargeProgress = math.min((CurTime() - self.LMB_HoldStart) / self.LMB_ChargeTime, 1)

        local targetFOV = 70 - (20 * chargeProgress)
        self.ViewModelFOV = targetFOV

    elseif self.LMB_HoldStart  then

        self:SetNextPrimaryFire(CurTime() + self.LMB_Cooldown)

        if SERVER then
            local holdTime = math.min(CurTime() - self.LMB_HoldStart, self.LMB_ChargeTime)

            local dmg = self.LMB_MinDamage +
                (self.LMB_MaxDamage - self.LMB_MinDamage) *
                (holdTime / self.LMB_ChargeTime)

            local force = self.LMB_MaxForce *
                (holdTime / self.LMB_ChargeTime)

            self:DoChargedSlash(dmg, force)

            ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 90, 40)
        end

        self.ViewModelFOV = 70

        ply:SetAnimation(PLAYER_ATTACK1)
        self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)

        ply:ViewPunch(Angle(
            math.Rand(-15,15),
            math.Rand(-15,15),
            math.Rand(-15,15)
        ))

        self.LMB_HoldStart = nil
    end

    if self.IdleTimer <= CurTime() then
        if self.Idle == 0 then
            self.Idle = 1
        end

        if SERVER and self.Idle == 1 then
            self.Weapon:SendWeaponAnim(ACT_VM_IDLE)
        end

        self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    end
end

function SWEP:PrimaryAttack()
end

function SWEP:DoChargedSlash(damage, force)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    -- Конус-удар через базу: бьёт всех, не бьёт сквозь стены
self:ApplyHullHit(
    self.LMB_Range, self.LMB_Angle, damage, force,
    nil,
    true  -- bulletFx
)
    self.Idle = 0
    self.IdleTimer = CurTime() + ply:GetViewModel():SequenceDuration()
end
SWEP.RBM_SelfForce = 820
SWEP.RBM_ThrowCount = 8
SWEP.RBM_ThrowDistance = 950
SWEP.RBM_ThrowSpread = 12

function SWEP:SecondaryAttack()
    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if CurTime() < self:GetNextSecondaryFire() then return end
    if ply.GhostActive then return end

    self:SetNextSecondaryFire(CurTime() + 6)

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_DRAW)

    self.Idle = 0
    if IsValid(ply:GetViewModel()) then
        self.IdleTimer = CurTime() + ply:GetViewModel():SequenceDuration()
    end

    ApplyBookEffect(ply, "culinaryr", "Fridge Blast Cooldown", 6, Color(200, 180, 180))
    timer.Simple(6, function()
        if IsValid(ply) then RemoveBookEffect(ply, "culinaryr") end
    end)

    ply:EmitSound("physics/metal/metal_box_break1.wav", 100, 60)
    ply:ViewPunch(Angle(
        math.Rand(-12, -5),
        math.Rand(-5, 5),
        math.Rand(-10, 10)
    ))

    if SERVER then
        -- Прыжок
        ply:SetGroundEntity(NULL)
        local vel = ply:GetVelocity()
        ply:SetVelocity(vel + Vector(0, 0, 200))
        ply:SetLocalVelocity(vel + Vector(0, 0, 200))

        -- 8 снарядов веером
        for i = 1, self.RBM_ThrowCount do
            local choice = table.Random(self.R_Throwables)
            if not choice then continue end

            local angle = (i - 1) * (360 / self.RBM_ThrowCount)
            angle = angle + math.Rand(-self.RBM_ThrowSpread, self.RBM_ThrowSpread)

            local dir = Angle(0, ply:EyeAngles().y + angle, 0):Forward()

            self:SpawnRBMThrowable(ply, choice, dir)
        end
    end
end
function SWEP:SpawnRBMThrowable(ply, choice, direction)
    if not SERVER then return end
    if not IsValid(ply) then return end
    if not choice then return end

    local ent = ents.Create("prop_physics")
    if not IsValid(ent) then return end

    ent:SetModel(choice.model)
    ent:SetPos(ply:GetShootPos() + direction * 15 + Vector(0, 0, 10))
    ent:SetAngles(AngleRand())
    ent:Spawn()
    ent:Activate()

    local phys = ent:GetPhysicsObject()
    if IsValid(phys) then
        phys:SetVelocity(direction * self.RBM_ThrowDistance + Vector(0, 0, math.Rand(80, 180)))
        phys:AddAngleVelocity(VectorRand() * 700)
    end

    ent:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
    ent:SetOwner(ply)
    ent.BingeOwner = ply

    -------------------------------------------------
    -- КОЛЛИЗИЯ: бьёт всех, кого можно
    -------------------------------------------------
    ent:AddCallback("PhysicsCollide", function(ent, data)
        if not IsValid(ent) then return end

        local hitEnt = data.HitEntity
        if not IsValid(hitEnt) then
            ent:Remove()
            return
        end

        -- Проверка через базу
        if self:IsDamageableEntity(hitEnt) then
            local dmginfo = DamageInfo()
            dmginfo:SetAttacker(ply)
            dmginfo:SetInflictor(self)
            dmginfo:SetDamage(choice.damage)
            dmginfo:SetDamageType(DMG_SLASH)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmginfo, LOTB_DAMAGE_TYPES.PHYSICAL) end
            dmginfo:SetDamagePosition(hitEnt:WorldSpaceCenter())
            hitEnt:TakeDamageInfo(dmginfo)

            -- Эффект
            if choice.effect == "ignite" then
                if hitEnt.Ignite then
                    if LOTB_MarkMagicalBurn then LOTB_MarkMagicalBurn(hitEnt, choice.duration or 4) end
                    hitEnt:Ignite(choice.duration or 4, 0)
                end
            elseif choice.effect == "freeze" then
                if hitEnt:IsPlayer() then
                    hitEnt:Freeze(true)
                    timer.Simple(choice.duration or 1.5, function()
                        if IsValid(hitEnt) then hitEnt:Freeze(false) end
                    end)
                elseif hitEnt:IsNPC() and hitEnt.Fire then
                    hitEnt:Fire("Freeze", "", choice.duration or 1.5)
                end
            elseif choice.effect == "launch" then
                if hitEnt:IsPlayer() then
                    hitEnt:SetVelocity(Vector(0, 0, 200))
                elseif hitEnt:IsNPC() then
                    hitEnt:SetVelocity(Vector(0, 0, 200))
                end
            end
        end

        ent:Remove()
    end)

    timer.Simple(8, function()
        if IsValid(ent) then ent:Remove() end
    end)
end
SWEP.R_ThrowCooldown = 6 
SWEP.R_ThrowDistance = 1200

SWEP.R_Throwables = {
    {
        model = "models/props_interiors/pot02a.mdl", -- кувшин
        damage = 15,
        effect = "ignite",
        duration = 4
    },
    {
        model = "models/props_junk/meathook001a.mdl", -- крюк
        damage = 25,
        effect = "freeze",
        duration = 1.5
    },
    {
        model = "models/props_junk/watermelon01.mdl", -- арбуз
        damage = 10,
        effect = "launch",
        duration = nil
    }
}

SWEP.NextRThrow = 0

function SWEP:Reload()
    if not IsFirstTimePredicted() then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if CurTime() < (self.NextRThrow or 0) then return end
    self.NextRThrow = CurTime() + self.R_ThrowCooldown

    ply:ViewPunch(Angle(math.Rand(-25, 5), math.Rand(-5, 5), math.Rand(-10, 10)))
    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_MISSCENTER)

    self.Idle = 0
    if IsValid(ply:GetViewModel()) then
        self.IdleTimer = CurTime() + ply:GetViewModel():SequenceDuration()
    end

    ply:EmitSound("weapons/slam/throw.wav", 90, 100)

    ApplyBookEffect(ply, "culinary", "Culinary Rampage Cooldown", 6, Color(200, 180, 180))
    timer.Simple(6, function()
        if IsValid(ply) then RemoveBookEffect(ply, "culinary") end
    end)

    if SERVER then
        local choice = table.Random(self.R_Throwables)
        if not choice then return end

        local ent = ents.Create("prop_physics")
        if not IsValid(ent) then return end

        ent:SetModel(choice.model)
        ent:SetPos(ply:GetShootPos() + ply:GetAimVector() * 20)
        ent:SetAngles(AngleRand())
        ent:Spawn()
        ent:Activate()

        local phys = ent:GetPhysicsObject()
        if IsValid(phys) then
            phys:SetVelocity(ply:GetAimVector() * self.R_ThrowDistance + Vector(0, 0, 200))
            phys:AddAngleVelocity(VectorRand() * 500)
        end

        ent:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
        ent:SetOwner(ply)
        ent.BingeOwner = ply

        ent:AddCallback("PhysicsCollide", function(ent, data)
            local hitEnt = data.HitEntity
            if IsValid(hitEnt) and self:IsDamageableEntity(hitEnt) then
                local dmginfo = DamageInfo()
                dmginfo:SetAttacker(ply)
                dmginfo:SetInflictor(self)
                dmginfo:SetDamage(choice.damage)
                dmginfo:SetDamageType(DMG_SLASH)
                if LOTB_SetDamageType then LOTB_SetDamageType(dmginfo, LOTB_DAMAGE_TYPES.PHYSICAL) end
                dmginfo:SetDamagePosition(hitEnt:WorldSpaceCenter())
                hitEnt:TakeDamageInfo(dmginfo)

                if choice.effect == "ignite" then
                    if hitEnt.Ignite then
                        if LOTB_MarkMagicalBurn then LOTB_MarkMagicalBurn(hitEnt, choice.duration or 4) end
                        hitEnt:Ignite(choice.duration or 4, 0)
                    end
                elseif choice.effect == "freeze" then
                    if hitEnt:IsPlayer() then
                        hitEnt:Freeze(true)
                        timer.Simple(choice.duration or 1.5, function()
                            if IsValid(hitEnt) then hitEnt:Freeze(false) end
                        end)
                    elseif hitEnt:IsNPC() and hitEnt.Fire then
                        hitEnt:Fire("Freeze", "", choice.duration or 1.5)
                    end
                elseif choice.effect == "launch" then
                    if hitEnt:IsPlayer() or hitEnt:IsNPC() then
                        hitEnt:SetVelocity(Vector(0, 0, 200))
                    end
                end
            end

            ent:Remove()
        end)

        timer.Simple(8, function()
            if IsValid(ent) then ent:Remove() end
        end)
    end
end
if SERVER then
    SWEP.FoodWeapons = {
        "weapon_book_watermelon",
        "weapon_book_beans",
        "weapon_book_cola",
        "weapon_book_offal",
        "weapon_book_chinese"
    }

    -- =========================================================
    -- Вспомогательные: чей это удар/проп
    -- =========================================================
    local function IsBingeInflictor(inflictor)
        if not IsValid(inflictor) then return false end

        -- Оружие
        if inflictor:IsWeapon() then
            return inflictor:GetClass() == "weapon_book_binge"
        end

        -- Метательный проп: помечен BingeOwner = ply
        if inflictor.BingeOwner ~= nil then
            return true
        end

        -- На всякий случай: если инфликтор — сам игрок (например, melee-хук)
        if inflictor:IsPlayer() then
            local wep = inflictor:GetActiveWeapon()
            return IsValid(wep) and wep:GetClass() == "weapon_book_binge"
        end

        return false
    end

    -- =========================================================
    -- Вспомогательные: можно ли получить еду с этой цели
    --   • игрок/NextBot/NPC/крип — только враг
    --   • свои крипы/свои игроки — нельзя
    -- =========================================================
    local function CanDropFoodFrom(attacker, target)
        if not IsValid(attacker) or not IsValid(target) then return false end

        -- Игрок
        if target:IsPlayer() then
            local at = attacker:Team()
            local tt = target:Team()
            return (at == 2 or at == 3) and (tt == 2 or tt == 3) and at ~= tt
        end

        -- NPC, NextBot и существа режима. Нейтральные существа
        -- должны давать еду и вне DotA-режима, где Team() игрока обычно 0.
        if not target:IsNPC() and not target:IsNextBot() and target.CreepClass == nil then
            return false
        end

        local tTeam = target.TeamIdAssign
        if tTeam == nil and target.GetTeamId then
            tTeam = target:GetTeamId()
        end

        local aTeam = attacker:Team()

        -- Не выдаём еду за союзных существ, если обе стороны имеют команды.
        if tTeam ~= nil and tTeam ~= 0
            and aTeam ~= nil and aTeam ~= 0
            and tTeam == aTeam then
            return false
        end

        return true
    end

    local function GiveBingeFood(attacker, target)
        if not IsValid(attacker) or not attacker:IsPlayer() then return end
        if not IsValid(target) or not CanDropFoodFrom(attacker, target) then return end

        -- 50% chance, matching the weapon's passive description.
        if math.random() > 0.5 then return end

        local wpn = attacker:GetActiveWeapon()
        if not IsValid(wpn) or not wpn.FoodWeapons or #wpn.FoodWeapons == 0 then
            -- The weapon may have been switched after the killing hit.
            wpn = SWEP
            if not wpn or not wpn.FoodWeapons or #wpn.FoodWeapons == 0 then return end
        end

        local choice = table.Random(wpn.FoodWeapons)
        if choice then
            if GiveBookFood then
                GiveBookFood(attacker, choice)
            else
                attacker:Give(choice)
            end
            attacker:ChatPrint("You found some food: " .. choice .. "!")
            attacker:EmitSound("npc/barnacle/barnacle_crunch3.wav", 100, 100)
        end
    end

    -- Add a charge to an existing food weapon, otherwise give a new one.
    function GiveBookFood(ply, class)
        if not IsValid(ply) or not ply:IsPlayer() or not isstring(class) then return nil end

        local existing = ply:GetWeapon(class)
        if IsValid(existing) then
            existing:SetFoodCharges(math.max(existing:GetFoodCharges(), 1) + 1)
            return existing
        end

        local given = ply:Give(class)
        if IsValid(given) and given.SetFoodCharges then
            given:SetFoodCharges(math.max(given:GetFoodCharges(), 1))
        end
        return given
    end

    hook.Add("PlayerCanPickupWeapon", "BookFood_StackPickup", function(ply, wep)
        if not IsValid(ply) or not IsValid(wep) then return end
        local stored = weapons.GetStored(wep:GetClass())
        if not stored or stored.Base ~= "weapon_book_food" then return end

        local existing = ply:GetWeapon(wep:GetClass())
        if not IsValid(existing) then return end

        existing:SetFoodCharges(math.max(existing:GetFoodCharges(), 1) + 1)
        wep:Remove()
        return false
    end)

    hook.Add("EntityTakeDamage", "Binge_FoodDrop", function(target, dmginfo)
        if not IsValid(target) or target.CreepClass ~= nil then return end
        if target.Health and target:Health() - dmginfo:GetDamage() > 0 then return end

        local attacker  = dmginfo:GetAttacker()
        local inflictor = dmginfo:GetInflictor()

        if not IsValid(attacker) or not attacker:IsPlayer() then return end
        if not IsBingeInflictor(inflictor) then return end
        GiveBingeFood(attacker, target)
    end)

    -- DotA creeps handle lethal damage in their own damage hook: they set
    -- engine damage to zero and call Die() manually. EntityTakeDamage therefore
    -- cannot reliably detect their final hit, so the creep base emits this event.
    hook.Add("LOTB_BingeCreepKilled", "Binge_FoodDrop_DotaCreep", function(attacker, target, dmginfo)
        if not IsValid(attacker) or not attacker:IsPlayer() then return end
        if not IsValid(target) or target.CreepClass == nil then return end

        local inflictor = IsValid(dmginfo) and dmginfo:GetInflictor() or NULL
        if not IsBingeInflictor(inflictor) then return end
        GiveBingeFood(attacker, target)
    end)
end
if SERVER then

    hook.Add("ShouldCollide", "BingeEater_ProjectileOwnerCollision", function(ent1, ent2)

        if IsValid(ent1) and ent1.BingeOwner == ent2 then
            return false
        end

        if IsValid(ent2) and ent2.BingeOwner == ent1 then
            return false
        end

    end)

end

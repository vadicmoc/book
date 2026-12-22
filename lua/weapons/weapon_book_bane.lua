if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
	util.AddNetworkString("TetherbaneDashTrail")
	util.AddNetworkString("TetherbaneRiftSpawn")
	 util.AddNetworkString("TetherbaneRiftClose")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.CustomDrawSound = "weapons/book_sword_draw.wav"
SWEP.PrintName = "'Tetherbane' Ripper Sword"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "knife"
SWEP.ViewModelFOV = 85
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_pistol.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(28.024, 10.778, -43.114) },
	["ValveBiped.Bip01_L_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(2.156, -45.269, 0) },
	["ValveBiped.Bip01_L_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -12.934, 0) },
	["ValveBiped.Bip01_L_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 8.623, 0) },
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(2.156, -2.515, -5.03), angle = Angle(28.024, 15.09, -47.425) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(2.156, -12.934, 90.539) },
	["ValveBiped.Bip01_L_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(-3.952, 0.719, 1.437), angle = Angle(45.269, 10.778, -12.934) },
	["ValveBiped.Bip01_R_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-19.401, 40.958, -15.09) },
	["ValveBiped.Bip01_R_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-6.467, 86.228, 0) },
	["ValveBiped.Bip01_R_Finger11"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 25.868, 0) },
	["ValveBiped.Bip01_R_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-4.311, 86.228, 0) },
	["ValveBiped.Bip01_R_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 94.85, 0) },
	["ValveBiped.Bip01_R_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-4.311, 103.473, 0) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(-6.467, -1.078, 0.719), angle = Angle(4.311, 28.024, -10.778) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-34.491, -38.802, 23.713) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 1.796, 0), angle = Angle(0, 0, -10.778) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0, 0, 0)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["1"] = { type = "Model", model = "models/props_c17/TrapPropeller_Engine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(3.665, -1.59, -2.921), angle = Angle(0, -74.717, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["611"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -1), angle = Angle(0, 129.05701, 0), size = Vector(0.35, 0.35, 0.35), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["611+"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -2), angle = Angle(0, 129.05701, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["611++"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -3), angle = Angle(0, 129.05701, 0), size = Vector(0.15, 0.15, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["611161"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1", pos = Vector(-0.717, 0.868, -6.822), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["6111611"] = { type = "Model", model = "models/props_junk/propane_tank001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 8.5), angle = Angle(0, -74.717, 0), size = Vector(0.4, 0.4, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props_c17/canister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(5.589, 1.917, -1.064), angle = Angle(22.642, -45.283, -167.547), size = Vector(0.3, 0.3, 0.35), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_wasteland/tugboat02", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_c17/gravestone001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(2.58, 1.357, -34.465), angle = Angle(180, 90, 0), size = Vector(0.1, 0.15, 0.7), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/pipesystem01a_skin2", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_c17/TrapPropeller_Blade.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0.857, 1.997, -32.252), angle = Angle(1, 90, -90), size = Vector(0.5, 0.85, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11c"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.277, -5.181, 1.377), angle = Angle(-84.072, -81.916, 0)},
	["element_name61"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade004a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 6), angle = Angle(90, 90, 0), size = Vector(0.2, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name61+"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade004a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 6), angle = Angle(90, 90, 22.642), size = Vector(0.2, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name61++"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade004a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 6), angle = Angle(90, 90, 40.755), size = Vector(0.2, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name61+++"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade004a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 6), angle = Angle(90, 90, 58.868), size = Vector(0.2, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["1"] = { type = "Model", model = "models/props_c17/TrapPropeller_Engine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(3.665, -1.59, -2.921), angle = Angle(0, -74.717, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["611"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -1), angle = Angle(0, 129.05701, 0), size = Vector(0.35, 0.35, 0.35), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["611+"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -2), angle = Angle(0, 129.05701, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["611++"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, -3), angle = Angle(0, 129.05701, 0), size = Vector(0.15, 0.15, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["611161"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1", pos = Vector(-0.717, 0.868, -6.822), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["6111611"] = { type = "Model", model = "models/props_junk/propane_tank001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 6), angle = Angle(0, -74.717, 0), size = Vector(0.5, 0.5, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props_c17/canister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.1, 1.238, -0.464), angle = Angle(40.755, 0, 180), size = Vector(0.3, 0.3, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_wasteland/tugboat02", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_c17/gravestone001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(2.58, 1.357, -34.465), angle = Angle(180, 90, 0), size = Vector(0.1, 0.15, 0.7), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/pipesystem01a_skin2", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_c17/TrapPropeller_Blade.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0.857, 1.997, -32.252), angle = Angle(1, 90, -90), size = Vector(0.5, 0.85, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11c"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.277, -5.181, 1.377), angle = Angle(-84.072, -81.916, 0)},
	["element_name61"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade004a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 3), angle = Angle(90, 90, 0), size = Vector(0.2, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name61+"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade004a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 3), angle = Angle(90, 90, 22.642), size = Vector(0.2, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name61++"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade004a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 3), angle = Angle(90, 90, 40.755), size = Vector(0.2, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name61+++"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade004a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 3), angle = Angle(90, 90, 58.868), size = Vector(0.2, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}




SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = false

SWEP.LMB_Damage   = 18
SWEP.LMB_Range    = 95
SWEP.LMB_Angle    = math.cos(math.rad(20))
SWEP.LMB_Cooldown = 1.5
SWEP.Rip_Duration = 2
SWEP.Rip_TickRate = 0.1
SWEP.Rip_Damage = 2.5

SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"
SWEP.Purpose = "A fractured blade forged from rifted void material. It's blade hurts the very soul of the victim and the wielder, letting fate take away the last breath."
SWEP.Instructions = "LMB - Slash & Saw(requires closer range); RMB - Ripper Step; R - Blood Rend. Rifts collapse violently when their duration ends."
function SWEP:StartRip(ent)
    if not SERVER then return end
    if not IsValid(ent) then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local id = "TetherbaneRip_" .. self:EntIndex()
    local endTime = CurTime() + self.Rip_Duration

    timer.Create(id, self.Rip_TickRate, 0, function()
        if not IsValid(self) or not IsValid(ply) or not IsValid(ent) then
            timer.Remove(id)
            return
        end

        if CurTime() >= endTime then
            timer.Remove(id)
            return
        end

        local dist = ply:GetPos():Distance(ent:GetPos())
        if dist > 100 then
            timer.Remove(id)
            return
        end

        local dir = (ent:WorldSpaceCenter() - ply:GetShootPos()):GetNormalized()
        if dir:Dot(ply:GetAimVector()) < 0.7 then
            timer.Remove(id)
            return
        end

        if not self:IsDamageableEntity(ent) then
            timer.Remove(id)
            return
        end

        ply:ViewPunch(Angle(math.Rand(-3,3), math.Rand(-3,3), math.Rand(-3,3)))

        -- Урон + партикль попадания (рана) через базу
                -- Урон через базу (без bulletFx, чтобы не дублировать)
        local fakeTr = {
            Hit       = true,
            Entity    = ent,
            HitPos    = ent:WorldSpaceCenter(),
            HitNormal = -dir,
        }
        self:ApplyMeleeHit(fakeTr, self.Rip_Damage, 0,
            bit.bor(DMG_SLASH, DMG_ALWAYSGIB), false)

        -- Явная рана: FireBullets в цель (как старый код)
        if ply.FireBullets then
            local bullet = {
                Num        = 1,
                Src        = ply:GetShootPos(),
                Dir        = dir,
                Distance   = ply:GetShootPos():Distance(ent:WorldSpaceCenter()) + 100,
                Spread     = Vector(0, 0, 0),
                Tracer     = 0,
                Force      = 0,
                Damage     = 0,
                AmmoType   = "none",
                DamageType = DMG_BULLET,   -- пулевой эффект = кровь/рана
            }
            ply:FireBullets(bullet)
        end

        ply:SetAnimation(PLAYER_ATTACK1)
        self:SendWeaponAnim(ACT_VM_DRAW)
        self:SetNextPrimaryFire(CurTime() + 1)
        self.Idle = 0
local vm = ply:GetViewModel()
if IsValid(vm) then
    self.IdleTimer = CurTime() + vm:SequenceDuration()
end

        ent:EmitSound("ambient/machines/slicer"..math.random(1,4)..".wav", 75, 100)
    end)
end

function SWEP:DoSimpleSlash()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local startPos = ply:GetShootPos()
    local forward  = ply:GetAimVector()
    local range    = self.LMB_Range
    local hitEnts  = {}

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
        if not self:IsDamageableEntity(ent) then break end

        hitEnts[ent] = true

        local damage = self.LMB_Damage * (1 - (i - 1) * 0.2)

        -- Урон + кровь + рана/декаль через базу
        self:ApplyMeleeHit(tr, damage, 600, DMG_SLASH, true)

        -- Распил только по «живым» целям (турели не пилим)
        if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
            self:StartRip(ent)
        end

        ent:EmitSound("weapons/knife/knife_hit1.wav", 90, 70)

        startPos = tr.HitPos + forward * 10
        range = self.LMB_Range - (startPos - ply:GetShootPos()):Length()
        if range <= 0 then break end
    end

 self.Idle = 0
local vm = ply:GetViewModel()
if IsValid(vm) then
    self.IdleTimer = CurTime() + vm:SequenceDuration()
end
end
function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end
    if CurTime() < self:GetNextPrimaryFire() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end
	if ply.GhostActive then return end
    self:SetNextPrimaryFire(CurTime() + self.LMB_Cooldown)

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_MISSCENTER)
	   self.Idle = 0
    self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 90, 70)
						                        ply:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-10,10), math.Rand(-10,10)))

    if SERVER then
        self:DoSimpleSlash()
    end
end

function SWEP:Think()
    local ply = self:GetOwner()
	
	 if SERVER and self.ActiveRifts then

        for i = #self.ActiveRifts, 1, -1 do

            local rift = self.ActiveRifts[i]

            if CurTime() > rift.removeTime then

                -- финальный взрыв если не сработал
                self:RiftExplode(rift.pos, rift.owner, self.RiftDamageExpire)
self:CloseRift(rift)
net.Start("TetherbaneRiftClose")
    net.WriteVector(rift.pos)
net.Broadcast()
                table.remove(self.ActiveRifts, i)
                continue
            end

            -- не активен ещё
            if not rift.active and CurTime() >= rift.nextCheck then
                rift.active = true
            end

            -- проверка активации врагом
     if rift.active and not rift.triggered then
    for _, ent in ipairs(ents.FindInSphere(rift.pos, self.RiftRadius)) do
        if not IsValid(ent) then continue end
        if ent == rift.owner then continue end
        if not self:IsDamageableEntity(ent) then continue end

        rift.triggered = true
        self:RiftExplode(rift.pos, rift.owner, self.RiftDamageTrigger)
        self:CloseRift(rift)
        net.Start("TetherbaneRiftClose")
            net.WriteVector(rift.pos)
        net.Broadcast()
        table.remove(self.ActiveRifts, i)
        break
    end
end
     
	 end
    end
	
	
if self.DashCharges < self.DashMaxCharges then

    if CurTime() >= self.NextDashCharge then
        self.DashCharges = self.DashCharges + 1
		  if self.DashCharges == 1 then
        RemoveBookEffect(self:GetOwner(), "baned2")
    elseif self.DashCharges == 2 then
        RemoveBookEffect(self:GetOwner(), "baned1")
    end
		local owner = self:GetOwner()

if IsValid(owner) then
    owner:SetNWInt("TetherDashCharges", self.DashCharges)
end
		
        if self.DashCharges < self.DashMaxCharges then
            self.NextDashCharge = CurTime() + self.DashRechargeTime
        end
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


function SWEP:Initialize()
    self:SetHoldType(self.HoldType)
	self.Idle = 0
	local owner = self:GetOwner()
self.IdleTimer = CurTime() + 1
	 self.DashCharges = self.DashMaxCharges
	if IsValid(owner) then
    owner:SetNWInt("TetherDashCharges", self.DashCharges)
end
    self.NextDashCharge = 0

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

SWEP.DashRange = 300
SWEP.DashDamage = 24

SWEP.DashMaxCharges = 2
SWEP.DashRechargeTime = 8
function SWEP:GetDashPosition()

    local ply = self:GetOwner()

    local dir = ply:GetAimVector()
    dir.z = 0
    dir:Normalize()

    local pos = ply:GetPos()

    for i = 1, 25 do

        local nextPos = pos + dir * 10

        local tr = util.TraceHull({
            start = pos,
            endpos = nextPos,

            mins = Vector(-16,-16,0),
            maxs = Vector(16,16,72),

            filter = function(ent)

                if ent == ply then return false end
                if ent:IsPlayer() then return false end
                if ent:IsNPC() then return false end

                return true
            end,

            mask = MASK_SOLID
        })

        if tr.Hit then
            return pos
        end

        pos = nextPos
    end

    return pos
end

function SWEP:DealDashDamage(startPos, endPos)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local hit = {}
    local dir = (endPos - startPos):GetNormalized()
    local len = startPos:Distance(endPos)

    for d = 0, len, 40 do
        local pos = startPos + dir * d

        for _, ent in ipairs(ents.FindInSphere(pos, 60)) do
            if hit[ent] then continue end
            if ent == ply then continue end
            if not self:IsDamageableEntity(ent) then continue end

            hit[ent] = true

            -- Мгновенный порез
            local dmg1 = DamageInfo()
            dmg1:SetAttacker(ply)
            dmg1:SetInflictor(self)
            dmg1:SetDamage(2)
            dmg1:SetDamageType(DMG_SLASH)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg1, LOTB_DAMAGE_TYPES.PHYSICAL) end
            dmg1:SetDamagePosition(ent:WorldSpaceCenter())
            ent:TakeDamageInfo(dmg1)

            -- Отложенный разрез
            timer.Simple(0.4, function()
                if not IsValid(ent) or not IsValid(ply) or not IsValid(self) then return end

                local dmg2 = DamageInfo()
                dmg2:SetAttacker(ply)
                dmg2:SetInflictor(self)
                dmg2:SetDamage(14)
                dmg2:SetDamageType(bit.bor(DMG_SLASH, DMG_ALWAYSGIB))
                if LOTB_SetDamageType then LOTB_SetDamageType(dmg2, LOTB_DAMAGE_TYPES.PHYSICAL) end
                dmg2:SetDamagePosition(ent:WorldSpaceCenter())
                ent:TakeDamageInfo(dmg2)

                -- Партикль попадания (рана)
                if ply.FireBullets then
                    local bullet = {
                        Num = 1, Src = ply:GetShootPos(),
                        Dir = (ent:WorldSpaceCenter() - ply:GetShootPos()):GetNormalized(),
                        Distance = 200, Spread = Vector(0,0,0),
                        Tracer = 0, Force = 0, Damage = 0,
                        AmmoType = "none", DamageType = bit.bor(DMG_SLASH, DMG_ALWAYSGIB),
                    }
                    ply:FireBullets(bullet)
                end

                for i = 1, 12 do
                    timer.Simple(i * 0.03, function()
                        if not IsValid(ent) then return end
                        local ed = EffectData()
                        ed:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                        ed:SetNormal(VectorRand():GetNormalized())
                        ed:SetScale(12)
                        util.Effect("BloodImpact", ed, true, true)
                    end)
                end

                ent:EmitSound("ambient/machines/slicer"..math.random(1,4)..".wav", 75, 100)
            end)

            -- Отбрасывание только для физических
            if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
                ent:SetVelocity(dir * 1200 + Vector(0,0,250))
            end
        end
    end
end
function SWEP:SecondaryAttack()

    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()
	
    if self.DashCharges <= 0 then
        return
    end
local cd = math.max(0, self.NextDashCharge - CurTime())

if self.DashCharges == 2 then

    local duration = self.DashRechargeTime

    ApplyBookEffect(
        ply,
        "baned1",
        "Ripper Step Cooldown",
        duration,
        Color(55,0,0,255)
    )

    timer.Simple(duration,function()
        if IsValid(ply) then
       --     RemoveBookEffect(ply,"baned1")
			
        end
    end)

elseif self.DashCharges == 1 then

    local duration =
        math.max(self.NextDashCharge - CurTime(),0)
        + self.DashRechargeTime

    ApplyBookEffect(
        ply,
        "baned2",
        "Ripper Step Cooldown",
        duration-8,
        Color(55,0,0,255)
    )
	    ApplyBookEffect(
        ply,
        "baned1",
        "Ripper Step Cooldown",
        duration,
        Color(55,0,0,255)
    )

    timer.Simple(duration,function()
        if IsValid(ply) then
       --     RemoveBookEffect(ply,"baned2")
        end
    end)

end
    self.DashCharges = self.DashCharges - 1
	ply:SetNWInt("TetherDashCharges", self.DashCharges)
    if self.DashCharges == self.DashMaxCharges - 1 then
        self.NextDashCharge = CurTime() + self.DashRechargeTime
    end
	
    self:SetNextSecondaryFire(CurTime() + 0.2)

    local startPos = ply:GetPos()
    local endPos = self:GetDashPosition()

    if SERVER then

        net.Start("TetherbaneDashTrail")
            net.WriteEntity(ply)
            net.WriteVector(startPos)
            net.WriteVector(endPos)
        net.Broadcast()

        self:DealDashDamage(startPos, endPos)

        ply:SetPos(endPos)

    end
						                        ply:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-10,10), math.Rand(-10,10)))

    ply:SetAnimation(PLAYER_ATTACK1)
self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
   self.Idle = 0
    self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    ply:EmitSound(
        "weapons/fx/nearmiss/bulletltor12.wav",
        150,
        80
    )
end

if CLIENT then
    local mat = Material("effects/beam_generic01")

    hook.Add("PostDrawTranslucentRenderables", "TetherbaneDashTrail", function()

        for _, ply in ipairs(player.GetAll()) do

            local startPos = ply.TetherbaneTrailStart
            local endPos = ply.TetherbaneTrailEnd
            local dieTime = ply.TetherbaneTrailDie

            if not startPos or not endPos or not dieTime then continue end
            if CurTime() > dieTime then continue end

            render.SetMaterial(mat)

            render.DrawBeam(
                startPos + Vector(0,0,40),
                endPos + Vector(0,0,40),
                80,
                1,
                1,
                Color(255, 0, 0)
            )
        end
    end)
end

if CLIENT then
    net.Receive("TetherbaneDashTrail", function()

        local ply = net.ReadEntity()
        local startPos = net.ReadVector()
        local endPos = net.ReadVector()

        if not IsValid(ply) then return end

        ply.TetherbaneTrailStart = startPos
        ply.TetherbaneTrailEnd = endPos
        ply.TetherbaneTrailDie = CurTime() + 0.33
    end)
end

SWEP.RiftCooldown = 6
SWEP.RiftLifetime = 12
SWEP.RiftArmTime = 2
SWEP.RiftRadius = 90
SWEP.RiftDamageTrigger = 40
SWEP.RiftDamageExpire = 25

SWEP.ActiveRifts = SWEP.ActiveRifts or {}

function SWEP:CreateRift(pos, owner)

    local rift = {
        pos = pos,
        owner = owner,
        created = CurTime(),
        nextCheck = CurTime() + self.RiftArmTime,
        active = false,
        triggered = false,
        removeTime = CurTime() + self.RiftLifetime,
        closed = false
    }

    table.insert(self.ActiveRifts, rift)

    if SERVER then

        net.Start("TetherbaneRiftSpawn")
            net.WriteVector(pos)
            net.WriteFloat(rift.removeTime)
        net.Broadcast()

        rift.sound = CreateSound(owner, "weapons/mortar/mortar_explode2.wav")
        rift.sound:Play()
    end
end

function SWEP:Reload() 

    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if self.NextRift and self.NextRift > CurTime() then return end
    self.NextRift = CurTime() + self.RiftCooldown

    -- теневой удар (визуальный фейк)
   ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_MISSCENTER)
							                        ply:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-10,10), math.Rand(-10,10)))

	   self.Idle = 0
    self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 80, 60)
	ApplyBookEffect(ply, "bane1", "Blood Rend Cooldown", 6, Color(115,0,0,255))
			timer.Simple(6,function()
						RemoveBookEffect(ply, "bane1")
			end)
    if SERVER then

        local pos = ply:GetShootPos() + ply:GetAimVector() * 200

        self:CreateRift(pos, ply)

    end
end
function SWEP:CloseRift(rift)

    if rift.closed then return end
    rift.closed = true

    if SERVER then

        local effect = EffectData()
        effect:SetOrigin(rift.pos)
        util.Effect("cball_bounce", effect, true, true)

        if rift.sound then
            rift.sound:Stop()
        end
    end
end
function SWEP:RiftExplode(pos, owner, dmg)
    if not SERVER then return end

    local effect = EffectData()
    effect:SetOrigin(pos)
    util.Effect("cball_explode", effect, true, true)
    util.ScreenShake(pos, 5, 5, 0.5, 400)

    for _, ent in ipairs(ents.FindInSphere(pos, self.RiftRadius)) do
        if not IsValid(ent) then continue end
        if ent == owner then continue end
        if not self:IsDamageableEntity(ent) then continue end

        local d = DamageInfo()
        d:SetAttacker(owner)
        d:SetInflictor(self)
        d:SetDamage(dmg)
        d:SetDamageType(DMG_SLASH)
        if LOTB_SetDamageType then LOTB_SetDamageType(d, LOTB_DAMAGE_TYPES.PHYSICAL) end
        d:SetDamagePosition(ent:WorldSpaceCenter())
        ent:TakeDamageInfo(d)

        ent:EmitSound("ambient/machines/slicer"..math.random(1,4)..".wav", 75, 100)
    end
end
if CLIENT then

    local rifts = {}

    net.Receive("TetherbaneRiftSpawn", function()

        local pos = net.ReadVector()
        local die = net.ReadFloat()

        table.insert(rifts, {
            pos = pos,
            die = die,
            start = CurTime(),
            seed = math.Rand(0, 1000),

            closed = false,
            closing = false,
            closeTime = nil
        })

    end)
	net.Receive("TetherbaneRiftClose", function()

    local pos = net.ReadVector()

    for i = #rifts, 1, -1 do
        if rifts[i].pos:DistToSqr(pos) < 10 then
            table.remove(rifts, i)
        end
    end

end)
    hook.Add("PostDrawTranslucentRenderables", "TetherbaneRiftsDraw", function()

        for i = #rifts, 1, -1 do

            local r = rifts[i]

            -- старт закрытия (по времени жизни)
            if not r.closing and CurTime() >= (r.die - 1.2) then
                r.closing = true
                r.closeTime = CurTime()
            end

            -- удаление после закрытия
            if r.closing and CurTime() > r.closeTime + 1.2 then
                table.remove(rifts, i)
                continue
            end

            local t = CurTime() - r.start

            local closeFactor = 1
            local alphaFactor = 1

            if r.closing then
                local ct = (CurTime() - r.closeTime) / 1.2
                ct = math.Clamp(ct, 0, 1)

                -- схлопывание
                closeFactor = 1 - ct
                alphaFactor = 1 - ct
            end

            -- левитация + дрожание
            local offsetZ = math.sin(t * 3 + r.seed) * 6
            local jitterX = math.sin(t * 6 + r.seed) * 2
            local jitterY = math.cos(t * 6 + r.seed) * 2

            local pos = r.pos + Vector(jitterX, jitterY, offsetZ + 10 * closeFactor)

            local sizeMul = closeFactor

            -- основной разлом
            render.SetMaterial(Material("sprites/orangecore1_gmod"))
            render.DrawSprite(
                pos,
                28 * sizeMul,
                60 * sizeMul,
                Color(255, 50, 80, 220 * alphaFactor)
            )

            -- ядро
            render.SetMaterial(Material("sprites/light_glow02_add"))
            render.DrawSprite(
                pos,
                18 * sizeMul,
                40 * sizeMul,
                Color(255, 0, 40, 255 * alphaFactor)
            )

            -- трещина
            render.SetMaterial(Material("trails/laser"))
            render.DrawBeam(
                pos + Vector(0,0,-30 * sizeMul),
                pos + Vector(0,0,30 * sizeMul),
                6 * sizeMul,
                0,
                1,
                Color(255, 0, 60, 255 * alphaFactor)
            )

            -- частицы (уменьшаются при закрытии)
            local emitter = ParticleEmitter(pos)
            if emitter then

                if math.random() < (0.6 * alphaFactor) then
                    local p = emitter:Add("particles/smokey", pos + VectorRand() * 6 * sizeMul)
                    if p then
                        p:SetVelocity(VectorRand() * 10)
                        p:SetDieTime(0.5)
                        p:SetStartAlpha(150 * alphaFactor)
                        p:SetEndAlpha(0)
                        p:SetStartSize(6 * sizeMul)
                        p:SetEndSize(0)
                        p:SetColor(255, 0, 60)
                        p:SetGravity(Vector(0,0,10))
                    end
                end

                emitter:Finish()
            end
        end
    end)
end

if CLIENT then

    local iconMat = Material("aspects/tile37.png")

    hook.Add("HUDPaint", "TetherbaneDashHUD", function()

        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) then return end
        if wep:GetClass() ~= "weapon_book_bane" then return end

        local max = wep.DashMaxCharges or 2
        local cur = ply:GetNWInt("TetherDashCharges", max)

        local size = 64
        local spacing = 12

        local x = ScrW() - (size * max + spacing * (max - 1)) - 20
        local y = ScrH() - size - 40

        for i = 1, cur do
            surface.SetMaterial(iconMat)
            surface.SetDrawColor(255, 255, 255, 255)

            surface.DrawTexturedRect(
                x + (i - 1) * (size + spacing),
                y,
                size,
                size
            )
        end
    end)

end

function SWEP:Deploy()
    self:PlayCustomDrawSound()


local owner = self:GetOwner()

    if IsValid(owner) then
        owner:SetNWInt("TetherDashCharges", self.DashCharges)
    end


self:SetWeaponHoldType( self.HoldType )
self.Weapon:SendWeaponAnim( ACT_VM_DRAW )
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
return true
end
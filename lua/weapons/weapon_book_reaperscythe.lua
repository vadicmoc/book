if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end


SWEP.Base = "weapon_book_base_melee"
SWEP.CustomDrawSound = "weapons/book_sword_draw.ogg"
SWEP.PrintName = "'Ribcage' Dread Scythe"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"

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
	["11111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111", pos = Vector(0, 0, 24), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(223, 120, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(-0.481, -0.021, -0.672), angle = Angle(-77.605, 0, 0)},
	["1111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1+", pos = Vector(2.046, 31.674, 3.642), angle = Angle(75.449, -97.006, -66.826)},
	["111111111"] = { type = "Sprite", sprite = "effects/arc9_lensflare", bone = "ValveBiped.Bip01_R_Hand", rel = "11111", pos = Vector(1.254, 0.724, 0.406), size = { x = 1, y = 1 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["111111111+"] = { type = "Sprite", sprite = "effects/arc9_lensflare", bone = "ValveBiped.Bip01_R_Hand", rel = "11111", pos = Vector(1.156, -0.718, 0.415), size = { x = 1, y = 1 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["111111111++"] = { type = "Sprite", sprite = "effects/arc9_lensflare", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(3.74, -28.574, -0.098), size = { x = 5, y = 7.5 }, color = Color(246, 166, 243, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["11111111111"] = { type = "Model", model = "models/hunter/triangles/025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111", pos = Vector(4.516, -33.752, 18.413), angle = Angle(0, 81, -90), size = Vector(1.2, 0.2, 0.05), color = Color(216, 61, 655, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["111111111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "11111111111", pos = Vector(15.149, -1.727, 8.201), angle = Angle(0, 21.557, -99.162)},
	["1111111111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(1.021, -21.252, -13.895), angle = Angle(0, 66.826, 90)},
	["element_name1"] = { type = "Model", model = "models/hunter/triangles/075x075mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111", pos = Vector(2.609, -19.664, 22.409), angle = Angle(-90, -8.2, 0), size = Vector(0.07, 0.7, 0.05), color = Color(230, 134, 555, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/hunter/triangles/075x075mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111", pos = Vector(0.451, -3.119, 23.477), angle = Angle(-86.038, 153.96201, -18.113), size = Vector(0.1, 1, 0.01), color = Color(355, 205, 355, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/props_docks/channelmarker_gib01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(5.134, 1.727, -10.206), angle = Angle(180, -120, -11.321), size = Vector(0.15, 0.15, 0.9), color = Color(121, 121, 121, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1121+"] = { type = "Model", model = "models/props_docks/channelmarker_gib01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.037, -1.651, 7.073), angle = Angle(-140.377, 156.226, 86.038), size = Vector(0.1, 0.1, 0.15), color = Color(121, 121, 121, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["11"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1+", pos = Vector(-2.556, 8.808, 3.267), angle = Angle(0, 73.293, 103.473)},
	["11111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111", pos = Vector(0, 0, 24), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(223, 120, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(-0.481, -0.021, -0.672), angle = Angle(-77.605, 0, 0)},
	["1111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1+", pos = Vector(2.046, 31.674, 3.642), angle = Angle(75.449, -97.006, -66.826)},
	["111111111"] = { type = "Sprite", sprite = "effects/arc9_lensflare", bone = "ValveBiped.Bip01_R_Hand", rel = "11111", pos = Vector(1.254, 0.724, 0.406), size = { x = 1, y = 1 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["111111111+"] = { type = "Sprite", sprite = "effects/arc9_lensflare", bone = "ValveBiped.Bip01_R_Hand", rel = "11111", pos = Vector(1.156, -0.718, 0.415), size = { x = 1, y = 1 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["111111111++"] = { type = "Sprite", sprite = "effects/arc9_lensflare", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(3.846, -28.444, 0.168), size = { x = 5, y = 7.5 }, color = Color(214, 124, 242, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["11111111111"] = { type = "Model", model = "models/hunter/triangles/025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111", pos = Vector(4.516, -33.752, 18.413), angle = Angle(0, 81, -90), size = Vector(1.2, 0.2, 0.05), color = Color(216, 61, 655, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["111111111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "11111111111", pos = Vector(15.149, -1.727, 8.201), angle = Angle(0, 21.557, -99.162)},
	["1111111111111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(1.021, -21.252, -13.895), angle = Angle(0, 66.826, 90)},
	["element_name1"] = { type = "Model", model = "models/hunter/triangles/075x075mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111", pos = Vector(2.609, -19.664, 22.409), angle = Angle(-90, -8.2, 0), size = Vector(0.07, 0.7, 0.05), color = Color(230, 134, 455, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/hunter/triangles/075x075mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111", pos = Vector(0.451, -3.119, 23.477), angle = Angle(-86.038, 153.96201, -18.113), size = Vector(0.1, 1, 0.01), color = Color(355, 205, 355, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/props_docks/channelmarker_gib01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(5.443, 2.065, -9.984), angle = Angle(180, -120, -11.321), size = Vector(0.15, 0.15, 0.9), color = Color(121, 121, 121, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1121+"] = { type = "Model", model = "models/props_docks/channelmarker_gib01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.436, -1.912, 6.55), angle = Angle(-140.377, 156.226, 86.038), size = Vector(0.1, 0.1, 0.15), color = Color(121, 121, 121, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}









SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = false

SWEP.LMB_Damage = 42
SWEP.LMB_Range = 70
SWEP.LMB_Angle = math.cos(math.rad(115)) 
SWEP.LMB_Cooldown = 1.2
SWEP.LMB_Lunge = 300 

SWEP.RMB_HeavyDamage = 64
SWEP.RMB_PlayerKnockbackScale = 1 / 3 -- игроки получают втрое меньше отталкивания
SWEP.RMB_HeavyRange = 95
SWEP.RMB_HeavyAngle = math.cos(math.rad(20))
SWEP.RMB_LightDamage = 24
SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"
SWEP.Combo_Min = 0.25
SWEP.Combo_Max = 1
SWEP.Purpose      = "Scythe that once belonged to one of the most bloodthirstiest executioners of the undead army. Main attack slashed in a wide arc. Secondary attack depends on current combo state - if you recently did a primary attack then secondary attack will make another reaping slash(if you pressed secondary attack too late - you will miss combo). Otherwise, secondary attack does a Hook Slash that swipes in a thin line and launched your target. Use Reload to start spinning attack. While spinning - take 50% damage. Killing enemies with this weapon steals their soul, granting you some health."

SWEP.Instructions = "LMB - Reaping Slash, RBM - Hook Slash/Reaping Slash Combo, R - Reaper's Harvest"

function SWEP:DoScytheSlash(damage, range, dot, launch)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self:ApplyConeHit(
        range,
        dot,
        damage,
        1200,
        function(ent, dir, actualDamage)
            if launch and (ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot()) then
                local launchScale = ent:IsPlayer() and (self.RMB_PlayerKnockbackScale or (1 / 3)) or 1
                ent:SetVelocity((dir * 450 + Vector(0, 0, 420)) * launchScale)
            end

            ent:EmitSound("weapons/knife/knife_hit1.wav", 100, 60)
            ply:EmitSound("weapons/knife/knife_hit1.wav", 100, 60)

            sound.Play("weapons/knife/knife_hit1.wav", ent:GetPos(), 100, 90)
        end,
        true, -- bulletFx: рана через FireBullets
        self.RMB_PlayerKnockbackScale or (1 / 3)
    )
end
-- Первый удар (ЛКМ) использует направленный замах из weapon_book_base_melee.
-- RMB-комбо ниже остаётся мгновенным и не требует выбора направления.
SWEP.DirectionalSwingAnimationDelay = 0.2
SWEP.DirectionalSwingMaxHoldTime = 0.8
-- Настройки кастомного замаха:
SWEP.DirectionalSwingLength = 110      -- дальность удара и длина воздушного следа (Dark Arts: 75)
SWEP.DirectionalSwingWidth = 24        -- радиус хитбокса (Dark Arts: 14)
SWEP.DirectionalSwingVisualWidth = 16  -- визуальная толщина следа (Dark Arts: 8)
SWEP.DirectionalSwingColor = Color(190, 65, 225, 235)
SWEP.DirectionalSwingRange = 70        -- резервное значение для совместимости
SWEP.DirectionalSwingHull = 14         -- резервное значение для старых настроек
SWEP.DirectionalSwingDamage = 42
SWEP.DirectionalSwingForce = 1200
SWEP.DirectionalSwingMaxAngle = 115
SWEP.DirectionalSwingBulletFx = true

function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end
    if CurTime() < self:GetNextPrimaryFire() then return end
    if self.IsUlting or self.DirectionalSwingActive then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if not self:StartDirectionalSwing() then return end

    -- Блокируем повторный ЛКМ на время подготовки взмаха.
    self:SetNextPrimaryFire(CurTime() + self.DirectionalSwingMaxHoldTime)
end

function SWEP:OnDirectionalSwingAnimation()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 100, 80)
    ply:ViewPunch(Angle(
        math.Rand(-10, 10),
        math.Rand(-50, 10),
        math.Rand(-10, 10)
    ))

    -- Сохраняем характерный рывок косы, но выполняем его вместе с анимацией.
    ply:SetVelocity(ply:GetAimVector() * self.LMB_Lunge)

    self.Idle = 0
    if IsValid(ply:GetViewModel()) then
        self.IdleTimer = CurTime() + ply:GetViewModel():SequenceDuration()
    end
end

function SWEP:OnDirectionalSwingComplete()
    -- Окно RMB-комбо начинается после фактического завершения замаха,
    -- а не в момент нажатия ЛКМ.
    self.LastLMBTime = CurTime()
end

function SWEP:SecondaryAttack()
    if not IsFirstTimePredicted() then return end
    if CurTime() < self:GetNextSecondaryFire() then return end
    if self.IsUlting or self.DirectionalSwingActive then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local dt = CurTime() - (self.LastLMBTime or -math.huge)

    if dt >= self.Combo_Min and dt <= self.Combo_Max then
        self:SetNextPrimaryFire(CurTime() + self.LMB_Cooldown)
        self:SetNextSecondaryFire(CurTime() + self.LMB_Cooldown)

        ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_MISSCENTER)
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 100, 130)
	    ply:SetVelocity(ply:GetAimVector() * self.LMB_Lunge * 2)
							                        ply:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-10,50), math.Rand(-10,10)))

self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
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
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 100, 20)
					                        ply:ViewPunch(Angle(math.Rand(-60,-10), math.Rand(-10,10), math.Rand(-10,10)))

self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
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
SWEP.UltRadius         = 150

-- УРОН
SWEP.UltDamage         = 9.6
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
	    self:SetHoldType("revolver")

    self.IsUlting = true
	    self:SetBladestormReaper(1)
	ply:SetNWBool("ReaperThirdPerson", true)
    self.NextUltTime = CurTime() + self.UltCooldown

    self:SetNextPrimaryFire(CurTime() + self.UltDuration)
    self:SetNextSecondaryFire(CurTime() + self.UltDuration)

    ply:EmitSound("vo/npc/barney/ba_hereitcomes.wav", 100, 64)
	ply:EmitSound("vo/npc/barney/ba_hereitcomes.wav", 100, 63)
	ply:EmitSound("vo/npc/barney/ba_hereitcomes.wav", 100, 62)
	ApplyBookEffect(ply,"deathswing","Reaper's Harvest",4,Color(140,0,140,255))
	timer.Simple(4,function()
	RemoveBookEffect(ply,"deathswing")
	ApplyBookEffect(ply,"deathswingcd","Reaper's Harvest Cooldown",8,Color(100,0,100,255))

	end)
	timer.Simple(12,function()
		RemoveBookEffect(ply,"deathswingcd")

	end)
    if SERVER then
        self:StartBladeStorm()
    end
end
SWEP.UltSpinSpeed = 580 

function SWEP:Think()
    -- This SWEP overrides the base Think, so it must explicitly update
    -- the shared directional melee state machine.
    self:UpdateDirectionalSwing()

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

        for _, ent in ipairs(ents.FindInSphere(ply:GetPos(), self.UltRadius)) do
            if not IsValid(ent) then continue end
            if ent == ply then continue end
            if not self:IsDamageableEntity(ent) then continue end

            local dmg = DamageInfo()
            dmg:SetDamage(self.UltDamage)
            dmg:SetDamageType(DMG_SLASH)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
            dmg:SetAttacker(ply)
            dmg:SetInflictor(self)
            dmg:SetDamagePosition(ent:WorldSpaceCenter())

            local direction = ent:GetPos() - ply:GetPos()
            if direction:LengthSqr() > 0 then
                direction:Normalize()
            else
                direction = Vector(0, 0, 1)
            end
            dmg:SetDamageForce(direction * 200)

            ent:TakeDamageInfo(dmg)

            for c = 1, 2 do
                timer.Simple(c * 0.05, function()
                    if not IsValid(ent) then return end
                    local ed = EffectData()
                    ed:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                    ed:SetNormal(VectorRand():GetNormalized())
                    ed:SetScale(12)
                    util.Effect("BloodImpact", ed, true, true)
                end)
            end

            if ent:IsPlayer() then
                ent:ViewPunch(Angle(math.Rand(-5, 5), math.Rand(-5, 5), math.Rand(-5, 5)))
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

    hook.Add("CalcView", "Reaper_ThirdPersonView", function(ply, pos, angles, fov)

        if not ply:GetNWBool("ReaperThirdPerson") then return end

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
        dmg:ScaleDamage(0.5)
    end
end)
SWEP.KillHeal_Player = 35
SWEP.KillHeal_NPC    = 22
SWEP.KillHeal_MaxHP  = 150

if SERVER then

local function ReaperScytheHeal(attacker, weapon, victim)

    if not IsValid(attacker) then return end
    if not attacker:IsPlayer() then return end
    if not IsValid(weapon) then return end
    if weapon:GetClass() ~= "weapon_book_reaperscythe" then return end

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


hook.Add("OnNPCKilled", "ReaperScythe_KillHeal_NPC", function(npc, attacker, inflictor)

    local weapon

    if IsValid(inflictor) and inflictor:IsWeapon() then
        weapon = inflictor
    elseif IsValid(attacker) and attacker:IsPlayer() then
        weapon = attacker:GetActiveWeapon()
    end

    ReaperScytheHeal(attacker, weapon, npc)

end)


hook.Add("PlayerDeath", "ReaperScythe_KillHeal_Player", function(victim, inflictor, attacker)

    local weapon

    if IsValid(inflictor) and inflictor:IsWeapon() then
        weapon = inflictor
    elseif IsValid(attacker) and attacker:IsPlayer() then
        weapon = attacker:GetActiveWeapon()
    end

    ReaperScytheHeal(attacker, weapon, victim)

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

    hook.Add("Think", "SCK_reaperscythe", function()

        for _, ply in ipairs(player.GetAll()) do

            if not IsValid(ply) then continue end

            local wep = ply:GetActiveWeapon()
            if not IsValid(wep) then continue end

            if wep:GetClass() ~= "weapon_book_reaperscythe" then continue end

            if not wep.VElements then continue end
            if not wep.WElements then continue end

            local mode = wep:GetBladestormReaper()

            local angu = AngsMode[mode]
            local posi = PosMode[mode]

            if not angu or not posi then continue end

            -- ViewModel
            for name, el in pairs(wep.VElements) do

                if string.find(name, "element_name111", 1, true) then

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

                if string.find(name, "element_name111", 1, true) then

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

        victim:SetNWBool("ReaperThirdPerson", false)
        victim.BladestormDR = false

        local wep = victim:GetWeapon("weapon_book_reaperscythe")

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
        ply:SetNWBool("ReaperThirdPerson", false)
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
        ply:SetNWBool("ReaperThirdPerson", false)
        ply.BladestormDR = false
    end
		self:Holster()
end
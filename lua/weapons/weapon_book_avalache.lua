AddCSLuaFile()

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Avalanche' Frost Glaive"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"

SWEP.Spawnable = true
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
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(6.325, 1.078, 0), angle = Angle(-3.253, -35.783, -29.277) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(53.133, -5.422, 92.169) },
	["ValveBiped.Bip01_L_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(-4.157, -0.542, 5.964), angle = Angle(46.627, 14.096, -11.928) },
	["ValveBiped.Bip01_R_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 53.133, 0) },
	["ValveBiped.Bip01_R_Finger11"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 33.614, 0) },
	["ValveBiped.Bip01_R_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 68.313, 0) },
	["ValveBiped.Bip01_R_Finger21"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 33.614, 0) },
	["ValveBiped.Bip01_R_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 90, 0) },
	["ValveBiped.Bip01_R_Finger31"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 24.94, 0) },
	["ValveBiped.Bip01_R_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 85.663, 0) },
	["ValveBiped.Bip01_R_Finger41"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 35.783, 0) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-9.759, 48.795, 50.964) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(18.434, -24.94, 79.157) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-5.422, -9.759, 11.928) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(-3.68, 0, -0.88)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["blade"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(29.526, 9.404, -103.01456), angle = Angle(167.38901, 132.994, -82.548), size = Vector(1, 20, 1), color = Color(218, 252, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["downgrip"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.367, 5.081, 20.365), angle = Angle(23.561, 81.24, -78.471), size = Vector(2, 2, 3), color = Color(202, 251, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["grip"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.391, 2.115, 16.671), angle = Angle(0, 126.115, -91.72), size = Vector(0.8, 5, 3), color = Color(177, 250, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["pebble"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(6.181, 1.129, -5.532), angle = Angle(23.561, 81.24, -78.471), size = Vector(1, 1, 2), color = Color(177, 250, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["pebble1"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.303, 0.577, -2.654), angle = Angle(54.724, 20.377, -90.482), size = Vector(1, 1, 2), color = Color(177, 250, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["pebble2"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(5.735, 6.015, -5.377), angle = Angle(19.323, 90.974, -84.671), size = Vector(1, 1, 2), color = Color(177, 250, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["pebble3"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.168, 5.464, 0.422), angle = Angle(19.323, -58.868, -84.671), size = Vector(1, 1, 2), color = Color(177, 250, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["pebble4"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(7.907, 1.861, -0.867), angle = Angle(19.323, 153.96201, -84.671), size = Vector(1, 1, 2), color = Color(177, 250, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["pebble6"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(-0.714, 3.386, -3.665), angle = Angle(54.724, 20.377, -90.482), size = Vector(1, 1, 2), color = Color(177, 250, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["blade"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(24.125, 7.66, -73.041), angle = Angle(166.347, 131.321, -81.509), size = Vector(1, 14, 1), color = Color(218, 252, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["bladepab"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.102, 2.31, -17.421), angle = Angle(45.283, -15.849, -56.604), size = Vector(1, 1, 2), color = Color(208, 251, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["bladepab+"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(8.002, 9.069, -26.408), angle = Angle(-137.58, -15.849, -56.604), size = Vector(2, 1, 2), color = Color(208, 251, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["bladepab++"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(12.379, 4.489, -38.018), angle = Angle(45.283, -22.93, -56.604), size = Vector(2, 1, 1), color = Color(208, 251, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["bladepab+++"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(12.773, 11.448, -44.827), angle = Angle(45.283, -15.849, -56.604), size = Vector(1, 0.5, 3), color = Color(208, 251, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["downgrip"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(5.022, 4.348, 17.255), angle = Angle(23.561, 81.24, -78.471), size = Vector(2, 2, 3), color = Color(202, 251, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["grip"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.979, 2.134, 16.664), angle = Angle(1.132, 82.629, -91.763), size = Vector(1, 5, 3), color = Color(177, 250, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["pebble"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(6.181, 1.129, -5.532), angle = Angle(23.561, 81.24, -78.471), size = Vector(1, 1, 2), color = Color(177, 250, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["pebble1"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.303, 0.577, -2.654), angle = Angle(54.724, 20.377, -90.482), size = Vector(1, 1, 2), color = Color(177, 250, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["pebble2"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(5.735, 6.015, -5.377), angle = Angle(19.323, 90.974, -84.671), size = Vector(1, 1, 2), color = Color(177, 250, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["pebble3"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.168, 5.464, 0.422), angle = Angle(19.323, -58.868, -84.671), size = Vector(1, 1, 2), color = Color(177, 250, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["pebble4"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(7.907, 1.861, -0.867), angle = Angle(19.323, 153.96201, -84.671), size = Vector(1, 1, 2), color = Color(177, 250, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["pebble5"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.903, 2.931, 8.395), angle = Angle(19.323, 90.974, -84.671), size = Vector(1, 1, 2), color = Color(177, 250, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} },
	["pebble6"] = { type = "Model", model = "models/props_junk/watermelon01_chunk02b.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(-0.714, 3.386, -3.665), angle = Angle(54.724, 20.377, -90.482), size = Vector(1, 1, 2), color = Color(177, 250, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/shiny", skin = 0, bodygroup = {} }
}





SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = false

SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"
SWEP.Purpose      = "Forged by the ice spirits of the Frost Wastes from a shard of an ancient glacier. Its frozen edge carries the relentless cold of the wasteland itself."
SWEP.Instructions = "Hold LMB - Charge up Frost Strike, Release LMB - Frost Strike; RMB - Frost Path; Reload - Frost Block; Light Frost Strike has a 33% chance to release 3 ice orbs in diagonal line; Charged Frost Strike releases 7 ice orbs in horizontal line; Passive - Inflicts freeze; Creates Ice Statues"

SWEP.ChargeTimeMax = 2.4
SWEP.MinDamage = 18
SWEP.MaxDamage = 24
SWEP.SlashRange = 90
SWEP.SlashAngle = math.cos(math.rad(20))
SWEP.SkullChargeThreshold = 1.2

SWEP.ViewModelFOV_Default = 70
SWEP.ViewModelFOV_Charged = 50


function SWEP:PrimaryAttack()

    if not IsFirstTimePredicted() then
        return
    end

    local ply = self:GetOwner()

    if not IsValid(ply) then
        return
    end

    if not self.IsCharging then

        self.IsCharging = true

        -- Основное время начала заряда
        self.LMB_HoldStart = CurTime()
        self.ChargeStart = self.LMB_HoldStart

        -- Сбрасываем звуковые пороги
        self.S1 = 0
        self.S2 = 0
        self.S3 = 0

        ply:EmitSound(
            "physics/plaster/drywall_impact_soft3.wav",
            100,
            50
        )

    end

end
SWEP.S1 = 0
SWEP.S2 = 0
SWEP.S3 = 0
function SWEP:Think()

    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    self:ThinkSecondaryIce()
    if self.ReloadActive then

        local reloadDuration = self.ReloadDuration or SWEP.ReloadDuration or 3
        self.ReloadDuration = reloadDuration
        self.ReloadEndTime = self.ReloadEndTime or (CurTime() + reloadDuration)
        self.ReloadNextShot = self.ReloadNextShot or 0
        self.ReloadIceBallInterval = self.ReloadIceBallInterval or SWEP.ReloadIceBallInterval or 0.04

        if CurTime() >= self.ReloadEndTime then

            self.ReloadActive = false
            self:SetHoldType("melee2")

            if SERVER then

                -- Возвращаем возможность двигаться
                if self.ReloadOldMoveType then
                    ply:SetMoveType(self.ReloadOldMoveType)
                else
                    ply:SetMoveType(MOVETYPE_WALK)
                end

                -- Возвращаем вертикальный угол,
                -- горизонтальный оставляем текущим
                ply:SetEyeAngles(Angle(
                    0,
                    ply:EyeAngles().y,
                    0
                ))

                -- Удаляем ледяную глыбу
                if IsValid(self.ReloadIceBlock) then
                    self.ReloadIceBlock:Remove()
                    self.ReloadIceBlock = nil
                end

            end

               else

            -- Игрок просто стоит на месте — камеру не крутим.
            -- Осколки летят в случайных направлениях.
            if SERVER and CurTime() >= (self.ReloadNextShot or 0) then

                self.ReloadNextShot =
                    CurTime() + self.ReloadIceBallInterval

                self:SpawnReloadIceBall()

            end

        end

    end

    -- дальше идёт твой существующий Think()
	
   if ply:KeyDown(IN_ATTACK) and CurTime() >= self:GetNextPrimaryFire() then
        self:SetHoldType("melee")
        if not self.LMB_HoldStart then
            self.LMB_HoldStart = CurTime()
        end

        local chargeProgress = math.min((CurTime() - self.LMB_HoldStart) / self.ChargeTimeMax, 1)

        local targetFOV = self.ViewModelFOV_Default - 
                          (self.ViewModelFOV_Default - self.ViewModelFOV_Charged) * chargeProgress
						          local holdTimeS = math.min(CurTime() - self.LMB_HoldStart, self.ChargeTimeMax)

		 if holdTimeS >= self.SkullChargeThreshold and self.S1 == 0 then
		 self.S1 = 1
		        ply:EmitSound("player/footsteps/chainlink2.wav", 50, 50 )
end				  
 if holdTimeS >= self.ChargeTimeMax and self.S2 == 0  then
 self.S2 = 1
		        ply:EmitSound("player/footsteps/chainlink2.wav", 50, 25 )
end
 if holdTimeS >= 0.1 and self.S3 == 0  then
 self.S3 = 1
		        ply:EmitSound("player/footsteps/chainlink2.wav", 50, 150 )
end
        self.ViewModelFOV = targetFOV

    elseif self.LMB_HoldStart then

        local holdTime = math.min(CurTime() - self.LMB_HoldStart, self.ChargeTimeMax)
        local frac = holdTime / self.ChargeTimeMax

        local damage = Lerp(frac, self.MinDamage, self.MaxDamage)

		                        ply:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-10,10), math.Rand(-10,10)))

        self:SetHoldType("melee2")
 ply:SetAnimation(PLAYER_ATTACK1)
     self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
  ply:EmitSound("weapons/Deathknight_Froststrike1.ogg", 100, 100 - frac * 30)

if SERVER then

    self:DoChargedSlash(damage)

    -- Полный заряд: 5 шаров
    if holdTime >= self.SkullChargeThreshold then

        ply:EmitSound(
            "weapons/DeathKnight_DeathpactCaster.ogg",
            100,
            100
        )

        self:SpawnIceBalls()

    -- Незаряженный удар: 33% шанс на 3 шара
    elseif holdTime < 0.67 then

        if math.random(1, 100) <= self.ShortIceBallChance then
            self:SpawnShortIceBalls()
        end

    end
end

        self.ViewModelFOV = self.ViewModelFOV_Default
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()

        self.LMB_HoldStart = nil
self.IsCharging = false
self:SetNextPrimaryFire(CurTime() + 1)
    end
	

	
	if (self.IdleTimer or 0) <= CurTime() then
if self.Idle == 0 then
self.Idle = 1
end
if SERVER and self.Idle == 1 then
self.Weapon:SendWeaponAnim( ACT_VM_IDLE )
end
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end
end



function SWEP:DoChargedSlash(damage)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self.ViewModelFOV = 70
    self.S1, self.S2, self.S3 = 0, 0, 0

    -- ИЗМЕНЕНИЕ ЗДЕСЬ:
    -- Вместо SlashRange и SlashAngle используем range и width
    self:ApplyHullHit(
        self.SlashRange, -- range (длина удара, 95)
        25,              -- width (ширина коробки, 25 - подбери под себя)
        damage, 
        800 + damage * 10,
        function(ent, dir, actualDamage)
            if AddIceDamage and actualDamage > 0 then
                AddIceDamage(ent, actualDamage)
            end
            if IsValid(ent) and ent.Health and ent:Health() <= 0 then
                self:CreateIceStatue(ent, ply)
            end
            ent:EmitSound("weapons/SPELL_DK_Obliterate_Cast_01.ogg", 100, 100)
            if ent:IsPlayer() then
                ent:ViewPunch(Angle(math.Rand(-22,22), math.Rand(-22,22), math.Rand(-22,22)))
            end
        end,
        true  -- bulletFx
    )
end

function SWEP:CreateIceStatue(victim, owner)
    if not IsValid(victim) then return end

    local statue = ents.Create("ice_statue")
    if not IsValid(statue) then return end

    statue:SetPos(victim:GetPos())
    statue:SetAngles(victim:GetAngles())
    statue:SetOwner(owner)
    statue.ModelToCopy = victim:GetModel()

    statue:Spawn()
    statue:Activate()

    local seq = victim:GetSequence()
    if seq then
        statue:SetSequence(seq)
        statue:SetCycle(victim:GetCycle())
    end
end

SWEP.IceBallCount = 7
SWEP.IceBallSpeed = 850
SWEP.IceBallLifeTime = 3
SWEP.IceBallSpread = 8
SWEP.IceBallUpward = 60
SWEP.ShortIceBallChance = 33
SWEP.ShortIceBallCount = 3
SWEP.ShortIceBallSpread = 8
SWEP.ShortIceBallSpeed = 850
SWEP.ShortIceBallUpward = 60
SWEP.ShortIceBallLifeTime = 3
function SWEP:SpawnIceBalls()

    if CLIENT then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local aim = ply:GetAimVector()
    local eyeAng = ply:EyeAngles()

    -- Точка появления перед игроком
    local spawnPos = ply:GetShootPos() + aim * 40

    -- 5 шаров: от левого к правому
    for i = 1, self.IceBallCount do

        local ent = ents.Create("ent_avalanche_iceball")
        if not IsValid(ent) then continue end

        local offset = i - ((self.IceBallCount + 1) / 2)

        ent:SetPos(spawnPos)
        ent:SetAngles(eyeAng)
        ent:SetOwner(ply)

        ent.IceBallIndex = i
        ent.IceBallOwner = ply

        ent:Spawn()
        ent:Activate()

        -- Разброс по горизонтали
        local direction = Angle(
            eyeAng.p + 0,
            eyeAng.y + offset * self.IceBallSpread,
            0
        ):Forward()

        -- Добавляем вертикальный импульс,
        -- чтобы каждый шар летел по дуге
        local velocity =
            direction * self.IceBallSpeed +
            Vector(0, 0, self.IceBallUpward)

        ent:SetVelocity(velocity)

        timer.Simple(self.IceBallLifeTime, function()
            if IsValid(ent) then
                ent:Remove()
            end
        end)
    end
end

function SWEP:SpawnShortIceBalls()

    if CLIENT then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local eyeAng = ply:EyeAngles()

    local spawnPos = ply:GetShootPos() + ply:GetAimVector() * 40

    for i = 1, self.ShortIceBallCount do

        local ent = ents.Create("ent_avalanche_iceball")
        if not IsValid(ent) then continue end

        -- Позиции:
        -- 1 = ниже/слева
        -- 2 = центр
        -- 3 = выше/справа
        --
        -- В итоге формация получается:
        --
        --       ●
        --     ●
        --   ●
        --
        -- то есть диагональ /

        local offset = i - 2

        ent:SetPos(spawnPos)
        ent:SetAngles(eyeAng)
        ent:SetOwner(ply)

        ent.IceBallIndex = i
        ent.IceBallOwner = ply

        ent:Spawn()
        ent:Activate()

        local direction = Angle(
            eyeAng.p + offset * self.ShortIceBallSpread,
            eyeAng.y + offset * self.ShortIceBallSpread,
            0
        ):Forward()

        local velocity =
            direction * self.ShortIceBallSpeed +
            Vector(0, 0, self.ShortIceBallUpward)

        ent:SetVelocity(velocity)

        timer.Simple(self.ShortIceBallLifeTime, function()

            if IsValid(ent) then
                ent:Remove()
            end

        end)
    end
end

SWEP.ReloadDuration = 3
SWEP.ReloadCooldown = 12
SWEP.ReloadIceBallInterval = 0.04
SWEP.ReloadIceBallSpeed = 1250
SWEP.ReloadIceBallLifeTime = 3

SWEP.ReloadIceBlockModel = "models/props_wasteland/rockcliff01m.mdl"
SWEP.ReloadIceBlockScale = 0.85
SWEP.ReloadIceBlockAlpha = 120
function SWEP:CreateReloadIceBlock()

    if CLIENT then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    -- На всякий случай удаляем старую
    if IsValid(self.ReloadIceBlock) then
        self.ReloadIceBlock:Remove()
    end

    local ice = ents.Create("prop_dynamic")
    if not IsValid(ice) then return end

    ice:SetModel(self.ReloadIceBlockModel)

    -- Ставим глыбу прямо на игрока
    ice:SetPos(ply:GetPos() + Vector(0, 0, 45))
    ice:SetAngles(Angle(0, ply:EyeAngles().y, 0))

    ice:SetModelScale(self.ReloadIceBlockScale, 0)

    -- Ледяной материал
    ice:SetMaterial("models/shiny")
    -- Голубоватый прозрачный цвет
    ice:SetRenderMode(RENDERMODE_TRANSCOLOR)
    ice:SetColor(Color(
        180,
        240,
        255,
        self.ReloadIceBlockAlpha
    ))

    -- Чтобы глыба не мешала игроку физически
    ice:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
    ice:SetSolid(SOLID_NONE)
    ice:SetMoveType(MOVETYPE_NONE)

    ice:Spawn()
    ice:Activate()

    -- Сохраняем ссылку
    self.ReloadIceBlock = ice

    -- Связываем глыбу с владельцем оружия
    ice:SetOwner(ply)

    -- Удаляем автоматически при окончании действия
    local weapon = self

    local reloadDuration = self.ReloadDuration or SWEP.ReloadDuration or 3
    timer.Simple(reloadDuration, function()

        if IsValid(ice) then
            ice:Remove()
        end

        if IsValid(weapon) then
            weapon.ReloadIceBlock = nil
        end

    end)
end
function SWEP:Reload()

    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    -- Проверка кулдауна
    if self.NextReloadTime and CurTime() < self.NextReloadTime then
        local left = math.ceil(self.NextReloadTime - CurTime())
        return
    end

    if self.ReloadActive then return end

    -- Ставим кулдаун (12 секунд)
    self.NextReloadTime = CurTime() + 12

    local reloadDuration = self.ReloadDuration or SWEP.ReloadDuration or 3
    self.ReloadDuration = reloadDuration

    self.ReloadActive = true
    self.ReloadEndTime = CurTime() + reloadDuration
    self.ReloadNextShot = 0

    self:SetNextPrimaryFire(
        CurTime() + reloadDuration
    )

    -- Запоминаем состояние игрока
    self.ReloadOldMoveType = ply:GetMoveType()
    self.ReloadOldEyeAngles = ply:EyeAngles()

    -- Полностью замораживаем движение
    ply:SetMoveType(MOVETYPE_NONE)

    self:SetHoldType("melee")
    ApplyBookEffect(ply, "frostglobe", "Ice Block!", 3, Color(80,200,255,255))

    timer.Simple(3, function()
        if not IsValid(ply) then
            return
        end

        ApplyBookEffect(
            ply,
            "frostglobecd",
            "Ice Block Cooldown",
            9,
            Color(100,200,255,255)
        )

        RemoveBookEffect(ply, "frostglobe")

        timer.Simple(9, function()
            if not IsValid(ply) then
                return
            end

            RemoveBookEffect(ply, "frostglobecd")
        end)
    end)

    -- Создаём ледяную глыбу
    if SERVER then
        self:CreateReloadIceBlock()
    end

    ply:EmitSound(
        "weapons/Deathknight_Froststrike1.ogg",
        100,
        70
    )
end
function SWEP:SpawnReloadIceBall()

    if CLIENT then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    ---------------------------------------------------------
    -- СЛУЧАЙНОЕ НАПРАВЛЕНИЕ ПО 360°
    ---------------------------------------------------------
    -- Полная сфера: случайный yaw (0..360) + случайный pitch (-60..60).
    -- Ограничиваем pitch, чтобы осколки не уходили строго в пол/потолок,
    -- но всё равно разлетались во все стороны.
    local yaw   = math.Rand(0, 360)
    local pitch = math.Rand(-60, 60)

    local dir = Angle(pitch, yaw, 0):Forward():GetNormalized()

    ---------------------------------------------------------
    -- ТОЧКА ПОЯВЛЕНИЯ
    ---------------------------------------------------------
    -- Немного впереди/вокруг игрока, чтобы осколок не спавнился
    -- внутри самой модели глыбы.
    local origin = ply:GetPos() + Vector(0, 0, 40)
    local spawnPos = origin + dir * 30

    local ent = ents.Create("ent_avalanche_iceball")
    if not IsValid(ent) then return end

    ent:SetPos(spawnPos)
    ent:SetAngles(dir:Angle())
    ent:SetOwner(ply)

    ent.IceBallOwner = ply

    ent:Spawn()
    ent:Activate()

    ---------------------------------------------------------
    -- СКОРОСТЬ
    ---------------------------------------------------------
    -- Небольшой случайный разброс скорости, чтобы не было
    -- идеально синхронного залпа.
    local speed = self.ReloadIceBallSpeed * math.Rand(0.75, 1.25)

    ent:SetVelocity(dir * speed)

    ---------------------------------------------------------
    -- ЗВУК / АНИМАЦИЯ
    ---------------------------------------------------------
    ply:EmitSound(
        "weapons/Deathknight_Froststrike1.ogg",
        50,
        50
    )

 --   ply:SetAnimation(PLAYER_ATTACK1)
 --   self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)

    self.Idle = 0
    self.IdleTimer =
        CurTime() + self.Owner:GetViewModel():SequenceDuration()

    ---------------------------------------------------------
    -- УДАЛЕНИЕ
    ---------------------------------------------------------
    timer.Simple(self.ReloadIceBallLifeTime, function()
        if IsValid(ent) then
            ent:Remove()
        end
    end)
end
function SWEP:Initialize()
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


if CLIENT then

    local SCK_FloatAmplitude = 1.5
    local SCK_FloatSpeed = 2.5

    hook.Add("Think", "SCK_AvalancheFloating", function()

        for _, ply in ipairs(player.GetAll()) do

            if not IsValid(ply) then continue end

            local wep = ply:GetActiveWeapon()
            if not IsValid(wep) then continue end

            if wep:GetClass() ~= "weapon_book_avalache" then continue end

            if not wep.VElements then continue end
            if not wep.WElements then continue end


            ----------------------------------------------------------------
            -- VIEWMODEL
            ----------------------------------------------------------------

            for name, el in pairs(wep.VElements) do

                if string.StartWith(name, "pebble") then

                    local basePos = el._AvalancheBasePos

                    if not basePos then

                        basePos = Vector(
                            el.pos.x,
                            el.pos.y,
                            el.pos.z
                        )

                        el._AvalancheBasePos = basePos

                        -- Своя фаза для каждого камушка
                        el._AvalancheFloatPhase =
                            math.Rand(0, math.pi * 2)

                        -- Небольшая индивидуальная скорость
                        el._AvalancheFloatSpeed =
                            math.Rand(0.85, 1.15)
                    end


                    local phase =
                        el._AvalancheFloatPhase

                    local speed =
                        el._AvalancheFloatSpeed


                    local offsetZ =
                        math.sin(
                            CurTime() *
                            SCK_FloatSpeed *
                            speed
                            + phase
                        ) *
                        SCK_FloatAmplitude


                    el.pos = Vector(
                        basePos.x,
                        basePos.y,
                        basePos.z + offsetZ
                    )

                end

            end


            ----------------------------------------------------------------
            -- WORLDMODEL
            ----------------------------------------------------------------

            for name, el in pairs(wep.WElements) do

                if string.StartWith(name, "pebble")
                or string.StartWith(name, "bladepab") then

                    local basePos = el._AvalancheBasePos

                    if not basePos then

                        basePos = Vector(
                            el.pos.x,
                            el.pos.y,
                            el.pos.z
                        )

                        el._AvalancheBasePos = basePos

                        -- Своя фаза для каждого элемента
                        el._AvalancheFloatPhase =
                            math.Rand(0, math.pi * 2)

                        -- Своя небольшая скорость
                        el._AvalancheFloatSpeed =
                            math.Rand(0.85, 1.15)
                    end


                    local phase =
                        el._AvalancheFloatPhase

                    local speed =
                        el._AvalancheFloatSpeed


                    local offsetZ =
                        math.sin(
                            CurTime() *
                            SCK_FloatSpeed *
                            speed
                            + phase
                        ) *
                        SCK_FloatAmplitude


                    el.pos = Vector(
                        basePos.x,
                        basePos.y,
                        basePos.z + offsetZ
                    )

                end

            end

        end

    end)

end

if SERVER then

    hook.Add(
        "EntityTakeDamage",
        "AvalancheReloadInvulnerability",
        function(target, dmginfo)

            if not IsValid(target) then return end
            if not target:IsPlayer() then return end

            local wep = target:GetActiveWeapon()

            if not IsValid(wep) then return end
            if wep:GetClass() ~= "weapon_book_avalache" then return end
            if not wep.ReloadActive then return end

            -- Полная неуязвимость во время ледяной глыбы
            dmginfo:SetDamage(0)

            return true
        end
    )

end

----------------------------------------------------------------
-- ПКМ — ЛЕДЯНАЯ ЛИНИЯ
----------------------------------------------------------------

SWEP.SecondaryIceDuration = 3
SWEP.SecondaryIceCooldown = 6
SWEP.SecondaryIceInterval = 0.08

SWEP.SecondaryIceMaxDistance = 850
SWEP.SecondaryIceStep = 45

SWEP.SecondaryIceDamage = 12
SWEP.SecondaryIceFrostDamage = 12

SWEP.SecondaryIceHeight = 75
SWEP.SecondaryIceWidth = 75

SWEP.SecondaryIceModel = "models/props_junk/watermelon01_chunk02b.mdl"


function SWEP:SecondaryAttack()

    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()

    if not IsValid(ply) then return end

    if self.ReloadActive then return end

    if CurTime() < self:GetNextSecondaryFire() then
        return
    end

    -- Запускаем способность
    self.SecondaryIceActive = true
    self.SecondaryIceStart = CurTime()
    self.SecondaryIceNextSpawn = CurTime()
	ApplyBookEffect(ply, "frostpath", "Frost Path Cooldown", 6, Color(160,200,255,255))
timer.Simple(6,function()
if not IsValid(ply) then
            return
        end
						RemoveBookEffect(ply, "frostpath")

end)
    -- Запоминаем направление именно в момент удара
    local ang = ply:EyeAngles()

    self.SecondaryIceDirection = Angle(
        0,
        ang.y,
        0
    ):Forward()

    self.SecondaryIceStartPos = ply:GetPos()

    -- Ставим кулдаун сразу
    self:SetNextSecondaryFire(
        CurTime() + self.SecondaryIceCooldown
    )

    -- Небольшая задержка основной атаки,
    -- чтобы ПКМ не конфликтовал с ЛКМ
    self:SetNextPrimaryFire(
        math.max(
            self:GetNextPrimaryFire(),
            CurTime() + 0.25
        )
    )

    -- Анимация удара по земле
    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()

    ply:EmitSound(
        "weapons/Deathknight_Froststrike1.ogg",
        100,
        65
    )

    -- Сам удар по земле
    if SERVER then

        local effectdata = EffectData()

        effectdata:SetOrigin(
            ply:GetPos() + Vector(0, 0, 5)
        )

        effectdata:SetNormal(Vector(0, 0, 1))
        effectdata:SetScale(2)

        util.Effect(
            "GlassImpact",
            effectdata,
            true,
            true
        )

    end

end


function SWEP:ThinkSecondaryIce()

    if not self.SecondaryIceActive then
        return
    end

    local ply = self:GetOwner()

    if not IsValid(ply) then
        self.SecondaryIceActive = false
        return
    end

    local curTime = CurTime()

    -- Закончили распространение
    if curTime >= self.SecondaryIceStart + self.SecondaryIceDuration then

        self.SecondaryIceActive = false
        self:SetHoldType("melee2")

        return
    end

    if curTime < self.SecondaryIceNextSpawn then
        return
    end

    self.SecondaryIceNextSpawn =
        curTime + self.SecondaryIceInterval

    -- Насколько далеко должна сейчас дойти линия
    local progress =
        math.Clamp(
            (curTime - self.SecondaryIceStart) /
            self.SecondaryIceDuration,
            0,
            1
        )

    local distance =
        progress *
        self.SecondaryIceMaxDistance

    -- Создаём осколок
    if SERVER then
        self:SpawnSecondaryIceShard(distance)
    end

end


function SWEP:SpawnSecondaryIceShard(distance)

    if CLIENT then return end

    local ply = self:GetOwner()

    if not IsValid(ply) then
        return
    end

    if not self.SecondaryIceDirection then
        return
    end

    ------------------------------------------------------------
    -- Позиция осколка на линии
    ------------------------------------------------------------

    local forward =
        self.SecondaryIceDirection

    local pos =
        self.SecondaryIceStartPos +
        forward * distance

    -- Ищем землю
    local trace = util.TraceHull({

        start = pos + Vector(0, 0, 100),

        endpos = pos - Vector(0, 0, 200),

        mins = Vector(
            -self.SecondaryIceWidth,
            -self.SecondaryIceWidth,
            0
        ),

        maxs = Vector(
            self.SecondaryIceWidth,
            self.SecondaryIceWidth,
            10
        ),

        filter = {
            ply,
            self
        },

        mask = MASK_SOLID
    })

    if not trace.Hit then
        return
    end

    local groundPos =
        trace.HitPos

    ------------------------------------------------------------
    -- Сам ледяной осколок
    ------------------------------------------------------------

    local shard =
        ents.Create("prop_dynamic")

    if not IsValid(shard) then
        return
    end

    shard:SetModel(
        self.SecondaryIceModel
    )

    -- Немного случайного смещения,
    -- чтобы линия не выглядела идеально ровной
    local side =
        Vector(
            -forward.y,
            forward.x,
            0
        )

    local sideOffset =
        math.Rand(
            -self.SecondaryIceWidth,
            self.SecondaryIceWidth
        )

    local spawnPos =
        groundPos +
        side * sideOffset +
        Vector(0, 0, 2)

    shard:SetPos(spawnPos)

    ------------------------------------------------------------
    -- Случайный наклон
    ------------------------------------------------------------

    local ang =
        forward:Angle()

    ang:RotateAroundAxis(
        ang:Up(),
        math.Rand(-25, 25)
    )

    ang:RotateAroundAxis(
        ang:Right(),
        math.Rand(-15, 15)
    )

    shard:SetAngles(ang)

    ------------------------------------------------------------
    -- Разный размер осколков
    ------------------------------------------------------------

    local scale =
        math.Rand(0.7, 1.25)

    shard:SetModelScale(
        scale,
        0
    )

    shard:SetMaterial(
        "models/shiny"
    )

    shard:SetRenderMode(
        RENDERMODE_TRANSCOLOR
    )

    shard:SetColor(
        Color(
            175,
            240,
            255,
            230
        )
    )

    shard:SetCollisionGroup(
        COLLISION_GROUP_DEBRIS
    )

    shard:SetSolid(
        SOLID_NONE
    )

    shard:SetMoveType(
        MOVETYPE_NONE
    )

    shard:SetOwner(ply)

    shard:Spawn()
    shard:Activate()

    ------------------------------------------------------------
    -- Небольшое появление из земли
    ------------------------------------------------------------

    local startZ =
        groundPos.z - 20

    shard:SetPos(
        Vector(
            spawnPos.x,
            spawnPos.y,
            startZ
        )
    )

    local finalZ =
        spawnPos.z

    local riseStart =
        CurTime()

    local riseDuration =
        0.16

    timer.Create(
        "AvalancheShardRise_" .. shard:EntIndex(),
        0.01,
        math.ceil(riseDuration / 0.01),
        function()

            if not IsValid(shard) then
                return
            end

            local frac =
                math.Clamp(
                    (CurTime() - riseStart) /
                    riseDuration,
                    0,
                    1
                )

            -- Плавный выход из земли
            local smooth =
                1 - (1 - frac) * (1 - frac)

            shard:SetPos(
                Vector(
                    spawnPos.x,
                    spawnPos.y,
                    Lerp(
                        smooth,
                        startZ,
                        finalZ
                    )
                )
            )

        end
    )

    ------------------------------------------------------------
    -- Урон вокруг осколка
    ------------------------------------------------------------

    local damageRadius = 45

    for _, ent in ipairs(ents.FindInSphere(groundPos + Vector(0, 0, 25), damageRadius)) do
        if not IsValid(ent) then continue end
        if ent == ply then continue end
        if not self:IsDamageableEntity(ent) then continue end

        local dmg = DamageInfo()
        dmg:SetDamage(self.SecondaryIceDamage)
        dmg:SetAttacker(ply)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_SLASH)
        dmg:SetDamagePosition(groundPos)
        dmg:SetDamageForce(Vector(0, 0, 250))
        ent:TakeDamageInfo(dmg)

        if AddIceDamage then
            AddIceDamage(ent, self.SecondaryIceFrostDamage)
        end

        -- Рана от осколка
        self:DoHitFx(ent, self.SecondaryIceDamage, nil, DMG_BULLET)
    end
    ------------------------------------------------------------
    -- Эффект появления
    ------------------------------------------------------------

    local effectdata =
        EffectData()

    effectdata:SetOrigin(
        groundPos
    )

    effectdata:SetNormal(
        Vector(0, 0, 1)
    )

    effectdata:SetScale(
        1.2
    )

    util.Effect(
        "GlassImpact",
        effectdata,
        true,
        true
    )

    shard:EmitSound(
        "physics/glass/glass_impact_bullet4.wav",
        55,
        math.random(90, 110)
    )

    ------------------------------------------------------------
    -- Удаляем осколок
    ------------------------------------------------------------

    timer.Simple(
        2.5,
        function()

            if IsValid(shard) then
                shard:Remove()
            end

        end
    )

end
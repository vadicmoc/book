if SERVER then
    AddCSLuaFile()
	  include("weapon_book_base_melee.lua")
	  util.AddNetworkString("WallhackToggle")

end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "Stalker's Stake"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Other"


SWEP.HoldType = "knife"
SWEP.ViewModelFOV = 85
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
	["ValveBiped.Bip01_L_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(5.749, -2.515, 0), angle = Angle(58.204, 56.048, 2.156) },
	["ValveBiped.Bip01_R_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(12.203, -6.467, 56.949) },
	["ValveBiped.Bip01_R_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 28.024, 0) },
	["ValveBiped.Bip01_R_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 28.024, 0) },
	["ValveBiped.Bip01_R_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 36.647, 0) },
	["ValveBiped.Bip01_R_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 30.18, 0) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(2.373, 7.797, 0), angle = Angle(2.034, 26.441, 97.627) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(10.778, -30.18, 0) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -4.068, 0) }
}

SWEP.SCKMaterials = {}



SWEP.VElements = {
	["1el222ement_name11"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "el22ement_name", pos = Vector(-0.106, -3.081, 0.006), angle = Angle(180, -167.547, 90), size = Vector(0.4, 0.4, 0.4), color = Color(246, 152, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111"] = { type = "Model", model = "models/weapons/w_bugbait.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(4.317, 2.619, 0.724), angle = Angle(0, 0, 0), size = Vector(1, 1, 1), color = Color(74, 75, 157, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["el22ement_name"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.198, 1.463, -1.258), angle = Angle(-6.792, -110.943, -81.509), size = Vector(1, 0.5, 1), color = Color(127, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM//LightLinesGB", skin = 0, bodygroup = {} },
	["el222ement_name1"] = { type = "Model", model = "models/Gibs/wood_gib01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "el22ement_name", pos = Vector(0.049, 8.092, -0.114), angle = Angle(-2.264, -90.094, -79.03), size = Vector(0.4, 0.05, 0.2), color = Color(191, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/prtl_sky_sheet", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["1element_name11"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.106, -3.081, 0.006), angle = Angle(180, -167.547, 90), size = Vector(0.4, 0.4, 0.4), color = Color(246, 152, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111"] = { type = "Model", model = "models/weapons/w_bugbait.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.808, 1.222, -0.33), angle = Angle(0, 0, 0), size = Vector(1, 1, 1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(1.824, 0.586, -1.135), angle = Angle(-9.569, -53.869, -98.582), size = Vector(1, 0.5, 1), color = Color(127, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/XQM//LightLinesGB", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/Gibs/wood_gib01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.049, 8.092, -0.114), angle = Angle(-2.264, -90.094, -79.03), size = Vector(0.4, 0.05, 0.2), color = Color(191, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/prtl_sky_sheet", skin = 0, bodygroup = {} },
	["elemessnt_name11+"] = { type = "Sprite", sprite = "effects/blueblackflash", bone = "ValveBiped.Bip01_Neck1", rel = "", pos = Vector(7.827, -1.074, -1.613), size = { x = 10, y = 10 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["elemessnt_name11++"] = { type = "Sprite", sprite = "effects/blueblackflash", bone = "ValveBiped.Bip01_Neck1", rel = "", pos = Vector(6.436, -1.026, 1.663), size = { x = 10, y = 10 }, color = Color(255, 0, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false}
}







SWEP.Spawnable = true
SWEP.AdminOnly = false


SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"

SWEP.Purpose      = "Ritual stake used to corrupt hostages held by undead. Now it's used by the most violent hunters of undead force."
SWEP.Instructions = "LMB - Stab - x5 Damage on backstab, RMB - Smoke Bait,  R - Hunter Vision. Passive - backstabbing grants speed boost. Passive - backstab kills grant health and armor."


SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true

SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "none"

SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"

SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Idle = 0
SWEP.IdleTimer = CurTime()

SWEP.Damage = 18
SWEP.Range = 135
SWEP.Angle = math.cos(math.rad(45))





function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self:SetNextPrimaryFire(CurTime() + 1.2)

    ply:SetAnimation(PLAYER_ATTACK1)

    -- 👉 сначала считаем попадание
    local backstab = false
    if SERVER then
        backstab = self:DoLightAttack()
    end

    -- 👉 теперь выбираем анимацию
    if backstab then
        self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
    else
        self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
    end

    self.Idle = 0
    self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()

    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 75, 60)
    ply:ViewPunch(Angle(math.Rand(-15,15), math.Rand(-15,15), math.Rand(-15,15)))
end
function SWEP:DoLightAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return false end

    local startPos = ply:GetShootPos()
    local endPos = startPos + ply:GetAimVector() * self.Range

    local tr = util.TraceLine({
        start = startPos,
        endpos = endPos,
        filter = ply
    })

    if not tr.Hit then return false end

    local ent = tr.Entity
    if not IsValid(ent) then return false end
    if not (ent:IsPlayer() or ent:IsNPC()) then return false end

    local damage = self.Damage
    local isBackstab = false

    -- 🔹 проверка спины
    local targetForward = ent:GetForward()
    local dirToAttacker = (ply:GetPos() - ent:GetPos()):GetNormalized()

    local dot = targetForward:Dot(dirToAttacker)

    if dot < 0.1 then
        damage = damage * 5
        isBackstab = true
		self:AddSpeedStack(ply)
        ply:EmitSound("weapons/knife/knife_stab.wav", 75, 100)
    else
       ent:EmitSound("weapons/knife/knife_hit1.wav", 90, 70)
    end

    local oldHP = ent:Health()


local dmg = DamageInfo()
dmg:SetDamage(damage)
dmg:SetAttacker(ply)
dmg:SetInflictor(self)
dmg:SetDamageType(DMG_SLASH)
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
-- 🔹 проверка убийства бэкстабом
if isBackstab and IsValid(ent) then
    if (ent:IsPlayer() or ent:IsNPC()) and (oldHP > 0 and ent:Health() <= 0) then
        self:OnBackstabKill(ply)
    end
end

    local forceDir = ply:GetAimVector()
    local phys = ent:GetPhysicsObject()
    if IsValid(phys) then
        phys:ApplyForceCenter(forceDir * 500)
    else
        ent:SetVelocity(forceDir * 100)
    end

    return isBackstab
end

SWEP.SecondaryCooldown = 12

function SWEP:SecondaryAttack()
    if self:GetNextSecondaryFire() > CurTime() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self:SetNextSecondaryFire(CurTime() + self.SecondaryCooldown)

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_MISSCENTER)
    self.Idle = 0
    self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
		ApplyBookEffect(ply,"bug","Smoke Bait Cooldown",12,Color(200,0,200))
timer.Simple(11.9,function()
RemoveBookEffect(ply,"bug")
end)
    if SERVER then
        local ent = ents.Create("sent_flash_bugbait")
        if not IsValid(ent) then return end

        local pos = ply:GetShootPos()
        local ang = ply:EyeAngles()

        ent:SetPos(pos)
        ent:SetAngles(ang)
        ent:SetOwner(ply)
        ent:Spawn()

        local phys = ent:GetPhysicsObject()
        if IsValid(phys) then
            phys:SetVelocity(ply:GetAimVector() * 1200)
        end
    end

    ply:EmitSound("weapons/slam/throw.wav", 75, 100)
end

SWEP.WallhackDuration = 8
SWEP.WallhackCooldown = 24
SWEP.NextWallhack = 0

function SWEP:Reload()
    if self.NextWallhack > CurTime() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    self:SendWeaponAnim(ACT_VM_DRAW)
    self.Idle = 0
    self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    self.NextWallhack = CurTime() + self.WallhackCooldown
	ApplyBookEffect(ply,"wh","Hunter Vision",8,Color(100,0,200))
timer.Simple(8,function()
RemoveBookEffect(ply,"wh")
	ApplyBookEffect(ply,"whcd","Hunter Vision Cooldown",16,Color(100,0,100))
timer.Simple(15.9,function()
RemoveBookEffect(ply,"whcd")
end)
end)
    if SERVER then
        -- включаем
        net.Start("WallhackToggle")
        net.WriteBool(true)
        net.WriteFloat(self.WallhackDuration)
        net.Send(ply)

        -- выключаем через 5 сек
        timer.Simple(self.WallhackDuration, function()
            if not IsValid(ply) then return end

            net.Start("WallhackToggle")
            net.WriteBool(false)
            net.Send(ply)
        end)
    end

    ply:EmitSound("player/footsteps/chainlink2.wav", 75, 40)
end

if CLIENT then
    local wallhackActive = false
    local wallhackEnd = 0

    net.Receive("WallhackToggle", function()
        local state = net.ReadBool()

        wallhackActive = state

        if state then
            wallhackEnd = CurTime() + net.ReadFloat()
        end
    end)

    hook.Add("PreDrawHalos", "WallhackEffect", function()
        if not wallhackActive then return end
        if CurTime() > wallhackEnd then return end

        local targets = {}

        for _, ent in ipairs(ents.GetAll()) do
            if not IsValid(ent) then continue end

            if ent:IsPlayer() or ent:IsNPC() then
                table.insert(targets, ent)
            end
        end

        halo.Add(targets, Color(180, 0, 255), 1, 1, 8, true, true)
    end)
end

SWEP.SpeedBonusPerStack = 40
SWEP.SpeedDuration = 10

function SWEP:AddSpeedStack(ply)
    if not IsValid(ply) then return end

    ply.SpeedStacks = ply.SpeedStacks or 0
    ply.SpeedStacks = ply.SpeedStacks + 1

    local bonus = self.SpeedBonusPerStack

    -- применяем скорость
    ply:SetWalkSpeed(ply:GetWalkSpeed() + bonus)
    ply:SetRunSpeed(ply:GetRunSpeed() + bonus)

    -- таймер снятия стака
    timer.Simple(self.SpeedDuration, function()
        if not IsValid(ply) then return end

        ply.SpeedStacks = math.max((ply.SpeedStacks or 1) - 1, 0)

        ply:SetWalkSpeed(ply:GetWalkSpeed() - bonus)
        ply:SetRunSpeed(ply:GetRunSpeed() - bonus)
    end)
end

function SWEP:OnBackstabKill(ply)
    if not IsValid(ply) then return end

    -- 🔹 Броня (без лимита)
    ply:SetArmor(ply:Armor() + 50)

    -- 🔹 ХП (лимит 200)
    local newHP = math.min(ply:Health() + 15, 200)
    ply:SetHealth(newHP)

    -- 🔹 небольшой эффект (по желанию)
    ply:EmitSound("items/smallmedkit1.wav", 75, 40)
end

function SWEP:IsBackstabTarget(ent)
    local ply = self:GetOwner()

    if not IsValid(ply) then return false end
    if not IsValid(ent) then return false end
    if not (ent:IsPlayer() or ent:IsNPC()) then return false end

    local targetForward = ent:GetForward()
    local dirToAttacker = (ply:GetPos() - ent:GetPos()):GetNormalized()

    local dot = targetForward:Dot(dirToAttacker)

    return dot < 0.1
end

if CLIENT then

    hook.Add("HUDPaint", "StalkerStake_BackstabHUD", function()

        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()

        if not IsValid(wep) then return end
        if wep:GetClass() ~= "weapon_book_stalkerwep" then return end

        local tr = ply:GetEyeTrace()

        if not IsValid(tr.Entity) then return end
        if not (tr.Entity:IsPlayer() or tr.Entity:IsNPC()) then return end

        if tr.HitPos:Distance(ply:GetShootPos()) > wep.Range then return end

        if not wep:IsBackstabTarget(tr.Entity) then return end

        draw.SimpleText(
            "BACKSTAB",
            "Trebuchet24",
            ScrW() / 2,
            ScrH() / 2 + 40,
            Color(255,0,255),
            TEXT_ALIGN_CENTER,
            TEXT_ALIGN_CENTER
        )

        draw.SimpleText(
            "x5 DAMAGE",
            "Trebuchet18",
            ScrW() / 2,
            ScrH() / 2 + 65,
            Color(255,255,255),
            TEXT_ALIGN_CENTER,
            TEXT_ALIGN_CENTER
        )

    end)



end

function SWEP:SetupDataTables()

    self:NetworkVar("Int", 0, "StalkerStealth")

end
function SWEP:Think()

  local owner = self:GetOwner()

    if not IsValid(owner) then return end

    local vel = owner:GetVelocity()
    vel.z = 0

    local speed = vel:Length()


    if speed < 200 then
        self:SetStalkerStealth(3)
    elseif speed < 440 then
        self:SetStalkerStealth(2)
    else
        self:SetStalkerStealth(1)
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
if CLIENT then

    local PresenceColors = {

        [0] = Color(255, 255, 255, 255),

        [1] = Color(255, 255, 255, 200),

        [2] = Color(255, 255, 255, 80),

        [3] = Color(255, 255, 255, 20)

    }


    hook.Add("Think", "SCK_ApplyPresenceColor_AllPlayersStalker", function()

        for _, ply in ipairs(player.GetAll()) do

            if not IsValid(ply) then continue end


            local wep = ply:GetActiveWeapon()

            if not IsValid(wep) then continue end

            if wep:GetClass() ~= "weapon_book_stalkerwep" then continue end


            local mode = wep:GetStalkerStealth()

            local col = PresenceColors[mode]

            if not col then continue end


            -- ViewModel
            if wep.VElements then

                for name, el in pairs(wep.VElements) do

                    if string.find(name, "element_name", 1, true) then

                        -- Меняем цвет элемента SCK
                        el.color = Color(
                            col.r,
                            col.g,
                            col.b,
                            col.a
                        )

                        -- Дополнительно меняем уже созданную модель
                        if IsValid(el.modelEnt) then

                            el.modelEnt:SetRenderMode(RENDERMODE_TRANSCOLOR)

                            el.modelEnt:SetColor(Color(
                                col.r,
                                col.g,
                                col.b,
                                col.a
                            ))

                        end

                    end

                end

            end


            -- WorldModel
            if wep.WElements then

                for name, el in pairs(wep.WElements) do

                    if string.find(name, "element_name", 1, true) then

                        -- Меняем цвет элемента SCK
                        el.color = Color(
                            col.r,
                            col.g,
                            col.b,
                            col.a
                        )

                        -- Дополнительно меняем уже созданную модель
                        if IsValid(el.modelEnt) then

                            el.modelEnt:SetRenderMode(RENDERMODE_TRANSCOLOR)

                            el.modelEnt:SetColor(Color(
                                col.r,
                                col.g,
                                col.b,
                                col.a
                            ))

                        end

                    end

                end

            end

        end

    end)

end


function SWEP:Initialize()

    if SERVER then
        self:SetStalkerStealth(1)
    end

    self.LastLMBTime = -math.huge

    self:SetHoldType("knife")

    if SERVER then
        self.NextAbility = 0
    end


    if CLIENT then

        self.VElements = table.FullCopy(self.VElements)

        self.WElements = table.FullCopy(self.WElements)

        self.ViewModelBoneMods = table.FullCopy(self.ViewModelBoneMods)


        self:CreateModels(self.VElements)

        self:CreateModels(self.WElements)


        if IsValid(self:GetOwner()) and not self.Owner:IsNPC() then

            local vm = self.Owner:GetViewModel()

            if IsValid(vm) then

                self:ResetBonePositions(vm)


                if self.ShowViewModel == nil or self.ShowViewModel then

                    vm:SetColor(Color(255,255,255,255))

                else

                    vm:SetColor(Color(255,255,255,1))

                    vm:SetMaterial("debug/debugtranslucentvertexcolor")

                end

            end

        end

    end

end
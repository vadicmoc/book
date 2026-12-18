if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end
SWEP.Base = "weapon_book_base_melee"

SWEP.PrintName = "Behemoth's Rocket Launcher"
SWEP.Spawnable = true
SWEP.Category     = "Library of the Banished"
SWEP.SubCategory     = "Other"
SWEP.Purpose      = "Rockets deal small damage to enemies and even smaller to the owner. Explosions deal high knockback for owner and target. Arc rocket deals a bit more knockback. Being airborne for at least 0.65 seconds grants Crushing Blow."

SWEP.Instructions = "LMB - Direct Rocket, RBM - Arc Rocket, R - Taunt: detonate yourself to multiply current acceleration by 3, Passive - Crushing Blow grants 2.75x Rocket Damage"




SWEP.HoldType = "rpg"
SWEP.ViewModelFOV = 65
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/c_rpg.mdl"
SWEP.WorldModel = "models/weapons/w_rocket_launcher.mdl"
SWEP.ShowViewModel = true
SWEP.ShowWorldModel = true
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.04, 0, 0)
SWEP.IronSightsAng = Vector(0, 0, 0)
SWEP.DrawAmmo = true
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "base", rel = "", pos = Vector(0, -5, 12.5), angle = Angle(-15.849, -27.17, -90.566), size = Vector(1.5, 1.5, 1.5), color = Color(255, 155, 150, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_lab/tpplug.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name", pos = Vector(-0.7, 0, -2), angle = Angle(90, 0, 0), size = Vector(0.9, 0.9, 0.9), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/props_lab/tpplug.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name", pos = Vector(-1, 1.5, 0.5), angle = Angle(0, 90, 0), size = Vector(0.8, 0.8, 0.8), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name12"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name", pos = Vector(-2, 5, 7.5), angle = Angle(58.868, 0, 90), size = Vector(1.5, 1.5, 1.5), color = Color(255, 83, 83, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(6.672, 1.863, -9), angle = Angle(-2.625, -81.179, 171.23599), size = Vector(1.25, 1.25, 1.25), color = Color(255, 155, 150, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_lab/tpplug.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.7, 0, -2), angle = Angle(90, 0, 0), size = Vector(0.7, 0.7, 0.7), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/props_lab/tpplug.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1, 1.5, 0.5), angle = Angle(0, 90, 0), size = Vector(0.7, 0.7, 0.7), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name12"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-3.111, 5.024, 9.705), angle = Angle(59.971, -1.737, 88.79), size = Vector(1.5, 1.5, 1.5), color = Color(255, 83, 83, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
		["skull"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(9.217, -0.973, 0.645), angle = Angle(-2.707, 80.399, 95.935), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["skull+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(4.898, -3.865, 0.47), angle = Angle(178.65401, -88.594, 87.605), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["skulleff"] = { type = "Sprite", sprite = "effects/brightglow_y", bone = "ValveBiped.Bip01_R_Hand", rel = "skull", pos = Vector(4.149, 2.252, 1.153), size = { x = 3, y = 3 }, color = Color(255, 87, 87, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["skulleff+"] = { type = "Sprite", sprite = "effects/brightglow_y", bone = "ValveBiped.Bip01_R_Hand", rel = "skull", pos = Vector(3.928, -2.536, 0.988), size = { x = 3, y = 3 }, color = Color(255, 87, 87, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["rocket"] = { type = "Model", model = "models/weapons/w_missile_closed.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-8.702, 2.868, -0.945), angle = Angle(-1.41, -106.183, 30.821), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["rocket+"] = { type = "Model", model = "models/weapons/w_missile_closed.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-9.45, 2.388, 1.377), angle = Angle(4.153, -115.37, 32.364), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["rocket++"] = { type = "Model", model = "models/weapons/w_missile_closed.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-9.142, 2.16, 4.359), angle = Angle(16.21, -113.443, 37.868), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["rocketl"] = { type = "Model", model = "models/weapons/w_crowbar.mdl", bone = "ValveBiped.Bip01_Spine1", rel = "", pos = Vector(5.125, 3.88, -1.087), angle = Angle(-23.131, -170.687, -55.036), size = Vector(1.25, 2, 2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["spine"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(2.64, 3.428, 3.793), angle = Angle(54.34, 63.396, 45.283), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["spine+"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(1.175, 2.448, -5.743), angle = Angle(126.792, 61.132, 45.283), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }

}


SWEP.Slot = 1
SWEP.SlotPos = 1

SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = 45
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "RPG_Round"
SWEP.Primary.Delay = 1.2
SWEP.Primary.TakeAmmo = 1

SWEP.Secondary.Automatic = true
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Ammo = "none"


function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end

    local owner = self:GetOwner()
    if not IsValid(owner) then return end

    if owner:GetAmmoCount(self.Primary.Ammo) <= 0 then
        self:EmitSound("Weapon_Pistol.Empty")
        self:SetNextPrimaryFire(CurTime() + 0.2)
        return
    end

    self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)

    if SERVER then
        local rocket = ents.Create("behemoth_rocket")
        if not IsValid(rocket) then return end

        local shootPos = owner:GetShootPos()
        local shootAng = owner:EyeAngles()

        rocket:SetPos(shootPos + shootAng:Forward() * 30)
        rocket:SetAngles(shootAng)
        rocket:SetOwner(owner)
        rocket.Owner = owner
rocket.BehemothRPG = true
rocket.BehemothEmpowered =
    owner.BehemothAirStartTime and
    (CurTime() - owner.BehemothAirStartTime >= 0.65)

        rocket:Spawn()
        rocket:Activate()

        local phys = rocket:GetPhysicsObject()
        if IsValid(phys) then
            phys:SetVelocity(shootAng:Forward() * 2000)
        end

        owner:RemoveAmmo(1, self.Primary.Ammo)
    end

 self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
   owner:SetAnimation(PLAYER_ATTACK1)
   self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
						                        owner:ViewPunch(Angle(math.Rand(-20,10), math.Rand(-10,10), math.Rand(-10,10)))

	owner:EmitSound("weapons/ar2/ar2_altfire.wav",100,50)
	
end

function SWEP:SecondaryAttack()
    if not IsFirstTimePredicted() then return end

    local owner = self:GetOwner()
    if not IsValid(owner) then return end

    if owner:GetAmmoCount(self.Primary.Ammo) <= 0 then
        self:EmitSound("Weapon_Pistol.Empty")
        self:SetNextSecondaryFire(CurTime() + 0.2)
        return
    end

    self:SetNextSecondaryFire(CurTime() + self.Primary.Delay)

    if SERVER then
        local rocket = ents.Create("behemoth_rocket_arc") 
        if not IsValid(rocket) then return end

        local shootPos = owner:GetShootPos()
        local shootAng = owner:EyeAngles()

        rocket:SetPos(shootPos + shootAng:Forward() * 30)
        rocket:SetAngles(shootAng)
        rocket:SetOwner(owner)
        rocket.Owner = owner
rocket.BehemothRPG = true
rocket.BehemothEmpowered =
    owner.BehemothAirStartTime and
    (CurTime() - owner.BehemothAirStartTime >= 0.65)
	
        rocket:Spawn()
        rocket:Activate()

        local phys = rocket:GetPhysicsObject()
        if IsValid(phys) then
            phys:EnableGravity(true) 
            phys:SetVelocity(shootAng:Forward() * 1000 + Vector(0,0,200)) 
        end

        owner:RemoveAmmo(1, self.Primary.Ammo)
    end
		owner:EmitSound("weapons/ar2/ar2_altfire.wav",100,50)

    self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
    owner:SetAnimation(PLAYER_ATTACK1)
	self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
						                        owner:ViewPunch(Angle(math.Rand(-20,10), math.Rand(-10,10), math.Rand(-10,10)))

end
SWEP.RPGBoostCooldown = 9
SWEP.RPGBoostDuration = 3
SWEP.RPGBoostSpeedMultiplier = 3
SWEP.RPGBoostDamage = 20
function SWEP:Reload()

    local owner = self:GetOwner()
    if not IsValid(owner) then return end
    if not owner:Alive() then return end

    -- КД 9 секунд
    if CurTime() < (self.NextRPGBoost or 0) then return end

    self.NextRPGBoost = CurTime() + 9

    --------------------------------------------------
    -- ВЗРЫВ
    --------------------------------------------------

    if SERVER then

        local pos = owner:GetPos()

        local effect = EffectData()
        effect:SetOrigin(pos)
        effect:SetScale(1)
        util.Effect("Explosion", effect, true, true)

        owner:EmitSound(
            "BaseExplosionEffect.Sound",
            100,
            100
        )
 ApplyBookEffect(owner, "tauntcdbh2", "Taunt Cooldown", 9, Color(155,0,0))
timer.Simple(9,function()
RemoveBookEffect(owner,"tauntcdbh2")
end)
        --------------------------------------------------
        -- 20 УРОНА СЕБЕ
        --------------------------------------------------

        local dmg = DamageInfo()
        dmg:SetDamage(20)
        dmg:SetDamageType(DMG_BLAST)
        dmg:SetAttacker(owner)
        dmg:SetInflictor(self)
        dmg:SetDamagePosition(pos)

        -- Не даём взрыву убить владельца
        if owner:Health() <= 20 then
            dmg:SetDamage(math.max(owner:Health() - 1, 0))
        end

        owner:TakeDamageInfo(dmg)

        --------------------------------------------------
        -- МГНОВЕННЫЙ ИМПУЛЬС ОТ СОБСТВЕННОЙ СКОРОСТИ
        --------------------------------------------------

        local velocity = owner:GetVelocity()

        -- Добавляем ещё ×2 от текущей скорости.
        -- В итоге текущая скорость становится ×3.
        owner:SetVelocity(velocity * 2)

    end

    --------------------------------------------------
    -- ЗВУК
    --------------------------------------------------

    owner:EmitSound(
        "vo/npc/Barney/ba_bringiton.wav",
        100,
        45
    )

    owner:EmitSound(
        "vo/npc/Barney/ba_bringiton.wav",
        100,
        44
    )

    owner:EmitSound(
        "vo/npc/Barney/ba_bringiton.wav",
        100,
        43
    )

    owner:ViewPunch(
        Angle(
            math.Rand(-8, 8),
            math.Rand(-8, 8),
            math.Rand(-8, 8)
        )
    )

end


if CLIENT then

    hook.Add("HUDPaint", "BehemothCrowbar_AirAttackHUDRPG", function()

        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) then return end
        if wep:GetClass() ~= "weapon_book_behemoth_rpg" then return end

       if not ply.BehemothAirStartTime then return end

if CurTime() - ply.BehemothAirStartTime < 0.65 then return end

        local alpha = 180 + math.sin(CurTime() * 8) * 75

        draw.SimpleTextOutlined(
            "CRUSHING BLOW READY",
            "Trebuchet24",
            ScrW() / 2,
            ScrH() / 2 + 120,
            Color(255, 50, 50, 255),
            TEXT_ALIGN_CENTER,
            TEXT_ALIGN_CENTER,
            2,
            Color(0,0,0,255)
        )

    end)

end


function SWEP:Think()
    local owner = self:GetOwner()
	
    if not IsValid(owner) then return end

if owner:IsOnGround() then
    owner.BehemothAirStartTime = nil
else
    if not owner.BehemothAirStartTime then
        owner.BehemothAirStartTime = CurTime()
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
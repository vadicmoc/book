if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end
SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "Pursuer's Boomstick"

SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Other"
SWEP.Spawnable = true

SWEP.Purpose      = "This unstable shotgun fires 64 pellets but has enormous spread. Fires 4 ammo at once. Special shotgun-jetpack and high-velocity fire bullets included. Auto-Reloading modules are built in."

SWEP.Instructions = "LMB - Shoot with High Spread and Knockback and 25% faster Reload Speed, RMB - Shoot with Speed-Based Spread and no Knockback (More Speed = Less Spread, Ignites enemies at high speeds), R - Shotgun Jetpack. Passive - Secondary Attack Info-HUD on Speed > 400."
 

SWEP.HoldType = "shotgun"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/c_shotgun.mdl"
SWEP.WorldModel = "models/weapons/w_shotgun.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {}
SWEP.DrawAmmo = true

SWEP.SCKMaterials = {}
SWEP.Slot = 2
SWEP.SlotPos = 1
SWEP.IronSightsPos = Vector(-0.72, 0, -0.08)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name11151"] = { type = "Model", model = "models/props_junk/propane_tank001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "shotgun", pos = Vector(-16.297, 0.141, 1.449), angle = Angle(94.526, -4.029, -0.534), size = Vector(0.4, 0.5, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111511"] = { type = "Model", model = "models/props_combine/CombineThumper002.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "shotgun", pos = Vector(-0.54266, 1.68131, 0.36235), angle = Angle(0, 90, 174.34), size = Vector(0.1, 0.1, 0.03), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1115111"] = { type = "Model", model = "models/props_canal/mattpipe.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "shotgun", pos = Vector(-9.639, -2.248, 1.609), angle = Angle(4.849, -95.978, 93.443), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1115111+"] = { type = "Model", model = "models/props_canal/mattpipe.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "shotgun", pos = Vector(-10.09, 4.64, 1.516), angle = Angle(-180, -95.227, 86.525), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["shotgun"] = { type = "Model", model = "models/weapons/w_shotgun.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(3.769, 2.828, -1.691), angle = Angle(-51.696, 172.321, -96.442), size = Vector(1.5, 2.5, 1.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["15element_name1111111"] = { type = "Model", model = "models/combine_turrets/ceiling_turret.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name", pos = Vector(8.456, -1.242, -9.809), angle = Angle(-79.245, 180, -9.057), size = Vector(0.5, 1, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	--["5element_name1111"] = { type = "Model", model = "models/props_junk/propane_tank001a.mdl", bone = "ValveBiped.Bip01_R_Foot", rel = "element_name1111", pos = Vector(4.818, 5.961, -0.226), angle = Angle(88.225, 12.172, 40.353), size = Vector(1, 1, 0.7), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/metalset_1-2", skin = 0, bodygroup = {} },
	--["5element_name11111"] = { type = "Model", model = "models/props_junk/propane_tank001a.mdl", bone = "ValveBiped.Bip01_L_Foot", rel = "element_name1111+", pos = Vector(7.637, 8.049, -1.623), angle = Angle(99.838, 89.79, -4.441), size = Vector(1, 1, 0.7), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/metalset_1-2", skin = 0, bodygroup = {} },
	["5element_name1111111"] = { type = "Model", model = "models/thrusters/jetpack.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(0.007, 1.032, -2.81), angle = Angle(-24.906, -110.943, 83.774), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/Gibs/helicopter_brokenpiece_04_cockpit.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(10.211, -2.948, 2.415), angle = Angle(0, -31.698, -58.868), size = Vector(0.2, 0.25, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.328, -0.298, 0.357), angle = Angle(90.566, 180, 18.113), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0.845, -0.218, -7.329), angle = Angle(-144.90601, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 221, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/weapons/w_shotgun.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(-7.289, 13.632, 6.683), angle = Angle(-29.434, 86.038, -11.321), size = Vector(1, 2, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111+"] = { type = "Model", model = "models/weapons/w_shotgun.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(5.699, 12.729, 7.97), angle = Angle(-29.434, 115.472, -11.321), size = Vector(1, 2, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111++"] = { type = "Model", model = "models/Gibs/helicopter_brokenpiece_06_body.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(-1.449, 4.25, 4.126), angle = Angle(0, 95.094, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111+++"] = { type = "Model", model = "models/weapons/w_shotgun.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(-4.019, 19.849, 7.845), angle = Angle(-29.434, 86.038, -11.321), size = Vector(1, 2, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111++++"] = { type = "Model", model = "models/weapons/w_shotgun.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(4.181, 18.977, 7.497), angle = Angle(-29.434, 113.208, -11.321), size = Vector(1, 2, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111+++++"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(5.86, -3.637, -0.118), angle = Angle(-31.698, 158.491, 74.717), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
--	["element_name1111"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_R_Calf", rel = "", pos = Vector(9.625, -0.102, 0.742), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
--	["element_name1111+"] = { type = "Model", model = "models/props_combine/headcrabcannister01a.mdl", bone = "ValveBiped.Bip01_L_Calf", rel = "", pos = Vector(10.187, -0.075, 0.476), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11151"] = { type = "Model", model = "models/props_junk/propane_tank001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "shotgun", pos = Vector(-16.297, 0.141, 1.449), angle = Angle(94.526, -4.029, -0.534), size = Vector(0.4, 0.5, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111511"] = { type = "Model", model = "models/props_combine/CombineThumper002.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "shotgun", pos = Vector(-1.07, 1.491, -0.373), angle = Angle(0, 90, 174.34), size = Vector(0.1, 0.1, 0.03), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1115111"] = { type = "Model", model = "models/props_canal/mattpipe.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "shotgun", pos = Vector(-9.639, -2.248, 1.609), angle = Angle(4.849, -95.978, 93.443), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1115111+"] = { type = "Model", model = "models/props_canal/mattpipe.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "shotgun", pos = Vector(-10.09, 4.64, 1.516), angle = Angle(-180, -95.227, 86.525), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["shotgun"] = { type = "Model", model = "models/weapons/w_shotgun.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(23.774, -0.226, -2.626), angle = Angle(4.659, -179.50999, -176.58099), size = Vector(1.5, 2.5, 1.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}









SWEP.Primary.ClipSize = 4
SWEP.Primary.DefaultClip = 640
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "Buckshot"
SWEP.Primary.TakeAmmo = 4
SWEP.Primary.Delay = 1.2

SWEP.Pellets = 64
SWEP.PelletDamage = 4
SWEP.Spread = 1

SWEP.KnockbackForce = 900
SWEP.Secondary.ClipSize		= -1 
SWEP.Secondary.DefaultClip	= -1
SWEP.Secondary.Automatic	= true
SWEP.Secondary.Ammo			= "none" 
SWEP.Reloading = false

function SWEP:PrimaryAttack()

    local ply = self:GetOwner()
    if not IsValid(ply) then return end
	if self.Reloading then return end
    if self:Clip1() < 4 then
        self:EmitSound("Weapon_Shotgun.Empty")
        self:SetNextPrimaryFire(CurTime() + 0.3)
        return
    end

    self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)

    self:TakePrimaryAmmo(4)

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()

    self:EmitSound("weapons/shotgun/shotgun_dbl_fire.wav",100,70)
	timer.Simple(0.01,function()
	  self:EmitSound("weapons/shotgun/shotgun_dbl_fire.wav",100,69)
	  end)
	  	timer.Simple(0.02,function()

	    self:EmitSound("weapons/shotgun/shotgun_dbl_fire.wav",100,67)
		end)
			timer.Simple(0.03,function()

		  self:EmitSound("weapons/shotgun/shotgun_fire7.wav",100,68)
		  end)
local bullet = {}

bullet.Num = self.Pellets
bullet.Src = ply:GetShootPos()
bullet.Dir = ply:GetAimVector()
bullet.Spread = Vector(self.Spread, self.Spread, 0)
bullet.Tracer = 1
bullet.Force = 2
bullet.Damage = self.PelletDamage

bullet.Callback = function(attacker, tr, dmginfo)

    if tr.Hit then
        
        util.Decal(
            "Impact.Concrete", 
            tr.HitPos + tr.HitNormal,
            tr.HitPos - tr.HitNormal
        )

    end
end

    ply:FireBullets(bullet)
	ply:ViewPunch(Angle(
    math.Rand(-18, 22), 
    math.Rand(-18, 22),   
    0
))
    if SERVER then
        local push = -ply:GetAimVector() * self.KnockbackForce
        ply:SetVelocity(push)
    end

timer.Simple(0.4,function()
    if not IsValid(ply) then return end
if not IsValid(self) then return end

    self.Reloading = true
    self:SendWeaponAnim(ACT_VM_RELOAD)

    timer.Create("BoomstickReload"..self:EntIndex(), 0.15, 0, function()
	    if not IsValid(ply) then return end

        if not IsValid(self) or not IsValid(ply) then return end

        if self:Clip1() >= self.Primary.ClipSize then
            self.Reloading = false
            timer.Remove("BoomstickReload"..self:EntIndex())
            return
        end

        if ply:GetAmmoCount(self.Primary.Ammo) <= 0 then
            self.Reloading = false
            timer.Remove("BoomstickReload"..self:EntIndex())
            return
        end

        self:SetClip1(self:Clip1() + 1)
        ply:RemoveAmmo(1, self.Primary.Ammo)

        self:EmitSound("Weapon_Shotgun.Reload")

    end)
timer.Simple(0.9,function()
if not IsValid(self) then return end
    if not IsValid(self:GetOwner()) then return end
		    self:SendWeaponAnim(ACT_SHOTGUN_RELOAD_FINISH)
			self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()

			end)
end)
end
function SWEP:ShootBoomstick(noKnockback, customSpread, ignite)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local bullet = {}

    bullet.Num = self.Pellets
    bullet.Src = ply:GetShootPos()
    bullet.Dir = ply:GetAimVector()
    bullet.Spread = Vector(customSpread, customSpread, 0)
    bullet.Tracer = 1
    bullet.Force = 2
    bullet.Damage = self.PelletDamage

    bullet.Callback = function(attacker, tr, dmginfo)
        if tr.Hit then
            util.Decal(
                "Impact.Concrete",
                tr.HitPos + tr.HitNormal,
                tr.HitPos - tr.HitNormal
            )
			if ignite then
    local ent = tr.Entity

    if IsValid(ent) and (ent:IsPlayer() or ent:IsNPC() or ent:GetClass() == "prop_physics") then
        if ent.Ignite then
            ent:Ignite(5)
        end
    end
end
        end
    end

    ply:FireBullets(bullet)

    ply:ViewPunch(Angle(
        math.Rand(-14, 18),
        math.Rand(-14, 18),
        0
    ))

    if SERVER and not noKnockback then
        local push = -ply:GetAimVector() * self.KnockbackForce
        ply:SetVelocity(push)
    end

end
function SWEP:SecondaryAttack()

    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if self.Reloading then return end

    if self.NextAbility and CurTime() < self.NextAbility then return end

    if self:Clip1() < 4 then
        ply:EmitSound("Weapon_Shotgun.Empty")
        return
    end

    self.NextAbility = CurTime() + 1 

    self:TakePrimaryAmmo(4)

    local speed = ply:GetVelocity():Length()

    local speedFactor = math.Clamp(speed / 1600, 0, 1)

    local minSpread = 0.02
    local maxSpread = self.Spread

    local finalSpread = Lerp(speedFactor, maxSpread, minSpread)
	local ignite = false
if speed > 1050 then
    ignite = true
end
   
    self:ShootBoomstick(true, finalSpread, ignite)

    
    ply:ViewPunch(Angle(-10, 0, 0))
if speed > 1050 then
    self.Owner:EmitSound("npc/strider/fire.wav",100,130)
	    self:EmitSound("weapons/shotgun/shotgun_dbl_fire.wav",100,60)

end
if speed < 1050 then
    self:EmitSound("weapons/shotgun/shotgun_dbl_fire.wav",100,60)
end
	
    self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
	self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()

    ply:SetAnimation(PLAYER_ATTACK1)
	timer.Simple(0.4,function()
	    if not IsValid(ply) then return end
if not IsValid(self) then return end
    self.Reloading = true
    self:SendWeaponAnim(ACT_VM_RELOAD)

    timer.Create("BoomstickReload"..self:EntIndex(), 0.2, 0, function()
	    if not IsValid(ply) then return end

        if not IsValid(self) or not IsValid(ply) then return end

        if self:Clip1() >= self.Primary.ClipSize then
            self.Reloading = false
            timer.Remove("BoomstickReload"..self:EntIndex())
            return
        end

        if ply:GetAmmoCount(self.Primary.Ammo) <= 0 then
            self.Reloading = false
            timer.Remove("BoomstickReload"..self:EntIndex())
            return
        end

        self:SetClip1(self:Clip1() + 1)
        ply:RemoveAmmo(1, self.Primary.Ammo)

        self:EmitSound("Weapon_Shotgun.Reload")

    end)
timer.Simple(0.9,function()
if not IsValid(self) then return end
    if not IsValid(self:GetOwner()) then return end

		    self:SendWeaponAnim(ACT_SHOTGUN_RELOAD_FINISH)
			self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()

			end)
end)
end

SWEP.AltMaxCharges = 2
SWEP.AltChargeTime = 4
SWEP.AltLaunchUp = 750
SWEP.AltLaunchForward = 50
function SWEP:SetupDataTables()

    self:NetworkVar("Int",0,"AltCharges")
    self:NetworkVar("Float",0,"NextAltCharge")

end
function SWEP:Think()

local charges = self:GetAltCharges()
    local max = self.AltMaxCharges
    local nextCharge = self:GetNextAltCharge()

    if charges < max then

        if nextCharge == 0 then
            self:SetNextAltCharge(CurTime() + self.AltChargeTime)
        end

        if CurTime() >= nextCharge then

            charges = charges + 1
            self:SetAltCharges(charges)

            if charges < max then
                self:SetNextAltCharge(CurTime() + self.AltChargeTime)
            else
                self:SetNextAltCharge(0)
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
function SWEP:Reload()

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if self.NextDashAbility and CurTime() < self.NextDashAbility then return end


   


  if self:GetAltCharges() <= 0 then
  
    return
end
    self:SendWeaponAnim(ACT_VM_DRAW)
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
 self.NextDashAbility = CurTime() + 0.6 
self:SetAltCharges(self:GetAltCharges() - 1)

if self:GetNextAltCharge() == 0 then
    self:SetNextAltCharge(CurTime() + self.AltChargeTime)
end

    local shootPos = ply:GetPos()
    local shootDir = Vector(0,0,-1)

    local bullet = {}

    bullet.Num = self.Pellets
    bullet.Src = ply:GetShootPos()
    bullet.Dir = shootDir
    bullet.Spread = Vector(self.Spread, self.Spread, 0)
    bullet.Tracer = 1
    bullet.Force = 2
    bullet.Damage = self.PelletDamage

    bullet.Callback = function(attacker, tr, dmginfo)

        if tr.Hit then
            util.Decal(
                "Impact.Concrete",
                tr.HitPos + tr.HitNormal,
                tr.HitPos - tr.HitNormal
            )
        end

    end

    ply:FireBullets(bullet)

    if SERVER then

        local launch =
            Vector(0,0,self.AltLaunchUp) +
            ply:GetForward() * self.AltLaunchForward

        ply:SetVelocity(launch)

    end

       self:EmitSound("weapons/shotgun/shotgun_dbl_fire7.wav",100,60)


    ply:ViewPunch(Angle(-35, math.Rand(-8,8), 0))

end

if CLIENT then

hook.Add("HUDPaint","BoomstickAltChargeHUD",function()

    local ply = LocalPlayer()
    if not IsValid(ply) then return end

    local wep = ply:GetActiveWeapon()
    if not IsValid(wep) then return end
    if wep:GetClass() ~= "weapon_book_boomstick" then return end

    local charges = wep:GetAltCharges() or 0
    local nextCharge = wep:GetNextAltCharge() or CurTime()
    local max = wep.AltMaxCharges or 2

    local x = ScrW()*0.9 - 100
    local y = ScrH()*0.85
    local w = 200
    local h = 22

    draw.RoundedBox(6,x,y,w,h,Color(30,30,30,180))

    local frac = 1

    if charges < max then
        frac = math.Clamp(
            (CurTime() - (nextCharge - wep.AltChargeTime)) / wep.AltChargeTime,
            0,
            1
        )
    end

    draw.RoundedBox(6,x+2,y+2,(w-4)*frac,h-4,Color(255,120,0))

    draw.SimpleText(
        "Jump Charges: "..charges.." / "..max,
        "DermaDefaultBold",
        x + w/2,
        y + h/2,
        color_white,
        TEXT_ALIGN_CENTER,
        TEXT_ALIGN_CENTER
    )

end)

end

function SWEP:Initialize()
    self:SetHoldType("shotgun")
  if SERVER then
        self:SetAltCharges(self.AltMaxCharges)
        self:SetNextAltCharge(CurTime() + self.AltChargeTime)
    end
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

function SWEP:DrawHUD()

    local ply = LocalPlayer()
    if not IsValid(ply) then return end

    local speed = ply:GetVelocity():Length()

    if speed < 400 then return end

    local speedFactor = math.Clamp(speed / 1600, 0, 1)

    local minSpread = 0.02
    local maxSpread = self.Spread

    local finalSpread = Lerp(speedFactor, maxSpread, minSpread)

    local size = math.Clamp(finalSpread * 220, 8, 220)

    local cx = ScrW() * 0.5
    local cy = ScrH() * 0.5

    local accuracy = math.Round((1 - finalSpread / maxSpread) * 100)

    local col = Color(
        255 - accuracy * 2.55,
        accuracy * 2.55,
        50,
        220
    )

    surface.SetDrawColor(col)

    local gap = size

    surface.DrawLine(cx - gap - 12, cy, cx - gap, cy)
    surface.DrawLine(cx + gap, cy, cx + gap + 12, cy)

    surface.DrawLine(cx, cy - gap - 12, cx, cy - gap)
    surface.DrawLine(cx, cy + gap, cx, cy + gap + 12)

    surface.DrawRect(cx - 1, cy - 1, 3, 3)

    draw.SimpleText(
        accuracy .. "%",
        "DermaDefaultBold",
        cx,
        cy + gap + 20,
        col,
        TEXT_ALIGN_CENTER,
        TEXT_ALIGN_TOP
    )

    if speed > 1050 then
        draw.SimpleText(
            "IGNITION READY!",
            "DermaDefaultBold",
            cx,
            cy + gap + 35,
            Color(255,120,0),
            TEXT_ALIGN_CENTER,
            TEXT_ALIGN_TOP
        )
    end

end

end
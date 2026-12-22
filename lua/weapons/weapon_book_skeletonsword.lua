SWEP.PrintName    = "Skeleton Warrior's Sword and Shield"
SWEP.Category     = "Library of the Banished"
SWEP.SubCategory     = "Other"
SWEP.Purpose      = "Missing adds a greater delay between attacks. Dashing gives 50% damage resistance. Blocking gives 75% damage resistance."

SWEP.Instructions = "LMB - Attack, RMB - Dash, R - Block/Taunt"
 
SWEP.AdminSpawnable = true
SWEP.AutoSwitchTo   = false
SWEP.Spawnable      = true
SWEP.AutoSwitchFrom = false
SWEP.FiresUnderwater= false
SWEP.Weight         = 5
SWEP.DrawCrosshair  = true
SWEP.Slot           = 0
SWEP.SlotPos        = 1
SWEP.DrawAmmo		= false
SWEP.base           = "weapon_base"
SWEP.HoldType       = "melee"

SWEP.UseHands = true
SWEP.ViewModelFOV   = 50
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ViewModelFlip  = false
SWEP.ShowWorldModel = false

SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Clavicle"] = { scale = Vector(1, 1, 1), pos = Vector(-23.519, 0, 0), angle = Angle(0, 0, 0) },
	["v_weapon.Knife_Handle"] = { scale = Vector(0.009, 0.009, 0.009), pos = Vector(0, 0, 0), angle = Angle(0, 0, 0) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(50, 0, 0) },
	["ValveBiped.Bip01_R_Clavicle"] = { scale = Vector(1, 1, 1), pos = Vector(-8.334, 3.888, 5.741), angle = Angle(10, 0, 0) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0.925), angle = Angle(-47.778, 0, 0) }
}

SWEP.VElements = {
	["hils++++"] = { type = "Model", model = "models/gibs/hgibs_spine.mdl", bone = "v_weapon.Knife_Handle", rel = "hils", pos = Vector(-2, 0, 4.9), angle = Angle(0, -90, 90), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {} },
	["blade+"] = { type = "Model", model = "models/hunter/triangles/trapezium.mdl", bone = "v_weapon.Knife_Handle", rel = "hils", pos = Vector(0, 0, 16), angle = Angle(-90, 90, 0), size = Vector(0.5, 0.009, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, material = "phoenix_storms/grey_chrome", skin = 0, bodygroup = {} },
	["hils+"] = { type = "Model", model = "models/hunter/misc/sphere1x1.mdl", bone = "v_weapon.Knife_Handle", rel = "hils", pos = Vector(0, 0, -0.101), angle = Angle(0, 90, 0), size = Vector(0.029, 0.039, 0.029), color = Color(255, 0, 0, 255), surpresslightning = false, material = "phoenix_storms/torpedo", skin = 0, bodygroup = {} },
	["hils"] = { type = "Model", model = "models/props_c17/oildrum001.mdl", bone = "v_weapon.Knife_Handle", rel = "", pos = Vector(0, 0, -0.7), angle = Angle(0, 45, 0), size = Vector(0.05, 0.039, 0.109), color = Color(255, 0, 0, 255), surpresslightning = false, material = "phoenix_storms/tiles2", skin = 0, bodygroup = {} },
	["hils+++"] = { type = "Model", model = "models/gibs/hgibs_spine.mdl", bone = "v_weapon.Knife_Handle", rel = "hils", pos = Vector(2, 0, 4.9), angle = Angle(0, 90, 90), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {} },
	["blade"] = { type = "Model", model = "models/dav0r/thruster.mdl", bone = "v_weapon.Knife_Handle", rel = "hils", pos = Vector(0, 0, 27), angle = Angle(180, 0, 0), size = Vector(0.1, 0.1, 3.7), color = Color(160, 0, 0, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {} },
	["hils++"] = { type = "Model", model = "models/gibs/agibs.mdl", bone = "v_weapon.Knife_Handle", rel = "hils", pos = Vector(0, 0, 4.9), angle = Angle(0, 90, 0), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props_phx/construct/metal_dome360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(4, -26, 10), angle = Angle(52.075, -106.415, -24.906), size = Vector(0.2, 0.2, 0.02), color = Color(121, 50, 50, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/wood", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name", pos = Vector(0, 0, 0.85), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(129, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/stripes", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_c17/gravestone_coffinpiece001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0, 0), angle = Angle(0, 90, 0), size = Vector(0.05, 0.05, 0.05), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} }
}
SWEP.WElements = {
	["hils++"] = { type = "Model", model = "models/gibs/agibs.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "hils", pos = Vector(0, 0, 4.9), angle = Angle(0, 90, 0), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {} },
	["hils+++"] = { type = "Model", model = "models/gibs/hgibs_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "hils", pos = Vector(2, 0, 4.9), angle = Angle(0, 90, 90), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {} },
	["hils+"] = { type = "Model", model = "models/hunter/misc/sphere1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "hils", pos = Vector(0, 0, -0.101), angle = Angle(0, 90, 0), size = Vector(0.029, 0.039, 0.029), color = Color(255, 0, 0, 255), surpresslightning = false, material = "phoenix_storms/torpedo", skin = 0, bodygroup = {} },
	["hils++++"] = { type = "Model", model = "models/gibs/hgibs_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "hils", pos = Vector(-2, 0, 4.9), angle = Angle(0, -90, 90), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {} },
	["blade+"] = { type = "Model", model = "models/hunter/triangles/trapezium.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "hils", pos = Vector(0, 0, 16), angle = Angle(-90, 90, 0), size = Vector(0.5, 0.009, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, material = "phoenix_storms/grey_chrome", skin = 0, bodygroup = {} },
	["hils"] = { type = "Model", model = "models/props_c17/oildrum001.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3, 1, 2.5), angle = Angle(-170, 50, 8), size = Vector(0.05, 0.039, 0.109), color = Color(255, 0, 0, 255), surpresslightning = false, material = "phoenix_storms/tiles2", skin = 0, bodygroup = {} },
	["blade"] = { type = "Model", model = "models/dav0r/thruster.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "hils", pos = Vector(0, 0, 27), angle = Angle(180, 0, 0), size = Vector(0.1, 0.1, 3.7), color = Color(160, 0, 0, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props_phx/construct/metal_dome360.mdl", bone = "ValveBiped.Bip01_L_Forearm", rel = "", pos = Vector(9.375, 0.718, 2.317), angle = Angle(172.806, -6.516, 177.487), size = Vector(0.2, 0.2, 0.02), color = Color(121, 50, 50, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/wood", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 0.85), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(129, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/stripes", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_c17/gravestone_coffinpiece001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0, 0), angle = Angle(0, 90, 0), size = Vector(0.05, 0.05, 0.05), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/gear", skin = 0, bodygroup = {} },
	["element_name7732726"] = { type = "Model", model = "models/props_combine/combine_mine01.mdl", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(4.964, -0.518, -0.161), angle = Angle(-24.906, -43.019, -88.302), size = Vector(0.25, 0.25, 0.55), color = Color(74, 51, 51, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name7732726+"] = { type = "Model", model = "models/props_phx/construct/metal_dome360.mdl", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(3.908, 0.065, -0.133), angle = Angle(29.434, -43.019, -88.302), size = Vector(0.1, 0.1, 0.1), color = Color(108, 62, 62, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name7732726++"] = { type = "Model", model = "models/props_phx/construct/metal_plate_curve180x2.mdl", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(0.637, 3.305, -0.084), angle = Angle(-95.094, -43.019, -88.302), size = Vector(0.1, 0.1, 0.05), color = Color(125, 69, 69, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name7732726+++"] = { type = "Model", model = "models/props_phx/construct/glass/glass_curve180x1.mdl", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(4.486, 3.042, -3.779), angle = Angle(165.283, -24.906, -88.302), size = Vector(0.1, 0.1, 0.05), color = Color(93, 46, 46, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name77327267626"] = { type = "Model", model = "models/props/de_nuke/car_nuke.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(-2.142, -2.184, 0.222), angle = Angle(-90, 74.717, 15.849), size = Vector(0.2, 0.2, 0.2), color = Color(102, 56, 56, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name77327267626+"] = { type = "Model", model = "models/props/de_nuke/car_nuke.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(1.11, -7.987, -0.163), angle = Angle(-90, -101.887, 15.849), size = Vector(0.2, 0.2, 0.2), color = Color(102, 56, 56, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name7732726762675785"] = { type = "Model", model = "models/props/cs_office/Snowman_face.mdl", bone = "ValveBiped.Bip01_R_Calf", rel = "", pos = Vector(0.083, -0.307, -0.07), angle = Angle(92.83, 180, 0), size = Vector(0.5, 0.5, 0.5), color = Color(119, 58, 58, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name7732726762675785+"] = { type = "Model", model = "models/props/cs_office/Snowman_face.mdl", bone = "ValveBiped.Bip01_L_Calf", rel = "", pos = Vector(0.083, -0.307, -0.07), angle = Angle(92.83, 180, 0), size = Vector(0.5, 0.5, 0.5), color = Color(119, 58, 58, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name773272676267578548"] = { type = "Model", model = "models/props_c17/gravestone_coffinpiece001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name77327267626", pos = Vector(0, 3, 12.5), angle = Angle(0, -90, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name7732726762675785487"] = { type = "Model", model = "models/props_c17/gravestone_coffinpiece001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name7732726+", pos = Vector(3.861, -2.317, 1.599), angle = Angle(90, -151.698, 0), size = Vector(0.05, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }

}




SWEP.BobScale = 1
SWEP.SwayScale = 0

SWEP.Idle = 0
SWEP.IdleTimer = CurTime()

SWEP.Primary.ClipSize 	 = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic   = true
SWEP.Primary.Ammo 		 = "none"

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = true
SWEP.Secondary.Ammo = "none"

SWEP.Primary.Damage 	 = 32
SWEP.Primary.DelayMiss	 = 1.55
SWEP.Primary.DelayHit 	 = 1.05
SWEP.Primary.Force 		 = 1
SWEP.Primary.ImpactDecal = "ManhackCut"
SWEP.Primary.Range       = 28

SWEP.Secondary.Life        = true
SWEP.Secondary.Damage 	   = 70
SWEP.Secondary.DelayMiss   = 1.5
SWEP.Secondary.DelayHit	   = 0.9
SWEP.Secondary.Force	   = 5
SWEP.Secondary.ImpactDecal = "Impact.Metal"
SWEP.Secondary.Range       = 28

local SwingSound = Sound( "WeaponFrag.Roll" )
local HitSoundWorld = Sound( "GlassBottle.ImpactHard" )
local HitSoundBody = Sound( "Flesh_Bloody.ImpactHard" )
local HitSoundProp = Sound( "GlassBottle.ImpactHard" )
local indec = 0

SWEP.indec = 0

function SWEP:Initialize()
self:SetWeaponHoldType( self.HoldType )
self.Idle = 0
self.IdleTimer = CurTime() + 1
self.ShieldBlockActive = false

end

function SWEP:Deploy()
if SERVER then self:EmitSound("weapons/book_sword_draw.ogg", 75, 100) end
self:SetWeaponHoldType( self.HoldType )
self.Weapon:SendWeaponAnim( ACT_VM_DRAW )
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
return true
end

function SWEP:Holster()
self.Idle = 0
self.IdleTimer = CurTime()
self.indec = 0
return true
end

function SWEP:PrimaryAttack()
if self.ShieldBlockActive then return end
self:SetHoldType( self.HoldType )
self:EmitSound( SwingSound )
self.Owner:ViewPunch(Angle(math.Rand(-5,15), math.Rand(-10,10), math.Rand(-10,10)))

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

local tr = util.TraceLine( {
start = self.Owner:GetShootPos(),
endpos = self.Owner:GetShootPos() + self.Owner:GetAimVector() * self.Primary.Range*4,
filter = self.Owner,
mask = MASK_SHOT_HULL,
} )
if ( tr.Hit ) then
util.Decal(self.Primary.ImpactDecal, tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal)  
end
if !IsValid( tr.Entity ) then
tr = util.TraceHull( {
start = self.Owner:GetShootPos(),
endpos = self.Owner:GetShootPos() + self.Owner:GetAimVector() * self.Primary.Range*4,
filter = self.Owner,
mins = Vector( -1* self.Primary.Range, -1*self.Primary.Range, 0 ),
maxs = Vector(  1* self.Primary.Range,  1*self.Primary.Range, 0 ),
mask = MASK_SHOT_HULL,
} )
end
if SERVER then
if IsValid( tr.Entity ) then
local dmg = DamageInfo()
local attacker = self.Owner
if !IsValid( attacker ) then
attacker = self
end
dmg:SetAttacker( attacker )
dmg:SetInflictor( self )
dmg:SetDamage( self.Primary.Damage )
dmg:SetDamageForce( self.Owner:GetForward() * self.Primary.Force )
tr.Entity:TakeDamageInfo( dmg )
 if tr.Entity:IsPlayer() then
                        tr.Entity:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-10,10), math.Rand(-10,10)))

        end
end
if ( tr.Hit ) then
		if tr.Entity:IsPlayer() or string.find(tr.Entity:GetClass(),"npc") or string.find(tr.Entity:GetClass(),"prop_ragdoll") or string.find(tr.Entity:GetClass(),"prop_physics") then
		if string.find(tr.Entity:GetClass(),"prop_physics") then
		self:EmitSound( HitSoundProp )
		else
		self:EmitSound( HitSoundBody )
		if self.indec < 11 then
		self.indec = self.indec + 1
		
		end
		end
		self.Owner:FireBullets(bullet)	
		else
		self:EmitSound( HitSoundWorld )
		end
		end
end
if !tr.Hit then
self.Weapon:SendWeaponAnim( ACT_VM_PRIMARYATTACK )
self:SetNextPrimaryFire( CurTime() + self.Primary.DelayMiss )
self:SetNextSecondaryFire( CurTime() + 0.5 )
end
if tr.Hit then
self.Weapon:SendWeaponAnim( ACT_VM_MISSCENTER )
self:SetNextPrimaryFire( CurTime() + self.Primary.DelayHit )
self:SetNextSecondaryFire( CurTime() + 0.5 )
end
self:ShootEffects()
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end

function SWEP:SecondaryAttack()

    if self.ShieldBlockActive then return end
    if not IsValid(self.Owner) then return end

    local ply = self.Owner

    if not ply:OnGround() then return end

    self:SetNextSecondaryFire(CurTime() + 2)
  --  self:SetNextPrimaryFire(CurTime() + 0.25)

    local forward = ply:GetForward()

    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
    ply:SetAnimation(PLAYER_ATTACK1)
    self:EmitSound(SwingSound)
self.Owner:ViewPunch(Angle(math.Rand(-25,5), math.Rand(-10,10), math.Rand(-10,10)))

    if SERVER then
        local push = forward * 1600

         local backward = ply:GetForward()

    backward.z = 0
    backward:Normalize()

    local dashPower = 4800
ApplyBookEffect(ply, "DASHCD", "Dash Cooldown", 2, Color(52,44,22,255))
			timer.Simple(2,function()
						RemoveBookEffect(ply, "DASHCD")

			end)
    ply:SetVelocity(backward * dashPower)

        ply.HShieldActive = true
        timer.Simple(0.4, function()
            if IsValid(ply) then
                ply.HShieldActive = false
            end
        end)
    end
end

hook.Add("EntityTakeDamage", "HShieldDamageReduction", function(target, dmginfo)
    if target.HShieldActive then
        dmginfo:ScaleDamage(0.5) 
    end
end)



SWEP.ShieldBlockSpeedMul = 0.5
SWEP.ShieldBlockWalkSpeed = 220  
SWEP.ShieldBlockRunSpeed = 440  
SWEP.ShieldToggleCooldown = 1.5
SWEP.NextShieldToggle = 0
hook.Add("KeyPress", "ShieldBlockToggle", function(ply, key)
    if key ~= IN_RELOAD then return end

    local wep = ply:GetActiveWeapon()
    if not IsValid(wep) then return end
    if not wep.StartShieldBlock then return end

    if wep.ShieldBlockActive then
        wep:StopShieldBlock()
    else
        wep:StartShieldBlock()
		
    end
end)
function SWEP:StartShieldBlock()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if self.ShieldBlockActive then return end

    if self.NextShieldToggle > CurTime() then return end

    self.ShieldBlockActive = true
    self.NextShieldToggle = CurTime() + self.ShieldToggleCooldown

    self._OldWalkSpeed = ply:GetWalkSpeed()
    self._OldRunSpeed  = ply:GetRunSpeed()

    ply:SetWalkSpeed(self._OldWalkSpeed * 0.15)
    ply:SetRunSpeed(self._OldRunSpeed * 0.15)
	self.ViewModelFOV   = 30
	self.Owner:ViewPunch(Angle(math.Rand(-15,15), math.Rand(-15,15), math.Rand(-15,15)))

end
function SWEP:StopShieldBlock()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if not self.ShieldBlockActive then return end

    if self.NextShieldToggle > CurTime() then return end

    self.ShieldBlockActive = false
    self.NextShieldToggle = CurTime() + self.ShieldToggleCooldown

    ply:EmitSound("vo/npc/male01/likethat.wav",60,45)
    ply:EmitSound("vo/npc/male01/likethat.wav",60,44)
    ply:EmitSound("vo/npc/male01/likethat.wav",60,43)
self.ViewModelFOV   = 50
	self.Owner:ViewPunch(Angle(math.Rand(-15,15), math.Rand(-15,15), math.Rand(-15,15)))

    if self._OldWalkSpeed then
        ply:SetWalkSpeed(self._OldWalkSpeed)
    end

    if self._OldRunSpeed then
        ply:SetRunSpeed(self._OldRunSpeed)
    end

    self._OldWalkSpeed = nil
    self._OldRunSpeed  = nil
end
function SWEP:Holster()
    if self.ShieldBlockActive then
        self:StopShieldBlock()
    end
    return true
end

function SWEP:OnRemove()
    if self.ShieldBlockActive then
        self:StopShieldBlock()
    end
end

local ShieldHitSound = Sound("physics/wood/wood_plank_impact_hard1.wav")



hook.Add("EntityTakeDamage", "ShieldBlockDamageReduction", function(target, dmginfo)
    if not IsValid(target) or not target:IsPlayer() then return end

    local wep = target:GetActiveWeapon()
    if not IsValid(wep) then return end
    if wep:GetClass() ~= "weapon_book_skeletonsword" then return end
    if not wep.ShieldBlockActive then return end

    dmginfo:ScaleDamage(0.25)

    if SERVER then
        if not wep._NextShieldHitSound or wep._NextShieldHitSound < CurTime() then
            wep._NextShieldHitSound = CurTime() + 0.15 
            target:EmitSound(
                "physics/wood/wood_plank_impact_hard1.wav",
                100,  
                math.random(85, 115) 
            )
        end
    end
	
		target:ViewPunch(Angle(math.Rand(-7,7), math.Rand(-7,7), math.Rand(-7,7)))

end)


function SWEP:ShootEffects()
self.Owner:SetAnimation( PLAYER_ATTACK1 )
end



function SWEP:Think() 
if self.IdleTimer <= CurTime() then 
if self.Idle == 0 
then self.Idle = 1 end 
if SERVER and self.Idle == 1 
then self.Weapon:SendWeaponAnim( ACT_VM_IDLE ) 
end 
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration() 
end 
end

if CLIENT then

    local shieldMat = Material("icon16/shield.png")

    hook.Add("HUDPaint", "SkeletonSword_ShieldIcon", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) then return end
        if wep:GetClass() ~= "weapon_book_skeletonsword" then return end
        if not wep.ShieldBlockActive then return end

        local size = 64
        local x = ScrW() / 2 - size / 2
        local y = ScrH() - size - 120
       surface.SetMaterial(shieldMat)
        surface.SetDrawColor(255, 0, 0, 220)
        surface.DrawTexturedRect(x, y, size, size)
    end)

end



/********************************************************
	SWEP Construction Kit base code
		Created by Clavus
	Available for public use, thread at:
	   facepunch.com/threads/1032378
	   
	   
	DESCRIPTION:
		This script is meant for experienced scripters 
		that KNOW WHAT THEY ARE DOING. Don't come to me 
		with basic Lua questions.
		
		Just copy into your SWEP or SWEP base of choice
		and merge with your own code.
		
		The SWEP.VElements, SWEP.WElements and
		SWEP.ViewModelBoneMods tables are all optional
		and only have to be visible to the client.
********************************************************/

function SWEP:Initialize()

	// other initialize code goes here

	if CLIENT then
		
		self:SetWeaponHoldType( self.HoldType )	
		// Create a new table for every weapon instance
		self.VElements = table.FullCopy( self.VElements )
		self.WElements = table.FullCopy( self.WElements )
		self.ViewModelBoneMods = table.FullCopy( self.ViewModelBoneMods )

		self:CreateModels(self.VElements) // create viewmodels
		self:CreateModels(self.WElements) // create worldmodels
		
		// init view model bone build function
		if IsValid(self.Owner) then
			local vm = self.Owner:GetViewModel()
			if IsValid(vm) then
				self:ResetBonePositions(vm)
				
				--[[// Init viewmodel visibility
				if (self.ShowViewModel == nil or self.ShowViewModel) then
					vm:SetColor(Color(255,255,255,255))
				else
					// we set the alpha to 1 instead of 0 because else ViewModelDrawn stops being called
					vm:SetColor(Color(255,255,255,1))
					// ^ stopped working in GMod 13 because you have to do Entity:SetRenderMode(1) for translucency to kick in
					// however for some reason the view model resets to render mode 0 every frame so we just apply a debug material to prevent it from drawing
					vm:SetMaterial("Debug/hsv")			
				end]]--
			end
		end
		
	end

end

function SWEP:Holster()
	
	if CLIENT and IsValid(self.Owner) then
		local vm = self.Owner:GetViewModel()
		if IsValid(vm) then
			self:ResetBonePositions(vm)
		end
	end
	
	return true
end

function SWEP:OnRemove()
	self:Holster()
end

if CLIENT then

	SWEP.vRenderOrder = nil
	function SWEP:ViewModelDrawn()
		
		local vm = self.Owner:GetViewModel()
		if !IsValid(vm) then return end
		
		if (!self.VElements) then return end
		
		self:UpdateBonePositions(vm)

		if (!self.vRenderOrder) then
			
			// we build a render order because sprites need to be drawn after models
			self.vRenderOrder = {}

			for k, v in pairs( self.VElements ) do
				if (v.type == "Model") then
					table.insert(self.vRenderOrder, 1, k)
				elseif (v.type == "Sprite" or v.type == "Quad") then
					table.insert(self.vRenderOrder, k)
				end
			end
			
		end

		for k, name in ipairs( self.vRenderOrder ) do
		
			local v = self.VElements[name]
			if (!v) then self.vRenderOrder = nil break end
			if (v.hide) then continue end
			
			local model = v.modelEnt
			local sprite = v.spriteMaterial
			
			if (!v.bone) then continue end
			
			local pos, ang = self:GetBoneOrientation( self.VElements, v, vm )
			
			if (!pos) then continue end
			
			if (v.type == "Model" and IsValid(model)) then

				model:SetPos(pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z )
				ang:RotateAroundAxis(ang:Up(), v.angle.y)
				ang:RotateAroundAxis(ang:Right(), v.angle.p)
				ang:RotateAroundAxis(ang:Forward(), v.angle.r)

				model:SetAngles(ang)
				//model:SetModelScale(v.size)
				local matrix = Matrix()
				matrix:Scale(v.size)
				model:EnableMatrix( "RenderMultiply", matrix )
				
				if (v.material == "") then
					model:SetMaterial("")
				elseif (model:GetMaterial() != v.material) then
					model:SetMaterial( v.material )
				end
				
				if (v.skin and v.skin != model:GetSkin()) then
					model:SetSkin(v.skin)
				end
				
				if (v.bodygroup) then
					for k, v in pairs( v.bodygroup ) do
						if (model:GetBodygroup(k) != v) then
							model:SetBodygroup(k, v)
						end
					end
				end
				
				if (v.surpresslightning) then
					render.SuppressEngineLighting(true)
				end
				
				render.SetColorModulation(v.color.r/255, v.color.g/255, v.color.b/255)
				render.SetBlend(v.color.a/255)
				model:DrawModel()
				render.SetBlend(1)
				render.SetColorModulation(1, 1, 1)
				
				if (v.surpresslightning) then
					render.SuppressEngineLighting(false)
				end
				
			elseif (v.type == "Sprite" and sprite) then
				
				local drawpos = pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z
				render.SetMaterial(sprite)
				render.DrawSprite(drawpos, v.size.x, v.size.y, v.color)
				
			elseif (v.type == "Quad" and v.draw_func) then
				
				local drawpos = pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z
				ang:RotateAroundAxis(ang:Up(), v.angle.y)
				ang:RotateAroundAxis(ang:Right(), v.angle.p)
				ang:RotateAroundAxis(ang:Forward(), v.angle.r)
				
				cam.Start3D2D(drawpos, ang, v.size)
					v.draw_func( self )
				cam.End3D2D()

			end
			
		end
		
	end

	SWEP.wRenderOrder = nil
	function SWEP:DrawWorldModel()
		
		if (self.ShowWorldModel == nil or self.ShowWorldModel) then
			self:DrawModel()
		end
		
		if (!self.WElements) then return end
		
		if (!self.wRenderOrder) then

			self.wRenderOrder = {}

			for k, v in pairs( self.WElements ) do
				if (v.type == "Model") then
					table.insert(self.wRenderOrder, 1, k)
				elseif (v.type == "Sprite" or v.type == "Quad") then
					table.insert(self.wRenderOrder, k)
				end
			end

		end
		
		if (IsValid(self.Owner)) then
			bone_ent = self.Owner
		else
			// when the weapon is dropped
			bone_ent = self
		end
		
		for k, name in pairs( self.wRenderOrder ) do
		
			local v = self.WElements[name]
			if (!v) then self.wRenderOrder = nil break end
			if (v.hide) then continue end
			
			local pos, ang
			
			if (v.bone) then
				pos, ang = self:GetBoneOrientation( self.WElements, v, bone_ent )
			else
				pos, ang = self:GetBoneOrientation( self.WElements, v, bone_ent, "ValveBiped.Bip01_R_Hand" )
			end
			
			if (!pos) then continue end
			
			local model = v.modelEnt
			local sprite = v.spriteMaterial
			
			if (v.type == "Model" and IsValid(model)) then

				model:SetPos(pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z )
				ang:RotateAroundAxis(ang:Up(), v.angle.y)
				ang:RotateAroundAxis(ang:Right(), v.angle.p)
				ang:RotateAroundAxis(ang:Forward(), v.angle.r)

				model:SetAngles(ang)
				//model:SetModelScale(v.size)
				local matrix = Matrix()
				matrix:Scale(v.size)
				model:EnableMatrix( "RenderMultiply", matrix )
				
				if (v.material == "") then
					model:SetMaterial("")
				elseif (model:GetMaterial() != v.material) then
					model:SetMaterial( v.material )
				end
				
				if (v.skin and v.skin != model:GetSkin()) then
					model:SetSkin(v.skin)
				end
				
				if (v.bodygroup) then
					for k, v in pairs( v.bodygroup ) do
						if (model:GetBodygroup(k) != v) then
							model:SetBodygroup(k, v)
						end
					end
				end
				
				if (v.surpresslightning) then
					render.SuppressEngineLighting(true)
				end
				
				render.SetColorModulation(v.color.r/255, v.color.g/255, v.color.b/255)
				render.SetBlend(v.color.a/255)
				model:DrawModel()
				render.SetBlend(1)
				render.SetColorModulation(1, 1, 1)
				
				if (v.surpresslightning) then
					render.SuppressEngineLighting(false)
				end
				
			elseif (v.type == "Sprite" and sprite) then
				
				local drawpos = pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z
				render.SetMaterial(sprite)
				render.DrawSprite(drawpos, v.size.x, v.size.y, v.color)
				
			elseif (v.type == "Quad" and v.draw_func) then
				
				local drawpos = pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z
				ang:RotateAroundAxis(ang:Up(), v.angle.y)
				ang:RotateAroundAxis(ang:Right(), v.angle.p)
				ang:RotateAroundAxis(ang:Forward(), v.angle.r)
				
				cam.Start3D2D(drawpos, ang, v.size)
					v.draw_func( self )
				cam.End3D2D()

			end
			
		end
		
	end

	function SWEP:GetBoneOrientation( basetab, tab, ent, bone_override )
		
		local bone, pos, ang
		if (tab.rel and tab.rel != "") then
			
			local v = basetab[tab.rel]
			
			if (!v) then return end
			
			// Technically, if there exists an element with the same name as a bone
			// you can get in an infinite loop. Let's just hope nobody's that stupid.
			pos, ang = self:GetBoneOrientation( basetab, v, ent )
			
			if (!pos) then return end
			
			pos = pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z
			ang:RotateAroundAxis(ang:Up(), v.angle.y)
			ang:RotateAroundAxis(ang:Right(), v.angle.p)
			ang:RotateAroundAxis(ang:Forward(), v.angle.r)
				
		else
		
			bone = ent:LookupBone(bone_override or tab.bone)

			if (!bone) then return end
			
			pos, ang = Vector(0,0,0), Angle(0,0,0)
			local m = ent:GetBoneMatrix(bone)
			if (m) then
				pos, ang = m:GetTranslation(), m:GetAngles()
			end
			
			if (IsValid(self.Owner) and self.Owner:IsPlayer() and 
				ent == self.Owner:GetViewModel() and self.ViewModelFlip) then
				ang.r = -ang.r // Fixes mirrored models
			end
		
		end
		
		return pos, ang
	end

	function SWEP:CreateModels( tab )

		if (!tab) then return end

		// Create the clientside models here because Garry says we can't do it in the render hook
		for k, v in pairs( tab ) do
			if (v.type == "Model" and v.model and v.model != "" and (!IsValid(v.modelEnt) or v.createdModel != v.model) and 
					string.find(v.model, ".mdl") and file.Exists (v.model, "GAME") ) then
				
				v.modelEnt = ClientsideModel(v.model, RENDER_GROUP_VIEW_MODEL_OPAQUE)
				if (IsValid(v.modelEnt)) then
					v.modelEnt:SetPos(self:GetPos())
					v.modelEnt:SetAngles(self:GetAngles())
					v.modelEnt:SetParent(self)
					v.modelEnt:SetNoDraw(true)
					v.createdModel = v.model
				else
					v.modelEnt = nil
				end
				
			elseif (v.type == "Sprite" and v.sprite and v.sprite != "" and (!v.spriteMaterial or v.createdSprite != v.sprite) 
				and file.Exists ("materials/"..v.sprite..".vmt", "GAME")) then
				
				local name = v.sprite.."-"
				local params = { ["$basetexture"] = v.sprite }
				// make sure we create a unique name based on the selected options
				local tocheck = { "nocull", "additive", "vertexalpha", "vertexcolor", "ignorez" }
				for i, j in pairs( tocheck ) do
					if (v[j]) then
						params["$"..j] = 1
						name = name.."1"
					else
						name = name.."0"
					end
				end

				v.createdSprite = v.sprite
				v.spriteMaterial = CreateMaterial(name,"UnlitGeneric",params)
				
			end
		end
		
	end
	
	local allbones
	local hasGarryFixedBoneScalingYet = false

	function SWEP:UpdateBonePositions(vm)
		
		if self.ViewModelBoneMods then
			
			if (!vm:GetBoneCount()) then return end
			
			// !! WORKAROUND !! //
			// We need to check all model names :/
			local loopthrough = self.ViewModelBoneMods
			if (!hasGarryFixedBoneScalingYet) then
				allbones = {}
				for i=0, vm:GetBoneCount() do
					local bonename = vm:GetBoneName(i)
					if (self.ViewModelBoneMods[bonename]) then 
						allbones[bonename] = self.ViewModelBoneMods[bonename]
					else
						allbones[bonename] = { 
							scale = Vector(1,1,1),
							pos = Vector(0,0,0),
							angle = Angle(0,0,0)
						}
					end
				end
				
				loopthrough = allbones
			end
			// !! ----------- !! //
			
			for k, v in pairs( loopthrough ) do
				local bone = vm:LookupBone(k)
				if (!bone) then continue end
				
				// !! WORKAROUND !! //
				local s = Vector(v.scale.x,v.scale.y,v.scale.z)
				local p = Vector(v.pos.x,v.pos.y,v.pos.z)
				local ms = Vector(1,1,1)
				if (!hasGarryFixedBoneScalingYet) then
					local cur = vm:GetBoneParent(bone)
					while(cur >= 0) do
						local pscale = loopthrough[vm:GetBoneName(cur)].scale
						ms = ms * pscale
						cur = vm:GetBoneParent(cur)
					end
				end
				
				s = s * ms
				// !! ----------- !! //
				
				if vm:GetManipulateBoneScale(bone) != s then
					vm:ManipulateBoneScale( bone, s )
				end
				if vm:GetManipulateBoneAngles(bone) != v.angle then
					vm:ManipulateBoneAngles( bone, v.angle )
				end
				if vm:GetManipulateBonePosition(bone) != p then
					vm:ManipulateBonePosition( bone, p )
				end
			end
		else
			self:ResetBonePositions(vm)
		end
		   
	end
	 
	function SWEP:ResetBonePositions(vm)
		
		if (!vm:GetBoneCount()) then return end
		for i=0, vm:GetBoneCount() do
			vm:ManipulateBoneScale( i, Vector(1, 1, 1) )
			vm:ManipulateBoneAngles( i, Angle(0, 0, 0) )
			vm:ManipulateBonePosition( i, Vector(0, 0, 0) )
		end
		
	end

	/**************************
		Global utility code
	**************************/

	// Fully copies the table, meaning all tables inside this table are copied too and so on (normal table.Copy copies only their reference).
	// Does not copy entities of course, only copies their reference.
	// WARNING: do not use on tables that contain themselves somewhere down the line or you'll get an infinite loop
	function table.FullCopy( tab )

		if (!tab) then return nil end
		
		local res = {}
		for k, v in pairs( tab ) do
			if (type(v) == "table") then
				res[k] = table.FullCopy(v) // recursion ho!
			elseif (type(v) == "Vector") then
				res[k] = Vector(v.x, v.y, v.z)
			elseif (type(v) == "Angle") then
				res[k] = Angle(v.p, v.y, v.r)
			else
				res[k] = v
			end
		end
		
		return res
		
	end
	
end


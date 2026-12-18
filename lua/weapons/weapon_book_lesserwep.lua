if SERVER then
    AddCSLuaFile()
	include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"

SWEP.ShowWorldModel = false
SWEP.PrintName = "Violator's Dagger"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Other"
SWEP.Spawnable= true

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
--SWEP.base           = "weapon_base"
SWEP.HoldType       = "knife"


SWEP.Purpose      = "Has innate lifesteal. Missing grants a greater delay between attacks."

SWEP.Instructions = "LMB - Light Hit, RBM - Hard Hit, R - Maim Jump"


SWEP.HoldType = "knife"
SWEP.ViewModelFOV = 50
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 1.437, 0), angle = Angle(6.467, 12.934, -32.335) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.04, 0, 0)
SWEP.IronSightsAng = Vector(0, 0, 0)


SWEP.VElements = {
	["1element_name11"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-0.241, 2.615, 1.265), angle = Angle(9.057, -4.528, 115.472), size = Vector(0.2, 0.4, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name11+"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-0.125, 3.452, 0.338), angle = Angle(16.452, -8.827, 102.152), size = Vector(0.2, 0.4, 0.8), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name11++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.107, 2.198, -0.808), angle = Angle(-162.74699, -6.792, 65.66), size = Vector(0.2, 0.4, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name11+++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-0.072, 3.452, -0.373), angle = Angle(-162.74699, -6.792, 65.66), size = Vector(0.2, 0.4, 0.8), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.183, 0.199, 0.959), angle = Angle(14.019, 32.722, 98.909), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111"] = { type = "Sprite", sprite = "effects/ar2_altfire1b", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name111", pos = Vector(0.872, 0.39, 0.18), size = { x = 2, y = 2 }, color = Color(0, 255, 8, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["1element_name1111+"] = { type = "Sprite", sprite = "effects/ar2_altfire1b", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name111", pos = Vector(0.807, -0.493, 0.221), size = { x = 2, y = 2 }, color = Color(0, 255, 8, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.851, 1.579, -1.132), angle = Angle(11.321, -18.113, 11.321), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.134, 1.049, 3.852), angle = Angle(0, -88.302, 0), size = Vector(0.35, 0.35, 0.35), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.646, 0.174, -2.163), angle = Angle(0, 115.472, 70.189), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}





SWEP.WElements = {
	["1element_name11"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-0.241, 2.615, 1.265), angle = Angle(9.057, -4.528, 115.472), size = Vector(0.2, 0.4, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name11+"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-0.125, 3.452, 0.338), angle = Angle(16.452, -8.827, 102.152), size = Vector(0.2, 0.4, 0.8), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name11++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.107, 2.198, -0.808), angle = Angle(-162.74699, -6.792, 65.66), size = Vector(0.2, 0.4, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name11+++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-0.072, 3.452, -0.373), angle = Angle(-162.74699, -6.792, 65.66), size = Vector(0.2, 0.4, 0.8), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.183, 0.199, 0.959), angle = Angle(14.019, 32.722, 98.909), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1element_name1111"] = { type = "Sprite", sprite = "effects/ar2_altfire1b", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name111", pos = Vector(0.865, 0.694, 0.297), size = { x = 2, y = 2 }, color = Color(0, 255, 8, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["1element_name1111+"] = { type = "Sprite", sprite = "effects/ar2_altfire1b", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name111", pos = Vector(0.97112, -0.602, 0.245), size = { x = 2, y = 2 }, color = Color(0, 255, 8, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.085, 1.011, -1.697), angle = Angle(6.792, 49.811, -13.776), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.134, 1.049, 3.852), angle = Angle(0, -88.302, 0), size = Vector(0.35, 0.35, 0.35), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.646, 0.174, -2.163), angle = Angle(0, 115.472, 70.189), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },



	["3737element_name773272676267578548751626"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(-2.177, 0.798, 0.067), angle = Angle(180, 76.981, -104.151), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["3737element_name773272676267578548751626+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Head1", rel = "", pos = Vector(3.326, 0.55, -0.499), angle = Angle(180, 115.472, 90), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["3737element_name7732726762675785487516737326"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name773272676267578548751626", pos = Vector(12.092, -0.748, 73.237), angle = Angle(180, 83.774, 4.528), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["3737element_name7732726762675785487516737326+"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name773272676267578548751626", pos = Vector(16.828, -2.509, 77.856), angle = Angle(180, 106.415, 90.566), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["3737element_name7732726762675785487516737326++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-1.468, 26.542, 7.598), angle = Angle(4.528, 180, -101.887), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["3737element_name7732726762675785487516737326+++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "element_name773272676267578548751626", pos = Vector(21.939, -12.039, 77.014), angle = Angle(180, 131.321, 76.981), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name7732726762675785487"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(8.01, -6.22, 3.101), angle = Angle(117.736, 36.226, 95.094), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name7732726762675785487+"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_L_Clavicle", rel = "", pos = Vector(8.01, -6.22, 3.101), angle = Angle(-83.774, 180, 40.755), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name7732726762675785487++"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(10.44, 21.975, -0.97), angle = Angle(115.382, -32.576, 87.505), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name7732726762675785487+++"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_L_Clavicle", rel = "", pos = Vector(12.872, 20.477, 7.1), angle = Angle(-83.774, 180, 124.528), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name773272676267578548751"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(9.522, 3.932, -0.024), angle = Angle(0, 24.906, 180), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name773272676267578548751+"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(2.796, 3.468, 0.021), angle = Angle(0, -9.057, 180), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name773272676267578548751++"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(-3.836, 2.595, -0.024), angle = Angle(0, -38.491, 180), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name773272676267578548751+++"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(-10.332, -1.072, 0.331), angle = Angle(0, -63.396, 180), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name773272676267578548751626"] = { type = "Model", model = "models/props_combine/stalkerpod_torso.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-5.944, -40.389, -14.14), angle = Angle(86.038, 97.358, 2.264), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name773272676267578548751626+"] = { type = "Model", model = "models/props_combine/stalkerpod_torso.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(0.747, -42.415, -12.887), angle = Angle(86.038, 97.358, -9.057), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} }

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

SWEP.Primary.Damage 	 = 3
SWEP.Primary.DelayMiss	 = 0.3
SWEP.Primary.DelayHit 	 = 0.2
SWEP.Primary.Force 		 = 1
SWEP.Primary.ImpactDecal = "ManhackCut"
SWEP.Primary.Range       = 20

SWEP.Secondary.Damage 	   = 12
SWEP.Secondary.DelayMiss   = 0.55
SWEP.Secondary.DelayHit	   = 0.45
SWEP.Secondary.Force	   = 5
SWEP.Secondary.ImpactDecal = "Impact.Metal"
SWEP.Secondary.Range       = 24

local SwingSound = Sound( "WeaponFrag.Roll" )
local HitSoundWorld = Sound( "GlassBottle.ImpactHard" )
local HitSoundBody = Sound( "Flesh_Bloody.ImpactHard" )
local HitSoundProp = Sound( "" )
local indec = 0

function SWEP:PrimaryAttack()
self:SetHoldType( self.HoldType )
self:EmitSound( SwingSound )
						                        self.Owner:ViewPunch(Angle(math.Rand(-5,5), math.Rand(-5,5), math.Rand(-5,5)))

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
                        tr.Entity:ViewPunch(Angle(math.Rand(-5,5), math.Rand(-5,5), math.Rand(-5,5)))

        end
end
if ( tr.Hit ) then
		if tr.Entity:IsPlayer() or string.find(tr.Entity:GetClass(),"npc") or string.find(tr.Entity:GetClass(),"prop_ragdoll") or string.find(tr.Entity:GetClass(),"prop_physics") then
		if string.find(tr.Entity:GetClass(),"prop_physics") then
		self:EmitSound( HitSoundProp )
		else
		self:EmitSound( HitSoundBody )
		self.Owner:SetHealth(self.Owner:Health()+1.5)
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
self:SetNextSecondaryFire( CurTime() + self.Primary.DelayMiss )
end
if tr.Hit then
self.Weapon:SendWeaponAnim( ACT_VM_MISSCENTER )
self:SetNextPrimaryFire( CurTime() + self.Primary.DelayHit )
self:SetNextSecondaryFire( CurTime() + self.Primary.DelayHit )
end
self:ShootEffects()
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end


function SWEP:SecondaryAttack()
self:SetHoldType( self.HoldType )
self:EmitSound( SwingSound )
self.Owner:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-10,10), math.Rand(-10,10)))

local bullet = {}
bullet.Num = 1
bullet.Src = self.Owner:GetShootPos()
bullet.Dir = self.Owner:GetAimVector()
bullet.Distance = self.Secondary.Distance
bullet.Spread = Vector( 0, 0, 0 )
bullet.Tracer = 0
bullet.Force = self.Secondary.Force
bullet.Damage = 0
bullet.AmmoType = "none"

local tr = util.TraceLine( {
start = self.Owner:GetShootPos(),
endpos = self.Owner:GetShootPos() + self.Owner:GetAimVector() * self.Secondary.Range*4,
filter = self.Owner,
mask = MASK_SHOT_HULL,
} )
if ( tr.Hit ) then
util.Decal(self.Secondary.ImpactDecal, tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal)  
end
if !IsValid( tr.Entity ) then
tr = util.TraceHull( {
start = self.Owner:GetShootPos(),
endpos = self.Owner:GetShootPos() + self.Owner:GetAimVector() * self.Secondary.Range*4,
filter = self.Owner,
mins = Vector( -16, -16, 0 ),
maxs = Vector( 16, 16, 0 ),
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
dmg:SetDamage( self.Secondary.Damage )
dmg:SetDamageForce( self.Owner:GetForward() * self.Secondary.Force )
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
		self.Owner:SetHealth(self.Owner:Health()+3)
		end
		self.Owner:FireBullets(bullet)	
		else
		self:EmitSound( HitSoundWorld )
		end
		end
end
if !tr.Hit then
self.Weapon:SendWeaponAnim( ACT_VM_SECONDARYATTACK )
self:SetNextPrimaryFire( CurTime() + self.Secondary.DelayMiss )
self:SetNextSecondaryFire( CurTime() + self.Secondary.DelayMiss )
end
if tr.Hit then
self.Weapon:SendWeaponAnim( ACT_VM_SECONDARYATTACK )
self:SetNextPrimaryFire( CurTime() + self.Secondary.DelayHit )
self:SetNextSecondaryFire( CurTime() + self.Secondary.DelayHit )
end
self:ShootEffects()
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end

function SWEP:ShootEffects()
self.Owner:SetAnimation( PLAYER_ATTACK1 )
end
SWEP.DashCooldown = 3
SWEP.NextDash = 0

SWEP.DashFreezeTime = 0.5
SWEP.DashDuration = 2
SWEP.DashSpeed = 1600

SWEP.DashTargets = {}
function SWEP:Reload()
local ply = self.Owner
  if not IsValid(ply) then return end
    if not IsFirstTimePredicted() then return end
	 if CurTime() < self.NextDash then return end
    self.NextDash = CurTime() + self.DashCooldown
  
ply:Freeze(true)
    ply:EmitSound("npc/fast_zombie/fz_scream1.wav", 90, 100)

    timer.Simple(self.DashFreezeTime, function()
        if not IsValid(ply) then return end

        ply:Freeze(false)

        local dir = ply:GetAimVector()

								                        ply:ViewPunch(Angle(math.Rand(-30,5), math.Rand(-15,15), math.Rand(-15,15)))

        ply:SetVelocity(dir * self.DashSpeed + Vector(0,0,150))
	ply:EmitSound("vo/npc/male01/zombies02.wav", 100, 50)
		ply:EmitSound("vo/npc/male01/zombies02.wav", 100, 49)
		ply:EmitSound("vo/npc/male01/zombies02.wav", 100, 48)
        self.DashActive = true
        self.DashEnd = CurTime() + self.DashDuration
        self.DashTargets = {}

    end)
end

function SWEP:Think()

 local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if self.DashActive and CurTime() > self.DashEnd then
        self.DashActive = false
        self.DashTargets = {}
    end

    if self.DashActive then
        local pos = ply:GetPos()
        local forward = ply:GetAimVector()

        for _, ent in ipairs(ents.FindInSphere(pos, 60)) do
            if not IsValid(ent) then continue end
            if ent == ply then continue end
            if not (ent:IsPlayer() or ent:IsNPC()) then continue end

            if self.DashTargets[ent] then continue end

            self.DashTargets[ent] = true

            self:StartDashDamage(ent)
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

function SWEP:StartDashDamage(ent)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if not IsValid(ent) then return end

    local inflictor = self 

    local endTime = CurTime() + 2
    local id = "DaggerDOT_" .. ent:EntIndex()

    timer.Create(id, 0.33, 0, function()
        if not IsValid(ply) then
            timer.Remove(id)
            return
        end

        if not IsValid(ent) then
            timer.Remove(id)
            return
        end

        if CurTime() > endTime then
            timer.Remove(id)
            return
        end

        if SERVER then
            local dmg = DamageInfo()
            dmg:SetDamage(4)
            dmg:SetAttacker(ply)

            if IsValid(inflictor) then
                dmg:SetInflictor(inflictor)
            else
                dmg:SetInflictor(ply)
            end

            dmg:SetDamageType(DMG_SLASH)

            ent:TakeDamageInfo(dmg)
        end

        ent:EmitSound("physics/flesh/flesh_squishy_impact_hard1.wav", 75, 120)

        if ent:IsPlayer() then
                        ent:ViewPunch(Angle(math.Rand(-45,45), math.Rand(-45,45), math.Rand(-45,45)))

        end
    end)
end

function SWEP:Initialize()
    self:SetHoldType(self.HoldType)
	self.Idle = 0
self.IdleTimer = CurTime() + 1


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

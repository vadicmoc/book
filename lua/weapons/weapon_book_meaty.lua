if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end
SWEP.Base = "weapon_book_base_melee"


SWEP.PrintName = "Devourer's Hook"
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



SWEP.Purpose      = "The result of long and painstaking labor by a creature cast into abandoned mines for many years. No one knows who the Devourer originally was, but hunger and loneliness turned him into a ruthless monster."

SWEP.Instructions = "LMB - Slash, RMB - Hook Shoot, RMB while hook is in surface - Pull yourself. Consecutive hits on the same target increase slash damage for some time. Pulling an enemy with a hook grants a 3.5 sec attack speed bonus. Killing enemies grants a little healing and spawns some gibs you can eat."

SWEP.HoldType = "knife"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Finger02"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(17.246, -56.048, 0) },
	["ValveBiped.Bip01_L_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-8.623, 17.246, 0) },
	["ValveBiped.Bip01_L_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-25.868, 23.713, 0) },
	["ValveBiped.Bip01_L_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-19.401, 45.269, 0) },
	["ValveBiped.Bip01_L_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(36.647, -148.743, 0) },
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-10.778, 19.401, 0) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(12.934, -23.713, -109.94) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-12.934, -36.647, 84.072) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(8.623, 4.311, -34.491) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(-0.56, 0, 0.72)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["111"] = { type = "Model", model = "models/props_lab/Cleaver.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(-1.621, -0.663, -1.219), angle = Angle(-20.377, -180, 99.623), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["111+"] = { type = "Model", model = "models/props_lab/Cleaver.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(-1.367, -0.107, -2.889), angle = Angle(-20.003, 175.627, 99.263), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["111++"] = { type = "Model", model = "models/props_lab/Cleaver.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(-1.573, -0.639, -1.13), angle = Angle(-30.542, 177.347, 109.525), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1111"] = { type = "Model", model = "models/props_vehicles/apc_tire001.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0.829, -5.025, 6.36), angle = Angle(-1.086, -102.203, -6.753), size = Vector(0.15, 0.15, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["11111"] = { type = "Model", model = "models/props_borealis/door_wheel001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(-3.172, -2.083, 3.724), angle = Angle(2.414, -170.73599, 58.789), size = Vector(0.75, 0.75, 0.75), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["11111111"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "111", pos = Vector(2.015, 0.453, -0.535), angle = Angle(-6.164, 6.115, 9.911), size = Vector(0.75, 0.25, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(0.544, 3.347, 0.648), angle = Angle(84.587, -51.159, 31.695), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_c17/TrapPropeller_Engine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0.179, -1.727, 3.546), angle = Angle(0.483, -145.80901, -6.361), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["111"] = { type = "Model", model = "models/props_lab/Cleaver.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(0.282, -0.702, 0.984), angle = Angle(5.321, 165.007, 140.377), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["111+"] = { type = "Model", model = "models/props_lab/Cleaver.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(0.437, 0.206, -0.251), angle = Angle(12.029, 145.036, 141.51401), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["111++"] = { type = "Model", model = "models/props_lab/Cleaver.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(0.333, 0.284, -0.018), angle = Angle(12.029, 160.755, 141.51401), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1111"] = { type = "Model", model = "models/props_vehicles/apc_tire001.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0.829, -5.025, 6.36), angle = Angle(-1.086, -102.203, -6.753), size = Vector(0.15, 0.15, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["11111"] = { type = "Model", model = "models/props_borealis/door_wheel001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(-3.172, -2.083, 3.724), angle = Angle(2.414, -170.73599, 58.789), size = Vector(0.75, 0.75, 0.75), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["111111"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_Spine", rel = "", pos = Vector(4.748, -14.55, 0.363), angle = Angle(33.962, 11.321, -2.264), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["111111+"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_Spine", rel = "", pos = Vector(1.596, -15.717, 0.692), angle = Angle(64.427, 20.575, -16.225), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["111111++"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_Spine", rel = "", pos = Vector(-3.764, -14.459, 2.249), angle = Angle(48.737, 16.814, -6.901), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["111111+++"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_Spine", rel = "", pos = Vector(6.381, -13.875, -1.957), angle = Angle(-86.038, -56.604, -52.075), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["111111++++"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_Spine", rel = "", pos = Vector(0.786, -14.39, -1.532), angle = Angle(-86.038, -56.604, -52.075), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["111111+++++"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_Spine", rel = "", pos = Vector(-3.507, -16.268, -1.501), angle = Angle(-86.038, -56.604, -52.075), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1111111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.HC_Body_Bone", rel = "", pos = Vector(0.195, 5.66, 0.535), angle = Angle(4.28, 21.457, -66.621), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["1111111+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.HC_Body_Bone", rel = "", pos = Vector(1.689, 9.854, -0.938), angle = Angle(179.73599, 175.26199, -77.356), size = Vector(1.5, 1, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["11111111"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "111", pos = Vector(-0.617, 0.623, 1.693), angle = Angle(-6.164, 6.115, 9.911), size = Vector(1, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["111111111"] = { type = "Sprite", sprite = "effects/bluemuzzle", bone = "ValveBiped.Bip01_R_Hand", rel = "1111111", pos = Vector(4.008, 2.519, 1.079), size = { x = 5, y = 5 }, color = Color(246, 255, 0, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["1111111111"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1111111", pos = Vector(3.779, -2.164, 1.036), angle = Angle(4.605, -53.29, 24.628), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/Zombie/Poison.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = true, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(1.734, 2.348, -0.008), angle = Angle(79.85, -9.072, 8.565), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/props_c17/TrapPropeller_Engine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0.179, -1.727, 3.546), angle = Angle(0.483, -145.80901, -6.361), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}




SWEP.Primary.ClipSize 	 = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic   = true
SWEP.Primary.Ammo 		 = "none"

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = true
SWEP.Secondary.Ammo = "none"

SWEP.Primary.Delay = 1
SWEP.Primary.Ammo = "none"

SWEP.Secondary.Ammo = "none"

SWEP.HookSpeed = 1500
SWEP.HookRange = 1500
SWEP.Hook = nil
SWEP.HookPos = nil
SWEP.HookLatched = false
SWEP.HookTarget = nil


SWEP.ComboTarget = nil
SWEP.ComboHits = 0
SWEP.ComboTimeout = 2.5
SWEP.ComboExpire = 0
SWEP.PrimaryDelay = 0.6
function SWEP:PrimaryAttack()

    if CurTime() < self:GetNextPrimaryFire() then return end

    local ply = self:GetOwner()

    self:SetNextPrimaryFire(CurTime() + self.PrimaryDelay)

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
    ply:EmitSound("npc/zombie/claw_miss1.wav",100,65)
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
						                        ply:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-10,10), math.Rand(-10,10)))

if SERVER then

    local tr = util.TraceHull({
        start = ply:GetShootPos(),
        endpos = ply:GetShootPos() + ply:GetAimVector() * 60,
        filter = ply,
        mins = Vector(-12, -12, -12),
        maxs = Vector(12, 12, 12),
        mask = MASK_SHOT_HULL
    })

    local ent = tr.Entity

    if IsValid(ent) and (ent:IsPlayer() or ent:IsNPC()) then

        if self.ComboTarget ~= ent or CurTime() > self.ComboExpire then
            self.ComboTarget = ent
            self.ComboHits = 0
        end

        self.ComboHits = self.ComboHits + 1
        self.ComboExpire = CurTime() + self.ComboTimeout

        local damage = 14 * (1 + (self.ComboHits - 1) * 0.25)

        local dmg = DamageInfo()
        dmg:SetDamage(damage)
        dmg:SetAttacker(ply)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_SLASH)
	for с = 1, 8 do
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
        if ent:IsPlayer() then
            ent:ViewPunch(Angle(
                math.Rand(-10,10),
                math.Rand(-10,10),
                math.Rand(-10,10)
            ))
        end
    end
end
	
end






function SWEP:SecondaryAttack()

    local ply = self:GetOwner()
    if not IsValid(ply) then return end
	 if CurTime() < self:GetNextSecondaryFire() then return end
  self:SetNextSecondaryFire(CurTime() + 1)
  
    if self.HookLatched and self.HookPos then


        local dir = (self.HookPos - ply:GetPos()):GetNormalized()
        ply:SetVelocity(dir * 1200)
		ply:EmitSound("npc/barnacle/barnacle_bark1.wav",100,50)
																		RemoveBookEffect(ply, "HookOn")

        if IsValid(self.Hook) then
            self.Hook:Remove()
        end
		 ply:SetAnimation(PLAYER_ATTACK1)
     self:SendWeaponAnim(ACT_VM_DRAW)
	 						                        ply:ViewPunch(Angle(math.Rand(-10,40), math.Rand(-10,10), math.Rand(-10,10)))

	 self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()

        self.Hook = nil
        self.HookLatched = false
        self.HookPos = nil

        return
    end

    if IsValid(self.Hook) then return end

    self:LaunchHook()
					ApplyBookEffect(ply, "Hook", "Devourer's Hook Cooldown", 1, Color(200,155,155,255))
timer.Simple(1,function()
						RemoveBookEffect(ply, "Hook")

end)
						                        ply:ViewPunch(Angle(math.Rand(-35,10), math.Rand(-10,10), math.Rand(-10,10)))

 ply:SetAnimation(PLAYER_ATTACK1)
     self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
	 self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()

end

function SWEP:LaunchHook()

    if CLIENT then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local hookEnt = ents.Create("base_anim")
    if not IsValid(hookEnt) then return end

    hookEnt:SetModel("models/props_junk/meathook001a.mdl")
    hookEnt:SetPos(ply:GetShootPos()-Vector(0,0,25))
    hookEnt:SetAngles(ply:EyeAngles() + Angle(-90,0,0))
    hookEnt:SetOwner(ply)

    hookEnt:Spawn()
			ply:EmitSound("npc/headcrab_poison/ph_jump2.wav",100,50)

hookEnt.Trail = util.SpriteTrail(
    hookEnt,            
    0,                  
    Color(255,255,255), 
    false,               
    4,                   
    1,                 
    1.5,                 
    1/(4+1)*0.5,       
    "cable/rope"     
)

hookEnt.Rope = rope
    hookEnt:SetMoveType(MOVETYPE_FLY)
    hookEnt:SetSolid(SOLID_BBOX)
    hookEnt:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)

    hookEnt.Vel = ply:GetAimVector() * self.HookSpeed
    hookEnt.StartPos = hookEnt:GetPos()
    hookEnt.Range = self.HookRange
    hookEnt.Weapon = self

    function hookEnt:Think()

        if not IsValid(self.Weapon) then
	if IsValid(self.Trail) then
    self.Trail:Remove()
end
            self:Remove()
            return
        end

        local oldPos = self:GetPos()
        local newPos = oldPos + self.Vel * FrameTime()

        local tr = util.TraceLine({
            start = oldPos,
            endpos = newPos,
            filter = {self, self:GetOwner()}
        })

        if tr.Hit then

            local wep = self.Weapon

            if IsValid(tr.Entity) and (tr.Entity:IsPlayer() or tr.Entity:IsNPC()) then

                local target = tr.Entity
                local ply = self:GetOwner()
						ply:EmitSound("npc/barnacle/barnacle_bark2.wav",100,50)
							     ply:SetAnimation(PLAYER_ATTACK1)
								 					ApplyBookEffect(ply, "HookFest", "Flesh Feast", 3.5, Color(255,144,144,255))

								   wep:SetNextSecondaryFire(CurTime() + 2)
     wep:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
	 self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()

	 wep.PrimaryDelay= 0.35
				timer.Simple(3.5,function()
										RemoveBookEffect(ply, "HookFest")

				wep.PrimaryDelay= 0.6
				if IsValid(self.Trail) then
    self.Trail:Remove()
	
	end
end)
                timer.Create("HookPull"..target:EntIndex(),0.02,40,function()

                    if not IsValid(target) or not IsValid(ply) then return end

                    local dir = (ply:GetPos() - target:GetPos()):GetNormalized()

                    if target:IsPlayer() then
                        target:SetVelocity(dir * 600)
					
                        target:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-10,10), math.Rand(-10,10)))

     
                    else
                        target:SetPos(target:GetPos() + dir * 15)
                    end

                end)

                self:Remove()
                return

            else

                wep.HookLatched = true
                wep.HookPos = tr.HitPos
                self:SetPos(tr.HitPos)
                self.Vel = Vector(0,0,0)
												 					ApplyBookEffect(ply, "HookOn", "Hook Latched", 1, Color(144,144,144,255))

                timer.Simple(1,function()
																RemoveBookEffect(ply, "HookOn")

                    if IsValid(self) then
					if IsValid(self.Trail) then
    self.Trail:Remove()
end
                        self:Remove()

                    end

                    if IsValid(wep) then
                        wep.HookLatched = false
                        wep.HookPos = nil
                    end

                end)

                return
            end
        end

        self:SetPos(newPos)

        if self.StartPos:Distance(newPos) > self.Range then
		if IsValid(self.Trail) then
    self.Trail:Remove()
end
            self:Remove()
        end

        self:NextThink(CurTime())
        return true
    end

    self.Hook = hookEnt

end


SWEP.KillHeal_Player = 10
SWEP.KillHeal_NPC    = 5
SWEP.KillHeal_MaxHP  = 450
if SERVER then

local function DevoHeal(attacker, weapon, victim)

    if not IsValid(attacker) then return end
    if not attacker:IsPlayer() then return end
    if not IsValid(weapon) then return end
    if weapon:GetClass() ~= "weapon_book_meaty" then return end

    local heal

    if victim:IsPlayer() then
        heal = weapon.KillHeal_Player or 40
    elseif victim:IsNPC() then
        heal = weapon.KillHeal_NPC or 25
    else
        return
    end

    local newHP = math.min(
        attacker:Health() + heal,
        weapon.KillHeal_MaxHP or 500
    )

    attacker:SetHealth(newHP)

    attacker:EmitSound("physics/flesh/flesh_bloody_break.wav", 100, 100)

end


hook.Add("OnNPCKilled", "devo_KillHeal_NPC", function(npc, attacker, inflictor)

    local weapon

    if IsValid(inflictor) and inflictor:IsWeapon() then
        weapon = inflictor
    elseif IsValid(attacker) and attacker:IsPlayer() then
        weapon = attacker:GetActiveWeapon()
    end

    DevoHeal(attacker, weapon, npc)

end)


hook.Add("PlayerDeath", "devo_KillHeal_Player", function(victim, inflictor, attacker)

    local weapon

    if IsValid(inflictor) and inflictor:IsWeapon() then
        weapon = inflictor
    elseif IsValid(attacker) and attacker:IsPlayer() then
        weapon = attacker:GetActiveWeapon()
    end

    DevoHeal(attacker, weapon, victim)

end)

end

SWEP.TrapCooldown = 15
SWEP.TrapDuration = 120
SWEP.TrapRootTime = 2
SWEP.TrapDamage = 6

SWEP.NextTrap = 0
SWEP.ActiveTrap = nil

function SWEP:Reload()

    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if CurTime() < self.NextTrap then return end

    self.NextTrap = CurTime() + self.TrapCooldown
						ApplyBookEffect(ply, "trapCD", "Sap Trap Cooldown", 15, Color(55,55,55,255))
										ApplyBookEffect(ply, "trap", "Sap Trap ", 120, Color(111,111,111,255))
timer.Simple(15,function()
						RemoveBookEffect(ply, "trapCD")

end)

    if SERVER then

        if IsValid(self.ActiveTrap) then
            self.ActiveTrap:Remove()
        end

        local trap = ents.Create("prop_physics")
        if not IsValid(trap) then return end

        trap:SetModel("models/props_lab/tpplugholder_single.mdl")
        trap:SetPos(ply:GetPos() + Vector(0,0,5))
        trap:SetAngles(Angle(-90,0,0))
        trap:Spawn()

        trap:SetCollisionGroup(COLLISION_GROUP_WEAPON)
        trap:SetOwner(ply)

        trap.IsGrimTrap = true

        self.ActiveTrap = trap

        ply:EmitSound("npc/roller/mine/rmine_blades_out1.wav",75,120)

        timer.Simple(self.TrapDuration,function()
            if IsValid(trap) then
                trap:Remove()
										RemoveBookEffect(ply, "trap")

            end
        end)

        hook.Add("Think","GrimTrapThink_"..trap:EntIndex(),function()

            if not IsValid(trap) then
                hook.Remove("Think","GrimTrapThink_"..trap:EntIndex())
                return
            end

            for _,ent in ipairs(ents.FindInSphere(trap:GetPos(),60)) do

                if not IsValid(ent) then continue end
                if ent == ply then continue end
                if not (ent:IsPlayer() or ent:IsNPC()) then continue end

                trap:EmitSound("ambient/machines/machine1_hit2.wav",100,100)
				
                local rootTime = self.TrapRootTime or 3

                 if ent:IsPlayer() then
				                         ent:ViewPunch(Angle(math.Rand(-25,5), math.Rand(-22,22), math.Rand(-22,22)))

				 						ApplyBookEffect(ent, "trapsap", "Sapped!", 2, Color(255,55,55,255))
timer.Simple(2,function()
						RemoveBookEffect(ent, "trapsap")

end)
        ent:Freeze(true)
    elseif ent:IsNPC() then
        ent:SetCondition(67) 
        ent:SetMoveType(MOVETYPE_NONE)

        timer.Simple(2, function()
            if IsValid(ent) then
                ent:SetMoveType(MOVETYPE_STEP)
            end
        end)
    end

                local id = "GrimTrapDamage_"..ent:EntIndex()

                timer.Create(id,1,rootTime,function()

                    if not IsValid(ent) then return end

                    local dmg = DamageInfo()
                    dmg:SetDamage(6)
                    dmg:SetAttacker(ply)
                    dmg:SetInflictor(self)
                    dmg:SetDamageType(DMG_GENERIC)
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

                end)

                timer.Simple(rootTime,function()

                    if IsValid(ent) and ent:IsPlayer() then
                        ent:Freeze(false)
                    end

                end)
										RemoveBookEffect(ply, "trap")

                trap:Remove()
                hook.Remove("Think","GrimTrapThink_"..trap:EntIndex())

                break
            end
        end)

    end

end

SWEP.MeatCount = 3
SWEP.MeatHeal = 25
SWEP.MeatNormalMaxHP = 150
SWEP.MeatDevourerMaxHP = 500
SWEP.MeatLifetime = 30
SWEP.MeatDamage = 25

if SERVER then

local function SpawnDevourerMeat(owner, pos, weapon)
    if not IsValid(owner) or not owner:IsPlayer() then return end

    local count = IsValid(weapon) and weapon.MeatCount or 3

    for i = 1, count do
        local meat = ents.Create("base_anim")
        if not IsValid(meat) then continue end

        meat:SetModel("models/props_junk/watermelon01_chunk01c.mdl")

        local offset = VectorRand() * 15
        offset.z = math.random(10, 25)

        meat:SetPos(pos + offset)
        meat:SetAngles(AngleRand())
		        meat:SetMaterial("models/flesh")

        meat:Spawn()
        meat:Activate()

        -- Данные мяса
        meat.MeatOwner = owner
        meat.MeatHeal = IsValid(weapon) and weapon.MeatHeal or 25
        meat.MeatDamage = IsValid(weapon) and weapon.MeatDamage or 25
        meat.MeatNormalMaxHP = IsValid(weapon) and weapon.MeatNormalMaxHP or 150
        meat.MeatDevourerMaxHP = IsValid(weapon) and weapon.MeatDevourerMaxHP or 500
        meat.MeatConsumed = false

        -- ==========================================
        -- ФИЗИКА
        -- ==========================================

        meat:SetMoveType(MOVETYPE_VPHYSICS)
        meat:SetSolid(SOLID_VPHYSICS)

        -- Создаём физическое тело
        meat:PhysicsInit(SOLID_VPHYSICS)

        local phys = meat:GetPhysicsObject()

        if IsValid(phys) then
            phys:Wake()
            phys:SetMass(1)

            -- Небольшой разброс при выпадении
            phys:SetVelocity(
                VectorRand() * 80 +
                Vector(0, 0, math.random(60, 120))
            )

            phys:AddAngleVelocity(VectorRand() * 150)
        end

        -- ==========================================
        -- КОЛЛИЗИЯ
        -- ==========================================

        -- Не сталкивается с игроками
        meat:SetCollisionGroup(COLLISION_GROUP_DEBRIS_TRIGGER)

        -- E работает
        meat:SetUseType(SIMPLE_USE)

        -- ==========================================
        -- ПОЕДАНИЕ
        -- ==========================================

        function meat:Use(activator, caller, useType, value)
            if self.MeatConsumed then return end
            if not IsValid(activator) or not activator:IsPlayer() then return end

            local owner = self.MeatOwner

            if not IsValid(owner) then
                self:Remove()
                return
            end

            -- Чужой игрок пытается съесть мясо
            if activator ~= owner then
                local dmg = DamageInfo()

                dmg:SetDamage(self.MeatDamage or 25)
                dmg:SetDamageType(DMG_SLASH)
                dmg:SetAttacker(owner)
                dmg:SetInflictor(self)

                activator:TakeDamageInfo(dmg)

                activator:EmitSound(
                    "physics/flesh/flesh_squishy_impact_hard3.wav",
                    80,
                    100
                )

                return
            end

            -- ==========================================
            -- ВЛАДЕЛЕЦ
            -- ==========================================

            local maxHP

            if owner.GrimActiveDE then
                maxHP = self.MeatDevourerMaxHP or 500
            else
                maxHP = self.MeatNormalMaxHP or 150
            end

            -- Уже достигнут лимит
            if owner:Health() >= maxHP then
                return
            end

            local heal = self.MeatHeal or 25

            owner:SetHealth(
                math.min(
                    owner:Health() + heal,
                    maxHP
                )
            )

            owner:EmitSound(
                "physics/flesh/flesh_squishy_impact_hard2.wav",
                90,
                100
            )

            self.MeatConsumed = true
            self:Remove()
        end

        -- ==========================================
        -- УДАЛЕНИЕ ЧЕРЕЗ 30 СЕКУНД
        -- ==========================================

        timer.Simple(
            IsValid(weapon) and weapon.MeatLifetime or 30,
            function()
                if IsValid(meat) then
                    meat:Remove()
                end
            end
        )
    end
end
	
	hook.Add("OnNPCKilled", "devo_MeatDrop_NPC", function(npc, attacker, inflictor)

    if not IsValid(attacker) then return end

    local weapon

    -- Убийство непосредственно оружием
    if IsValid(inflictor) and inflictor:IsWeapon() then
        weapon = inflictor
    end

    -- Если inflictor не оружие, но убийца игрок,
    -- проверяем оружие в руках
    if not IsValid(weapon) and attacker:IsPlayer() then
        weapon = attacker:GetActiveWeapon()
    end

    if not IsValid(weapon) then return end

    -- Только оружие Пожирателя
    if weapon:GetClass() ~= "weapon_book_meaty" then return end

    if not attacker:IsPlayer() then return end

    -- Удаляем возможный труп NPC
    timer.Simple(0, function()
        if IsValid(npc) then
            npc:Remove()
        end
    end)

    -- Создаём 3 куска мяса
    SpawnDevourerMeat(
        attacker,
        npc:GetPos()
    )

    attacker:EmitSound(
        "physics/flesh/flesh_bloody_break.wav",
        100,
        90
    )

end)


hook.Add("PlayerDeath", "devo_MeatDrop_Player", function(victim, inflictor, attacker)

    if not IsValid(attacker) then return end

    local weapon

    -- Убийство оружием
    if IsValid(inflictor) and inflictor:IsWeapon() then
        weapon = inflictor
    end

    -- Если inflictor не оружие — проверяем оружие убийцы
    if not IsValid(weapon) and attacker:IsPlayer() then
        weapon = attacker:GetActiveWeapon()
    end

    if not IsValid(weapon) then return end

    -- Только оружие Пожирателя
    if weapon:GetClass() ~= "weapon_book_meaty" then return end

    if not attacker:IsPlayer() then return end


    -- ==========================================
    -- СОЗДАЁМ МЯСО
    -- ==========================================

    SpawnDevourerMeat(
        attacker,
        victim:GetPos()
    )

    attacker:EmitSound(
        "physics/flesh/flesh_bloody_break.wav",
        100,
        90
    )

end)

end
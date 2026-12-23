if SERVER then
    AddCSLuaFile()
	  include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Zealot' Dual Sickles"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"


SWEP.HoldType = "fist"
SWEP.ViewModelFOV = 60
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/c_arms.mdl"
SWEP.WorldModel = "models/weapons/w_pistol.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -30.18, -25.868) },
	["ValveBiped.Bip01_L_Finger01"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -17.246, 58.204) },
	["ValveBiped.Bip01_L_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 77.605, 0) },
	["ValveBiped.Bip01_L_Finger11"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 62.515, 0) },
	["ValveBiped.Bip01_L_Finger12"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 71.138, 0) },
	["ValveBiped.Bip01_L_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 75.449, 0) },
	["ValveBiped.Bip01_L_Finger21"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 90.539, 0) },
	["ValveBiped.Bip01_L_Finger22"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 66.826, 0) },
	["ValveBiped.Bip01_L_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 81.916, 0) },
	["ValveBiped.Bip01_L_Finger31"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 77.605, 0) },
	["ValveBiped.Bip01_L_Finger32"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 79.76, 0) },
	["ValveBiped.Bip01_L_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 92.695, 0) },
	["ValveBiped.Bip01_L_Finger41"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 88.383, 0) },
	["ValveBiped.Bip01_L_Finger42"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 30.18, 0) },
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 10.778, 10.778) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(6.467, -15.09, -6.467) },
	["ValveBiped.Bip01_L_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-4.311, 0, 17.246) },
	["ValveBiped.Bip01_R_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -25.868, 0) },
	["ValveBiped.Bip01_R_Finger01"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(21.557, -4.311, -17.246) },
	["ValveBiped.Bip01_R_Finger02"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(21.557, -15.09, -21.557) },
	["ValveBiped.Bip01_R_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 5, 0) },
	["ValveBiped.Bip01_R_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 5, 0) },
	["ValveBiped.Bip01_R_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 5, 0) },
	["ValveBiped.Bip01_R_Finger31"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 5, 0) },
	["ValveBiped.Bip01_R_Finger32"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 5, 0) },
	["ValveBiped.Bip01_R_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 5, 0) },
	["ValveBiped.Bip01_R_Finger41"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 5, 0) },
	["ValveBiped.Bip01_R_Finger42"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 5, 0) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-8.623, 0, 23.713) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(17.246, -21.557, 8.623) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(21.557, 17.246, -2.156) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(-0.04, 0, 0)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.863, 1.556, -2.154), angle = Angle(4.528, -88.302, -86.038), size = Vector(1.5, 0.75, 1.5), color = Color(229, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/player/player_chrome1", skin = 0, bodygroup = {} },
	["element_name+"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(3.722, 1.494, 1.131), angle = Angle(-2.029, 88.302, 81.509), size = Vector(1.5, 0.75, 1.5), color = Color(238, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/player/player_chrome1", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.569, 3.841, 2.612), angle = Angle(-11.321, 0, -86.038), size = Vector(0.35, 1, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_lab/cornerunit_cloud", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name+", pos = Vector(-0.136, 3.927, 2.821), angle = Angle(0, 0, -92.83), size = Vector(0.23, 1, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_lab/cornerunit_cloud", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Sprite", sprite = "effects/ar2_altfire1", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1511111_c", pos = Vector(0, 0, 0), size = { x = 5.5, y = 5.5 }, color = Color(255, 255, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name1111"] = { type = "Sprite", sprite = "effects/ar2_altfire1", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1511111", pos = Vector(0, 0, 0), size = { x = 5.5, y = 5.5 }, color = Color(255, 255, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name15"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0.175, -0.041, 0.222), angle = Angle(180, 75.449, 0)},
	["element_name151"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1+", pos = Vector(0, 0, 0), angle = Angle(180, 0, 0)},
	["element_name151111"] = { type = "Model", model = "models/props_phx/gears/bevel9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, -3, 0), angle = Angle(0, 0, -90), size = Vector(0.4, 0.4, 0.4), color = Color(220, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/player/player_chrome1", skin = 0, bodygroup = {} },
	["element_name1511111"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name151111", pos = Vector(0, 0, 4), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_lab/xencrystal_sheet", skin = 0, bodygroup = {} },
	["element_name1511111_c"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name151111_c", pos = Vector(0, 0, 4), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_lab/xencrystal_sheet", skin = 0, bodygroup = {} },
	["element_name151111_c"] = { type = "Model", model = "models/props_phx/gears/bevel9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name+", pos = Vector(0, -3, 0), angle = Angle(0, 0, -90), size = Vector(0.4, 0.4, 0.4), color = Color(255, 0, 246, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/player/player_chrome1", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(2.1, 1.215, -0.247), angle = Angle(-5.752, 81.509, -86.038), size = Vector(1.5, 0.75, 1.5), color = Color(229, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/player/player_chrome1", skin = 0, bodygroup = {} },
	["element_name+"] = { type = "Model", model = "models/props_c17/TrapPropeller_Lever.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.137, 1.674, 0.625), angle = Angle(-6.123, -90, 76.981), size = Vector(1.5, 0.75, 1.5), color = Color(238, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/player/player_chrome1", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.569, 3.841, 2.612), angle = Angle(-11.321, 0, -86.038), size = Vector(0.35, 1, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_lab/cornerunit_cloud", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "element_name+", pos = Vector(-0.136, 3.927, 2.821), angle = Angle(0, 0, -92.83), size = Vector(0.23, 1, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_lab/cornerunit_cloud", skin = 0, bodygroup = {} },
	["element_name15"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0.175, -0.041, 0.222), angle = Angle(180, 75.449, 0)},
	["element_name151"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1+", pos = Vector(0, 0, 0), angle = Angle(180, 0, 0)},
	["element_name151111"] = { type = "Model", model = "models/props_phx/gears/bevel9.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, -3, 0), angle = Angle(0, 0, -90), size = Vector(0.4, 0.4, 0.4), color = Color(220, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/player/player_chrome1", skin = 0, bodygroup = {} },
	["element_name1511111"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name151111", pos = Vector(0, 0, 4), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_lab/xencrystal_sheet", skin = 0, bodygroup = {} },
	["element_name1511111_c"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name151111_c", pos = Vector(0, 0, 4), angle = Angle(0, 0, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_lab/xencrystal_sheet", skin = 0, bodygroup = {} },
	["element_name151111_c"] = { type = "Model", model = "models/props_phx/gears/bevel9.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "element_name+", pos = Vector(0, -3, 0), angle = Angle(0, 0, -90), size = Vector(0.4, 0.4, 0.4), color = Color(255, 0, 246, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/player/player_chrome1", skin = 0, bodygroup = {} },
	["element_name266161"] = { type = "Sprite", sprite = "effects/ar2_altfire1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1511111", pos = Vector(-0.034, -0.006, 0.048), size = { x = 6, y = 6 }, color = Color(255, 255, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["element_name2661611"] = { type = "Sprite", sprite = "effects/ar2_altfire1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1511111_c", pos = Vector(0, 0, 0), size = { x = 6, y = 6 }, color = Color(255, 255, 255, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false}
}











SWEP.Spawnable = true
SWEP.AdminOnly = false



SWEP.Purpose      = "Twin sickles wielded by a nameless zealot who believed pain was the purest form of devotion. Every wound feeds the orbiting fragments of his faith."
SWEP.Instructions = "LMB - Combo Hit; RMB - Orb Recall; Reload - Carving Dash; Third Combo Hit is an uppercut that summons 3 combat orbs and pushes enemy back. You can pick up orbs after 1 second to gain health or use them for RMB/Reload abilities."


SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true

SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "none"

SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"

SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Idle = 0
SWEP.IdleTimer = CurTime()

SWEP.Damage = 8
SWEP.Range = 90
SWEP.Angle = math.cos(math.rad(65))

SWEP.Combo = 0



function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local vm = ply:GetViewModel()
    if not IsValid(vm) then return end

    self:SetNextPrimaryFire(CurTime() + 0.4)

    ply:SetAnimation(PLAYER_ATTACK1)

    if SERVER then
        self:DoLightAttack(self.Combo)
    end

    if self.Combo == 0 then
        vm:SendViewModelMatchingSequence(vm:LookupSequence("fists_right"))
        self.Combo = 1
        self:SetComboStage(1)
    elseif self.Combo == 1 then
        vm:SendViewModelMatchingSequence(vm:LookupSequence("fists_left"))
        self.Combo = 2
        self:SetComboStage(2)
    else
        vm:SendViewModelMatchingSequence(vm:LookupSequence("fists_uppercut"))
        self.Combo = 0
        self:SetComboStage(0)
    end

    self.Idle = 0
    self.IdleTimer = CurTime() + vm:SequenceDuration()

    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 75, 60)
    ply:ViewPunch(Angle(math.Rand(-15,15), math.Rand(-15,15), math.Rand(-15,15)))
end
SWEP.UppercutDamage = 16
SWEP.UppercutPushForward = 120
SWEP.UppercutPushUp = 250
SWEP.CombatOrbCount = 3

function SWEP:SetupDataTables()
    self:NetworkVar("Int", 0, "ComboStage")
end

function SWEP:DoLightAttack(Combo)
    local ply = self:GetOwner()
    if not IsValid(ply) then return false end

    local startPos = ply:GetShootPos()
    local endPos = startPos + ply:GetAimVector() * self.Range

    local tr = util.TraceHull({
        start  = startPos,
        endpos = endPos,
        filter = ply,
        mins   = Vector(-20, -20, -10),
        maxs   = Vector(20, 20, 10),
        mask   = MASK_SHOT_HULL,
    })

    if not tr.Hit then return false end

    local ent = tr.Entity
    if not self:IsDamageableEntity(ent) then return false end

    -- Урон + кровь + рана через базу

    ent:EmitSound("weapons/knife/knife_hit1.wav", 90, 70)

    -- Лёгкий шаг вперёд на первых двух ударах
    if Combo < 2 then
        ply:SetVelocity(ply:GetForward() * 80)
		    self:ApplyMeleeHit(tr, self.Damage, 500, DMG_SLASH, true)

    end

    -- Апперкот на третьем ударе
    if Combo >= 2 then
        local force = ply:GetForward() * self.UppercutPushForward + Vector(0,0,self.UppercutPushUp)

        if ent:IsPlayer() then
            ent:SetVelocity(force)
            ent:EmitSound("physics/glass/glass_impact_bullet"..math.random(1,4)..".wav", 90, 70)
        elseif ent:IsNPC() then
            local phys = ent:GetPhysicsObject()
            if IsValid(phys) then
                phys:ApplyForceCenter(force * 50)
            else
                ent:SetVelocity(force)
            end
			    self:ApplyMeleeHit(tr, 16, 500, DMG_SLASH, true)

            ent:EmitSound("physics/glass/glass_impact_bullet"..math.random(1,4)..".wav", 90, 70)
			
        end

        self:SpawnCombatOrbs(ent)
    end

    return true
end

function SWEP:SpawnCombatOrbs(target)

    if not SERVER then return end

    local owner = self:GetOwner()

    for i = 1, 3 do

        local orb = ents.Create("combat_orb")

        if not IsValid(orb) then continue end

        local ang = math.rad(math.random(1,360))

        local radius = math.random(90,120)

        local pos =
            target:WorldSpaceCenter() +
            Vector(
                math.cos(ang) * radius,
                math.sin(ang) * radius,
                math.random(0,40)
            )

        orb:SetPos(pos)
        orb:SetOwner(owner)

        orb:Spawn()

    end

end
function SWEP:Think()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local vm = ply:GetViewModel()
    if not IsValid(vm) then return end

    if self.IdleTimer <= CurTime() then
        if self.Idle == 0 then self.Idle = 1 end
        if SERVER and self.Idle == 1 then
            vm:SendViewModelMatchingSequence(vm:LookupSequence("fists_idle_0" .. math.random(1, 2)))
        end
        self.IdleTimer = CurTime() + vm:SequenceDuration()
    end
end


function SWEP:Deploy()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local vm = ply:GetViewModel()
    if IsValid(vm) then
        vm:SendViewModelMatchingSequence(vm:LookupSequence("fists_draw"))
        vm:SetPlaybackRate(2)
    end

    self:SetWeaponHoldType(self.HoldType)

    self.Idle = 0
    if IsValid(vm) then
        self.IdleTimer = CurTime() + vm:SequenceDuration()
    end
    return true
end
function SWEP:SecondaryAttack()

    if CLIENT then return end

    self:SetNextSecondaryFire(CurTime() + 6)

    local owner = self:GetOwner()

    local orbs = {}

    for _, ent in ipairs(ents.FindByClass("combat_orb")) do

        if ent:GetOwner() == owner then
            table.insert(orbs, ent)
        end

    end

    if #orbs <= 0 then return end
	local target
local bestDist = math.huge
	owner:EmitSound(
    "npc/strider/strider_skewer1.wav",
    75,
    150
)
ApplyBookEffect(owner, "zealot1", "Orb Recall Cooldown", 6, Color(255,115,0,255))
			timer.Simple(6,function()
						RemoveBookEffect(owner, "zealot1")

			end)
	local vm = self:GetOwner():GetViewModel()
	vm:SendViewModelMatchingSequence( vm:LookupSequence( "fists_draw" ) )
	vm:SetPlaybackRate( 2 )
							                        self.Owner:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-10,10), math.Rand(-10,10)))

self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
for _, ent in ipairs(ents.FindInSphere(owner:GetPos(), 700)) do
    if ent == owner then continue end
    if not self:IsDamageableEntity(ent) then continue end

    local dist = owner:GetPos():DistToSqr(ent:GetPos())
    if dist < bestDist then
        bestDist = dist
        target = ent
    end
end

if IsValid(target) then

    for _, orb in ipairs(orbs) do
        orb:Recall(target)
    end

end
end


SWEP.DashCooldown = 10
SWEP.DashSpeed = 200
SWEP.DashDuration = 0.2
SWEP.DashDamagePerOrb = 4

function SWEP:Reload()
    if CLIENT then return end
    if not IsValid(self:GetOwner()) then return end
    if self.NextDash and self.NextDash > CurTime() then return end

    local owner = self:GetOwner()
    local orbs = {}

    for _, ent in ipairs(ents.FindByClass("combat_orb")) do
        if IsValid(ent) and ent:GetOwner() == owner then
            table.insert(orbs, ent)
        end
    end

    local orbCount = #orbs
    if orbCount <= 0 then return end

    self.NextDash = CurTime() + self.DashCooldown

    for _, orb in ipairs(orbs) do
        if IsValid(orb) then orb:Remove() end
    end

    owner:SetVelocity(owner:GetForward() * orbCount * self.DashSpeed)

    ApplyBookEffect(owner, "zealot2", "Carving Dash Cooldown", 10, Color(255,215,0,255))
    timer.Simple(10, function()
        if IsValid(owner) then RemoveBookEffect(owner, "zealot2") end
    end)

    owner:ViewPunch(Angle(math.Rand(-10,10), math.Rand(-10,10), math.Rand(-10,10)))
    owner:EmitSound("npc/fast_zombie/leap1.wav", 75, 180)

    local vm = owner:GetViewModel()
    if IsValid(vm) then
        vm:SendViewModelMatchingSequence(vm:LookupSequence("fists_draw"))
        vm:SetPlaybackRate(2)
    end

    self.Idle = 0
    if IsValid(vm) then
        self.IdleTimer = CurTime() + vm:SequenceDuration()
    end

    local dashID = "ZealotDash_" .. owner:EntIndex()

    hook.Add("Move", dashID, function(ply, mv)
        if ply ~= owner then return end
        mv:SetMaxSpeed(2000)
        mv:SetMaxClientSpeed(2000)
    end)

    local hitTargets = {}

    timer.Create(dashID, 0.02, math.floor(self.DashDuration / 0.02), function()
        if not IsValid(owner) then return end

        for _, ent in ipairs(ents.FindInSphere(owner:GetPos(), 80)) do
            if ent == owner then continue end
            if not self:IsDamageableEntity(ent) then continue end
            if hitTargets[ent] then continue end

            hitTargets[ent] = true

            local dmg = DamageInfo()
            dmg:SetAttacker(owner)
            dmg:SetInflictor(self)
            dmg:SetDamage(orbCount * self.DashDamagePerOrb)
            dmg:SetDamageType(DMG_SLASH)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
            dmg:SetDamagePosition(ent:WorldSpaceCenter())
            ent:TakeDamageInfo(dmg)

            -- Отбрасывание только для физических
            if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
                ent:SetVelocity(owner:GetForward() * 300 + Vector(0,0,150))
            end

            -- Рана от даша
            self:DoHitFx(ent, orbCount * self.DashDamagePerOrb, nil, DMG_BULLET)
        end
    end)

    timer.Simple(self.DashDuration, function()
        hook.Remove("Move", dashID)
    end)
end
if CLIENT then

    local comboColors = {
        [0] = Color(255,255,255),
        [1] = Color(255,180,80),
        [2] = Color(255,80,80)
    }

    function SWEP:DrawHUD()

        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local w = 220
        local h = 90
        local x = ScrW() - w - 25
        local y = ScrH() - h - 25

        local orbCount = 0

        for _, ent in ipairs(ents.FindByClass("combat_orb")) do
            if ent:GetOwner() == ply then
                orbCount = orbCount + 1
            end
        end

        local combo = self:GetComboStage() or 0

        draw.RoundedBox(
            8,
            x,
            y,
            w,
            h,
            Color(0,0,0,180)
        )

        draw.SimpleText(
            "ZEALOT",
            "Trebuchet24",
            x + 10,
            y + 8,
            Color(255,100,255),
            TEXT_ALIGN_LEFT
        )

        draw.SimpleText(
            "Combo: " .. (combo + 1) .. "/3",
            "Trebuchet18",
            x + 10,
            y + 35,
            comboColors[combo] or color_white,
            TEXT_ALIGN_LEFT
        )

        draw.SimpleText(
            "Orbs: " .. orbCount,
            "Trebuchet18",
            x + 10,
            y + 60,
            Color(180,100,255),
            TEXT_ALIGN_LEFT
        )

        for i = 1, 3 do

            local active = false

            if combo == 0 then
                active = (i == 1)
            elseif combo == 1 then
                active = (i <= 2)
            elseif combo == 2 then
                active = (i <= 3)
            end

            draw.RoundedBox(
                4,
                x + 120 + (i - 1) * 28,
                y + 58,
                20,
                20,
                active and Color(255,80,80) or Color(60,60,60)
            )
        end
    end
end
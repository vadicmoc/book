if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end


SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Prodigy' Gravekeeper Shovel"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "melee"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(36.647, 34.491, 8.623) },
	["ValveBiped.Bip01_L_Finger11"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -4.311, -21.557) },
	["ValveBiped.Bip01_L_Finger12"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -47.425, 0) },
	["ValveBiped.Bip01_L_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(32.335, 38.802, -23.713) },
	["ValveBiped.Bip01_L_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(21.557, 51.737, -8.623) },
	["ValveBiped.Bip01_L_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(32.335, 38.802, 10.778) },
	["ValveBiped.Bip01_L_Finger41"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-28.024, 66.826, -47.425) },
	["ValveBiped.Bip01_L_Finger42"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(19.401, -25.868, -60.359) },
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(1.078, -2.515, 0), angle = Angle(19.401, 19.401, -118.563) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-19.401, 15.09, 6.467) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0, 0, 0)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props_junk/shovel01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(1.454, 4.366, -6.613), angle = Angle(17.759, 32.152, -20.842), size = Vector(2, 1.25, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(2, 0.016, 29.993), angle = Angle(70.189, 0, 180), size = Vector(1, 1, 1), color = Color(255, 235, 110, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(4.075, -1.753, 5.219), angle = Angle(103.432, 37.314, 171.26601), size = Vector(0.4, 0.2, 0.4), color = Color(255, 242, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props_junk/shovel01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(-0.051, 1.243, -6.331), angle = Angle(0, 0, 0), size = Vector(2, 1.25, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(2, 0.016, 29.993), angle = Angle(70.189, 0, 180), size = Vector(1, 1, 1), color = Color(255, 235, 110, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(4.75, 0.099, 6), angle = Angle(74.717, 0, 180), size = Vector(0.5, 0.3, 0.5), color = Color(255, 242, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "Model", model = "models/props_junk/garbage_bag001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(-12.389, 2.275, 0.66), angle = Angle(0.617, 151.57001, -91.757), size = Vector(2, 2, 1), color = Color(255, 246, 76, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1111"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111", pos = Vector(-5.616, 9.375, -1.989), angle = Angle(31.912, -36.886, 33.746), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1111+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name111", pos = Vector(-7.282, -4.85, -1.07), angle = Angle(21.587, 43.173, -52.839), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}






SWEP.Primary.Automatic = false
SWEP.Secondary.Automatic = false
SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.PrimaryDamage = 28
SWEP.PrimaryRange = 100
SWEP.PrimaryDelay = 0.95
SWEP.SecondaryDamage = 26
SWEP.SecondaryRange = 55
SWEP.SecondaryDelay = 1.35

SWEP.ChargeRequired = 120
SWEP.DigTime = 2
SWEP.DigCooldown = 1
SWEP.Purpose = "Mysterious shovel found in the crypt of undertaker of abandoned cave village. Deal damage to collect charge; while fully charged you can dig treasures."
SWEP.Instructions = "LMB - Long-Range attack; RMB - Close-Range AoE attack; R - start digging ground."


function SWEP:AddCharge(dmg)
    if SERVER then
        local newCharge = math.min(self:GetNWInt("Charge") + dmg, self.ChargeRequired)
        self:SetNWInt("Charge", newCharge)
    end
end


function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end
    self:SetNextPrimaryFire(CurTime() + self.PrimaryDelay)
	    self:SetNextSecondaryFire(CurTime() + self.SecondaryDelay - 0.35)

    local ply = self:GetOwner()
    ply:SetAnimation(PLAYER_ATTACK1)
	    self:SendWeaponAnim(ACT_VM_MISSCENTER)

self.Idle = 0
local vm = ply:GetViewModel()
if IsValid(vm) then
    self.IdleTimer = CurTime() + vm:SequenceDuration()
end
 ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav",100,70)
						                        ply:ViewPunch(Angle(math.Rand(-25,25), math.Rand(-5,5), math.Rand(-10,10)))

    if SERVER then
        self:DoMeleeHit(self.PrimaryRange, self.PrimaryDamage)
    end
end


function SWEP:SecondaryAttack()
    if not IsFirstTimePredicted() then return end
	    self:SetNextPrimaryFire(CurTime() + self.PrimaryDelay - 0.35)

    self:SetNextSecondaryFire(CurTime() + self.SecondaryDelay)

    local ply = self:GetOwner()
    ply:SetAnimation(PLAYER_ATTACK1)
	    self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
						                        ply:ViewPunch(Angle(math.Rand(-5,5), math.Rand(-35,35), math.Rand(-30,30)))

self.Idle = 0
local vm = ply:GetViewModel()
if IsValid(vm) then
    self.IdleTimer = CurTime() + vm:SequenceDuration()
end
	 ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav",100,60)
    if SERVER then
        self:DoAreaHit()
    end
end


function SWEP:DoMeleeHit(range, damage)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local tr = util.TraceHull({
        start  = ply:GetShootPos(),
        endpos = ply:GetShootPos() + ply:GetAimVector() * range,
        filter = ply,
        mins   = Vector(-10,-10,-10),
        maxs   = Vector(10,10,10),
        mask   = MASK_SHOT_HULL,
    })

    if not tr.Hit then return end
    if not self:IsDamageableEntity(tr.Entity) then return end

    -- Урон + кровь + рана через базу
    self:ApplyMeleeHit(tr, damage, 500, DMG_CLUB, true)

    local ent = tr.Entity
    ent:EmitSound("physics/flesh/flesh_impact_hard3.wav", 100, 80)
    ply:EmitSound("physics/flesh/flesh_impact_hard3.wav", 100, 80)

    if ent:IsPlayer() then
        ent:ViewPunch(Angle(math.Rand(-32,32), math.Rand(-22,22), math.Rand(-22,22)))
    end

    self:AddCharge(damage)
end

function SWEP:DoAreaHit()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local pos = ply:GetPos()
    local forward = ply:GetForward()

    for _, ent in ipairs(ents.FindInSphere(pos + forward * 50, self.SecondaryRange)) do
        if not IsValid(ent) then continue end
        if ent == ply then continue end
        if not self:IsDamageableEntity(ent) then continue end

        local dir = (ent:GetPos() - pos):GetNormalized()
        if dir:Dot(forward) <= 0.5 then continue end

        local dmg = DamageInfo()
        dmg:SetDamage(self.SecondaryDamage)
        dmg:SetAttacker(ply)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_CLUB)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
        dmg:SetDamageForce(dir * 800)
        dmg:SetDamagePosition(ent:WorldSpaceCenter())
        ent:TakeDamageInfo(dmg)

        -- Кровь/искры + рана (тот же эффект, что у ApplyMeleeHit)
        if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
            for c = 1, 4 do
                timer.Simple(c * 0.03, function()
                    if not IsValid(ent) then return end
                    local ed = EffectData()
                    ed:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                    ed:SetNormal(VectorRand():GetNormalized())
                    ed:SetScale(12)
                    util.Effect("BloodImpact", ed, true, true)
                end)
            end
        end
        self:DoHitFx(ent, self.SecondaryDamage, nil, DMG_BULLET)

        ent:EmitSound("physics/flesh/flesh_impact_hard3.wav", 100, 80)
        ply:EmitSound("physics/flesh/flesh_impact_hard3.wav", 100, 80)

        if ent:IsPlayer() then
            ent:ViewPunch(Angle(math.Rand(-22,22), math.Rand(-22,22), math.Rand(-22,22)))
        end

        self:AddCharge(self.SecondaryDamage)
    end
end

function SWEP:Reload()
    local ply = self:GetOwner()
    if self:GetNWBool("Digging") then return end
    if self:GetNWInt("Charge") < self.ChargeRequired then return end
    if CurTime() < (self.NextDig or 0) then return end

    local tr = ply:GetEyeTrace()
if not tr.Hit or tr.HitNormal.z < 0.7 then return end

if ply:GetShootPos():Distance(tr.HitPos) > 200 then
    ply:ChatPrint("Way too far.")
    return
end

	ply:EmitSound("npc/antlion/muffled_boulder_impact_hard2.wav",100,80)
    ply:SetAnimation(PLAYER_ATTACK1)
	    self:SendWeaponAnim(ACT_VM_DRAW)
						                        ply:ViewPunch(Angle(math.Rand(-5,5), math.Rand(-5,5), math.Rand(-5,5)))

self.Idle = 0
local vm = ply:GetViewModel()
if IsValid(vm) then
    self.IdleTimer = CurTime() + vm:SequenceDuration()
end
    self.NextDig = CurTime() + self.DigCooldown
    self:SetNWBool("Digging", true)
    self:SetNWFloat("DigStartTime", CurTime())
    self.DigOrigin = ply:GetPos()
    self.DigAngles = ply:EyeAngles()
    self.DigTrace = tr
end


function SWEP:Think()
    if not SERVER then return end
    if not self:GetNWBool("Digging") then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then
        self:SetNWBool("Digging", false)
        return
    end

    if not self.DigOrigin or not self.DigAngles then
        self:SetNWBool("Digging", false)
        return
    end

    if ply:GetPos():Distance(self.DigOrigin) > 5 then
        self:SetNWBool("Digging", false)
        ply:ChatPrint("Digging interrupted!")
        return
    end

    if ply:EyeAngles():Forward():Dot(self.DigAngles:Forward()) < 0.99 then
        self:SetNWBool("Digging", false)
        ply:ChatPrint("Digging interrupted!")
        return
    end

    if CurTime() - self:GetNWFloat("DigStartTime") >= self.DigTime then
        self:SetNWBool("Digging", false)

        self:SetNWInt("Charge", 0)

        local loot = {
            "blood_armor_pickup",
            "strange_melon",
            "mana_melon",
            "mana_bottle",
			"combine_mine",
			"grenade_helicopter",
			"item_healthkit",
			"item_battery",
			"mana_canister",
			"mana_pot",
			"weapon_book_clarity",
			"weapon_book_flask",
			"weapon_book_smoke",
			"weapon_book_transfusor",
			"weapon_book_tar_juice",
						"npc_pigeon",
						"npc_seagull",
												"npc_crow",

        }
			if ply:HasFlag("ThirdTrialUnlocked") then

    local ritualKnife = ents.Create("weapon_ritual_knife") 
    if IsValid(ritualKnife) then
        ritualKnife:SetPos(self.DigTrace.HitPos + Vector(0,0,10))
        ritualKnife:Spawn()
    end


  ply:SetFlag("ThirdTrialUnlocked", false)
	 ply:EmitSound("garrysmod/save_load1.wav", 100, 15)
    ply:ScreenFade(SCREENFADE.IN, Color(120,0,0,100), 0.4, 0)
    ply:ChatPrint("The tool was here.")
else
        local ent = ents.Create(table.Random(loot))
        if IsValid(ent) then
            ent:SetPos(self.DigTrace.HitPos + Vector(0,0,10))
            ent:Spawn()
        end
						ply:EmitSound("npc/antlion/digdown1.wav",100,80)


        ply:ChatPrint("You dug out a treasure!")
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



function SWEP:OnDrop()
    if self:GetNWBool("Digging") then
        local ply = self:GetOwner()
        self:SetNWBool("Digging", false)
        if IsValid(ply) then ply:ChatPrint("Digging interrupted!") end
    end
end


if CLIENT then
    hook.Add("HUDPaint", "Shovel_HUD", function()
        local ply = LocalPlayer()
        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_shovel" then return end

        local w, h = ScrW(), ScrH()
        local charge = wep:GetNWInt("Charge", 0)
        local digging = wep:GetNWBool("Digging", false)
        local digStart = wep:GetNWFloat("DigStartTime", 0)

        surface.SetDrawColor(0, 0, 0, 150)
        surface.DrawRect(w/2 - 150, h - 100, 300, 25)

        surface.SetDrawColor(50, 200, 50, 200)
        surface.DrawRect(w/2 - 150, h - 100, 300 * (charge / wep.ChargeRequired), 25)

        draw.SimpleText("Treasure Digging Charge", "DermaDefaultBold", w/2, h - 115, Color(255,255,255), TEXT_ALIGN_CENTER)

        if digging then
            local progress = math.min((CurTime() - digStart)/wep.DigTime, 1)

            surface.SetDrawColor(0, 0, 0, 150)
            surface.DrawRect(w/2 - 150, h - 70, 300, 25)

            surface.SetDrawColor(100, 150, 255, 200)
            surface.DrawRect(w/2 - 150, h - 70, 300 * progress, 25)

            draw.SimpleText("Digging...", "DermaDefaultBold", w/2, h - 85, Color(255,255,255), TEXT_ALIGN_CENTER)
        end
    end)
end






function SWEP:Initialize()
	
    self:SetHoldType("melee")
    if SERVER then
        self:SetNWInt("Charge", 0)
        self:SetNWBool("Digging", false)
        self:SetNWFloat("DigStartTime", 0)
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

function SWEP:Holster()

	if CLIENT and IsValid(self:GetOwner()) then
		local vm = self:GetOwner():GetViewModel()
		if IsValid(vm) then
			self:ResetBonePositions(vm)
		end
	end

  if self:GetNWBool("Digging") then
        local ply = self:GetOwner()
        self:SetNWBool("Digging", false)
        if IsValid(ply) then ply:ChatPrint("Digging interrupted!") end
    end
   

self.Idle = 0
self.IdleTimer = CurTime() + 1
	return true
end

function SWEP:OnRemove()
  if self:GetNWBool("Digging") then
        local ply = self:GetOwner()
        self:SetNWBool("Digging", false)
        if IsValid(ply) then ply:ChatPrint("Digging interrupted!") end
    end
	self:Holster()
end

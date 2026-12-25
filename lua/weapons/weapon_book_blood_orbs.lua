AddCSLuaFile()


SWEP.ViewModelBoneMods = {}

SWEP.SCKMaterials = {}

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(1.106, -1.098, 0.715), angle = Angle(90, 24.906, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-0.85, 0.074, 0.719), angle = Angle(65.66, 81.509, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.994, 1.186, 0.907), angle = Angle(90, 115.472, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/props_phx/construct/wood/wood_angle360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.291, 0.051, 0.429), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(1.106, -1.098, 0.715), angle = Angle(90, 24.906, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-0.85, 0.074, 0.719), angle = Angle(65.66, 81.509, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.994, 1.186, 0.907), angle = Angle(90, 115.472, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/props_phx/construct/wood/wood_angle360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.291, 0.051, 0.429), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} }
}










SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Blood Bending"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Combat"

SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to sacrifice 12 health and summon 3 blood orbs around you. Blood orbs can be launched by right-clicking a book. Blood orbs explode in a small radius, deal 8 damage and apply bleeding on hit targets. Bleeding deals 2 damage once a second for 8 seconds, stacks. Orbs last 30 seconds."


SWEP.Primary.DefaultClip 	= 7
SWEP.ManaCost = 7
SWEP.HealthCost = 12
SWEP.MaxOrbs = 3
SWEP.OrbLifetime = 30
function SWEP:Initialize()
	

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
	self.BloodOrbs = {}
end



function SWEP:PrimaryAttack()
    if not SERVER then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

	 
    if #self.BloodOrbs > 0 then return end

    if ply:Health() <= self.HealthCost then return end
	    if GetConVar("lotb_mana_system"):GetBool() == true then

    if ply:GetAmmoCount("book_mana") < self.ManaCost then return end
end
    ply:SetHealth(ply:Health() - self.HealthCost)
	    if GetConVar("lotb_mana_system"):GetBool() == true then

    ply:RemoveAmmo(self.ManaCost, "book_mana")
end
    for i = 1, self.MaxOrbs do
        local orb = ents.Create("ent_blood_orb")
        if not IsValid(orb) then continue end

        orb:SetPos(ply:GetPos())
        orb:SetOwnerPlayer(ply)
        orb:Spawn()

        orb:CallOnRemove("BloodOrbCleanup", function(ent)
            if not IsValid(self) then return end
            table.RemoveByValue(self.BloodOrbs, ent)
        end)

        table.insert(self.BloodOrbs, orb)

        ApplyBookEffect(
            ply,
            "blood" .. orb:EntIndex(),
            "Blood Orb",
            30,
            Color(140, 0, 0)
        )
		local timerName = "BloodOrbLife_" .. orb:EntIndex()

timer.Create(timerName, self.OrbLifetime, 1, function()
    if IsValid(orb) then
        orb:Remove()
		    RemoveBookEffect(ply, "blood" .. orb:EntIndex())
		    ply:EmitSound("npc/antlion/idle1.wav", 75, 160)

    end
end)

orb:CallOnRemove("BloodOrbLifeCleanup", function()
    timer.Remove(timerName)
end)
    end

    ply:EmitSound("npc/barnacle/barnacle_digesting1.wav", 75, 120)

    self:SetNextPrimaryFire(CurTime() + 1)
    self:SetNextSecondaryFire(CurTime() + 0.5)
end

function SWEP:SecondaryAttack()
    if not SERVER then return end
    if #self.BloodOrbs <= 0 then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local orb = table.remove(self.BloodOrbs, 1)
    if not IsValid(orb) then return end

    orb:Launch(ply:GetAimVector())

    RemoveBookEffect(ply, "blood" .. orb:EntIndex())

    ply:EmitSound("npc/antlion_guard/angry1.wav", 55, 180)

    self:SetNextSecondaryFire(CurTime() + 0.5)
end

local function StopBloodOrbBleeding(target)
    if not IsValid(target) then return end

    local timers = target.LOTB_BloodOrbBleedTimers
    if not timers then return end

    for timerID, hudID in pairs(timers) do
        timer.Remove(timerID)
        RemoveBookEffect(target, hudID)
    end

    target.LOTB_BloodOrbBleedTimers = nil
end

function ApplyBleeding(target, attacker)
    if not IsValid(target) then return end

    local stackID = "bleed_" .. target:EntIndex() .. "_" .. CurTime()
    local hudID   = "bleed_" .. stackID

    target.LOTB_BloodOrbBleedTimers = target.LOTB_BloodOrbBleedTimers or {}
    target.LOTB_BloodOrbBleedTimers[stackID] = hudID

    if target:IsPlayer() then
        ApplyBookEffect(
            target,
            hudID,
            "Bleeding",
            8,
            Color(180, 0, 0)
        )
    end

    timer.Create(stackID, 1, 8, function()
        if not IsValid(target) then
            timer.Remove(stackID)
            return
        end

        if (target:IsPlayer() and not target:Alive()) or target:Health() <= 0 then
            StopBloodOrbBleeding(target)
            return
        end

        local dmg = DamageInfo()
        dmg:SetDamage(2)
        dmg:SetAttacker(IsValid(attacker) and attacker or target)
        dmg:SetDamageType(DMG_GENERIC)
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
        target:TakeDamageInfo(dmg)

        if not IsValid(target) or (target:IsPlayer() and not target:Alive()) or target:Health() <= 0 then
            StopBloodOrbBleeding(target)
            return
        end

		    target:EmitSound("foley/eli_hand_pat.wav", 100, 120)
	 AddBloodLeechFromDamage(
                    attacker,
                    4
                )
    end)

    timer.Simple(8, function()
        if IsValid(target) then
            RemoveBookEffect(target, hudID)
        end
    end)
end

hook.Add("PlayerDeath", "BloodOrbBleedingCleanupOnDeath", function(ply)
    StopBloodOrbBleeding(ply)
end)

hook.Add("OnNPCKilled", "BloodOrbBleedingCleanupOnNPCDeath", function(npc)
    StopBloodOrbBleeding(npc)
end)

hook.Add("PlayerDeath", "BloodOrbCleanupOnDeath", function(ply)
    StopBloodOrbBleeding(ply)

    local wep = ply:GetActiveWeapon()
    if IsValid(wep) and wep.BloodOrbs then
        for _, orb in ipairs(wep.BloodOrbs) do
            if IsValid(orb) then orb:Remove() end
        end
        wep.BloodOrbs = {}
    end
end)
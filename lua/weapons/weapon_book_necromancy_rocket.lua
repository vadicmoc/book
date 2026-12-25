AddCSLuaFile()



SWEP.ViewModelBoneMods = {}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.04, 0, 0.04)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 205, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name4747"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666+", pos = Vector(-0.362, -0.018, 4.797), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(65, 65, 65, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name474736"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666+", pos = Vector(-0.272, 1.487, 2.555), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name474736+"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666+", pos = Vector(-0.319, -1.4, 2.622), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/player/skeleton.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-2.651, 0.135, 0.601), angle = Angle(90, 90, 90), size = Vector(0.005, 0.09, 0.07), color = Color(63, 63, 63, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 205, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name4747"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666+", pos = Vector(-0.362, -0.018, 4.797), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(65, 65, 65, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name474736"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666+", pos = Vector(-0.272, 1.487, 2.555), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name474736+"] = { type = "Model", model = "models/props_junk/watermelon01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666+", pos = Vector(-0.319, -1.4, 2.622), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/player/skeleton.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-2.651, 0.135, 0.601), angle = Angle(90, 90, 90), size = Vector(0.005, 0.09, 0.07), color = Color(63, 63, 63, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} }
}







SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Behemoth's Skeleton"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Summoning"

SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to summon 1 Behemoth's Skeleton to assist you. Their lifetime is 35 seconds. Cooldown - 35 seconds."
SWEP.Author = "D1sp3raT"

SWEP.Primary.DefaultClip 	= 20

SWEP.ManaCost = 20
SWEP.MaxMinions = 1
SWEP.MinionLifetime = 35
SWEP.NextUseTime = 0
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
	self.Minions = {}
end

function SWEP:PrimaryAttack()
    if not SERVER then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end
if GetConVar("lotb_mana_system"):GetBool() == true then
    if ply:GetAmmoCount("book_mana") < self.ManaCost then return end
	ply:RemoveAmmo(self.ManaCost, "book_mana")
	end
	 if CurTime() < (self.NextUseTime or 0) then return end

    
	  self.NextUseTime = CurTime() + 35

    local offsets = {
        Vector(-50, 0, 0),
        Vector(50, 0, 0)  
    }

    for i = 1, self.MaxMinions do
        local skel = ents.Create("npc_necromancer_skeleton_rocket")
        if not IsValid(skel) then continue end

        local right = ply:GetRight() 
        local spawnPos = ply:GetPos() + right * offsets[i].x + Vector(0,0,50) 

        local tr = util.TraceHull({
            start = spawnPos,
            endpos = spawnPos - Vector(0,0,200),
            mins = Vector(-16,-16,0),
            maxs = Vector(16,16,72),
            filter = function(ent) return ent ~= ply end
        })

        if tr.Hit then
            spawnPos = tr.HitPos + Vector(0,0,5)
        end

        skel:SetPos(spawnPos)
        skel.OwnerPlayer = ply
        skel:SetOwner(ply)
        skel:Spawn()

   hook.Add("ShouldCollide", "SkeletonNoCollideBehe"..skel:EntIndex(), function(ent1, ent2)
    if not IsValid(skel) then return end

    if ent1:GetClass() == "npc_necromancer_skeleton_rocket"
    and ent2:GetClass() == "npc_necromancer_skeleton_rocket" then
        return false
    end
end)

        table.insert(self.Minions, skel)

        skel:CallOnRemove("NecroCleanupBehe", function(ent)
    hook.Remove("ShouldCollide", "SkeletonNoCollideBehe"..ent:EntIndex())
end)


    end
	
	ply:EmitSound("weapons/weapons/skeleton_lmao.ogg", 75, 60)
--	ApplyBookEffect(ply, "bonersBehe", "Behemoth's Skeleton Summoned", 35, Color(200,220,220,255))
	ApplyBookEffect(ply, "bonerscdBehe", "Behemoth's Skeleton Cooldown", 35, Color(160,180,180,255))
	timer.Simple(35,function()
			RemoveBookEffect(ply, "bonerscdBehe")
			            ply:EmitSound("npc/fast_zombie/leap1.wav", 75, 70)

			end)

end


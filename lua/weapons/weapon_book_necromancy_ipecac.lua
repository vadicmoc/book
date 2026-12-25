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
	["element_name1515"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666+", pos = Vector(1.929, -1.571, 3.199), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1515++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666+", pos = Vector(2.285, -1.714, 3.522), angle = Angle(180, -45.283, 90.566), size = Vector(0.07, 0.07, 0.07), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1515+++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666+", pos = Vector(2.056, -1.362, 4.123), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1515++++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666+", pos = Vector(0.567, -0.304, 3.579), angle = Angle(45.283, 110.943, 54.34), size = Vector(0.01, 0.06, 0.15), color = Color(74, 74, 74, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1515+++++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666+", pos = Vector(0.871, -0.648, 2.974), angle = Angle(180, -58.868, 113.208), size = Vector(0.07, 0.07, 0.07), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1515++++++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666+", pos = Vector(2.183, -1.801, 2.829), angle = Angle(180, 43.019, 0), size = Vector(0.1, 0.1, 0.1), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1515+++++++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666+", pos = Vector(2.289, -1.439, 2.362), angle = Angle(45.283, 110.943, 101.887), size = Vector(0.01, 0.06, 0.1), color = Color(127, 127, 127, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1515++++++++"] = { type = "Model", model = "models/Gibs/HGIBS_scapula.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666+", pos = Vector(1.42, -0.832, 3.931), angle = Angle(129.05701, 156.226, 180), size = Vector(0.1, 0.1, 0.1), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1515+++++++++"] = { type = "Model", model = "models/Gibs/HGIBS_scapula.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666+", pos = Vector(1.571, -1.163, 2.3), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/player/skeleton.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-2.628, 0.745, 0.776), angle = Angle(147.17, 131.321, 90), size = Vector(0.06, 0.001, 0.06), color = Color(61, 61, 61, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/player/skeleton.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-1.693, 1.568, 0.854), angle = Angle(-144.90601, -92.83, -88.302), size = Vector(0.05, 0.001, 0.05), color = Color(59, 59, 59, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/props_phx/construct/metal_angle360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(1.059, 0.157, 0.586), angle = Angle(-180, -2.264, 0), size = Vector(0.03, 0.03, 0.03), color = Color(89, 89, 89, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/FurnitureMetal001a", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 205, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name1515"] = { type = "Model", model = "models/Gibs/HGIBS_rib.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666+", pos = Vector(1.929, -1.571, 3.199), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1515++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666+", pos = Vector(2.285, -1.714, 3.522), angle = Angle(180, -45.283, 90.566), size = Vector(0.07, 0.07, 0.07), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1515+++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666+", pos = Vector(2.056, -1.362, 4.123), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1515++++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666+", pos = Vector(0.567, -0.304, 3.579), angle = Angle(45.283, 110.943, 54.34), size = Vector(0.01, 0.06, 0.15), color = Color(74, 74, 74, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1515+++++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666+", pos = Vector(0.871, -0.648, 2.974), angle = Angle(180, -58.868, 113.208), size = Vector(0.07, 0.07, 0.07), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1515++++++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666+", pos = Vector(2.183, -1.801, 2.829), angle = Angle(180, 43.019, 0), size = Vector(0.1, 0.1, 0.1), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1515+++++++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666+", pos = Vector(2.289, -1.439, 2.362), angle = Angle(45.283, 110.943, 101.887), size = Vector(0.01, 0.06, 0.1), color = Color(127, 127, 127, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1515++++++++"] = { type = "Model", model = "models/Gibs/HGIBS_scapula.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666+", pos = Vector(1.42, -0.832, 3.931), angle = Angle(129.05701, 156.226, 180), size = Vector(0.1, 0.1, 0.1), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1515+++++++++"] = { type = "Model", model = "models/Gibs/HGIBS_scapula.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666+", pos = Vector(1.571, -1.163, 2.3), angle = Angle(0, 0, 0), size = Vector(0.1, 0.1, 0.1), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/player/skeleton.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-2.628, 0.745, 0.776), angle = Angle(147.17, 131.321, 90), size = Vector(0.06, 0.001, 0.06), color = Color(61, 61, 61, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/player/skeleton.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.693, 1.568, 0.854), angle = Angle(-144.90601, -92.83, -88.302), size = Vector(0.05, 0.001, 0.05), color = Color(59, 59, 59, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/props_phx/construct/metal_angle360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(1.059, 0.157, 0.586), angle = Angle(-180, -2.264, 0), size = Vector(0.03, 0.03, 0.03), color = Color(89, 89, 89, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/FurnitureMetal001a", skin = 0, bodygroup = {} }
}




SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Skeleton Tar-Bombers"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Summoning"

SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to summon 2 Skeleton Tar-Bombers to assist you. Their lifetime is 25 seconds. Cooldown - 25 seconds."
SWEP.Author = "D1sp3raT"

SWEP.Primary.DefaultClip 	= 14

SWEP.ManaCost = 14
SWEP.MaxMinions = 2
SWEP.MinionLifetime = 25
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

    
	  self.NextUseTime = CurTime() + 25

    local offsets = {
        Vector(-50, 0, 0), 
        Vector(50, 0, 0)  
    }

    for i = 1, self.MaxMinions do
        local skel = ents.Create("npc_necromancer_skeleton_ipecac")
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

   hook.Add("ShouldCollide", "SkeletonNoCollideTar"..skel:EntIndex(), function(ent1, ent2)
    if not IsValid(skel) then return end

    if ent1:GetClass() == "npc_necromancer_skeleton_ipecac"
    and ent2:GetClass() == "npc_necromancer_skeleton_ipecac" then
        return false
    end
end)

        table.insert(self.Minions, skel)

        skel:CallOnRemove("NecroCleanupTar", function(ent)
    hook.Remove("ShouldCollide", "SkeletonNoCollideTar"..ent:EntIndex())
end)


    end
	
	ply:EmitSound("weapons/weapons/skeleton_lmao.ogg", 75, 80)
--	ApplyBookEffect(ply, "bonersTar", "Skeleton Tar-Bombers Summoned", 25, Color(200,220,220,255))
	ApplyBookEffect(ply, "bonerscdTar", "Skeleton Tar-Bombers Cooldown", 25, Color(160,180,180,255))
	timer.Simple(25,function()
			RemoveBookEffect(ply, "bonerscdTar")
			            ply:EmitSound("npc/fast_zombie/leap1.wav", 75, 60)

			end)

end


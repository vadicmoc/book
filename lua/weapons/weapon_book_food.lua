if SERVER then
    AddCSLuaFile()
end
function SWEP:SetupDataTables()
    self:NetworkVar("Int", 0, "FoodCharges")
end

function SWEP:Initialize()
    if SERVER and self:GetFoodCharges() <= 0 then
        self:SetFoodCharges(1)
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
function SWEP:Deploy()
self:SetWeaponHoldType( self.HoldType )
self.Weapon:SendWeaponAnim( ACT_SLAM_THROW_DRAW )
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
return true
end
function SWEP:Holster()

	if CLIENT and IsValid(self:GetOwner()) then
		local vm = self:GetOwner():GetViewModel()
		if IsValid(vm) then
			self:ResetBonePositions(vm)
		end
	end
self.Idle = 0
self.IdleTimer = CurTime() + 1
	return true
end

function SWEP:OnRemove()
	self:Holster()
end

if CLIENT then

	SWEP.vRenderOrder = nil
	function SWEP:ViewModelDrawn()

		local vm = self:GetOwner():GetViewModel()
		if !IsValid(vm) then return end

		if (!self.VElements) then return end

		self:UpdateBonePositions(vm)
		
			-- Code edit by Aethereal_
			-- Let me know if this is a very bad code edit			
		if vm and (!self.ShowViewModel) then
			vm:SetColor(Color(255, 255, 255, 1))
			vm:SetMaterial("debug/debugtranslucentvertexcolor")
		end

		if (!self.vRenderOrder) then

			-- we build a render order because sprites need to be drawn after models
			self.vRenderOrder = {}
			
			-- clean up cached clip planes
			for k, v in pairs( self.VElements ) do
				if v.type == "Model" then
					v.clipplanes = nil
					v.clipcount = nil
				end
			end

			for k, v in pairs( self.VElements ) do
				if (v.type == "Model") then
					if v.highrender then
						table.insert(self.vRenderOrder, k)
					else
						table.insert(self.vRenderOrder, 1, k)
					end
				elseif (v.type == "Sprite" or v.type == "Quad") then
					table.insert(self.vRenderOrder, k)
				elseif (v.type == "ClipPlane") then
					if v.rel == "" or v.rel == nil then continue end
					
					if self.VElements[ v.rel ] and self.VElements[ v.rel ].type == "Model" then
						
						self.VElements[ v.rel ].clipplanes = self.VElements[ v.rel ].clipplanes or {}
						self.VElements[ v.rel ].clipcount = self.VElements[ v.rel ].clipcount or 0
						
						table.insert(self.VElements[ v.rel ].clipplanes, k)
						
						self.VElements[ v.rel ].clipcount = self.VElements[ v.rel ].clipcount + 1
						
						table.insert(self.vRenderOrder, k)
					end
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
				--model:SetModelScale(v.size)
				local matrix = Matrix()
				matrix:Scale(v.size)
				model:EnableMatrix( "RenderMultiply", matrix )

				if v.size.x < 0 and not v.inversed then
					v.inversed = true
				end

				-- reset back just in case
				if v.inversed and v.size.x > 0 then
					v.inversed = nil
				end

				if v.bonemerge then
					if !model:IsEffectActive( EF_BONEMERGE ) then
						model:SetParent( vm )
						model:AddEffects( EF_BONEMERGE )
					end
				else
					if model:IsEffectActive( EF_BONEMERGE ) then
						model:SetParent( self )
						model:RemoveEffects( EF_BONEMERGE )
					end
				end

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
				if v.inversed then render.CullMode(MATERIAL_CULLMODE_CW) end
				
				local real_clip_count = 0
			
				if v.clipplanes and v.clipcount then
					render.EnableClipping( true )
					
					for i = 1, math.min( v.clipcount, 2 ) do
						local plane = v.clipplanes[ i ]
						
						if plane and self.VElements[ plane ] then
						
							local clip_data = self.VElements[ plane ]
						
							local clip_ang = ang * 1
							local clip_pos = model:GetPos() + clip_ang:Forward() * clip_data.pos.x + clip_ang:Right() * clip_data.pos.y + clip_ang:Up() * clip_data.pos.z

							clip_ang:RotateAroundAxis(clip_ang:Up(), clip_data.angle.y)
							clip_ang:RotateAroundAxis(clip_ang:Right(), clip_data.angle.p)
							clip_ang:RotateAroundAxis(clip_ang:Forward(), clip_data.angle.r)

							render.PushCustomClipPlane( clip_ang:Up(), clip_ang:Up():Dot( clip_pos ) )
							real_clip_count = real_clip_count + 1
						end
					end				
				end
				
				model:DrawModel()
				
				if real_clip_count > 0 and v.nocull then
					render.CullMode(v.inversed and MATERIAL_CULLMODE_CCW or MATERIAL_CULLMODE_CW)
					model:DrawModel()
					render.CullMode(v.inversed and MATERIAL_CULLMODE_CW or MATERIAL_CULLMODE_CCW)
				end
				
				if real_clip_count > 0 then
					for i = 1, real_clip_count do
						render.PopCustomClipPlane()
					end
					render.EnableClipping( false )
				end
				
				if v.inversed then render.CullMode(MATERIAL_CULLMODE_CCW) end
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
			
			-- clean up cached clip planes
			for k, v in pairs( self.WElements ) do
				if v.type == "Model" then
					v.clipplanes = nil
					v.clipcount = nil
				end
			end

			for k, v in pairs( self.WElements ) do
				if (v.type == "Model") then
					if v.highrender then
						table.insert(self.wRenderOrder, k)
					else
						table.insert(self.wRenderOrder, 1, k)
					end
				elseif (v.type == "Sprite" or v.type == "Quad") then
					table.insert(self.wRenderOrder, k)
				elseif (v.type == "ClipPlane") then
					if v.rel == "" or v.rel == nil then continue end
					
					if self.WElements[ v.rel ] and self.WElements[ v.rel ].type == "Model" then
						
						self.WElements[ v.rel ].clipplanes = self.WElements[ v.rel ].clipplanes or {}
						self.WElements[ v.rel ].clipcount = self.WElements[ v.rel ].clipcount or 0
						
						table.insert(self.WElements[ v.rel ].clipplanes, k)
						
						self.WElements[ v.rel ].clipcount = self.WElements[ v.rel ].clipcount + 1
						
						table.insert(self.wRenderOrder, k)
					end
				end
			end

		end

		if (IsValid(self:GetOwner())) then
			bone_ent = self:GetOwner()
		else
			-- when the weapon is dropped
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
				--model:SetModelScale(v.size)
				local matrix = Matrix()
				matrix:Scale(v.size)
				model:EnableMatrix( "RenderMultiply", matrix )
				
				if model.ModelMatrixScale ~= v.size then
					model.ModelMatrixScale = v.size
				end
				
				if v.bonemerge then
					if !model:IsEffectActive( EF_BONEMERGE ) then
						model:SetParent( self:GetOwner() )
						model:AddEffects( EF_BONEMERGE )
					end
				else
					if model:IsEffectActive( EF_BONEMERGE ) then
						model:SetParent( self )
						model:RemoveEffects( EF_BONEMERGE )
					end
				end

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
				
				local real_clip_count = 0
			
				if v.clipplanes and v.clipcount then
					render.EnableClipping( true )
					
					for i = 1, math.min( v.clipcount, 2 ) do
						local plane = v.clipplanes[ i ]
						
						if plane and self.WElements[ plane ] then
						
							local clip_data = self.WElements[ plane ]
						
							local clip_ang = ang * 1
							local clip_pos = model:GetPos() + clip_ang:Forward() * clip_data.pos.x + clip_ang:Right() * clip_data.pos.y + clip_ang:Up() * clip_data.pos.z

							clip_ang:RotateAroundAxis(clip_ang:Up(), clip_data.angle.y)
							clip_ang:RotateAroundAxis(clip_ang:Right(), clip_data.angle.p)
							clip_ang:RotateAroundAxis(clip_ang:Forward(), clip_data.angle.r)
						
							render.PushCustomClipPlane( clip_ang:Up(), clip_ang:Up():Dot( clip_pos ) )
							real_clip_count = real_clip_count + 1
						end
					end				
				end
				
				model:DrawModel()
				
				if real_clip_count > 0 and v.nocull then
					render.CullMode(MATERIAL_CULLMODE_CW)
					model:DrawModel()
					render.CullMode(MATERIAL_CULLMODE_CCW)
				end
				
				if real_clip_count > 0 then
					for i = 1, real_clip_count do
						render.PopCustomClipPlane()
					end
					render.EnableClipping( false )
				end
				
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

			-- Technically, if there exists an element with the same name as a bone
			-- you can get in an infinite loop. Let's just hope nobody's that stupid.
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

			if (IsValid(self:GetOwner()) and self:GetOwner():IsPlayer() and
				ent == self:GetOwner():GetViewModel() and self.ViewModelFlip) then
				ang.r = -ang.r -- Fixes mirrored models
			end

		end

		return pos, ang
	end

	function SWEP:CreateModels( tab )

		if (!tab) then return end

		-- Create the clientside models here because Garry says we can't do it in the render hook
		for k, v in pairs( tab ) do
			if (v.type == "Model" and v.model and v.model != "" and (!IsValid(v.modelEnt) or v.createdModel != v.model) and
					string.find(v.model, ".mdl") and file.Exists (v.model, "GAME") ) then

				v.modelEnt = ClientsideModel(v.model, RENDERGROUP_TRANSLUCENT)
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
				-- make sure we create a unique name based on the selected options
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

			-- !! WORKAROUND !! --
			-- We need to check all model names :/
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
			-- !! ----------- !! --

			for k, v in pairs( loopthrough ) do
				local bone = vm:LookupBone(k)
				if (!bone) then continue end

				-- !! WORKAROUND !! --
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
				-- !! ----------- !! --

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
		-- New code
		vm:SetColor(color_white)
		vm:SetMaterial("")
		--------

		if (!vm:GetBoneCount()) then return end
		for i=0, vm:GetBoneCount() do
			vm:ManipulateBoneScale( i, Vector(1, 1, 1) )
			vm:ManipulateBoneAngles( i, Angle(0, 0, 0) )
			vm:ManipulateBonePosition( i, Vector(0, 0, 0) )
		end

	end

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

function SWEP:TranslateActivity(act)
    if act == ACT_MP_STAND_IDLE then
        return ACT_HL2MP_IDLE_SLAM
    elseif act == ACT_MP_WALK then
        return ACT_HL2MP_WALK_SLAM
    elseif act == ACT_MP_RUN then
        return ACT_HL2MP_RUN_SLAM
    elseif act == ACT_MP_JUMP then
        return ACT_HL2MP_JUMP_SLAM
    end
    return act
end
SWEP.Base = "weapon_base"


SWEP.Spawnable = false
SWEP.UseHands = true
SWEP.DrawAmmo = true
SWEP.DrawCrosshair = false
SWEP.AdminOnly = false
SWEP.Author 				= "Library of the Banished" 
SWEP.Instructions 			= ""
SWEP.Primary.TakeAmmo	= 1  
SWEP.Primary.ClipSize 		= -1  
SWEP.Primary.Ammo 		= "none" 	
SWEP.Primary.DefaultClip 	= 1  
SWEP.Primary.Automatic 		= false 
SWEP.Primary.Delay 			= 1 
SWEP.Secondary.ClipSize		= -1 
SWEP.Secondary.DefaultClip	= -1
SWEP.Secondary.Automatic	= false
SWEP.Secondary.Ammo			= "none" 


SWEP.HoldType = "slam"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.ViewModelBoneMods = {}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.08, 0, 0.04)
SWEP.IronSightsAng = Vector(0, 0, 0)


SWEP.AmmoType = "none"









SWEP.PrintName = "Food"
SWEP.Author = "Vadicmoc"
SWEP.Instructions = "LMB to eat"
SWEP.Spawnable = false
SWEP.AdminOnly = false

SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"
-- Show the custom food charge counter returned by CustomAmmoDisplay.
SWEP.DrawAmmo = true
SWEP.Weight = 1
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.Food_BloodArmor = 0
SWEP.Food_BloodLeech = 0

SWEP.Food_BloodArmorMax = 100
SWEP.Food_BloodLeechMax = 50
SWEP.Idle = 0
SWEP.IdleTimer = CurTime()
SWEP.Food_Heal = 20       
SWEP.Food_EatTime = 3     
SWEP.Food_Mana = 0
SWEP.Eating = false
SWEP.EatStartTime = 0
SWEP.NextEatSound = 0
function SWEP:CustomAmmoDisplay()
    return {
        Draw = true,
        PrimaryClip = self:GetFoodCharges(),
        PrimaryAmmo = -1,
        SecondaryClip = -1,
        SecondaryAmmo = -1
    }
end

function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) or self.Eating then return end
    if SERVER and self:GetFoodCharges() <= 0 then
        self:SetFoodCharges(1)
    end

    self.Eating = true
    self.EatStartTime = CurTime()
    self.NextEatSound = CurTime()

   
end

function SWEP:Think()

    local ply = self:GetOwner()

    if not IsValid(ply) or not ply:IsPlayer() then return end

    if self.Eating then

        if CurTime() >= self.NextEatSound then

            ply:EmitSound(
                "weapons/debris1.wav",
                100,
                200
            )

            self.NextEatSound = CurTime() + 0.5

            ply:SetAnimation(PLAYER_ATTACK1)

            self:SendWeaponAnim(
                ACT_SLAM_STICKWALL_TO_THROW
            )

            ply:ViewPunch(
                Angle(
                    math.Rand(-7, 7),
                    math.Rand(-7, 7),
                    math.Rand(-10, 10)
                )
            )

        end

        if CurTime() - self.EatStartTime >= self.Food_EatTime then


            if ply:Health() < ply:GetMaxHealth() then

                ply:SetHealth(
                    math.min(
                        ply:Health() + self.Food_Heal,
                        ply:GetMaxHealth()
                    )
                )

            end


            if SERVER and self.Food_Mana > 0 then

                ply:GiveAmmo(
                    self.Food_Mana,
                    "book_mana",
                    true
                )

            end


            if SERVER and self.Food_BloodArmor > 0 then

                local armor =
                    ply:GetNWFloat(
                        "BloodArmor",
                        0
                    )

                local newArmor =
                    math.min(
                        armor + self.Food_BloodArmor,
                        self.Food_BloodArmorMax
                    )

                ply:SetNWFloat(
                    "BloodArmor",
                    newArmor
                )

            end



            if SERVER and self.Food_BloodLeech > 0 then

                local leech =
                    ply:GetNWFloat(
                        "BloodLeech",
                        0
                    )

                local newLeech =
                    math.min(
                        leech + self.Food_BloodLeech,
                        self.Food_BloodLeechMax
                    )

                ply:SetNWFloat(
                    "BloodLeech",
                    newLeech
                )

            end



            self.Eating = false

            if SERVER then
                local binge = ply:HasWeapon("weapon_book_binge")
                local charges = math.max(self:GetFoodCharges() - 1, 0)

                if charges > 0 then
                    self:SetFoodCharges(charges)
                    self.Eating = false
                    self.EatStartTime = 0
                    self:SetNextPrimaryFire(CurTime() + 0.25)
                else
                    ply:StripWeapon(self:GetClass())
                end

                if binge then
                    timer.Simple(0, function()
                        if IsValid(ply) and ply:HasWeapon("weapon_book_binge") then
                            ply:SelectWeapon("weapon_book_binge")
                        end
                    end)
                end
            end

        end

    end



    if self.IdleTimer <= CurTime() then

        if self.Idle == 0 then
            self.Idle = 1
        end

        if SERVER and self.Idle == 1 then

            self.Weapon:SendWeaponAnim(
                ACT_SLAM_THROW_IDLE
            )

        end

        self.IdleTimer =
            CurTime() +
            self.Owner:GetViewModel():SequenceDuration()

    end

end
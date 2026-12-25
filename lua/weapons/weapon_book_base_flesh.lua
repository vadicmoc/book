if SERVER then
    AddCSLuaFile()
end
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

end

function SWEP:Holster()

	if CLIENT and IsValid(self:GetOwner()) then
		local vm = self:GetOwner():GetViewModel()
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
    ---------------------------------------------------------
    -- ПАССИВНАЯ ПРОЗРАЧНОСТЬ WELEMENTS (SCK)
    -- Альфа каждого элемента = min(origAlpha, alpha владельца).
    -- Цвет (RGB) не трогается. Работает у всех клиентов.
    ---------------------------------------------------------
    local sckOrigAlpha = {}          -- [weapon] = { [elementName] = origAlpha }
    local sckLastApplied = {}        -- [weapon] = ownerAlpha, чтобы не считать лишний раз

    local function GetSckOrigAlpha(wep)
        if sckOrigAlpha[wep] then return sckOrigAlpha[wep] end

        local t = {}
        if wep.WElements then
            for k, v in pairs(wep.WElements) do
                if v.color then
                    t[k] = v.color.a or 255
                end
            end
        end
        sckOrigAlpha[wep] = t
        return t
    end

    local function ApplySckAlpha(wep, ownerAlpha)
        if not IsValid(wep) then return end
        if not wep.WElements then return end

        local orig = GetSckOrigAlpha(wep)

        for k, v in pairs(wep.WElements) do
            if v.color then
                local base = orig[k] or 255
                -- альфа элемента = минимум из изначальной и альфы владельца
                local target = math.min(base, ownerAlpha)
                -- при 0 делаем 1, чтобы не ломать отрисовку
                if target < 1 then target = 1 end
                v.color.a = target
            end
        end

        -- сбрасываем кэш рендера, чтобы движок пересобрал порядок
        -- (не обязательно, но полезно если меняется только альфа)
    end

    local function ResetSckAlpha(wep)
        if not IsValid(wep) then return end
        if not wep.WElements then return end

        local orig = GetSckOrigAlpha(wep)
        for k, v in pairs(wep.WElements) do
            if v.color then
                v.color.a = orig[k] or 255
            end
        end
    end

    hook.Add("Think", "SCK_OwnerAlphaSync", function()
        for _, ply in ipairs(player.GetAll()) do
            if not IsValid(ply) then continue end

            local ownerAlpha = ply:GetColor().a or 255

            for _, wep in ipairs(ply:GetWeapons()) do
                if not IsValid(wep) then continue end
                if not wep.WElements then continue end

                -- применяем только если альфа владельца изменилась
                if sckLastApplied[wep] ~= ownerAlpha then
                    sckLastApplied[wep] = ownerAlpha
                    ApplySckAlpha(wep, ownerAlpha)
                end
            end
        end
    end)

    -- Чистим кэш при удалении оружия
    hook.Add("EntityRemoved", "SCK_AlphaCacheClear", function(ent)
        if not ent then return end
        if sckOrigAlpha[ent] then sckOrigAlpha[ent] = nil end
        if sckLastApplied[ent] then sckLastApplied[ent] = nil end
    end)
	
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
if GetConVar("lotb_custom_hud"):GetBool() == true then

SWEP.DrawAmmo = false
end
if GetConVar("lotb_custom_hud"):GetBool() == false then
SWEP.DrawAmmo = true

end
SWEP.DrawCrosshair = false
SWEP.AdminOnly = false
SWEP.Author 				= "Library of the Banished" 
SWEP.Instructions 			= "LMB - Cast Spell; RMB(some books) - Alternate Use; Reload - Open Book Switcher Menu. This SWEP requires dark mana! Get it from entities."
SWEP.Primary.TakeAmmo	= 1   -- How much ammo will be depleted per shot
SWEP.Primary.ClipSize 		= -1  -- How much bullets are in the mag
SWEP.Primary.Ammo 		= "book_mana" 	  -- What ammo type will it use? 
SWEP.Primary.DefaultClip 	= 0  -- How much bullets the user spawns with when the swep is given to them
SWEP.Primary.Automatic 		= false -- 
SWEP.Primary.Delay 			= 1 -- Time Delay before the next shot can happen
SWEP.Secondary.ClipSize		= -1 -- Leave these values as they are unless you want a secondary weapon functionality
SWEP.Secondary.DefaultClip	= -1
SWEP.Secondary.Automatic	= false
SWEP.Secondary.Ammo			= "none" 


SWEP.HoldType = "slam"
SWEP.ViewModelFOV = 65
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.ViewModelBoneMods = {}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.08, 0, 0.04)
SWEP.IronSightsAng = Vector(0, 0, 0)


SWEP.AmmoType = "book_mana" -- тип патронов

function SWEP:SetupDataTables()
    self:NetworkVar("Int", 0, "Charges")
end



function ApplyBookEffect(ply, id, name, duration, color)
    if not SERVER or not IsValid(ply) then return end

    ply.ActiveBookEffects = ply.ActiveBookEffects or {}

    local effect = {
        name = name,
        endTime = CurTime() + duration,
        duration = duration,
        color = color
    }
    ply.ActiveBookEffects[id] = effect

    -- Positive durations expire automatically; zero and negative durations are passive.
    if duration > 0 then
        timer.Simple(duration, function()
            if not IsValid(ply) or not ply.ActiveBookEffects then return end
            if ply.ActiveBookEffects[id] ~= effect then return end
            RemoveBookEffect(ply, id)
        end)
    end

    if IsValid(ply) then
        net.Start("BookEffectUpdate")
            net.WriteTable(ply.ActiveBookEffects)
        net.Send(ply)
    end
end

function RemoveBookEffect(ply, id)
    if not SERVER or not IsValid(ply) then return end
    if not ply.ActiveBookEffects then return end

    ply.ActiveBookEffects[id] = nil

    if IsValid(ply) then
        net.Start("BookEffectUpdate")
            net.WriteTable(ply.ActiveBookEffects)
        net.Send(ply)
    end
end

function SWEP:PrimaryAttack()
  --  if not IsFirstTimePredicted() then return end
    if not SERVER then return end  

    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if GetConVar("lotb_mana_system"):GetBool() == true then

    if ply:GetAmmoCount(self.Primary.Ammo) < self.ManaCost then
        return
    end

    ply:RemoveAmmo(self.ManaCost, self.Primary.Ammo)
end
    if self.ApplyBookAbilityEffect then
        self:ApplyBookAbilityEffect(ply)
    end

    self:SetNextPrimaryFire(CurTime() + 0.5)
end


if GetConVar("lotb_custom_hud"):GetBool() == true then

if CLIENT then

local fleshMat = Material("icon16/heart.png")
local brainMat = Material("icon16/lightbulb.png")
local boneMat  = Material("icon16/shield.png")
local gutsMat  = Material("icon16/bomb.png")
local manaMat = Material("icon16/wand.png")

local resources = {
    flesh = 0,
    brain = 0,
    bone = 0,
    guts = 0
}

net.Receive("Fleshcrafting_Update", function()
    resources = net.ReadTable()
end)

surface.CreateFont("FleshFont_Title", {
    font = "Trebuchet24",
    size = 18,
    weight = 800
})

 surface.CreateFont("BookManaFont_Title", {
        font = "Trebuchet24",
        size = 20,
        weight = 700,
        antialias = true
    })

    surface.CreateFont("BookManaFont_Value", {
        font = "Trebuchet24",
        size = 24,
        weight = 900,
        antialias = true
    })

    local function DrawOutlined1(text, font, x, y, col, alignX, alignY)
        draw.SimpleText(text, font, x+1, y+1, Color(0,0,0,220), alignX, alignY)
        draw.SimpleText(text, font, x-1, y-1, Color(0,0,0,220), alignX, alignY)
        draw.SimpleText(text, font, x, y, col, alignX, alignY)
    end

local function DrawOutlined(text, font, x, y, col, ax, ay)
    draw.SimpleText(text, font, x+1, y+1, Color(0,0,0,220), ax, ay)
    draw.SimpleText(text, font, x, y, col, ax, ay)
end

function SWEP:DrawHUD()
    local ply = LocalPlayer()
    if ply:GetActiveWeapon() ~= self then return end

    local width = 180
    local height = 140
    local x = ScrW() - width - 40
    local y = ScrH() - height - 200

    draw.RoundedBox(10, x, y, width, height, Color(25,15,15,220))

    local lineY = y + 20
    local spacing = 28

    local data = {
        {mat = fleshMat, key="flesh", name="Flesh"},
        {mat = brainMat, key="brain", name="Brains"},
        {mat = boneMat,  key="bone",  name="Bones"},
        {mat = gutsMat,  key="guts",  name="Guts"},
    }

    for _, v in ipairs(data) do
        local have = resources[v.key] or 0
        local cost = self.ResourceCost[v.key] or 0
        local colHave = Color(200,200,200)
        local colCost = Color(200,200,200)

        if have < cost then
            colHave = Color(255,100,100)
            colCost = Color(255,100,100)
        end

        surface.SetMaterial(v.mat)
        surface.SetDrawColor(255,255,255)
        surface.DrawTexturedRect(x + 25, lineY, 18, 18)

        DrawOutlined(v.name..": "..have.." / "..cost,
            "FleshFont_Title",
            x + 50,
            lineY,
            have >= cost and Color(180,255,180) or Color(255,80,80),
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_LEFT
        )

        lineY = lineY + spacing
    end

    local mana = ply:GetAmmoCount("book_mana")
    local costMana = self.ManaCost or 0
    local hasMana = mana >= costMana

    local width1 = 180
    local height1 = 90
    local x1 = ScrW() - width1 - 40
    local y1 = ScrH() - height1 - 80

    local baseColor = hasMana and Color(80,180,255) or Color(255,70,70)
    
        if not hasMana then
            local pulse = math.abs(math.sin(CurTime() * 6))
            baseColor = Color(255, 70 + pulse * 60, 70 + pulse * 60)
        end
   

    draw.RoundedBox(10, x1, y1, width1, height1, Color(20,20,25,210))

    surface.SetMaterial(manaMat)
    surface.SetDrawColor(255,255,255,255)
    surface.DrawTexturedRect(x1 + width1/2 - 12, y1 + 8, 24, 24)

    DrawOutlined1("Mana Pool: "..mana, "BookManaFont_Title",
        x1 + width1/2, y1 + 45,
        baseColor,
        TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
    )

 
        DrawOutlined1("Mana Cost: "..costMana, "BookManaFont_Title",
            x1 + width1/2, y1 + 70,
            hasMana and Color(200,200,200) or baseColor,
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
        )
    
   
    
end

end
end


if GetConVar("lotb_custom_hud"):GetBool() == false then

if CLIENT then

local fleshMat = Material("icon16/heart.png")
local brainMat = Material("icon16/lightbulb.png")
local boneMat  = Material("icon16/shield.png")
local gutsMat  = Material("icon16/bomb.png")
local manaMat = Material("icon16/wand.png")

local resources = {
    flesh = 0,
    brain = 0,
    bone = 0,
    guts = 0
}

net.Receive("Fleshcrafting_Update", function()
    resources = net.ReadTable()
end)

surface.CreateFont("FleshFont_Title", {
    font = "Trebuchet24",
    size = 18,
    weight = 800
})

 surface.CreateFont("BookManaFont_Title", {
        font = "Trebuchet24",
        size = 20,
        weight = 700,
        antialias = true
    })

    surface.CreateFont("BookManaFont_Value", {
        font = "Trebuchet24",
        size = 24,
        weight = 900,
        antialias = true
    })

    local function DrawOutlined1(text, font, x, y, col, alignX, alignY)
        draw.SimpleText(text, font, x+1, y+1, Color(0,0,0,220), alignX, alignY)
        draw.SimpleText(text, font, x-1, y-1, Color(0,0,0,220), alignX, alignY)
        draw.SimpleText(text, font, x, y, col, alignX, alignY)
    end

local function DrawOutlined(text, font, x, y, col, ax, ay)
    draw.SimpleText(text, font, x+1, y+1, Color(0,0,0,220), ax, ay)
    draw.SimpleText(text, font, x, y, col, ax, ay)
end

function SWEP:DrawHUD()
    local ply = LocalPlayer()
    if ply:GetActiveWeapon() ~= self then return end

    local width = 180
    local height = 140
    local x = ScrW() - width - 40
    local y = ScrH() - height - 200

    draw.RoundedBox(10, x, y, width, height, Color(25,15,15,220))

    local lineY = y + 20
    local spacing = 28

    local data = {
        {mat = fleshMat, key="flesh", name="Flesh"},
        {mat = brainMat, key="brain", name="Brains"},
        {mat = boneMat,  key="bone",  name="Bones"},
        {mat = gutsMat,  key="guts",  name="Guts"},
    }

    for _, v in ipairs(data) do
        local have = resources[v.key] or 0
        local cost = self.ResourceCost[v.key] or 0
        local colHave = Color(200,200,200)
        local colCost = Color(200,200,200)

        if have < cost then
            colHave = Color(255,100,100)
            colCost = Color(255,100,100)
        end

        surface.SetMaterial(v.mat)
        surface.SetDrawColor(255,255,255)
        surface.DrawTexturedRect(x + 25, lineY, 18, 18)

        DrawOutlined(v.name..": "..have.." / "..cost,
            "FleshFont_Title",
            x + 50,
            lineY,
            have >= cost and Color(180,255,180) or Color(255,80,80),
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_LEFT
        )

        lineY = lineY + spacing
    end
end
end
end
SWEP.NextBookMenu = 0

function SWEP:Reload()

    if not IsFirstTimePredicted() then return end

    if self.NextBookMenu > CurTime() then return end
    self.NextBookMenu = CurTime() + 1

   if SERVER then
    OpenBookMenu(self:GetOwner())
end
local switcher = GetConVar("lotb_book_switcher")
if switcher and switcher:GetBool() then
    self.Owner:EmitSound("weapons/misc2.ogg",100,100)
end

end
function SWEP:Deploy()
self:SetWeaponHoldType( self.HoldType )
self.Weapon:SendWeaponAnim( ACT_SLAM_THROW_DRAW )
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
return true
end

SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(25.868, -21.557, 0) },
	["ValveBiped.Bip01_L_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-25.868, -25.868, -40.958) },
	["ValveBiped.Bip01_L_Finger11"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 51.737, 0) },
	["ValveBiped.Bip01_L_Finger12"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -38.802, 0) },
	["ValveBiped.Bip01_L_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-19.401, 10.778, -19.401) },
	["ValveBiped.Bip01_L_Finger21"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 60.359, 0) },
	["ValveBiped.Bip01_L_Finger22"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 10.778, 0) },
	["ValveBiped.Bip01_L_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-10.778, 23.713, 0) },
	["ValveBiped.Bip01_L_Finger31"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 58.204, 0) },
	["ValveBiped.Bip01_L_Finger32"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 12.934, 0) },
	["ValveBiped.Bip01_L_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 30.18, 0) },
	["ValveBiped.Bip01_L_Finger41"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 101.317, 0) },
	["ValveBiped.Bip01_L_Finger42"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 6.467, 0) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 2.156, -8.623) },
	["ValveBiped.Bip01_R_Finger01"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(28.024, -25.868, 0) },
	["ValveBiped.Bip01_R_Finger02"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-21.557, 47.425, 0) },
	["ValveBiped.Bip01_R_Finger11"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 8.623, 0) },
	["ValveBiped.Bip01_R_Finger12"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 12.934, 0) },
	["ValveBiped.Bip01_R_Finger21"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 21.557, 0) },
	["ValveBiped.Bip01_R_Finger22"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 19.401, 0) },
	["ValveBiped.Bip01_R_Finger32"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 45.269, 0) },
	["ValveBiped.Bip01_R_Finger41"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 51.737, 0) },
	["ValveBiped.Bip01_R_Finger42"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 45.269, 0) }
}

SWEP.IronSightsPos = Vector(0, 0, 0.04)
SWEP.IronSightsAng = Vector(0, 0, 0)
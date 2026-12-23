if SERVER then
    AddCSLuaFile()
end


SWEP.Base = "weapon_base"

SWEP.Primary.ClipSize 	 = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic   = true
SWEP.Primary.Ammo 		 = "none"

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = true
SWEP.Secondary.Ammo = "none"

SWEP.Idle = 0
SWEP.IdleTimer = CurTime()

SWEP.HoldType = "melee2"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true

SWEP.Spawnable = false
SWEP.AdminOnly = false

-- Directional melee: small/no mouse movement becomes a point strike.
SWEP.DirectionalSwingMinAngle = 10
SWEP.DirectionalSwingPointRangeMultiplier = 1.15

SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true

function SWEP:Think()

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


function SWEP:Initialize()
    self:SetHoldType(self.HoldType)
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

    if self.CancelDirectionalSwing then
        self:CancelDirectionalSwing()
    end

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
function SWEP:PlayCustomDrawSound()
    if SERVER and self.CustomDrawSound then
        self:EmitSound(self.CustomDrawSound, 75, 100)
    end
end

function SWEP:Deploy()
self:PlayCustomDrawSound()
self:SetWeaponHoldType( self.HoldType )
self.Weapon:SendWeaponAnim( ACT_VM_DRAW )
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
return true
end
function SWEP:OnRemove()
   local ply = self:GetOwner()
    if not IsValid(ply) then return end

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


-- =========================================================
-- ОБЩИЕ ФУНКЦИИ ДЛЯ АРТЕФАКТОВ
-- =========================================================

-- Трассировка от глаз владельца.
-- Возвращает TraceResult или nil.
--   range  — дистанция (по умолчанию SWEP.MeleeRange или 75)
--   mins/maxs — если заданы, делает TraceHull (широкий удар)
function SWEP:TraceMelee(range, mins, maxs)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    range = range or self.MeleeRange or 75

    local startPos = ply:GetShootPos()
    local endPos   = startPos + ply:GetAimVector() * range

    ply:LagCompensation(true)

    local tr
    if mins and maxs then
        tr = util.TraceHull({
            start  = startPos,
            endpos = endPos,
            filter = ply,
            mins   = mins,
            maxs   = maxs,
            mask   = MASK_SHOT_HULL,
        })
    else
        tr = util.TraceLine({
            start  = startPos,
            endpos = endPos,
            filter = ply,
            mask   = MASK_SHOT_HULL,
        })
    end

    ply:LagCompensation(false)
    return tr
end

-- Проверка: можно ли бить по энтити
-- (игрок, NPC, NextBot, турель, фонтан, крип — всё, что имеет Health/TeamId)
function SWEP:IsDamageableEntity(ent)
    if not IsValid(ent) then return false end
    if ent:IsWorld() then return false end
    if ent.Health and ent:Health() <= 0 then return false end

    if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then return true end

    -- Resource entities from the Book Dota gamemode do not use GetTeamId().
    -- They still have their own Health/OnTakeDamage logic and must be valid
    -- targets for the shared melee pipeline (including shovel and artifacts).
    local class = ent:GetClass()
    if class == "book_dota_tree" or class == "book_dota_rock"
        or class == "ice_frost_nova" then
        return true
    end

    if ent.GetTeamId and ent:GetTeamId() then return true end

    return false
end

-- Урон + эффекты. Работает только на сервере (урон), эффекты — на обеих сторонах.
--   tr        — TraceResult из TraceMelee (или свой)
--   damage    — число
--   force     — сила отбрасывания (по умолчанию 400)
--   dmgType   — тип урона (по умолчанию DMG_SLASH)
function SWEP:ApplyMeleeHit(tr, damage, force, dmgType, bulletFx, damageCustom)
    if not tr or not tr.Hit then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local ent = tr.Entity
    if not self:IsDamageableEntity(ent) then
        -- Попали в мир — искры
        if not tr.HitSky then
            local eff = EffectData()
            eff:SetOrigin(tr.HitPos)
            eff:SetNormal(tr.HitNormal)
            util.Effect("GlassImpact", eff, true, true)
        end
        return
    end

    -- Урон (только сервер)
    if SERVER then
        local dmg = DamageInfo()
        dmg:SetDamage(damage)
        dmg:SetAttacker(ply)
        dmg:SetInflictor(self)
        dmg:SetDamageType(dmgType or DMG_SLASH)
        if damageCustom then dmg:SetDamageCustom(damageCustom) end
        if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
        dmg:SetDamagePosition(tr.HitPos)
        dmg:SetDamageForce(ply:GetAimVector() * (force or 400))
        ent:TakeDamageInfo(dmg)
    end

    -- Обильные кровавые партикли (как в BladeMaster)
    if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
        for c = 1, 8 do
            timer.Simple(c * 0.02, function()
                if not IsValid(ent) then return end

                local effectdata = EffectData()
                effectdata:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                effectdata:SetNormal(VectorRand():GetNormalized())
                effectdata:SetScale(12)
                util.Effect("BloodImpact", effectdata, true, true)
            end)
        end

        if ent:IsPlayer() then
            ent:ViewPunch(Angle(
                math.Rand(-22, 22),
                math.Rand(-22, 22),
                math.Rand(-22, 22)
            ))
        end
    else
        -- Искры для башен/фонтанов
        local eff = EffectData()
        eff:SetOrigin(tr.HitPos)
        eff:SetNormal(tr.HitNormal)
        eff:SetScale(1)
        util.Effect("cball_explode", eff, true, true)
    end
	if bulletFx then
        self:DoHitFx(ent, damage, tr, dmgType)
    end
end
-- То же самое, но для cone/hull-удара (бьёт всех в конусе перед игроком).
--   range   — дистанция
--   angle   — косинус угла конуса (math.cos(math.rad(20)))
--   damage  — число
--   force   — сила
-- То же самое, но для cone/hull-удара (бьёт всех в конусе перед игроком).
--   range   — дистанция
--   angle   — косинус угла конуса (math.cos(math.rad(20)))
--   damage  — число
--   force   — сила
--   onHit   — необязательный коллбэк(ent, dir, damage) — вызывается для каждой цели
function SWEP:ApplyConeHit(range, angle, damage, force, onHit, bulletFx, playerForceScale)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local pos     = ply:GetShootPos()
    local forward = ply:GetAimVector()

    ply:LagCompensation(true)

    -- Ищем в сфере с запасом (range + 30), чтобы захватить крупные модели
    local searchCenter = pos + forward * (range * 0.5)
    local searchRadius = range + 30
    local found = {}

    for _, ent in ipairs(ents.FindInSphere(searchCenter, searchRadius)) do
        if ent == ply then continue end
        if not self:IsDamageableEntity(ent) then continue end

        -- Берём позицию ног, так как центр турели может быть внутри браша
        local entPos = ent:GetPos()
        local toEnt = entPos - pos
        local dist = toEnt:Length()
        
        if dist <= 0 then continue end
        local dir = toEnt / dist

        -- Угол: если цель в упор (dist < 40), игнорируем угол,
        -- так как вектор может быть направлен вбок/вниз
        if dist > 40 then
            if dir:Dot(forward) < angle then continue end
        end

        -- Проверка стен: смотрим, нет ли стены МЕЖДУ нами и целью
        -- Проверка стен: смотрим, нет ли стены МЕЖДУ нами и целью
        local tr = util.TraceLine({
            start  = pos,
            endpos = entPos + Vector(0, 0, 10), -- чуть выше ног
            filter = ply,
            mask   = MASK_SOLID_BRUSHONLY,
        })
        
        -- Если попали в мир (стену) и это не сама цель - пропускаем
        if tr.Hit and IsValid(tr.Entity) and tr.Entity:IsWorld() and tr.Fraction < 0.9 then 
            local wallDist = tr.HitPos:Distance(pos)
            if wallDist < dist - 15 then
                continue
            end
        end

        found[#found + 1] = { ent = ent, dir = dir }
    end

    ply:LagCompensation(false)

    local anyHit = false

    for _, hit in ipairs(found) do
        local ent = hit.ent
        if not IsValid(ent) then continue end

        local hpBefore = ent.Health and ent:Health() or 0

        if SERVER then
            local dmg = DamageInfo()
            dmg:SetDamage(damage)
            dmg:SetAttacker(ply)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_SLASH)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
            -- Бьём по центру, чтобы эффекты попадали в модель
            dmg:SetDamagePosition(ent:WorldSpaceCenter())
            local appliedForce = force or 800
            if ent:IsPlayer() and playerForceScale then
                appliedForce = appliedForce * playerForceScale
            end
            dmg:SetDamageForce(hit.dir * appliedForce)
            ent:TakeDamageInfo(dmg)
        end

        local hpAfter = (IsValid(ent) and ent.Health) and ent:Health() or 0
        local actualDamage = math.max(hpBefore - hpAfter, 0)

        -- Эффекты
        if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
            for c = 1, 8 do
                timer.Simple(c * 0.016, function()
                    if not IsValid(ent) then return end
                    local eff = EffectData()
                    eff:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                    eff:SetNormal(VectorRand():GetNormalized())
                    eff:SetScale(12)
                    util.Effect("BloodImpact", eff, true, true)
                end)
            end

            if ent:IsPlayer() then
                ent:ViewPunch(Angle(
                    math.Rand(-22, 22),
                    math.Rand(-22, 22),
                    math.Rand(-22, 22)
                ))
            end
        else
            local eff = EffectData()
            eff:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
            eff:SetNormal(VectorRand():GetNormalized())
            eff:SetScale(1)
            util.Effect("cball_explode", eff, true, true)
        end

        if bulletFx then
            self:DoHitFx(ent, damage, nil, DMG_SLASH)
        end

        -- Коллбэк с РЕАЛЬНЫМ уроном
        if onHit then
            onHit(ent, hit.dir, actualDamage)
        end

        anyHit = true
    end

    return anyHit
end

-- =========================================================
-- HULL HIT (Прямоугольная область, как у двоек кос)
--   Бьёт всех в прямоугольнике перед игроком.
--   Отлично работает в упор и по постройкам.
-- =========================================================
function SWEP:ApplyHullHit(range, width, damage, force, onHit, bulletFx, damageCategory)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local startPos = ply:GetShootPos()
    local endPos   = startPos + ply:GetAimVector() * range

    ply:LagCompensation(true)

    -- Делаем TraceHull (коробку), как в двойных косах
    local tr = util.TraceHull({
        start  = startPos,
        endpos = endPos,
        filter = ply,
        mins   = Vector(-width, -width, -width),
        maxs   = Vector(width, width, width),
        mask   = MASK_SHOT_HULL,
    })

    ply:LagCompensation(false)

    if not tr.Hit then return false end

    local ent = tr.Entity
    if not self:IsDamageableEntity(ent) then
        -- Попали в мир — искры
        if not tr.HitSky then
            local eff = EffectData()
            eff:SetOrigin(tr.HitPos)
            eff:SetNormal(tr.HitNormal)
            util.Effect("GlassImpact", eff, true, true)
        end
        return false
    end

    local hpBefore = ent.Health and ent:Health() or 0

    if SERVER then
        local dmg = DamageInfo()
        dmg:SetDamage(damage)
        dmg:SetAttacker(ply)
        dmg:SetInflictor(self)
        dmg:SetDamageType(damageCategory == "magical" and DMG_ENERGYBEAM or DMG_SLASH)
        if damageCategory == "magical" then
            if BOOK_DOTA and BOOK_DOTA.SetDamageType and BOOK_DOTA.DAMAGE_TYPES then
                BOOK_DOTA.SetDamageType(dmg, BOOK_DOTA.DAMAGE_TYPES.MAGICAL)
            elseif LOTB_SetDamageType and LOTB_DAMAGE_TYPES then
                LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL)
            end
        elseif LOTB_SetDamageType and LOTB_DAMAGE_TYPES then
            LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL)
        end
        dmg:SetDamagePosition(tr.HitPos)
        dmg:SetDamageForce(ply:GetAimVector() * (force or 800))
        ent:TakeDamageInfo(dmg)
    end

    local hpAfter = (IsValid(ent) and ent.Health) and ent:Health() or 0
    local actualDamage = math.max(hpBefore - hpAfter, 0)

    -- Эффекты попадания
    if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
        for c = 1, 8 do
            timer.Simple(c * 0.016, function()
                if not IsValid(ent) then return end
                local eff = EffectData()
                eff:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                eff:SetNormal(VectorRand():GetNormalized())
                eff:SetScale(12)
                util.Effect("BloodImpact", eff, true, true)
            end)
        end

        if ent:IsPlayer() then
            ent:ViewPunch(Angle(math.Rand(-22, 22), math.Rand(-22, 22), math.Rand(-22, 22)))
        end
    else
        local eff = EffectData()
        eff:SetOrigin(tr.HitPos)
        eff:SetNormal(tr.HitNormal)
        eff:SetScale(1)
        util.Effect("cball_explode", eff, true, true)
    end

    if bulletFx then
        self:DoHitFx(ent, damage, tr, DMG_SLASH)
    end

    if onHit then
        onHit(ent, ply:GetAimVector(), actualDamage)
    end

    return true
end


-- =========================================================
-- ХЕЛПЕР: визуальный эффект попадания (рана/декаль)
--   ent   — цель
--   dmg   — реально нанесённый урон (можно 0)
--   trace — TraceResult (опционально, если есть HitPos/HitNormal)
--   type  — тип урона для FireBullets (по умолчанию DMG_SLASH)
-- =========================================================
function SWEP:DoHitFx(ent, dmg, trace, dmgType)
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if not IsValid(ent) then return end
    if not ply.FireBullets then return end

    local dir = ply:GetAimVector()
    local src = ply:GetShootPos()

    if trace and trace.HitPos then
        dir = (trace.HitPos - src):GetNormalized()
    elseif ent.WorldSpaceCenter then
        dir = (ent:WorldSpaceCenter() - src):GetNormalized()
    end

    local bullet = {
        Num      = 1,
        Src      = src,
        Dir      = dir,
        Distance = 200,
        Spread   = Vector(0, 0, 0),
        Tracer   = 0,
        Force    = 0,
        Damage   = 0,
        AmmoType = "none",
        -- ключевое: тип урона влияет на эффект попадания
        DamageType = dmgType or DMG_SLASH,
    }
    ply:FireBullets(bullet)
end

local function IsValidTarget(ent, self)
    if not IsValid(ent) then return false end
    if ent == self:GetOwner() then return false end
    if ent:IsWorld() then return false end

    -- Игроки
    if ent:IsPlayer() then return ent:Alive() end

    -- HL2 NPC и NextBot (включая крипов BookDota)
    if ent:IsNPC() or (ent.IsNextBot and ent:IsNextBot()) then
        return not (ent.Health and ent:Health() <= 0)
    end

    -- Постройки / деревья / камни / прочие ent с GetTeamId
    -- У BookDota-энтив обычно есть TeamIdAssign или GetTeamId
    if ent.TeamIdAssign ~= nil or (ent.GetTeamId and ent:GetTeamId()) then
        return not (ent.Health and ent:Health() <= 0)
    end

    -- Фоллбэк: есть Health > 0 — значит можно бить
    if ent.Health and ent:Health() > 0 then
        return true
    end

    return false
end

-- =========================================================
-- DIRECTIONAL MELEE SWING
-- Удержание ЛКМ записывает траекторию взгляда; отпускание
-- выполняет серию hull-trace по этой траектории.
-- =========================================================
if SERVER then
    util.AddNetworkString("LOTB_DirectionalMeleeSwing")
    util.AddNetworkString("LOTB_DeathGripLightning")
end

SWEP.DirectionalSwingSamples = 10
SWEP.DirectionalSwingHull = 14
SWEP.DirectionalSwingMinAngle = 2.5
SWEP.DirectionalSwingMaxAngle = 115
SWEP.DirectionalSwingRange = 75
SWEP.DirectionalSwingDamage = 20
SWEP.DirectionalSwingForce = 600
SWEP.DirectionalSwingColor = Color(190, 160, 255, 230)
SWEP.DirectionalSwingAnimationDelay = 0.3

function SWEP:StartDirectionalSwing()
    local ply = self:GetOwner()
    if not IsValid(ply) then return false end

    -- Клиент запускает только анимацию ввода; траекторию и состояние
    -- удержания отслеживает сервер, чтобы не оставлять локальный lock.
    if not SERVER then return true end
    if self.DirectionalSwingActive then return false end

    self.DirectionalSwingActive = true
    self.DirectionalSwingStartAngle = ply:EyeAngles()
    self.DirectionalSwingLastAngle = ply:EyeAngles()
    self.DirectionalSwingStartTime = CurTime()

    self:SetNWBool("LOTB_DirectionalSwingActive", true)
    self:SetNWFloat("LOTB_DirectionalSwingStartTime", self.DirectionalSwingStartTime)
    self:SetNWFloat("LOTB_DirectionalSwingDuration", self.DirectionalSwingMaxHoldTime or 0.8)

    -- На время подготовки удара переключаемся на melee.
    -- Исходный HoldType берём из настроек конкретного оружия.
    self.DirectionalSwingDefaultHoldType = self.HoldType or "melee2"
    self:SetHoldType("melee")

    return true
end

function SWEP:CancelDirectionalSwing()
    if SERVER and self.DirectionalSwingDefaultHoldType then
        self:SetHoldType(self.DirectionalSwingDefaultHoldType)
    end

    if SERVER then
        self:SetNWBool("LOTB_DirectionalSwingActive", false)
    end

    self.DirectionalSwingDefaultHoldType = nil
    self.DirectionalSwingActive = nil
    self.DirectionalSwingStartAngle = nil
    self.DirectionalSwingLastAngle = nil
    self.DirectionalSwingStartTime = nil
    self.DirectionalSwingAnimationPlayed = nil
end

function SWEP:UpdateDirectionalSwing()
    if not SERVER or not self.DirectionalSwingActive then return end

    local ply = self:GetOwner()
    if not IsValid(ply) or ply:GetActiveWeapon() ~= self then
        self:CancelDirectionalSwing()
        return
    end

    local currentAngle = ply:EyeAngles()
    self.DirectionalSwingLastAngle = currentAngle

    local elapsed = CurTime() - (self.DirectionalSwingStartTime or CurTime())
    local isHolding = ply:KeyDown(IN_ATTACK)
    local maxHoldTime = self.DirectionalSwingMaxHoldTime or 0.8
    local animationDelay = self.DirectionalSwingAnimationDelay or 0.3

    -- Анимация запускается через 0.2 секунды удержания.
    -- Если игрок отпустил ЛКМ раньше, запускаем её непосредственно перед ударом.
    if not self.DirectionalSwingAnimationPlayed
        and (elapsed >= animationDelay or not isHolding) then
        self.DirectionalSwingAnimationPlayed = true
        if self.OnDirectionalSwingAnimation then
            self:OnDirectionalSwingAnimation()
        end
    end

    -- Удар выполняется при отпускании ЛКМ либо автоматически по истечении 0.8 сек.
    if isHolding and elapsed < maxHoldTime then return end

    local startAngle = self.DirectionalSwingStartAngle or currentAngle
    self:CancelDirectionalSwing()

    self:PerformDirectionalMelee(startAngle, currentAngle)
    self:SetNextPrimaryFire(CurTime() + (self.DirectionalSwingCooldown or self.LMB_Cooldown or self.Primary.Delay or 0.8))
end

function SWEP:PerformDirectionalMelee(startAngle, endAngle)
    if not SERVER then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local yawDelta = math.AngleDifference(endAngle.y, startAngle.y)
    local pitchDelta = math.AngleDifference(endAngle.p, startAngle.p)
    local totalAngle = math.sqrt(yawDelta * yawDelta + pitchDelta * pitchDelta)
    local maxAngle = self.DirectionalSwingMaxAngle or 115

    if totalAngle > maxAngle then
        local scale = maxAngle / totalAngle
        yawDelta = yawDelta * scale
        pitchDelta = pitchDelta * scale
        endAngle = Angle(
            startAngle.p + pitchDelta,
            startAngle.y + yawDelta,
            endAngle.r
        )
        totalAngle = maxAngle
    end

    local origin = ply:GetShootPos()
    local range = self.DirectionalSwingLength or self.DirectionalSwingRange or self.LMB_Range or 75
    local samples = math.max(2, self.DirectionalSwingSamples or 10)
    local hull = self.DirectionalSwingWidth or self.DirectionalSwingHull or 14
    local hitEntities = {}
    local baseDamage = self.DirectionalSwingDamage or self.LMB_Damage or 20
    local minSwingAngle = self.DirectionalSwingMinAngle or 10
    local isPointStrike = totalAngle < minSwingAngle

    local function ApplyDirectionalHit(tr)
        if not tr.Hit or not self:IsDamageableEntity(tr.Entity) then return end

        hitEntities[tr.Entity] = true
        local damage = baseDamage
        if self.GetBonusDamage then
            damage = damage + (self:GetBonusDamage() or 0)
        end

        local hitData
        if self.GetDirectionalSwingDamage then
            local modifiedDamage
            modifiedDamage, hitData = self:GetDirectionalSwingDamage(tr, damage)
            damage = modifiedDamage or damage
        end

        self:ApplyMeleeHit(
            tr,
            damage,
            self.DirectionalSwingForce or 600,
            DMG_SLASH,
            self.DirectionalSwingBulletFx or false,
            self.DirectionalSwingDamageCustom
        )

        if self.OnDirectionalSwingHit then
            self:OnDirectionalSwingHit(tr, damage, hitData)
        end

        if IsValid(tr.Entity) then
            tr.Entity:EmitSound("weapons/knife/knife_hit1.wav", 85, 75)
        end
    end

    ply:LagCompensation(true)

    if isPointStrike then
        -- A click or a very small mouse movement becomes a precise thrust.
        -- It has no swept-plane tracer and gets a 15% longer trace.
        local pointAngle = Angle(endAngle.p, endAngle.y, 0)
        local pointRange = range * (self.DirectionalSwingPointRangeMultiplier or 1.15) + 10
        local forward = pointAngle:Forward()

        local tr = util.TraceHull({
            start = origin,
            endpos = origin + forward * pointRange,
            filter = ply,
            mins = Vector(-hull, -hull, -hull),
            maxs = Vector(hull, hull, hull),
            mask = MASK_SHOT_HULL
        })

        ApplyDirectionalHit(tr)
    else
        -- A real mouse sweep traces a curved cutting plane and creates the air-swing visual.
        for i = 0, samples do
            local fraction = i / samples
            local sampleAngle = Angle(
                startAngle.p + math.AngleDifference(endAngle.p, startAngle.p) * fraction,
                startAngle.y + math.AngleDifference(endAngle.y, startAngle.y) * fraction,
                0
            )
            local forward = sampleAngle:Forward()

            local tr = util.TraceHull({
                start = origin,
                endpos = origin + forward * range,
                filter = function(ent)
                    return ent ~= ply and not hitEntities[ent]
                end,
                mins = Vector(-hull, -hull, -hull),
                maxs = Vector(hull, hull, hull),
                mask = MASK_SHOT_HULL
            })

            ApplyDirectionalHit(tr)
        end
    end

    ply:LagCompensation(false)

    -- Only a real mouse sweep broadcasts the air-swing tracer.
    self.DirectionalSwingWasPointStrike = isPointStrike
    if not isPointStrike then
        net.Start("LOTB_DirectionalMeleeSwing")
            net.WriteVector(origin)
            net.WriteAngle(startAngle)
            net.WriteAngle(endAngle)
            net.WriteFloat(range)
            net.WriteColor(self.DirectionalSwingColor or Color(190, 160, 255, 230))
            net.WriteFloat(self.DirectionalSwingVisualWidth or self.DirectionalSwingWidth or 8)
        net.Broadcast()
    end

    self.Idle = 0
    if IsValid(ply:GetViewModel()) then
        self.IdleTimer = CurTime() + ply:GetViewModel():SequenceDuration()
    end

    if self.OnDirectionalSwingComplete then
        self:OnDirectionalSwingComplete(startAngle, endAngle)
    end

    self.DirectionalSwingWasPointStrike = nil
end
if CLIENT then
    local directionalSlashes = {}
    local directionalSlashMaterial = Material("trails/laser")

    net.Receive("LOTB_DirectionalMeleeSwing", function()
        directionalSlashes[#directionalSlashes + 1] = {
            origin = net.ReadVector(),
            startAngle = net.ReadAngle(),
            endAngle = net.ReadAngle(),
            range = net.ReadFloat(),
            color = net.ReadColor(),
            width = net.ReadFloat(),
            startTime = CurTime(),
            duration = 0.34
        }
    end)

    hook.Add("PostDrawTranslucentRenderables", "LOTB_DirectionalMeleeSwing_Render", function()
        if #directionalSlashes == 0 then return end

        render.SetMaterial(directionalSlashMaterial)

        for index = #directionalSlashes, 1, -1 do
            local slash = directionalSlashes[index]
            local progress = (CurTime() - slash.startTime) / slash.duration

            if progress >= 1 then
                table.remove(directionalSlashes, index)
                continue
            end

            -- Keep the complete sweep visible long enough to read its starting section.
            local fadeProgress = math.Clamp(progress / 0.65, 0, 1)
            local alpha = math.floor((1 - fadeProgress) * slash.color.a)
            local previous
            local steps = 36
            local beamWidth = (slash.width or 8) * 1.25

            for step = 0, steps do
                local fraction = step / steps
                local ang = Angle(
                    slash.startAngle.p + math.AngleDifference(slash.endAngle.p, slash.startAngle.p) * fraction,
                    slash.startAngle.y + math.AngleDifference(slash.endAngle.y, slash.startAngle.y) * fraction,
                    0
                )
                local pos = slash.origin + ang:Forward() * slash.range

                -- Небольшой изгиб и затухание превращают линию в воздушный серп.
                pos = pos + Vector(0, 0, math.sin(fraction * math.pi) * 5)

                if previous then
                    local col = Color(slash.color.r, slash.color.g, slash.color.b, alpha)
                    render.DrawBeam(previous, pos, beamWidth, 0, 1, col)
                    render.DrawBeam(
                        previous + Vector(0, 0, 2),
                        pos + Vector(0, 0, 2),
                        math.max(0.5, beamWidth * 0.31),
                        0, 1,
                        Color(235, 220, 255, math.floor(alpha * 0.75))
                    )
                end

                previous = pos
            end
        end
    end)
end


-- =========================================================
-- DEATH GRIP LIGHTNING
-- Cosmetic purple tendrils connecting the pulled target to
-- the weapon owner for the duration of the pull.
-- =========================================================
function SWEP:StartDeathGripLightning(target, duration)
    if not SERVER or not IsValid(target) then return end

    local owner = self:GetOwner()
    if not IsValid(owner) then return end

    net.Start("LOTB_DeathGripLightning")
        net.WriteEntity(target)
        net.WriteEntity(owner)
        net.WriteFloat(duration or 0.5)
    net.Broadcast()
end

if CLIENT then
    local deathGripLightning = {}
    local deathGripLightningMaterial = Material("trails/laser")

    net.Receive("LOTB_DeathGripLightning", function()
        local target = net.ReadEntity()
        local owner = net.ReadEntity()
        local duration = math.Clamp(net.ReadFloat(), 0.1, 2)

        if not IsValid(target) or not IsValid(owner) then return end

        deathGripLightning[#deathGripLightning + 1] = {
            target = target,
            owner = owner,
            startTime = CurTime(),
            endTime = CurTime() + duration
        }
    end)

    hook.Add("PostDrawTranslucentRenderables", "LOTB_DeathGripLightning_Render", function()
        if #deathGripLightning == 0 then return end

        render.SetMaterial(deathGripLightningMaterial)

        for index = #deathGripLightning, 1, -1 do
            local arc = deathGripLightning[index]
            if CurTime() >= arc.endTime
                or not IsValid(arc.target)
                or not IsValid(arc.owner) then
                table.remove(deathGripLightning, index)
                continue
            end

            local startPos = arc.target:WorldSpaceCenter()
            local endPos = arc.owner:WorldSpaceCenter() + Vector(0, 0, 42)
            local remaining = math.Clamp((arc.endTime - CurTime()) / math.max(arc.endTime - arc.startTime, 0.01), 0, 1)
            local distance = startPos:Distance(endPos)
            local direction = (endPos - startPos):GetNormalized()
            local reference = math.abs(direction.z) > 0.9 and Vector(1, 0, 0) or Vector(0, 0, 1)
            local right = direction:Cross(reference):GetNormalized()
            local up = direction:Cross(right):GetNormalized()

            -- Several independent, jagged strands flicker between the victim and caster.
            for strand = 1, 5 do
                local previous = startPos + VectorRand() * 3
                local strandWidth = math.Rand(2.2, 4.2)
                local flicker = math.Rand(0.65, 1)
                local alpha = math.floor(235 * remaining * flicker)

                for segment = 1, 7 do
                    local fraction = segment / 7
                    local basePos = LerpVector(fraction, startPos, endPos)
                    local envelope = math.sin(fraction * math.pi)
                    local sideOffset = math.Rand(-20, 20) * envelope
                    local upOffset = math.Rand(-17, 17) * envelope
                    local jitter = (right * sideOffset + up * upOffset) * (distance > 250 and 1 or 0.65)

                    local nextPos = basePos + jitter
                    if segment == 7 then
                        nextPos = endPos + VectorRand() * 2
                    end

                    render.DrawBeam(
                        previous,
                        nextPos,
                        strandWidth,
                        0,
                        1,
                        Color(155, 45, 255, alpha)
                    )
                    render.DrawBeam(
                        previous,
                        nextPos,
                        math.max(0.8, strandWidth * 0.28),
                        0,
                        1,
                        Color(225, 190, 255, math.floor(alpha * 0.9))
                    )

                    previous = nextPos
                end
            end
        end
    end)
end


if CLIENT then
    local swingIconColor = Color(205, 175, 255, 235)
    local swingBarColor = Color(180, 125, 255, 235)
    local swingBackgroundColor = Color(15, 12, 22, 190)

    hook.Add("HUDPaint", "LOTB_DirectionalMeleeSwingIndicator", function()
        local ply = LocalPlayer()
        if not IsValid(ply) or not ply:Alive() then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or not wep:GetNWBool("LOTB_DirectionalSwingActive", false) then return end

        local startTime = wep:GetNWFloat("LOTB_DirectionalSwingStartTime", 0)
        local duration = math.max(wep:GetNWFloat("LOTB_DirectionalSwingDuration", 0.8), 0.01)
        local remaining = math.Clamp(1 - (CurTime() - startTime) / duration, 0, 1)
        if remaining <= 0 then return end

        local x = ScrW() * 0.5 + 28
        local y = ScrH() * 0.5 + 22
        local barWidth = 42

        -- Компактная иконка двух скрещённых клинков.
        surface.SetDrawColor(swingIconColor)
        surface.DrawLine(x + 5, y + 1, x + 13, y + 12)
        surface.DrawLine(x + 13, y + 1, x + 5, y + 12)
        surface.DrawLine(x + 3, y + 1, x + 7, y + 1)
        surface.DrawLine(x + 11, y + 1, x + 15, y + 1)
        surface.DrawLine(x + 7, y + 9, x + 11, y + 9)

        local barX = x + 19
        local barY = y + 5
        draw.RoundedBox(2, barX, barY, barWidth, 5, swingBackgroundColor)
        draw.RoundedBox(2, barX, barY, barWidth * remaining, 5, swingBarColor)
    end)
end

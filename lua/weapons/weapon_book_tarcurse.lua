AddCSLuaFile()



SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_junk/Shoe001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(1, 0, 0.5), angle = Angle(0, 90, 90), size = Vector(0.35, 0.35, 0.35), color = Color(121, 121, 121, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/hunter/blocks/cube025x025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-1, -0.2, 0.3), angle = Angle(0, 90, 90), size = Vector(0.33, 0.15, 0.1), color = Color(44, 44, 44, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_junk/Shoe001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(1, 0, 0.5), angle = Angle(0, 90, 90), size = Vector(0.35, 0.35, 0.35), color = Color(121, 121, 121, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/hunter/blocks/cube025x025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1, -0.2, 0.3), angle = Angle(0, 90, 90), size = Vector(0.33, 0.15, 0.1), color = Color(44, 44, 44, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}










SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Tar Curse"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Support"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Purpose 			= "Activate to start creating tar under your feet for 13 seconds. Tar is created each 0.5 seconds and exists for 3.5 seconds. If a player gets close to tar they will be pulled down for 2 seconds and then they will return to their original position. Being trapped in tar grants 5 seconds protection from being trapped again."



SWEP.Primary.DefaultClip = 5

SWEP.ManaCost = 5
SWEP.Cooldown = 15
SWEP.Duration = 12
SWEP.ReadSound = "ambient/levels/labs/electric_explosion1.wav"


function SWEP:ApplyBookAbilityEffect(ply)
    if not SERVER or not IsValid(ply) then return end

    local duration = 13 
    local circleLifetime = 3.5
    local circleInterval = 0.5
    local pullDuration = 2
    local pullDistance = 50
    local protectionDuration = 5


    if ply.TarEffectEndTime and ply.TarEffectEndTime > CurTime() then
        timer.Remove("BookDarkCircles_"..ply:SteamID64())
        timer.Remove("BookDarkCircles_Check_"..ply:SteamID64())
        for _, c in ipairs(ply.ActiveTarCircles or {}) do
            if IsValid(c) then c:Remove() end
        end
    end

    ply.ActiveTarCircles = {}
    local circles = ply.ActiveTarCircles

    ply.TarEffectEndTime = CurTime() + duration
    ApplyBookEffect(ply, "Tar", "Tar Curse", duration, Color(25,25,25,255))
    ply:EmitSound("player/footsteps/mud4.wav", 75, 55)

    timer.Create("BookDarkCircles_"..ply:SteamID64(), circleInterval, duration/circleInterval, function()
        if not IsValid(ply) then timer.Remove("BookDarkCircles_"..ply:SteamID64()) return end

        local circle = ents.Create("prop_dynamic")
        if not IsValid(circle) then return end
        circle:SetModel("models/hunter/misc/sphere075x075.mdl")
        circle:SetPos(ply:GetPos())
        circle:SetAngles(Angle(0,0,0))
        circle:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
        circle:SetRenderMode(RENDERMODE_TRANSALPHA)
        circle:SetColor(Color(0,0,0,255))
        circle:SetMaterial("models/flesh")
        circle:Spawn()
        circle:EmitSound("player/footsteps/mud1.wav", 75, 75)

        circles[#circles+1] = circle

        timer.Simple(circleLifetime, function()
            if IsValid(circle) then circle:Remove() end
        end)
    end)

    timer.Create("BookDarkCircles_Check_"..ply:SteamID64(), 0.1, 0, function()
        if not IsValid(ply) then timer.Remove("BookDarkCircles_Check_"..ply:SteamID64()) return end

        for _, circle in ipairs(circles) do
            if not IsValid(circle) then continue end

            for _, target in ipairs(player.GetAll()) do
                if target == ply then continue end
                if target.DarkCircleProtection then continue end

                if target:GetPos():Distance(circle:GetPos()) <= 50 then
                    if not target.DarkCircleEffect then
                        target.DarkCircleEffect = CurTime() + pullDuration
                        local startPos = target:GetPos()
                        local endPos = startPos - Vector(0,0,pullDistance)
                        local startTime = CurTime()
                        target:EmitSound("npc/antlion/antlion_burst1.wav", 75, 75)

                        timer.Create("DarkCircle_Pull_"..target:SteamID64(), 0.05, pullDuration/0.05, function()
                            if not IsValid(target) then timer.Remove("DarkCircle_Pull_"..target:SteamID64()) return end
                            local t = (CurTime() - startTime)/pullDuration
                            t = math.Clamp(t, 0, 1)
                            target:SetPos(LerpVector(t, startPos, endPos))
                        end)

                        timer.Simple(pullDuration, function()
                            if not IsValid(target) then return end
                            local returnStart = target:GetPos()
                            local returnEnd = returnStart + Vector(0,0,pullDistance)
                            local returnTime = 1
                            local returnStartTime = CurTime()
                            timer.Create("DarkCircle_Return_"..target:SteamID64(), 0.05, returnTime/0.05, function()
                                if not IsValid(target) then timer.Remove("DarkCircle_Return_"..target:SteamID64()) return end
                                local tt = (CurTime() - returnStartTime)/returnTime
                                tt = math.Clamp(tt, 0, 1)
                                target:SetPos(LerpVector(tt, returnStart, returnEnd))
                            end)
                            target:SetMoveType(MOVETYPE_WALK)
                            target.DarkCircleEffect = nil
                            target.DarkCircleProtection = true
                            timer.Simple(protectionDuration, function()
                                if IsValid(target) then target.DarkCircleProtection = nil end
                            end)
                        end)
                    end
                end
            end
        end
    end)

    timer.Create("BookDarkCircles_End_"..ply:SteamID64(), duration, 1, function()
        if not IsValid(ply) then return end
        RemoveBookEffect(ply, "Tar")
        timer.Remove("BookDarkCircles_"..ply:SteamID64())
        timer.Remove("BookDarkCircles_Check_"..ply:SteamID64())
        for _, c in ipairs(circles) do
            if IsValid(c) then c:Remove() end
        end
        ply.ActiveTarCircles = nil
        ply.TarEffectEndTime = nil
    end)
end
function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
	if GetConVar("lotb_mana_system"):GetBool() == true then
	 if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then
        return
    end

    ply:RemoveAmmo(self.ManaCost, self.AmmoType)
	end
    self:ApplyBookAbilityEffect(ply)
end
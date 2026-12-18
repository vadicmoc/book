
AddCSLuaFile()


SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(125, 255, 105, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/Gibs/HGIBS_scapula.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, -1, 1), angle = Angle(126.792, 58.868, 90), size = Vector(0.4, 0.4, 0.4), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/Gibs/HGIBS_scapula.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 1, 1), angle = Angle(-126.792, -63.396, -90), size = Vector(0.4, 0.4, 0.4), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/Gibs/HGIBS_scapula.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-1, 0.75, 1), angle = Angle(-129.05701, -65.66, -90), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666++++"] = { type = "Model", model = "models/Gibs/HGIBS_scapula.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-1, -0.75, 1), angle = Angle(135.849, 56.604, 90), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+++++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-0.9, 0, 1), angle = Angle(180, 90, 81.509), size = Vector(0.4, 0.4, 0.4), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666++++++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(2.2, 0, 1), angle = Angle(108.679, 4.528, 180), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(125, 255, 105, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/Pipesystem01a_skin3", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/Gibs/HGIBS_scapula.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, -1, 1), angle = Angle(126.792, 58.868, 90), size = Vector(0.4, 0.4, 0.4), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/Gibs/HGIBS_scapula.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 1, 1), angle = Angle(-126.792, -63.396, -90), size = Vector(0.4, 0.4, 0.4), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/Gibs/HGIBS_scapula.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1, 0.75, 1), angle = Angle(-129.05701, -65.66, -90), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666++++"] = { type = "Model", model = "models/Gibs/HGIBS_scapula.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1, -0.75, 1), angle = Angle(135.849, 56.604, 90), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+++++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-0.9, 0, 1), angle = Angle(180, 90, 81.509), size = Vector(0.4, 0.4, 0.4), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666++++++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(2.2, 0, 1), angle = Angle(108.679, 4.528, 180), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },

	["element_name"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(4.81, -2.151, 0.12), angle = Angle(-38.562, 18.462, -80.799), size = Vector(1.25, 1.25, 1.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Clavicle", rel = "", pos = Vector(-7.292, 0.642, 0.788), angle = Angle(19.595, -154.021, 89.81), size = Vector(1.25, 1.25, 1.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++"] = { type = "Model", model = "models/props_combine/combine_ballsocket.mdl", bone = "ValveBiped.Bip01_Spine2", rel = "", pos = Vector(11.323, -2.338, -0.451), angle = Angle(0, -4.528, 89.81), size = Vector(0.075, 0.075, 0.075), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+++"] = { type = "Model", model = "models/props_junk/garbage_bag001a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-6.493, -2.968, 3.985), angle = Angle(18.113, -108.679, 58.868), size = Vector(0.5, 0.5, 0.5), color = Color(255, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++++"] = { type = "Model", model = "models/props_junk/garbage_bag001a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(2.101, -3.333, 6.533), angle = Angle(49.811, -108.679, 2.264), size = Vector(0.5, 0.5, 0.5), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+++++"] = { type = "Model", model = "models/props_junk/garbage_bag001a.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(8.276, -5.083, -0.772), angle = Angle(6.115, -52.131, -104.151), size = Vector(0.5, 0.5, 0.5), color = Color(255, 144, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++++++"] = { type = "Model", model = "models/props_combine/stasisvortex.mdl", bone = "ValveBiped.Bip01_Spine1", rel = "", pos = Vector(-30.122, -5.977, 7.123), angle = Angle(92.83, 0, 0), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+++++++"] = { type = "Model", model = "models/props_combine/portalball.mdl", bone = "ValveBiped.Bip01_Spine1", rel = "", pos = Vector(-30.661, -9.946, -1.915), angle = Angle(0, 0, 0), size = Vector(5, 5, 5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++++++++"] = { type = "Model", model = "models/effects/intro_vortshield.mdl", bone = "ValveBiped.Bip01_Spine1", rel = "", pos = Vector(-27.164, -4.507, -0.923), angle = Angle(-4.528, -9.057, 0), size = Vector(5, 5, 5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["cape"] = { type = "Model", model = "models/pac/jiggle/clothing/base_cape_2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 79.245, 90), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/prtl_sky_sheet", skin = 0, bodygroup = {} }

}









SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Banished Marrow Glider"
--SWEP.Category = "Library of the Banished"
--SWEP.SubCategory = "Agility"
SWEP.Spawnable = false
SWEP.AdminOnly = false

--SWEP.Purpose = "Summons bone wings that allow flight and gliding for 30 seconds."

SWEP.Duration = 30 
SWEP.ManaCost = 7  
SWEP.Primary.DefaultClip = 7
SWEP.WingModels = {
    "models/Gibs/HGIBS_scapula.mdl",
    "models/Gibs/HGIBS_scapula.mdl"
}


if SERVER then
    util.AddNetworkString("FlightWings_Show")
    util.AddNetworkString("FlightWings_Hide")

function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if GetConVar("lotb_mana_system"):GetBool() == true then

    if ply:GetAmmoCount("book_mana") < self.ManaCost then
  
        return
    end
    ply:RemoveAmmo(self.ManaCost, "book_mana")
end
    ply.FlightWingsActive = true
    ply.OldMoveType = ply:GetMoveType()
    ply:SetMoveType(MOVETYPE_WALK) 

    ApplyBookEffect(ply, "flightwings", "Flight Wings", self.Duration, Color(180,180,255,255))
		ply:EmitSound("npc/antlion/idle4.wav", 75, 120)

    net.Start("FlightWings_Show")
        net.WriteEntity(ply)
    net.Broadcast()

    if ply.FlightWingsTimer then
        timer.Remove(ply.FlightWingsTimer)
		
	
    end

    ply.FlightWingsTimer = "FlightWings_Timer_"..ply:EntIndex()
    timer.Create(ply.FlightWingsTimer, self.Duration, 1, function()
        if not IsValid(ply) then return end
        ply.FlightWingsActive = false
        RemoveBookEffect(ply, "flightwings")
		ply:EmitSound("npc/headcrab_poison/ph_warning2.wav", 75, 120)
			
        net.Start("FlightWings_Hide")
            net.WriteEntity(ply)
        net.Broadcast()
        ply.FlightWingsTimer = nil
    end)
end


  hook.Add("Move", "FlightWings_Move", function(ply, mv)
    if not ply.FlightWingsActive then return end

    local vel = mv:GetVelocity()
    local forward = mv:GetAngles():Forward()
    local right = mv:GetAngles():Right()

    local liftSpeed = 800   
    local maxVertical = 900   
    local planSpeed = 700     
    local maxFall = -250     

    local newVel = Vector(vel.x, vel.y, vel.z)

    if ply:KeyDown(IN_JUMP) then
        newVel.z = math.Clamp(vel.z + liftSpeed * FrameTime(), -maxVertical, maxVertical)
    else
        newVel.z = math.max(vel.z, maxFall)
        local moveForward = ply:KeyDown(IN_FORWARD) and 1 or 0
        if moveForward > 0 then
            local add = forward * planSpeed * FrameTime()
            newVel.x = vel.x + add.x
            newVel.y = vel.y + add.y
        end
    end
    if ply:KeyDown(IN_BACK) then
        local add = -forward * planSpeed * FrameTime()
        newVel.x = newVel.x + add.x
        newVel.y = newVel.y + add.y
    end
    if ply:KeyDown(IN_MOVELEFT) then
        local add = -right * planSpeed * FrameTime()
        newVel.x = newVel.x + add.x
        newVel.y = newVel.y + add.y
    end
    if ply:KeyDown(IN_MOVERIGHT) then
        local add = right * planSpeed * FrameTime()
        newVel.x = newVel.x + add.x
        newVel.y = newVel.y + add.y
    end

    mv:SetVelocity(newVel)
end)
end

if CLIENT then
    local wings = {}
    local wingBeams = {}

    net.Receive("FlightWings_Show", function()
        local ply = net.ReadEntity()
        if not IsValid(ply) then return end

        if wings[ply] then
            for _, w in ipairs(wings[ply]) do
                if IsValid(w.ent) then w.ent:Remove() end
            end
        end
        if wingBeams[ply] then
            for _, b in ipairs(wingBeams[ply]) do
                if IsValid(b) then b:Remove() end
            end
        end

        wings[ply] = {}
        wingBeams[ply] = {}

        local leftBone  = ply:LookupBone("ValveBiped.Bip01_L_UpperArm")
        local rightBone = ply:LookupBone("ValveBiped.Bip01_R_UpperArm")
        if not leftBone or not rightBone then return end

        for i=1,2 do
            local wing = ClientsideModel("models/Gibs/HGIBS_scapula.mdl")
            wing:SetNoDraw(false)
            wing:SetRenderMode(RENDERMODE_TRANSALPHA)
            wing:SetColor(Color(255,255,255,255))
			wing:SetModelScale(4, 0)
            table.insert(wings[ply], {ent=wing, side=(i==1 and 1 or -1)})

            local beam = ClientsideModel("models/Gibs/HGIBS_scapula.mdl") 
            beam:SetNoDraw(false)
           
            table.insert(wingBeams[ply], beam)
        end

        hook.Add("Think", "FlightWings_Update_"..ply:EntIndex(), function()
            if not IsValid(ply) then
                if wings[ply] then
                    for _, w in ipairs(wings[ply]) do
                        if IsValid(w.ent) then w.ent:Remove() end
                    end
                    wings[ply] = nil
                end
                if wingBeams[ply] then
                    for _, b in ipairs(wingBeams[ply]) do
                        if IsValid(b) then b:Remove() end
                    end
                    wingBeams[ply] = nil
                end
                hook.Remove("Think", "FlightWings_Update_"..ply:EntIndex())
                return
            end

            local leftPos, leftAng   = ply:GetBonePosition(leftBone)
            local rightPos, rightAng = ply:GetBonePosition(rightBone)
            if not leftPos or not rightPos then return end

            for idx, w in ipairs(wings[ply] or {}) do
                local wing = w.ent
                local side = w.side
                if IsValid(wing) then
                    local basePos, baseAng
                    if side == 1 then
                        basePos = rightPos
                        baseAng = rightAng
                    else
                        basePos = leftPos
                        baseAng = leftAng
                    end

                    local localOffset = Vector(15, -8, 0)
                    local worldPos = basePos + baseAng:Forward() * localOffset.x
                                              + baseAng:Right() * localOffset.y
                                              + baseAng:Up() * localOffset.z

                    local worldAng = baseAng + Angle(90, side * 45, 90)

                    wing:SetPos(worldPos)
                    wing:SetAngles(worldAng)

                    local beam = wingBeams[ply][idx]
                    if IsValid(beam) then
                        beam:SetPos(worldPos + baseAng:Forward() * 15) 
                        beam:SetAngles(worldAng)
                        local scale = 4
                        beam:SetModelScale(scale, 0)
                    end
                end
            end
        end)
    end)

    net.Receive("FlightWings_Hide", function()
        local ply = net.ReadEntity()
        if wings[ply] then
            for _, w in ipairs(wings[ply]) do
                if IsValid(w.ent) then w.ent:Remove() end
            end
            wings[ply] = nil
        end
        if wingBeams[ply] then
            for _, b in ipairs(wingBeams[ply]) do
                if IsValid(b) then b:Remove() end
            end
            wingBeams[ply] = nil
        end
    end)
end
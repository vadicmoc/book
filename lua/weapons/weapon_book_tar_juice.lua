
AddCSLuaFile()

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_junk/glassjug01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-2, 0, 0.5), angle = Angle(90, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(108, 108, 108, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/props_interiors/refrigeratorDoor02a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 1.69), angle = Angle(90, 180, 0), size = Vector(0.1, 0.06, 0.1), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_junk/glassjug01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-2, 0, 0.5), angle = Angle(90, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(108, 108, 108, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/props_interiors/refrigeratorDoor02a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 1.69), angle = Angle(90, 180, 0), size = Vector(0.1, 0.06, 0.1), color = Color(0, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} }
}


SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Tar Infusion"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose = "Upon use starts a 1.5 seconds delay that triggers vomiting 10 sticky tar projectiles. These projectiles deal 20 damage to anyone who steps on them. Tar lasts 20 seconds."
SWEP.SubCategory = "Combat"




SWEP.Primary.DefaultClip = 3
SWEP.ManaCost = 3


SWEP.ReadSound = "npc/zombie/zombie_pain3.wav"




local DELAY = 1.5
local BALL_LIFETIME = 20
local BALL_DAMAGE = 20
local BALL_RADIUS = 28
local BALL_COUNT = 10
local BALL_SPEED = 820

local activeBalls = {}


function SWEP:ApplyBookAbilityEffect(ply)
    if not SERVER then return end
    if not IsValid(ply) then return end
    ply:EmitSound(self.ReadSound, 75, 100)
	ApplyBookEffect(ply, "tar1", "Tar Incoming...", 1.5, Color(120, 120, 120, 255))
	
timer.Simple(2, function()
RemoveBookEffect(ply, "tar2")
end)
	
    timer.Simple(DELAY, function()
        if not IsValid(ply) then return end
		ApplyBookEffect(ply, "tar2", "Vomiting!", 0.5, Color(80, 80, 80, 255))
		RemoveBookEffect(ply, "tar1")
		ply:EmitSound("npc/antlion_guard/frustrated_growl2.wav", 75, 85)
        for i = 1, BALL_COUNT do
            timer.Simple((i - 1) * 0.05, function()
                if not IsValid(ply) then return end

          
                local startPos = ply:GetPos() + Vector(0,0,65) + ply:GetForward() * 35
                local forward  = ply:GetAimVector()

                local ball = ents.Create("prop_dynamic")
                if not IsValid(ball) then return end

                ball:SetModel("models/hunter/misc/sphere025x025.mdl")
                ball:SetColor(Color(0, 0, 0))
                ball:SetMaterial("models/flesh")
                ball:SetPos(startPos)
                ball:SetAngles(Angle(0, 0, 0))
                ball:Spawn()

                ball:SetSolid(SOLID_NONE)
                ball:SetMoveType(MOVETYPE_NONE)

                ball.Owner = ply
                ball.SpawnTime = CurTime()
                ball.VertVel = 0

                local spread = Vector(
                    math.Rand(-0.1, 0.1),   
                    math.Rand(-0.1, 0.1),
                    math.Rand(0.05, 0.2)   
                )

                ball.Velocity = (forward + spread):GetNormalized() * BALL_SPEED

                table.insert(activeBalls, ball)

                ply:EmitSound("npc/antlion/antlion_burst2.wav", 34, 70)


                local timerName = "BallMove_" .. ball:EntIndex()

                timer.Create(timerName, 0.01, 0, function()
                    if not IsValid(ball) then
                        timer.Remove(timerName)
                        return
                    end

                    local dt = 0.01
                    local pos = ball:GetPos()
                    local gravity = 0

                    if CurTime() - ball.SpawnTime > 1 then
                        gravity = -300
                    end

                    ball.VertVel = ball.VertVel + gravity * dt
                    local nextPos = pos
                        + ball.Velocity * dt
                        + Vector(0, 0, ball.VertVel * dt)

                    local tr = util.TraceLine({
                        start  = pos,
                        endpos = nextPos,
                        filter = { ball, ply },
                        mask   = MASK_SOLID
                    })

                    if tr.Hit then
                        ball:SetPos(tr.HitPos + tr.HitNormal * 1)
                        timer.Remove(timerName)
                    else
                        ball:SetPos(nextPos)
                    end
                end)

          
                timer.Simple(BALL_LIFETIME, function()
                    if IsValid(ball) then
                        SafeRemoveEntity(ball)
                    end
                end)
            end)
        end
    end)


end


hook.Add("Think", "BlackBallDamageThink", function()
    for i = #activeBalls, 1, -1 do
        local ball = activeBalls[i]

        if not IsValid(ball) then
            table.remove(activeBalls, i)
            continue
        end

        local pos = ball:GetPos()
        local radiusSqr = BALL_RADIUS * BALL_RADIUS

    
        for _, ply in ipairs(player.GetAll()) do
            if not IsValid(ply) then continue end
            if not ply:Alive() then continue end
            if ply == ball.Owner then continue end

            local center = ply:WorldSpaceCenter()
            local feet   = ply:GetPos() + Vector(0, 0, 5)

            if center:DistToSqr(pos) <= radiusSqr
            or feet:DistToSqr(pos) <= radiusSqr then

                local damageInfo = DamageInfo()
                damageInfo:SetDamage(BALL_DAMAGE)
                damageInfo:SetAttacker(IsValid(ball.Owner) and ball.Owner or ball)
                damageInfo:SetInflictor(ball)
                damageInfo:SetDamageType(DMG_GENERIC)
                if LOTB_SetDamageType then LOTB_SetDamageType(damageInfo, LOTB_DAMAGE_TYPES.MAGICAL) end
                ply:TakeDamageInfo(damageInfo)
                ply:EmitSound("npc/antlion/antlion_shoot1.wav", 75, 100)

                SafeRemoveEntity(ball)
                table.remove(activeBalls, i)
                break
            end
        end

  
        if not IsValid(ball) then continue end

      
        for _, npc in ipairs(ents.FindByClass("npc_*")) do
            if not IsValid(npc) then continue end
            if npc:Health() <= 0 then continue end
            if npc == ball.Owner then continue end

            local center = npc:WorldSpaceCenter()
            local feet   = npc:GetPos() + Vector(0, 0, 5)

            if center:DistToSqr(pos) <= radiusSqr
            or feet:DistToSqr(pos) <= radiusSqr then

                local damageInfo = DamageInfo()
                damageInfo:SetDamage(BALL_DAMAGE)
                damageInfo:SetAttacker(IsValid(ball.Owner) and ball.Owner or ball)
                damageInfo:SetInflictor(ball)
                damageInfo:SetDamageType(DMG_GENERIC)
                if LOTB_SetDamageType then LOTB_SetDamageType(damageInfo, LOTB_DAMAGE_TYPES.MAGICAL) end
                npc:TakeDamageInfo(damageInfo)

                SafeRemoveEntity(ball)
                table.remove(activeBalls, i)
                break
            end
        end
    end
end)
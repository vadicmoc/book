AddCSLuaFile()


SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_junk/glassjug01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-2, 0, 0.5), angle = Angle(90, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(145, 75, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/props_interiors/refrigeratorDoor02a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 1.69), angle = Angle(90, 180, 0), size = Vector(0.1, 0.06, 0.1), color = Color(0, 94, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_junk/glassjug01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-2, 0, 0.5), angle = Angle(90, 180, 0), size = Vector(0.4, 0.4, 0.4), color = Color(145, 75, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/props_interiors/refrigeratorDoor02a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 1.69), angle = Angle(90, 180, 0), size = Vector(0.1, 0.06, 0.1), color = Color(0, 94, 138, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} }
}


SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Ipecac"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose = "Upon use starts a 1.5 seconds delay that triggers vomiting 10 explosive ipecac projectiles."
SWEP.SubCategory = "Combat"




SWEP.Primary.DefaultClip = 16
SWEP.ManaCost = 16


SWEP.ReadSound = "npc/zombie/zombie_pain3.wav"



local DELAY         = 1.5
local BALL_LIFETIME = 20
local BALL_DAMAGE  = 40
local BALL_RADIUS  = 128
local BALL_COUNT   = 10
local BALL_SPEED   = 400
local GRAVITY      = -800


local function ExplodeBall(ball)
    if not IsValid(ball) then return end

    local pos = ball:GetPos()
    local owner = IsValid(ball.Owner) and ball.Owner or ball

    local effectdata = EffectData()
    effectdata:SetOrigin(pos)
    effectdata:SetScale(1)
    util.Effect("Explosion", effectdata, true, true)
    sound.Play("ambient/explosions/explode_4.wav", pos, 80, 120)

    local dmginfo = DamageInfo()
    dmginfo:SetAttacker(owner)
    dmginfo:SetInflictor(ball) 
    dmginfo:SetDamage(40)
    dmginfo:SetDamageType(DMG_BLAST)
    if LOTB_SetDamageType then LOTB_SetDamageType(dmginfo, LOTB_DAMAGE_TYPES.MAGICAL) end

    for _, ply in ipairs(player.GetAll()) do
        if not IsValid(ply) or not ply:Alive() then continue end
        local distSqr = ply:WorldSpaceCenter():DistToSqr(pos)
        if distSqr <= BALL_RADIUS * BALL_RADIUS then
            ply:TakeDamageInfo(dmginfo)
        end
    end

    for _, npc in ipairs(ents.FindByClass("npc_*")) do
        if not IsValid(npc) or npc:Health() <= 0 then continue end
        local distSqr = npc:WorldSpaceCenter():DistToSqr(pos)
        if distSqr <= BALL_RADIUS * BALL_RADIUS then
            npc:TakeDamageInfo(dmginfo)
        end
    end

    SafeRemoveEntity(ball)
end


function SWEP:ApplyBookAbilityEffect(ply)
    if not SERVER or not IsValid(ply) then return end
    ply:EmitSound(self.ReadSound, 75, 100)
    ApplyBookEffect(ply, "ipecac", "Ipecac Incoming...", DELAY, Color(120, 120, 120))
timer.Simple(3, function()
RemoveBookEffect(ply, "ipecac1")
end)
    timer.Simple(DELAY, function()
        if not IsValid(ply) then return end
        ApplyBookEffect(ply, "ipecac1", "Vomiting!", 1, Color(0, 140, 0))
		 ply:EmitSound("npc/antlion_guard/frustrated_growl2.wav", 75, 75)
        for i = 1, BALL_COUNT do
            timer.Simple((i-1)*0.15, function()
                if not IsValid(ply) then return end

                local startPos = ply:GetPos() + Vector(0,0,70) + ply:GetForward() * 55
                local forward = ply:GetAimVector()

                local ball = ents.Create("prop_dynamic")
                if not IsValid(ball) then return end

                ball:SetModel("models/hunter/misc/sphere025x025.mdl")
                ball:SetMaterial("models/flesh")
                ball:SetColor(Color(0,200,0))
                ball:SetPos(startPos)
                ball:Spawn()
				RemoveBookEffect(ply, "ipecac")
                ball:SetSolid(SOLID_NONE)
                ball:SetMoveType(MOVETYPE_NONE)
                ball.Owner = ply
                ball.VertVel = 0
                ball.SpawnTime = CurTime()
				    ply:EmitSound("npc/antlion_grub/agrub_squish3.wav", 75, 100)

                local spread = Vector(math.Rand(-0.1,0.1), math.Rand(-0.1,0.1), math.Rand(0.05,0.2))
                ball.Velocity = (forward + spread):GetNormalized() * BALL_SPEED

                local timerName = "IpecacBallMove_"..ball:EntIndex()
timer.Create(timerName, 0.01, 0, function()
    if not IsValid(ball) then timer.Remove(timerName) return end

    local dt = 0.01
    local pos = ball:GetPos()
    if CurTime() - ball.SpawnTime > 0.45 then
        ball.VertVel = ball.VertVel + GRAVITY * dt
    end
    local nextPos = pos + ball.Velocity * dt + Vector(0,0,ball.VertVel * dt)

    local tr = util.TraceLine({
        start = pos,
        endpos = nextPos,
        filter = {ball, ply},
        mask = MASK_SOLID
    })

    if tr.Hit and (CurTime() - ball.SpawnTime >= 0.45) then
        ball:SetPos(tr.HitPos)
        ExplodeBall(ball)
        timer.Remove(timerName)
        return
    end

    local hitAnything = false
    if CurTime() - ball.SpawnTime >= 0.45 then
        for _, ent in ipairs(ents.FindInSphere(nextPos, BALL_RADIUS)) do
            if not IsValid(ent) then continue end
            if ent:IsPlayer() or ent:IsNPC() then
                hitAnything = true
                local impactDamage = DamageInfo()
                impactDamage:SetDamage(BALL_DAMAGE)
                impactDamage:SetAttacker(IsValid(ball.Owner) and ball.Owner or ball)
                impactDamage:SetInflictor(ball)
                impactDamage:SetDamageType(DMG_GENERIC)
                if LOTB_SetDamageType then LOTB_SetDamageType(impactDamage, LOTB_DAMAGE_TYPES.MAGICAL) end
                ent:TakeDamageInfo(impactDamage)
            end
        end
    end

    if hitAnything then
        ExplodeBall(ball)
        timer.Remove(timerName)
        return
    end

    ball:SetPos(nextPos)
end)

               
                timer.Simple(BALL_LIFETIME, function()
                    if IsValid(ball) then ExplodeBall(ball) end
                end)
            end)
        end
    end)
end
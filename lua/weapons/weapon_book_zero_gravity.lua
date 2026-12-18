AddCSLuaFile()


SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name515"] = { type = "Model", model = "models/props_c17/metalPot001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-1.417, 0.134, 0.716), angle = Angle(0, 90, 90), size = Vector(0.25, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/combine_interface_disp", skin = 0, bodygroup = {} },
	["element_name5156"] = { type = "Model", model = "models/props_phx/construct/metal_angle360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name515", pos = Vector(-0.023, -0.11, 2.17), angle = Angle(180, 0, 90), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name515"] = { type = "Model", model = "models/props_c17/metalPot001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.417, 0.134, 0.716), angle = Angle(0, 90, 90), size = Vector(0.25, 0.05, 0.05), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/combine_interface_disp", skin = 0, bodygroup = {} },
	["element_name5156"] = { type = "Model", model = "models/props_phx/construct/metal_angle360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name515", pos = Vector(-0.023, -0.11, 2.17), angle = Angle(180, 0, 90), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} }
}





SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Azure Lift"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to create Azure-Lift in the direction you are looking at. While any player is in azure lift, they can start levitating by looking up, speed of elevating is based on how high you look. To stop elevating look down. Azure Lift lasts for 25 seconds. Cooldown - 30 seconds."
SWEP.SubCategory = "Support"



SWEP.Primary.DefaultClip 	= 6
SWEP.ManaCost = 6
SWEP.Cooldown = 30
SWEP.NextUseTime = 0

SWEP.ZoneRadius   = 500
SWEP.ZoneDuration = 25

if SERVER then
    util.AddNetworkString("AzureLift_Gas")
end
function SWEP:PrimaryAttack()
    if not SERVER then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if CurTime() < (self.NextUseTime or 0) then return end
	if GetConVar("lotb_mana_system"):GetBool() == true then
    if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then return end

    ply:RemoveAmmo(self.ManaCost, self.AmmoType)
	end
    self.NextUseTime = CurTime() + self.Cooldown

    self:CreateLiftZone(ply)
end

function SWEP:CreateLiftZone(ply)
    local tr = ply:GetEyeTrace()
    if not tr.Hit then return end

    local zonePos = tr.HitPos
    local zoneEndTime = CurTime() + self.ZoneDuration
    local zoneID = "AzureLiftZone_" .. ply:SteamID64() .. "_" .. math.floor(CurTime())

    ply:EmitSound("doors/heavy_metal_stop1.wav", 75, 200)
    ApplyBookEffect(ply, "azurelift", "Azure Lift", self.ZoneDuration, Color(80,170,255))
	timer.Simple(25,function()
	RemoveBookEffect(ply,"azurelift")
	 ApplyBookEffect(ply, "azureliftcd", "Azure Lift Cooldown", 5, Color(40,130,215))
	    ply:EmitSound("doors/door_chainlink_close1.wav", 75, 150)


	end)
	timer.Simple(30,function()
	RemoveBookEffect(ply,"azureliftcd")
	end)
    net.Start("AzureLift_Gas")
        net.WriteVector(zonePos)
        net.WriteFloat(self.ZoneRadius)
        net.WriteFloat(self.ZoneDuration)
    net.Broadcast()
	local radius = self.ZoneRadius
	
timer.Create(zoneID, 0.05, 0, function()
    if CurTime() > zoneEndTime then
        timer.Remove(zoneID)
        return
    end
	if not isvector(zonePos) then
    timer.Remove(zoneID)
    return
end


    for _, ent in ipairs(ents.FindInSphere(zonePos, radius)) do
        if not IsValid(ent) then continue end
        if not ent:IsPlayer() then continue end
        if not ent:Alive() then continue end

        local pitch = ent:EyeAngles().p
        local lift = 40

        if pitch < -20 then
            lift = 120
        elseif pitch > 30 then
            lift = -120
        end

        ent:SetVelocity(Vector(0, 0, lift))
    end
end)
end

if CLIENT then

local zones = {}

net.Receive("AzureLift_Gas", function()
    local pos      = net.ReadVector()
    local radius   = net.ReadFloat()
    local duration = net.ReadFloat()

    table.insert(zones, {
        pos = pos,
        radius = radius,
        endTime = CurTime() + duration,
        emitter = ParticleEmitter(pos)
    })
end)

hook.Add("Think", "AzureLift_GasThink", function()
    for i = #zones, 1, -1 do
        local z = zones[i]

        if CurTime() > z.endTime then
            if z.emitter then z.emitter:Finish() end
            table.remove(zones, i)
            continue
        end

        for _ = 1, 2 do
            local offset = VectorRand() * math.random(0, z.radius)
            offset.z = math.random(0, z.radius * 0.6)

            local p = z.emitter:Add(
                "particle/particle_smokegrenade",
                z.pos + offset
            )

            if not p then continue end

            p:SetLifeTime(0)
            p:SetDieTime(math.Rand(1, 2))
            p:SetStartAlpha(20)
            p:SetEndAlpha(0)

            p:SetStartSize(math.Rand(120, 180))
            p:SetEndSize(math.Rand(260, 360))

            p:SetVelocity(VectorRand() * 10 + Vector(0, 0, 20))
            p:SetAirResistance(150)

            p:SetColor(80, 170, 255)
            p:SetLighting(false)
            p:SetRoll(math.Rand(0, 360))
            p:SetRollDelta(math.Rand(-0.2, 0.2))
        end
    end
end)

end
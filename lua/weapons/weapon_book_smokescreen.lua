AddCSLuaFile()

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_junk/garbage_bag001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 2), angle = Angle(0, 140.377, 0), size = Vector(0.15, 0.15, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/combine_helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, -1.1), angle = Angle(0, 180, 0), size = Vector(0.17, 0.17, 0.15), color = Color(75, 0, 112, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_junk/garbage_bag001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 2), angle = Angle(0, 140.377, 0), size = Vector(0.15, 0.15, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/combine_helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 0.1), angle = Angle(0, 180, 0), size = Vector(0.17, 0.13, 0.05), color = Color(75, 0, 112, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} }
}






SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Delusion Veil"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to create a delusion veil at your location that lasts for 6 seconds. Enemies in the veil have a 50% chance to miss while dealing damage to anyone. Cooldown 12 seconds."

SWEP.SubCategory = "Support"

SWEP.Primary.DefaultClip 	= 6
SWEP.AmmoType = "book_mana" 
SWEP.ManaCost = 6
SWEP.ReadSound = "npc/turret_floor/active.wav"
SWEP.Cooldown = 12

SWEP.NextUseTime = 0

local SMOKE_DURATION = 6
local SMOKE_RADIUS   = 300
local MISS_CHANCE    = 0.5 

local function CreateSmokeCloud(owner)
    if not IsValid(owner) then return end

    local smoke = ents.Create("env_smokestack")
    if not IsValid(smoke) then return end
	local smokePos = owner:GetPos()
	smoke:SetPos(smokePos)
    smoke:SetPos(owner:GetPos())
    smoke:SetKeyValue("InitialState", "1")
    smoke:SetKeyValue("WindAngle", "0 0 0")
    smoke:SetKeyValue("WindSpeed", "0")
    smoke:SetKeyValue("SmokeMaterial", "particle/particle_smokegrenade")
    smoke:SetKeyValue("BaseSpread", tostring(SMOKE_RADIUS))
    smoke:SetKeyValue("SpreadSpeed", "15")
    smoke:SetKeyValue("Speed", "20")
    smoke:SetKeyValue("StartSize", "180")
    smoke:SetKeyValue("EndSize", "180")
    smoke:SetKeyValue("Rate", "40")
    smoke:SetKeyValue("JetLength", "120")
    smoke:SetKeyValue("RenderColor", "180 120 200")
	smoke.SmokeOrigin = smokePos
smoke.OwnerPlayer = owner

    smoke:Spawn()
    smoke:Activate()

    owner.SmokeCloud = smoke

    timer.Simple(SMOKE_DURATION, function()
        if IsValid(smoke) then smoke:Remove() end
        if IsValid(owner) then 
		owner.SmokeCloud = nil 
		end
		
		    owner:EmitSound("doors/doormove3.wav", 100, 150)

		
    end)
end

local function IsInSmoke(ent, owner)
    if not IsValid(ent) or not IsValid(owner) then return false end
    if ent == owner then return false end

    local cloud = owner.SmokeCloud
    if not IsValid(cloud) or not cloud.SmokeOrigin then return false end

    return ent:GetPos():DistToSqr(cloud.SmokeOrigin) <= (SMOKE_RADIUS * SMOKE_RADIUS)
end

local function OwnerIsInSmoke(ent, owner)
    if not IsValid(ent) or not IsValid(owner) then return false end
    if ent ~= owner then return false end

    local cloud = owner.SmokeCloud
    if not IsValid(cloud) or not cloud.SmokeOrigin then return false end
    return owner:GetPos():DistToSqr(cloud.SmokeOrigin) <= (SMOKE_RADIUS * SMOKE_RADIUS)
	
end

local function ApplyOwnerSmokeVisual(owner)
    if not IsValid(owner) then return end
    if owner.SmokeVisualApplied then return end

    owner.OriginalColor = owner:GetColor()
    owner:SetRenderMode(RENDERMODE_TRANSCOLOR)
    owner:SetColor(Color(180, 120, 200, 160)) 

    owner.SmokeVisualApplied = true
end

local function RestoreOwnerVisual(owner)
    if not IsValid(owner) then return end
    if not owner.SmokeVisualApplied then return end

    owner:SetColor(owner.OriginalColor or Color(255,255,255,255))
    owner:SetRenderMode(RENDERMODE_NORMAL)

    owner.SmokeVisualApplied = false
    owner.OriginalColor = nil
end

hook.Add("Think", "BookSmokeOwnerVisualCheck", function()
    for _, ply in ipairs(player.GetAll()) do
        if IsValid(ply.SmokeCloud) then
            if OwnerIsInSmoke(ply, ply) then
                ApplyOwnerSmokeVisual(ply)
            else
                RestoreOwnerVisual(ply)
            end
        else
            RestoreOwnerVisual(ply)
        end
    end
end)

hook.Add("EntityTakeDamage", "BookSmokeMissChance", function(target, dmginfo)
    local attacker = dmginfo:GetAttacker()
    if not IsValid(attacker) then return end
    if not attacker:IsPlayer() and not attacker:IsNPC() then return end

    for _, ply in ipairs(player.GetAll()) do
        if IsValid(ply.SmokeCloud) and IsInSmoke(attacker, ply) then
            if math.Rand(0, 1) < MISS_CHANCE then
                dmginfo:SetDamage(0)
				ply:EmitSound("npc/fast_zombie/claw_miss2.wav", 120, 120)
				
                dmginfo:SetDamageForce(Vector(0,0,0))
                return true
            end
        end
    end
end)

if CLIENT then
    hook.Add("RenderScreenspaceEffects", "BookSmokePurpleEffect", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        for _, owner in ipairs(player.GetAll()) do
            local cloud = owner.SmokeCloud
            if IsValid(cloud) and owner ~= ply and cloud.SmokeOrigin then
                if ply:GetPos():DistToSqr(cloud.SmokeOrigin) <= (SMOKE_RADIUS * SMOKE_RADIUS) then
				
                    DrawColorModify({
                        ["$pp_colour_addr"] = 0.18,
                        ["$pp_colour_addg"] = 0.12,
                        ["$pp_colour_addb"] = 0.2,
                        ["$pp_colour_brightness"] = 0.03,
                        ["$pp_colour_contrast"] = 1,
                        ["$pp_colour_colour"] = 0.85,
                        ["$pp_colour_mulr"] = 0,
                        ["$pp_colour_mulg"] = 0,
                        ["$pp_colour_mulb"] = 0
                    })
                end
            end
        end
    end)
end


function SWEP:PrimaryAttack()
    if not SERVER then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if CurTime() < (self.NextUseTime or 0) then return end
	if GetConVar("lotb_mana_system"):GetBool() == true then
    if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then return end
end
    self.NextUseTime = CurTime() + self.Cooldown
	if GetConVar("lotb_mana_system"):GetBool() == true then
    ply:RemoveAmmo(self.ManaCost, self.AmmoType)
end
    ply:EmitSound("weapons/smokegrenade/sg_explode.wav", 75, 100)
    CreateSmokeCloud(ply)

    ApplyBookEffect(ply, "smokeveil", "Veil of Delusion", 6, Color(180, 120, 200))
	    ApplyBookEffect(ply, "smokeveil1", "Veil of Delusion Cooldown", 12, Color(120, 60, 140))

	timer.Simple(6, function()
									RemoveBookEffect(ply, "smokeveil")

	end)
	timer.Simple(12, function()
									RemoveBookEffect(ply, "smokeveil1")

	end)
end
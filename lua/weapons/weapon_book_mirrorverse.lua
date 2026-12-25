AddCSLuaFile()


SWEP.ViewModelBoneMods = {}

SWEP.SCKMaterials = {}
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false

SWEP.VElements = {
	["eleme5nt55_name"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade002a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666+", pos = Vector(-0.723, 1.923, -1.499), angle = Angle(-15.849, 95.094, 0), size = Vector(0.005, 0.005, 0.005), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element55_name"] = { type = "Model", model = "models/props_phx/construct/windows/window_angle360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666+", pos = Vector(-0.445, -0.256, -0.386), angle = Angle(40, 0, 90), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(125, 255, 105, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/props_junk/Shoe001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.517, 0.581, 1.052), angle = Angle(180, 52.075, 90), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["eleme5nt55_name"] = { type = "Model", model = "models/props_citizen_tech/windmill_blade002a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666+", pos = Vector(-0.559, 0.96, -0.973), angle = Angle(-15.849, 95.094, 0), size = Vector(0.005, 0.005, 0.005), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element55_name"] = { type = "Model", model = "models/props_phx/construct/windows/window_angle360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666+", pos = Vector(-0.36, -0.281, -0.312), angle = Angle(40, 0, 90), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(125, 255, 105, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/props_junk/Shoe001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.517, 0.581, 1.052), angle = Angle(180, 52.075, 90), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}











SWEP.Base = "weapon_book_base"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Agility"
SWEP.PrintName = "Book of Ritual March"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose = "Enter a ritual march. Every 600 distance walked grants a stack that reduces the next damage taken by 65%. Cooldown 12.5 seconds."

SWEP.Primary.DefaultClip = 6
SWEP.ManaCost = 6

SWEP.ReadSound = "ambient/levels/citadel/portal_beam_shoot5.wav"
SWEP.Cooldown = 12.5

SWEP.NextUseTime = 0

local MAIN_DURATION      = 12
local SLOW_MULT          = 0.9
local DIST_PER_STACK     = 600
local STACK_DURATION     = 6
local DAMAGE_MULT        = 0.35
local TRACK_INTERVAL     = 0.1


hook.Add("EntityTakeDamage", "BookMirrorverseDamageReduction", function(target, dmg)

    if not target:IsPlayer() then return end
    if not target._MirrorStacks then return end
    if #target._MirrorStacks <= 0 then return end

    dmg:SetDamage(dmg:GetDamage() * DAMAGE_MULT)

    target:EmitSound("ambient/water/distant_drip3.wav",100,100)

    table.remove(target._MirrorStacks,1)

    if #target._MirrorStacks > 0 then

        RemoveBookEffect(target,"mirror_guard")

        ApplyBookEffect(
            target,
            "mirror_guard",
            "Ritual Sigil +" .. #target._MirrorStacks,
            STACK_DURATION,
            Color(120,120,200)
        )

    else

        RemoveBookEffect(target,"mirror_guard")

    end

end)


local function UpdateMirrorBuff(ply)

    if not IsValid(ply) then return end

    ply._MirrorStacks = ply._MirrorStacks or {}

    RemoveBookEffect(ply,"mirror_guard")

    local count = #ply._MirrorStacks

    if count > 0 then

        ApplyBookEffect(
            ply,
            "mirror_guard",
            "Ritual Sigil +" .. count,
            STACK_DURATION,
            Color(120,120,200)
        )

    end

end


local function AddMirrorStack(ply)

    ply._MirrorStacks = ply._MirrorStacks or {}

    table.insert(
        ply._MirrorStacks,
        CurTime() + STACK_DURATION
    )

    ply:EmitSound("ambient/water/drip2.wav",100,125)

    UpdateMirrorBuff(ply)

end


function SWEP:ApplyBookAbilityEffect(ply)
    if not SERVER or not IsValid(ply) then return end

    ply:EmitSound(self.ReadSound, 75, 100)

    ApplyBookEffect(
        ply,
        "mirror_march",
        "Ritual March",
        MAIN_DURATION,
        Color(120, 120, 240)
    )

 --   ply._MirrorOldWalk = ply:GetWalkSpeed()
 --   ply._MirrorOldRun  = ply:GetRunSpeed()

 --   ply:SetWalkSpeed(ply._MirrorOldWalk * SLOW_MULT)
 --   ply:SetRunSpeed(ply._MirrorOldRun * SLOW_MULT)

    ply._MirrorEndTime = CurTime() + MAIN_DURATION
    ply._MirrorDistance = 0
    ply._MirrorLastPos = ply:GetPos()
	ply._MirrorStacks = {}
    local timerName = "BookMirrorTrack_" .. ply:SteamID64()
	
    timer.Create(timerName, TRACK_INTERVAL, 0, function()
        if not IsValid(ply) then
            timer.Remove(timerName)
            return
        end

        if CurTime() > ply._MirrorEndTime then
            timer.Remove(timerName)
            return
        end

        local pos = ply:GetPos()
        ply._MirrorDistance = ply._MirrorDistance + ply._MirrorLastPos:Distance(pos)
        ply._MirrorLastPos = pos

        if ply._MirrorDistance >= DIST_PER_STACK then
            ply._MirrorDistance = ply._MirrorDistance - DIST_PER_STACK
            AddMirrorStack(ply)
        end
    end)
	local cleanupName = "BookMirrorCleanup_" .. ply:SteamID64()

timer.Create(cleanupName,0.1,0,function()

    if not IsValid(ply) then
        timer.Remove(cleanupName)
        return
    end

    ply._MirrorStacks = ply._MirrorStacks or {}

    local changed = false

    for i = #ply._MirrorStacks,1,-1 do

        if CurTime() >= ply._MirrorStacks[i] then
            table.remove(ply._MirrorStacks,i)
            changed = true
        end

    end

    if changed then
        UpdateMirrorBuff(ply)
    end

end)
    timer.Simple(MAIN_DURATION, function()
        if not IsValid(ply) then return end

        RemoveBookEffect(ply, "mirror_march")
		timer.Remove(cleanupName)

ply._MirrorStacks = {}

RemoveBookEffect(ply,"mirror_guard")
			ply:StopSound("ambience/wind1.wav")

   --     if ply._MirrorOldWalk then ply:SetWalkSpeed(ply._MirrorOldWalk) end
  --      if ply._MirrorOldRun then ply:SetRunSpeed(ply._MirrorOldRun) end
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
    self:ApplyBookAbilityEffect(ply)
	ply:EmitSound("ambience/wind1.wav",20,150)
	
	
end

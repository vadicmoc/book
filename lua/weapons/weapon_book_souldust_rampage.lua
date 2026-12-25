AddCSLuaFile()


SWEP.ViewModelBoneMods = {}

SWEP.SCKMaterials = {}
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false


SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11515"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(-0.152, 0.29, -0.083), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name141"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11515", pos = Vector(1.29, 0.145, 0.015), angle = Angle(52.075, 180, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name141+"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11515", pos = Vector(-1.262, 0.091, 0.509), angle = Angle(147.17, -2.264, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name141++"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11515", pos = Vector(0.912, -0.528, 0.864), angle = Angle(138.11301, -2.264, 0), size = Vector(0.03, 0.03, 0.03), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/tprings_globe", skin = 0, bodygroup = {} },
	["element_name141+++"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11515", pos = Vector(0.854, 0.965, 0.844), angle = Angle(138.11301, -2.264, 0), size = Vector(0.03, 0.03, 0.03), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/tprings_globe", skin = 0, bodygroup = {} },
	["element_name141++++"] = { type = "Model", model = "models/props_c17/clock01.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11515", pos = Vector(1.886, 0.163, 1.314), angle = Angle(11.321, 180, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name141++++++"] = { type = "Model", model = "models/props_lab/Cleaver.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11515", pos = Vector(1.082, -2.017, 4.153), angle = Angle(47.547, 140.377, 38.491), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11515"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(-0.152, 0.29, -0.083), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name141"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11515", pos = Vector(1.29, 0.145, 0.015), angle = Angle(52.075, 180, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name141+"] = { type = "Model", model = "models/Gibs/Antlion_gib_Large_2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11515", pos = Vector(-1.262, 0.091, 0.509), angle = Angle(147.17, -2.264, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name141++"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11515", pos = Vector(0.912, -0.528, 0.864), angle = Angle(138.11301, -2.264, 0), size = Vector(0.03, 0.03, 0.03), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/tprings_globe", skin = 0, bodygroup = {} },
	["element_name141+++"] = { type = "Model", model = "models/Combine_Helicopter/helicopter_bomb01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11515", pos = Vector(0.854, 0.965, 0.844), angle = Angle(138.11301, -2.264, 0), size = Vector(0.03, 0.03, 0.03), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/tprings_globe", skin = 0, bodygroup = {} },
	["element_name141++++"] = { type = "Model", model = "models/props_c17/clock01.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11515", pos = Vector(1.886, 0.163, 1.314), angle = Angle(11.321, 180, 0), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name141++++++"] = { type = "Model", model = "models/props_lab/Cleaver.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11515", pos = Vector(1.082, -2.017, 4.153), angle = Angle(47.547, 140.377, 38.491), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}








SWEP.Base = "weapon_book_base"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Combat"
SWEP.PrintName = "Book of Blood Momentum"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose = "Enter a Blood Momentum. Every kill grants you health, armor, mana, move speed and buff duration. When buff expires you receive 4 damage for every kill you did and get slowed down for 3 seconds. Initial duration - 15 seconds."

SWEP.Primary.DefaultClip = 6
SWEP.ManaCost = 6

SWEP.ReadSound = "ambient/levels/citadel/portal_beam_shoot5.wav"
SWEP.Cooldown = 12.5

SWEP.NextUseTime = 0

SWEP.ReadSound = "ambient/levels/labs/teleport_preblast_suckin1.wav"


local HEALTH_COST        = 15
local BASE_DURATION      = 15
local EXTEND_PER_KILL    = 2.5

local HP_PER_KILL        = 8
local ARMOR_PER_KILL     = 5
local MANA_PER_KILL      = 1.5

local SPEED_PER_KILL     = 0.02 
local SLOW_DURATION_END  = 3
local DAMAGE_PER_KILL_END = 4


local function UpdateHUDEffect(ply)
    local remaining = math.max(0, ply._BloodMomentumEnd - CurTime())

    RemoveBookEffect(ply, "blood_momentum")
    ApplyBookEffect(
        ply,
        "blood_momentum",
        "Blood Momentum (" .. ply._BloodKills .. ")",
        remaining,
        Color(200, 40, 40)
    )
	ply:EmitSound("npc/manhack/mh_blade_snick1.wav",100,115)

end

hook.Add("OnNPCKilled", "BookBloodMomentumNPC", function(npc, attacker)
    if not IsValid(attacker) or not attacker:IsPlayer() then return end
    if not attacker._BloodMomentumActive then return end

    attacker._BloodKills = attacker._BloodKills + 1
    attacker._BloodMomentumEnd = attacker._BloodMomentumEnd + EXTEND_PER_KILL

    attacker:SetHealth(math.min(attacker:Health() + HP_PER_KILL, attacker:GetMaxHealth()))
    attacker:SetArmor(attacker:Armor() + ARMOR_PER_KILL)
    attacker:SetAmmo(attacker:GetAmmoCount(attacker.AmmoType or "book_mana") + MANA_PER_KILL, attacker.AmmoType or "book_mana")

    attacker._BloodSpeedMult = attacker._BloodSpeedMult + SPEED_PER_KILL
    if SERVER and EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier then
        EQUIPMENT.SetExternalSpeedMultiplier(attacker, "book_souldust_rampage", attacker._BloodSpeedMult)
    else
        attacker:SetWalkSpeed(attacker._BloodBaseWalk * attacker._BloodSpeedMult)
        attacker:SetRunSpeed(attacker._BloodBaseRun * attacker._BloodSpeedMult)
    end

    UpdateHUDEffect(attacker)
end)

hook.Add("PlayerDeath", "BookBloodMomentumPlayer", function(victim, _, attacker)
    if not IsValid(attacker) or not attacker:IsPlayer() then return end
    if victim == attacker then return end
    if not attacker._BloodMomentumActive then return end

    attacker._BloodKills = attacker._BloodKills + 1
    attacker._BloodMomentumEnd = attacker._BloodMomentumEnd + EXTEND_PER_KILL

    attacker:SetHealth(math.min(attacker:Health() + HP_PER_KILL, attacker:GetMaxHealth()))
    attacker:SetArmor(attacker:Armor() + ARMOR_PER_KILL)
    attacker:SetAmmo(attacker:GetAmmoCount(attacker.AmmoType or "book_mana") + MANA_PER_KILL, attacker.AmmoType or "book_mana")

    attacker._BloodSpeedMult = attacker._BloodSpeedMult + SPEED_PER_KILL
    if SERVER and EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier then
        EQUIPMENT.SetExternalSpeedMultiplier(attacker, "book_souldust_rampage", attacker._BloodSpeedMult)
    else
        attacker:SetWalkSpeed(attacker._BloodBaseWalk * attacker._BloodSpeedMult)
        attacker:SetRunSpeed(attacker._BloodBaseRun * attacker._BloodSpeedMult)
    end

    UpdateHUDEffect(attacker)
end)


function SWEP:ApplyBookAbilityEffect(ply)
    if not SERVER or not IsValid(ply) then return end
    if ply:Health() <= HEALTH_COST then return end
    if ply._BloodMomentumActive then return end

    ply:SetHealth(ply:Health() - HEALTH_COST)
    ply:EmitSound(self.ReadSound, 75, 100)

    ply._BloodMomentumActive = true
    ply._BloodKills = 0
    ply._BloodMomentumEnd = CurTime() + BASE_DURATION

    ply._BloodBaseWalk = ply:GetWalkSpeed()
    ply._BloodBaseRun  = ply:GetRunSpeed()
    ply._BloodSpeedMult = 1

    ApplyBookEffect(
        ply,
        "blood_momentum",
        "Blood Momentum (0)",
        BASE_DURATION,
        Color(200, 40, 40)
    )

    local timerName = "BloodMomentumTimer_" .. ply:SteamID64()

    timer.Create(timerName, 0.25, 0, function()
        if not IsValid(ply) then
            timer.Remove(timerName)
            return
        end

        if CurTime() >= ply._BloodMomentumEnd then
            timer.Remove(timerName)

            local dmg = ply._BloodKills * DAMAGE_PER_KILL_END
            if dmg > 0 then
                local backlash = DamageInfo()
                backlash:SetDamage(dmg)
                backlash:SetAttacker(game.GetWorld())
                backlash:SetInflictor(game.GetWorld())
                backlash:SetDamageType(DMG_GENERIC)
                if LOTB_SetDamageType then
                    LOTB_SetDamageType(backlash, LOTB_DAMAGE_TYPES.MAGICAL)
                end
                ply:TakeDamageInfo(backlash)
            end

            if SERVER and EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier then
                EQUIPMENT.SetExternalSpeedMultiplier(ply, "book_souldust_rampage", nil)
                EQUIPMENT.SetExternalSpeedMultiplier(ply, "book_souldust_rampage_crash", 0.7)
            else
                ply:SetWalkSpeed(ply._BloodBaseWalk)
                ply:SetRunSpeed(ply._BloodBaseRun)
                ply:SetWalkSpeed(ply._BloodBaseWalk * 0.7)
                ply:SetRunSpeed(ply._BloodBaseRun * 0.7)
            end

            ApplyBookEffect(
                ply,
                "blood_crash",
                "Blood Crash",
                SLOW_DURATION_END,
                Color(120, 0, 0)
            )

            timer.Simple(SLOW_DURATION_END, function()
                if IsValid(ply) then
                    if SERVER and EQUIPMENT and EQUIPMENT.SetExternalSpeedMultiplier then
                        EQUIPMENT.SetExternalSpeedMultiplier(ply, "book_souldust_rampage_crash", nil)
                    else
                        ply:SetWalkSpeed(ply._BloodBaseWalk)
                        ply:SetRunSpeed(ply._BloodBaseRun)
                    end
                    RemoveBookEffect(ply, "blood_crash")
                end
            end)

            RemoveBookEffect(ply, "blood_momentum")
					ply:EmitSound("npc/zombie_poison/pz_die2.wav",100,85)

            ply._BloodMomentumActive = nil
            return
        end
    end)
end


function SWEP:PrimaryAttack()
    if not SERVER then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if ply._BloodMomentumActive then
        return
    end
if GetConVar("lotb_mana_system"):GetBool() == true then
    if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then return end
	 ply:RemoveAmmo(self.ManaCost, self.AmmoType)
end
		ply:EmitSound("npc/zombie_poison/pz_alert1.wav",100,85)

    self:ApplyBookAbilityEffect(ply)
end
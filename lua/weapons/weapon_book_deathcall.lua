AddCSLuaFile()


SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/breen.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-3, 0, 1), angle = Angle(90, 180, 0), size = Vector(0.07, 0.07, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(1.7, 0, 1), angle = Angle(63.396, 180, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(1.7, 0, 1), angle = Angle(63.396, 180, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(1.7, 0, 0), angle = Angle(0, 180, 0), size = Vector(0.04, 0.04, 0.02), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/breen.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-3, 0, 1), angle = Angle(90, 180, 0), size = Vector(0.07, 0.07, 0.07), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(1.7, 0, 1), angle = Angle(63.396, 180, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(1.7, 0, 1), angle = Angle(63.396, 180, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/hunter/tubes/tube1x1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(1.7, 0, 0), angle = Angle(0, 180, 0), size = Vector(0.04, 0.04, 0.02), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} }
}






SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Death's Wish"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to apply a Death's Mark on NPC/Player you are looking. Marked enemy take 150% damage. Mark lasts for 8 seconds or until victim's death. When mark disappears you receive 40% of damage that victim received. Cooldown - 8 seconds."

SWEP.SubCategory = "Combat"

SWEP.Primary.DefaultClip 	= 5
SWEP.AmmoType = "book_mana" 
SWEP.ManaCost = 5
SWEP.ReadSound = "npc/combine_gunship/ping_search.wav"
SWEP.Cooldown = 8.1


SWEP.NextUseTime = 0
local MARK_DURATION = 8
local DAMAGE_MULTIPLIER = 1.5
local REFLECT_DAMAGE = 0.4

if SERVER then
    util.AddNetworkString("MarkDoomSpawnSkull")
end


local function CreateSkullAbove(target)
    if not IsValid(target) then return end
    local skull = ents.Create("prop_dynamic")
    if not IsValid(skull) then return end

    skull:SetModel("models/Gibs/HGIBS.mdl") 
    skull:SetPos(target:GetPos() + Vector(0,0,90)) 
    skull:SetAngles(Angle(0,0,0))
    skull:SetNoDraw(false)
    skull:SetSolid(SOLID_NONE)
    skull:Spawn()
    skull:SetParent(target)
	skull:SetModelScale(3, 0)
	skull:SetColor(Color(255,0,0,255))
    skull:Fire("SetParentAttachmentMaintainOffset", "", 0)

    target.MarkSkull = skull
    skull.RotationAngle = 0

    timer.Create("SkullRotate_"..skull:EntIndex(), 0.01, 0, function()
        if not IsValid(skull) then
            timer.Remove("SkullRotate_"..skull:EntIndex())
            return
        end

        skull.RotationAngle = (skull.RotationAngle + 2) % 360
        local ang = skull:GetAngles()
        ang.y = skull.RotationAngle
        skull:SetAngles(ang)
    end)
end


local function ApplyDeathCallBacklash(ply, amount, attacker, inflictor)
    if not IsValid(ply) or not amount or amount <= 0 then return end

    local dmg = DamageInfo()
    dmg:SetDamage(amount)
    dmg:SetAttacker(IsValid(attacker) and attacker or game.GetWorld())
    dmg:SetInflictor(IsValid(inflictor) and inflictor or game.GetWorld())
    dmg:SetDamageType(DMG_GENERIC)
    if LOTB_SetDamageType then
        LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL)
    end

    ply:TakeDamageInfo(dmg)
end

local function ApplyMark(ply, target)
    if not IsValid(ply) or not IsValid(target) then return end
    if target.Marked then
        return
    end

    target.Marked = true
    target.MarkOwner = ply
    target.MarkedDamageTaken = 0
    target.MarkedDamageGiven = false

    CreateSkullAbove(target)

    hook.Add("EntityTakeDamage", "MarkedDoomDamage_"..target:EntIndex(), function(ent, dmginfo)
        if ent == target and target.Marked then
            local original = dmginfo:GetDamage()
            dmginfo:SetDamage(original * DAMAGE_MULTIPLIER)
            target.MarkedDamageTaken = target.MarkedDamageTaken + original
        end
    end)

    timer.Simple(MARK_DURATION, function()
        if not IsValid(target) then return end

        if not target.MarkedDamageGiven and IsValid(ply) then
            ApplyDeathCallBacklash(ply, target.MarkedDamageTaken * REFLECT_DAMAGE, target, target)
            target.MarkedDamageGiven = true
        end

        if IsValid(target.MarkSkull) then
            target.MarkSkull:Remove()
        end

        target.Marked = false
        target.MarkOwner = nil
        target.MarkedDamageTaken = nil
        target.MarkedDamageGiven = nil
		RemoveBookEffect(ply, "deathcall")
        hook.Remove("EntityTakeDamage", "MarkedDoomDamage_"..target:EntIndex())
    end)

 hook.Add("PlayerDeath", "MarkedDoomDeath_"..target:EntIndex(), function(victim)
    if victim ~= target then return end
    if not IsValid(ply) then return end
    if not target.MarkedDamageTaken or target.MarkedDamageGiven then return end

    ApplyDeathCallBacklash(ply, target.MarkedDamageTaken * REFLECT_DAMAGE, target, target)
    target.MarkedDamageGiven = true
	RemoveBookEffect(ply, "deathcall")
    if IsValid(target.MarkSkull) then
        target.MarkSkull:Remove()
    end
end)

hook.Add("OnNPCKilled", "MarkedDoomNPCDeath_"..target:EntIndex(), function(npc, attacker, inflictor)
    if npc ~= target then return end
    if not IsValid(ply) then return end
    if not target.MarkedDamageTaken or target.MarkedDamageGiven then return end

    ApplyDeathCallBacklash(ply, target.MarkedDamageTaken * REFLECT_DAMAGE, target, target)
    target.MarkedDamageGiven = true
	RemoveBookEffect(ply, "deathcall")
	
    if IsValid(target.MarkSkull) then
        target.MarkSkull:Remove()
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
    local trace = util.TraceLine({
        start = ply:GetShootPos(),
        endpos = ply:GetShootPos() + ply:GetAimVector() * 10000,
        filter = ply
    })

    local target = trace.Entity
    if not IsValid(target) or (not target:IsPlayer() and not target:IsNPC()) then
        ply:EmitSound("weapons/physcannon/physcannon_dryfire.wav", 100, 100)
        return
    end

    self.NextUseTime = CurTime() + self.Cooldown
	    if GetConVar("lotb_mana_system"):GetBool() == true then

    ply:RemoveAmmo(self.ManaCost, self.AmmoType)
	end
    ply:EmitSound(self.ReadSound, 75, 100)
	ApplyBookEffect(ply, "deathcall", "Mark of the Dead", 8, Color(180, 0, 0))
	ApplyBookEffect(ply, "deathcall1", "Mark of the Dead Cooldown", 8, Color(120, 0, 0))
				timer.Simple(8, function()
		RemoveBookEffect(ply, "deathcall1")
		end)
    ApplyMark(ply, target)
end
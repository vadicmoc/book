AddCSLuaFile()


SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/hunter/misc/cone2x05.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.5, 0, 1), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/spawn_effect2", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/hunter/misc/cone2x05.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.5, 0, 0.88), angle = Angle(0, 0, 0), size = Vector(0.045, 0.045, 0.045), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/hunter/misc/cone2x05.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.5, 0, 1.6), angle = Angle(0, 0, 0), size = Vector(0.025, 0.025, 0.025), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/stasisshield_sheet", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(7.365, 13.55649, -1.69), angle = Angle(103.396, 154.367, 59.506), size = Vector(0, 0, 0), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/hunter/misc/cone2x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.5, 0, 1), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/spawn_effect2", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/hunter/misc/cone2x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.5, 0, 0.88), angle = Angle(0, 0, 0), size = Vector(0.045, 0.045, 0.045), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/hunter/misc/cone2x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.5, 0, 1.6), angle = Angle(0, 0, 0), size = Vector(0.025, 0.025, 0.025), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/stasisshield_sheet", skin = 0, bodygroup = {} }
}





SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Vitality Dilution"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to transmute mana into healing. 1 mana = 8 hp, but only 10% of it is instant gain, other health is restored as Healing-over-Time effect which stacks and can be updated. Press RCM to heal another player. Provides stacks to them as well."

SWEP.SubCategory = "Support"

SWEP.Primary.DefaultClip 	= 1
SWEP.AmmoType = "book_mana" 
SWEP.ManaCost = 1

SWEP.TotalHeal   = 8
SWEP.InstantFrac = 0.125
SWEP.HoTDuration = 7

SWEP.ReadSound = "ambient/levels/citadel/portal_beam_shoot5.wav"

function SWEP:ApplyBookAbilityEffect(ply, target)
    if not SERVER or not IsValid(ply) or not IsValid(target) then return end
if GetConVar("lotb_mana_system"):GetBool() == true then
    if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then
        ply:EmitSound("buttons/button10.wav", 75, 120)
        return
    end

    ply:RemoveAmmo(self.ManaCost, self.AmmoType)
	end
    ply:EmitSound(self.ReadSound, 75, 100)

    local instant = self.TotalHeal * self.InstantFrac
    local hot     = self.TotalHeal - instant
    local perTick = hot / self.HoTDuration

    target:SetHealth(math.min(target:GetMaxHealth(), target:Health() + instant))

    target.BookVitalFlow = target.BookVitalFlow or { Stacks = {} }

    table.insert(target.BookVitalFlow.Stacks, {
        Heal = perTick,
        EndTime = CurTime() + self.HoTDuration
    })

    ApplyBookEffect(target, "vitalflow", "Vital Flow x" .. #target.BookVitalFlow.Stacks, self.HoTDuration, Color(120, 255, 120, 255))

    local timerName = "VitalFlow_" .. target:SteamID64()

    if not timer.Exists(timerName) then
        timer.Create(timerName, 1, 0, function()
            if not IsValid(target) or not target:Alive() then
                timer.Remove(timerName)
                target.BookVitalFlow = nil
                RemoveBookEffect(target, "vitalflow")
                return
            end

            local now = CurTime()
            local totalHeal = 0

            for i = #target.BookVitalFlow.Stacks, 1, -1 do
                local s = target.BookVitalFlow.Stacks[i]
                if now >= s.EndTime then
                    table.remove(target.BookVitalFlow.Stacks, i)
                else
                    totalHeal = totalHeal + s.Heal
                end
            end

            if totalHeal > 0 then
                target:SetHealth(math.min(target:GetMaxHealth(), target:Health() + totalHeal))
            end

            if #target.BookVitalFlow.Stacks == 0 then
                timer.Remove(timerName)
                target.BookVitalFlow = nil
                RemoveBookEffect(target, "vitalflow")
            end
        end)
    end
end

function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    self:ApplyBookAbilityEffect(ply, ply)
end

function SWEP:SecondaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    local tr = ply:GetEyeTrace()
    local target = tr.Entity

    if not IsValid(target) or not target:IsPlayer() then
        ply:EmitSound("buttons/button10.wav", 75, 120)
        return
    end

    self:ApplyBookAbilityEffect(ply, target)
end
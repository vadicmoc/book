
AddCSLuaFile()
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_combine/weaponstripper.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.25, -2, 1.2), angle = Angle(90, 90, 0), size = Vector(0.03, 0.03, 0.03), color = Color(38, 255, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/props_wasteland/light_spotlight02_lamp.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.25, -0.1, 1), angle = Angle(90, 90, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_combine/weaponstripper.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.25, -2, 1.2), angle = Angle(90, 90, 0), size = Vector(0.03, 0.03, 0.03), color = Color(38, 255, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/props_wasteland/light_spotlight02_lamp.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.25, -0.1, 1), angle = Angle(90, 90, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}








SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Mending Light"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Support"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Purpose = "Activate to cause a blinding light, that heals everyone around you for 20 health and blinds them for 0.75 seconds. This effects is also applied to you. Cooldown - 1.5 seconds."

SWEP.ManaCost = 3 
SWEP.Primary.DefaultClip = 3
if SERVER then
    
    util.AddNetworkString("FlashBook_Blind") 
end

local function DoFlash(ply)
    if not IsValid(ply) then return end

    local radius = 350
    local healAmount = 21
    local blindTime = 0.75

    local nearby = ents.FindInSphere(ply:GetPos(), radius)
    for _, ent in ipairs(nearby) do
        if ent:IsPlayer() then
            ent:SetHealth(math.min(ent:GetMaxHealth(), ent:Health() + healAmount))

            net.Start("FlashBook_Blind")
            net.WriteFloat(blindTime)
            net.Send(ent)
        end
    end


	 local effect = EffectData()
    effect:SetOrigin(ply:GetPos())
    effect:SetScale(20) 
    effect:SetMagnitude(20) 
	effect:SetFlags(0) 
    util.Effect("WaterSurfaceExplosion", effect, true, true)
end

function SWEP:PrimaryAttack()
    if CLIENT then return end
    local ply = self:GetOwner()

	if GetConVar("lotb_mana_system"):GetBool() == true then
    if ply:GetAmmoCount("book_mana") < 4 then
        ply:EmitSound("items/suitchargeno1.wav")
		
        return
    end
end
    if self.NextFlash and CurTime() < self.NextFlash then
        local remaining = math.ceil(self.NextFlash - CurTime())
        return
    end

	if GetConVar("lotb_mana_system"):GetBool() == true then
    ply:RemoveAmmo(4, "book_mana")
	end
		ApplyBookEffect(ply, "Flash", "Mending Light Flash", 0.75, Color(235,235,235,255))
	  ApplyBookEffect(ply, "FlashCd", "Mending Light Cooldown", 1.5, Color(220,220,220,255))
		ply:EmitSound("npc/roller/mine/rmine_explode_shock1.wav")
    DoFlash(ply)

    self.NextFlash = CurTime() + 1.5
    self:SetNextPrimaryFire(CurTime() + 1.5)

    timer.Simple(1.5, function()
        if IsValid(ply) then
      RemoveBookEffect(ply, "FlashCd")
        end
    end)
	timer.Simple(0.75, function()
        if IsValid(ply) then
	  RemoveBookEffect(ply, "Flash")
        end
    end)
end


function SWEP:SecondaryAttack() end

if CLIENT then
    net.Receive("FlashBook_Blind", function()
        local time = net.ReadFloat()
        local startTime = CurTime()

        hook.Add("HUDPaint", "FlashBook_BlindEffect", function()
            local elapsed = CurTime() - startTime
            local progress = math.Clamp(1 - (elapsed / time), 0, 1)

         
          DrawBloom(-progress * 0.01, 0.8, 4, 4, 0.5, 0, 255 * progress * 0.3, 255 * progress * 0.3, 255 * progress * 0.3)
        end)

        timer.Simple(time, function()
            hook.Remove("HUDPaint", "FlashBook_BlindEffect")
        end)
    end)
end
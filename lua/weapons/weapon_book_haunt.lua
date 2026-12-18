if SERVER then
    AddCSLuaFile()
    include("weapon_book_base.lua")
end

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false


SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.284, -0.013, 0.875), angle = Angle(15.849, -135.849, -47.547), size = Vector(0.4, 0.4, 0.4), color = Color(165, 153, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name66722"] = { type = "Model", model = "models/props_phx/construct/metal_angle360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.232, -0.027, 0.556), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(128, 134, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/player/player_chrome1", skin = 0, bodygroup = {} },
	["element_name6672266"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666", pos = Vector(1.287, 1.309, 0.631), size = { x = 1, y = 1 }, color = Color(186, 187, 235, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false}
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.284, -0.013, 0.875), angle = Angle(15.849, -135.849, -47.547), size = Vector(0.4, 0.4, 0.4), color = Color(165, 153, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name66722"] = { type = "Model", model = "models/props_phx/construct/metal_angle360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.232, -0.027, 0.556), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(128, 134, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/player/player_chrome1", skin = 0, bodygroup = {} },
	["element_name6672266"] = { type = "Sprite", sprite = "effects/blueflare1", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666", pos = Vector(1.287, 1.309, 0.631), size = { x = 1, y = 1 }, color = Color(186, 187, 235, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false}
}








SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Haunting Soul"
SWEP.Purpose = "Send a haunting soul to the most far player(LMB) or NPC(RMB). Souls slowly flies towards the target. When soul reaches the target it explodes, granting the owner health and armor and freezing the target for a brief moment. You can send multiple souls."
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.SubCategory = "Support"

SWEP.AmmoType = "book_mana"
SWEP.Primary.DefaultClip = 6
SWEP.ManaCost = 6

SWEP.Cooldown = 10


function SWEP:FindFarthestTarget(isNPC)
    local owner = self:GetOwner()
    local farthest = nil
    local maxDist = 0

    for _, ent in ipairs(ents.GetAll()) do
        if not IsValid(ent) or ent == owner then continue end

        if isNPC then
            if not ent:IsNPC() then continue end
        else
            if not ent:IsPlayer() then continue end
        end

        local dist = owner:GetPos():DistToSqr(ent:GetPos())

        if dist > maxDist then
            maxDist = dist
            farthest = ent
        end
    end

    return farthest
end

function SWEP:PrimaryAttack()
    if self:GetNextPrimaryFire() > CurTime() then return end

    local ply = self:GetOwner()

    local target = nil
    if SERVER then
        target = self:FindFarthestTarget(false)
    end

    if not IsValid(target) then return end

    if GetConVar("lotb_mana_system"):GetBool() then
        if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then
            ply:EmitSound("buttons/button10.wav")
            return
        end
    end

    if SERVER then
        local skull = ents.Create("sent_soul_skull")
        skull:SetPos(ply:GetShootPos())
        skull:SetOwner(ply)
        skull.Target = target
        skull:Spawn()
    end

    if GetConVar("lotb_mana_system"):GetBool() then
        ply:RemoveAmmo(self.ManaCost, self.AmmoType)
    end

    self:SetNextPrimaryFire(CurTime() + self.Cooldown)

    ApplyBookEffect(ply, "haunt1", "Haunting Soul:  Player Cooldown", 10, Color(100,100,255,255))
    timer.Simple(10,function()
        if IsValid(ply) then
            RemoveBookEffect(ply,"haunt1")
        end
    end)

    ply:EmitSound("npc/combine_gunship/gunship_ping_search.wav")
end

function SWEP:SecondaryAttack()
    if self:GetNextSecondaryFire() > CurTime() then return end

    local ply = self:GetOwner()

    local target = nil
    if SERVER then
        target = self:FindFarthestTarget(true)
    end

    if not IsValid(target) then return end

    if GetConVar("lotb_mana_system"):GetBool() then
        if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then
            ply:EmitSound("buttons/button10.wav")
            return
        end
    end

    if SERVER then
        local skull = ents.Create("sent_soul_skull")
        skull:SetPos(ply:GetShootPos())
        skull:SetOwner(ply)
        skull.Target = target
        skull:Spawn()
    end

    if GetConVar("lotb_mana_system"):GetBool() then
        ply:RemoveAmmo(self.ManaCost, self.AmmoType)
    end

    self:SetNextSecondaryFire(CurTime() + self.Cooldown)

    ApplyBookEffect(ply, "haunt2", "Haunting Soul: NPC Cooldown", 10, Color(100,100,255,255))
    timer.Simple(10,function()
        if IsValid(ply) then
            RemoveBookEffect(ply,"haunt2")
        end
    end)

    ply:EmitSound("npc/combine_gunship/gunship_ping_search.wav")
end
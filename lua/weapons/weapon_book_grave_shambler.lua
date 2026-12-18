AddCSLuaFile()

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_c17/gravestone_cross001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 1), angle = Angle(-90, 0, 0), size = Vector(0.03, 0.03, 0.03), color = Color(126, 255, 124, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name77"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666", pos = Vector(0, 0, 1.5), angle = Angle(90, 49.811, -45), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/frostedglass_01a", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(6.519, 12.56, -4.573), angle = Angle(129.52499, 161.151, 50.296), size = Vector(0, 0, 0), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(105, 125, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_c17/gravestone_cross001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 1), angle = Angle(-90, 0, 0), size = Vector(0.03, 0.03, 0.03), color = Color(126, 255, 124, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name77"] = { type = "Model", model = "models/props_junk/sawblade001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666", pos = Vector(0, 0, 1.5), angle = Angle(90, 49.811, -45), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/frostedglass_01a", skin = 0, bodygroup = {} }
}







SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Grave Shambeling"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to create a tombstone at your position, linked to your soul. After taking lethal damage it saves you and teleports to it's location, breaking in process. Also it consumes all of your mana upon procing. You can right click while holding this book to teleport to your gravestone for the price of your entire mana."
SWEP.SubCategory = "Support"

SWEP.UseCooldown = 55     
SWEP.EffectDuration = 50    
SWEP.ManaCost = 5          
SWEP.Primary.DefaultClip = 5

function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
	if not SERVER then return end
    ply.NextBookUse = ply.NextBookUse or 0
    if CurTime() < ply.NextBookUse then
        
        return
    end

    local ammoCount = ply:GetAmmoCount("book_mana")
	    if GetConVar("lotb_mana_system"):GetBool() == true then

    if ammoCount < self.ManaCost then
       
        return
    end

    ply:RemoveAmmo(self.ManaCost, "book_mana")
	end
    ply.NextBookUse = CurTime() + self.UseCooldown

    timer.Simple(self.UseCooldown, function()
        if IsValid(ply) then
            
			ply:EmitSound("npc/zombie/zombie_pain6.wav", 75, 75)
			
			RemoveBookEffect(ply, "tombcd")
        end
    end)
	ply:SetNWBool("GraveActive", true)
    local tombPos = ply:GetPos() + Vector(0,0,80)
    local tomb = ents.Create("prop_dynamic")
    if IsValid(tomb) then
        tomb:SetModel("models/props_c17/gravestone_cross001a.mdl")
        tomb:SetPos(tombPos)
        tomb:SetAngles(Angle(0,0,0))
        tomb:Spawn()
        tomb:SetSolid(SOLID_NONE)
        tomb:SetRenderMode(RENDERMODE_TRANSALPHA)
        tomb:SetColor(Color(100,200,100,180))
		tomb:SetRenderFX(4)
		ApplyBookEffect(ply, "tomb", "Tomb Link", 50, Color(100,200,100,255))
		ApplyBookEffect(ply, "tombcd", "Tomb Cooldown", 55, Color(100,140,100,255))
		ply:EmitSound("npc/zombie/zombie_die2.wav", 75, 75)	
		ply.ActiveBookEffects = ply.ActiveBookEffects or {}
ply.PhantomTombEntity = tomb

ply.ActiveBookEffects["tomb"] = {
    name = "Tomb Link",
    endTime = CurTime() + self.EffectDuration,
    duration = self.EffectDuration,
    color = Color(100,200,100,255)
}
    end


ply.PhantomTombHookID = "PhantomTomb_Protect_" .. ply:EntIndex()
local hookID = ply.PhantomTombHookID

local function PreventDeath(victim, dmginfo)
    if victim ~= ply then return end
    if not IsValid(ply.PhantomTombEntity) then return end

    local newHealth = victim:Health() - dmginfo:GetDamage()
    if newHealth > 0 then return end

    dmginfo:SetDamage(0)
    victim:SetHealth(1)

    local tomb = ply.PhantomTombEntity
    local pos = tomb:GetPos() + Vector(0,0,10)

    timer.Simple(0, function()
        if not IsValid(victim) then return end
        victim:SetPos(pos)
        victim:SetLocalVelocity(Vector(0,0,0))
    end)

    tomb:Remove()
    ply.PhantomTombEntity = nil
		ply:SetNWBool("GraveActive", false)

    RemoveBookEffect(ply, "tomb")
	    if GetConVar("lotb_mana_system"):GetBool() == true then

    victim:RemoveAmmo(victim:GetAmmoCount("book_mana"), "book_mana")
	end
    ply:EmitSound("npc/waste_scanner/grenade_fire.wav", 75, 75)

    if ply.PhantomTombHookID then
    hook.Remove("EntityTakeDamage", ply.PhantomTombHookID)
    ply.PhantomTombHookID = nil
end
    timer.Remove("tombdecay_" .. ply:EntIndex())
end

hook.Add("EntityTakeDamage", hookID, PreventDeath)

   timer.Create("tombdecay_" .. ply:EntIndex(), self.EffectDuration, 1, function()
    if IsValid(ply.PhantomTombEntity) then
        ply.PhantomTombEntity:Remove()
			ply:SetNWBool("GraveActive", false)

    end

    ply.PhantomTombEntity = nil
    RemoveBookEffect(ply, "tomb")
    if ply.PhantomTombHookID then
    hook.Remove("EntityTakeDamage", ply.PhantomTombHookID)
    ply.PhantomTombHookID = nil
		ply:SetNWBool("GraveActive", false)

end

    if IsValid(ply) then
        ply:EmitSound("npc/barnacle/barnacle_tongue_pull3.wav", 75, 75)
    end
end)
end

function SWEP:SecondaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if not SERVER then return end

if not IsValid(ply.PhantomTombEntity) then
    ply:EmitSound("buttons/button10.wav", 75, 75)
    return
end

local tomb = ply.PhantomTombEntity
local pos = tomb:GetPos() + Vector(0,0,10)
    if GetConVar("lotb_mana_system"):GetBool() == true then

ply:RemoveAmmo(ply:GetAmmoCount("book_mana"), "book_mana")
end
	ply:SetNWBool("GraveActive", false)

timer.Simple(0, function()
    if IsValid(ply) then
        ply:SetPos(pos)
        ply:SetLocalVelocity(Vector(0,0,0))
    end
end)

tomb:Remove()
ply.PhantomTombEntity = nil

RemoveBookEffect(ply, "tomb")
timer.Remove("tombdecay_" .. ply:EntIndex())
if ply.PhantomTombHookID then
    hook.Remove("EntityTakeDamage", ply.PhantomTombHookID)
    ply.PhantomTombHookID = nil
end

ply:EmitSound("npc/waste_scanner/grenade_fire.wav", 75, 75)
end


if CLIENT then

    local graveModel = "models/hunter/blocks/cube025x125x025.mdl"

    hook.Add("PostPlayerDraw", "DrawGraveAbovePlayer", function(ply)

        if not ply:GetNWBool("GraveActive", false) then return end
        if not IsValid(ply) then return end

        local pos = ply:GetPos() + Vector(0, 0, 90)

        local ang = Angle(0, CurTime() * 120 % 360, 0)

        cam.Start3D2D(pos, ang, 0.4)

            render.SetColorMaterial()
            render.DrawBox(
                Vector(0,0,0),
                Angle(0,0,0),
                Vector(-1, -1, -20),
                Vector(1, 1, 20),
                Color(60,225,100)
            )

            render.DrawBox(
                Vector(0,0,10),
                Angle(0,0,0),
                Vector(-10, -1, -1),
                Vector(10, 1, 1),
                Color(60,225,100)
            )

        cam.End3D2D()

    end)

end
if SERVER then AddCSLuaFile() end

SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Chain Frost"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Combat"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose = "Launch a homing frost projectile that chains between enemies."
SWEP.Instructions = "LMB - Launch Chain Frost at the aimed enemy."

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.HoldType = "slam"
SWEP.HoldType = "slam"
SWEP.ViewModelFOV = 65
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(25.868, -21.557, 0) },
	["ValveBiped.Bip01_L_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-25.868, -25.868, -40.958) },
	["ValveBiped.Bip01_L_Finger11"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 51.737, 0) },
	["ValveBiped.Bip01_L_Finger12"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -38.802, 0) },
	["ValveBiped.Bip01_L_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-19.401, 10.778, -19.401) },
	["ValveBiped.Bip01_L_Finger21"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 60.359, 0) },
	["ValveBiped.Bip01_L_Finger22"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 10.778, 0) },
	["ValveBiped.Bip01_L_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-10.778, 23.713, 0) },
	["ValveBiped.Bip01_L_Finger31"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 58.204, 0) },
	["ValveBiped.Bip01_L_Finger32"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 12.934, 0) },
	["ValveBiped.Bip01_L_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 30.18, 0) },
	["ValveBiped.Bip01_L_Finger41"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 101.317, 0) },
	["ValveBiped.Bip01_L_Finger42"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 6.467, 0) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 2.156, -8.623) },
	["ValveBiped.Bip01_R_Finger01"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(28.024, -25.868, 0) },
	["ValveBiped.Bip01_R_Finger02"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-21.557, 47.425, 0) },
	["ValveBiped.Bip01_R_Finger11"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 8.623, 0) },
	["ValveBiped.Bip01_R_Finger12"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 12.934, 0) },
	["ValveBiped.Bip01_R_Finger21"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 21.557, 0) },
	["ValveBiped.Bip01_R_Finger22"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 19.401, 0) },
	["ValveBiped.Bip01_R_Finger32"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 45.269, 0) },
	["ValveBiped.Bip01_R_Finger41"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 51.737, 0) },
	["ValveBiped.Bip01_R_Finger42"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 45.269, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0.04, 0, 0.04)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["51element_name515"] = { type = "Model", model = "models/hunter/triangles/05x05mirrored.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name515", pos = Vector(-1.049, 0.016, 0.518), angle = Angle(0, 0, 0), size = Vector(0.075, 0.075, 0.075), color = Color(0, 255, 245, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} },
	["51element_name515+"] = { type = "Model", model = "models/hunter/triangles/05x05mirrored.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name515", pos = Vector(0.7, 0.016, 0.518), angle = Angle(0, 180, 0), size = Vector(0.075, 0.075, 0.075), color = Color(0, 255, 245, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} },
	["51element_name515515"] = { type = "Model", model = "models/props_lab/tpplug.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name515", pos = Vector(-0.248, -0.072, 0.37), angle = Angle(90, 0, 0), size = Vector(0.25, 0.1, 0.1), color = Color(254, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name515"] = { type = "Model", model = "models/props_phx/construct/glass/glass_dome360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(145, 255, 250, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} },
	["element_name515+"] = { type = "Model", model = "models/props_phx/construct/glass/glass_dome360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.03, 0.03, 0.03), color = Color(145, 254, 250, 252), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props/cs_assault/moneywrap", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["51element_name515"] = { type = "Model", model = "models/hunter/triangles/05x05mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name515", pos = Vector(-1.049, 0.016, 0.518), angle = Angle(0, 0, 0), size = Vector(0.075, 0.075, 0.075), color = Color(0, 255, 245, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} },
	["51element_name515+"] = { type = "Model", model = "models/hunter/triangles/05x05mirrored.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name515", pos = Vector(0.7, 0.016, 0.518), angle = Angle(0, 180, 0), size = Vector(0.075, 0.075, 0.075), color = Color(0, 255, 245, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/debug/debugwhite", skin = 0, bodygroup = {} },
	["51element_name515515"] = { type = "Model", model = "models/props_lab/tpplug.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name515", pos = Vector(-0.248, -0.072, 0.37), angle = Angle(90, 0, 0), size = Vector(0.25, 0.1, 0.1), color = Color(254, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/com_shield001a", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.806, 2.184, -1.291), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name515"] = { type = "Model", model = "models/props_phx/construct/glass/glass_dome360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(145, 255, 250, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} },
	["element_name515+"] = { type = "Model", model = "models/props_phx/construct/glass/glass_dome360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.03, 0.03, 0.03), color = Color(145, 254, 250, 252), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props/cs_assault/moneywrap", skin = 0, bodygroup = {} }
}


SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true

SWEP.ManaCost = 12
SWEP.Primary.DefaultClip = 12
SWEP.Cooldown = 12
SWEP.ChainRadius = 450
SWEP.ChainSpeed = 300
SWEP.ChainDamage = 24
SWEP.DamagePerBounce = 12
SWEP.NovaDamage = 40
SWEP.OrbitDuration = 1.5

if SERVER then
    function SWEP:PrimaryAttack()
        local owner = self:GetOwner()
        if not IsValid(owner) or not owner:IsPlayer() or not owner:Alive() or owner.GhostActive then return end
        if CurTime() < (owner.ChainFrostNextUse or 0) then return end

        if owner:GetAmmoCount("book_mana") < self.ManaCost then
            owner:EmitSound("buttons/button10.wav", 70, 90)
            self:SetNextPrimaryFire(CurTime() + 0.2)
            return
        end

        local trace = owner:GetEyeTrace()
        local target = trace.Entity
        if not IsValid(target) or target == owner then return end
        if not (target:IsPlayer() or target:IsNPC() or target.CreepClass ~= nil) then return end
        if target:IsPlayer() and not target:Alive() then return end
        if (target:IsNPC() or target.CreepClass ~= nil) and target:Health() <= 0 then return end

        if engine.ActiveGamemode() == "dota" then
            if target:IsPlayer() and owner:Team() ~= 0 and target:Team() == owner:Team() then return end
            if target.CreepClass ~= nil then
                local team = tonumber(target.TeamIdAssign) or 0
                if team ~= 0 and team == owner:Team() then return end
            end
        elseif target:IsPlayer() and engine.ActiveGamemode() ~= "sandbox"
            and owner:Team() ~= 0 and target:Team() == owner:Team() then
            return
        end

        local projectile = ents.Create("ent_book_chain_frost")
        if not IsValid(projectile) then return end
        projectile:SetPos(owner:GetShootPos() + owner:GetAimVector() * 24)
        projectile:SetOwner(owner)
        projectile.ChainOwner = owner
        projectile.ChainWeapon = self
        projectile.ChainTarget = target
        projectile.ChainRadius = self.ChainRadius
        projectile.ChainSpeed = self.ChainSpeed
        projectile.ChainDamage = self.ChainDamage
        projectile.DamagePerBounce = self.DamagePerBounce
        projectile.NovaDamage = self.NovaDamage
        projectile.OrbitDuration = self.OrbitDuration
        projectile:Spawn()
        projectile:Activate()

        owner:RemoveAmmo(self.ManaCost, "book_mana")
        owner.ChainFrostNextUse = CurTime() + self.Cooldown
        self:SetNextPrimaryFire(CurTime() + self.Cooldown)
        ApplyBookEffect(owner, "chain_frost_cooldown", "Chain Frost Cooldown", self.Cooldown, Color(110, 200, 255))
        timer.Simple(self.Cooldown, function()
            if IsValid(owner) then
                RemoveBookEffect(owner, "chain_frost_cooldown")
            end
        end)
       -- owner:EmitSound("ambient/levels/citadel/portal_beam_shoot5.wav", 75, 110)
    end
else
    function SWEP:PrimaryAttack()
        self:SetNextPrimaryFire(CurTime() + self.Cooldown)
    end
end

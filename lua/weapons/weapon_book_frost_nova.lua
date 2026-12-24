if SERVER then
    AddCSLuaFile()
end

SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Frost Nova"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Combat"
SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Purpose = "Create a floating ice orb that damages and pulls nearby enemies."
SWEP.Instructions = "LMB - Create a Frost Nova at the aimed point."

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
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name515"] = { type = "Model", model = "models/props_phx/construct/glass/glass_dome360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(145, 255, 250, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} },
	["element_name515+"] = { type = "Model", model = "models/props_phx/construct/glass/glass_dome360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.03, 0.03, 0.03), color = Color(145, 254, 250, 252), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_assault/moneywrap", skin = 0, bodygroup = {} },
	["element_name515++"] = { type = "Model", model = "models/props_phx/construct/glass/glass_dome360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.045, 0.045, 0.045), color = Color(145, 254, 250, 111), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/player/player_chrome1", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.59, 2.523, -0.952), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name515"] = { type = "Model", model = "models/props_phx/construct/glass/glass_dome360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(145, 255, 250, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} },
	["element_name515+"] = { type = "Model", model = "models/props_phx/construct/glass/glass_dome360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.03, 0.03, 0.03), color = Color(145, 254, 250, 252), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_assault/moneywrap", skin = 0, bodygroup = {} },
	["element_name515++"] = { type = "Model", model = "models/props_phx/construct/glass/glass_dome360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.045, 0.045, 0.045), color = Color(145, 254, 250, 111), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/player/player_chrome1", skin = 0, bodygroup = {} }
}



SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true

SWEP.NovaRadius = 800
SWEP.NovaDamage = 12
SWEP.NovaInterval = 1.25
SWEP.NovaDuration = 15
SWEP.NovaHealth = 200
SWEP.NovaPullForce = 360
SWEP.NovaBreakRadius = 150
SWEP.NovaBreakForce = 650

SWEP.Cooldown = 15
SWEP.ManaCost = 12
SWEP.Primary.DefaultClip = 12

if SERVER then
    local function SpawnFrostNova(owner, weapon, position)
        local nova = ents.Create("ice_frost_nova")
        if not IsValid(nova) then return false end

        nova:SetPos(position)
        nova:SetOwner(owner)
        nova.NovaOwner = owner
        nova.NovaWeapon = weapon
        nova.NovaRadius = weapon.NovaRadius or 800
        nova.NovaDamage = weapon.NovaDamage or 12
        nova.NovaInterval = weapon.NovaInterval or 1.25
        nova.NovaDuration = weapon.NovaDuration or 15
        nova.NovaHealth = weapon.NovaHealth or 200
        nova.NovaPullForce = weapon.NovaPullForce or 180
        nova.NovaBreakRadius = weapon.NovaBreakRadius or 150
        nova.NovaBreakForce = weapon.NovaBreakForce or 650
        nova:Spawn()
        nova:Activate()
     --   nova:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 80, 65)

        return true
    end

    function SWEP:PrimaryAttack()
        local owner = self:GetOwner()
        if not IsValid(owner) or not owner:IsPlayer() or not owner:Alive() or owner.GhostActive then return end
        if CurTime() < (owner.FrostNovaNextUse or 0) then return end

        if owner:GetAmmoCount("book_mana") < 12 then
            owner:EmitSound("buttons/button10.wav", 70, 90)
            self:SetNextPrimaryFire(CurTime() + 0.2)
            return
        end

        local trace = owner:GetEyeTrace()
        if not trace.Hit or trace.HitSky then return end

        local position = trace.HitPos + trace.HitNormal * 28
        if not SpawnFrostNova(owner, self, position) then return end

        owner:RemoveAmmo(12, "book_mana")
        owner.FrostNovaNextUse = CurTime() + 15
        self:SetNextPrimaryFire(CurTime() + 15)
        ApplyBookEffect(owner, "frost_nova_duration", "Frost Nova", self.NovaDuration, Color(110, 200, 255))
      --  owner:EmitSound("ambient/levels/citadel/portal_beam_shoot5.wav", 75, 70)
    end
else
    function SWEP:PrimaryAttack()
        self:SetNextPrimaryFire(CurTime() + 15)
    end
end

if SERVER then
    AddCSLuaFile()
    include("weapon_book_base.lua")
	util.AddNetworkString("ChainPointsSync")
end

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false


SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name11111"] = { type = "Model", model = "models/props_phx/construct/metal_angle360.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.375, 0.014, 0.531), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(70, 70, 70, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/player/player_chrome1", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.442, 0.069, 0.495), angle = Angle(165.283, 180, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 254, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/effects/portalrift_sheet", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0.442, 0.069, 0.495), angle = Angle(-6.792, 180, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 254, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/effects/portalrift_sheet", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name11111"] = { type = "Model", model = "models/props_phx/construct/metal_angle360.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.375, 0.014, 0.531), angle = Angle(0, 0, 0), size = Vector(0.04, 0.04, 0.04), color = Color(70, 70, 70, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/player/player_chrome1", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.442, 0.069, 0.495), angle = Angle(165.283, 180, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 254, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/effects/portalrift_sheet", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0.442, 0.069, 0.495), angle = Angle(-6.792, 180, 0), size = Vector(0.25, 0.25, 0.25), color = Color(255, 255, 254, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/effects/portalrift_sheet", skin = 0, bodygroup = {} }
}









SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Black Hole"
SWEP.Purpose = "Summon a dying star that flies forward for a second. After charging up star detonates and turns into a black hole that sucks everything in a medium radius. After some time it will explode once again, pushing everything outside and dealing damage, based on sucked objects amount."
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.SubCategory = "Combat"

SWEP.AmmoType = "book_mana"
SWEP.Primary.DefaultClip = 16
SWEP.Cooldown = 25
SWEP.ManaCost = 16
function SWEP:PrimaryAttack()
    if self:GetNextPrimaryFire() > CurTime() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if self.IsCastingBlackHole then return end

    if GetConVar("lotb_mana_system"):GetBool() then
        if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then
            ply:EmitSound("buttons/button10.wav")
            return
        end
    end

    self:SetNextPrimaryFire(CurTime() + self.Cooldown)

    self.IsCastingBlackHole = true

    -- Замораживаем игрока
    ply:SetMoveType(MOVETYPE_NONE)

    -- Эффект подготовки
    ApplyBookEffect(ply, "bhc", "Black Hole Charging", 1.5, Color(88,88,88,255))

    -- Звук подготовки
	   ply:EmitSound("phx/epicmetal_hard3.wav", 100, 10)

    -- Тряска экрана во время каста
    if SERVER then
        util.ScreenShake(
            ply:GetPos(),
            8,      -- amplitude
            8,      -- frequency
            1.5,    -- duration
            500     -- radius
        )
    end

    timer.Simple(1.5, function()
        if not IsValid(self) then return end
        if not IsValid(ply) then return end
		if not ply:Alive() then return end
        self.IsCastingBlackHole = false

        -- Размораживаем
      ply:SetMoveType(MOVETYPE_WALK)
	    ply:EmitSound("ambient/levels/labs/teleport_mechanism_windup5.wav", 90, 80)

        -- Если игрок умер/сменил оружие
        if ply:GetActiveWeapon() ~= self then return end

        -- Тратим ману только после успешного каста
        if GetConVar("lotb_mana_system"):GetBool() then
            ply:RemoveAmmo(self.ManaCost, self.AmmoType)
        end

        if SERVER then
            local ent = ents.Create("ent_black_hole_core")
            if not IsValid(ent) then return end

            ent:SetPos(ply:GetShootPos() + ply:GetAimVector() * 50)
            ent:SetAngles(ply:EyeAngles())
            ent.Owner = ply
            ent:Spawn()

            local phys = ent:GetPhysicsObject()

            if IsValid(phys) then
                phys:SetVelocity(ply:GetAimVector() * 300)
            end

            -- Сильная тряска в момент запуска
            util.ScreenShake(
                ent:GetPos(),
                20,
                20,
                1,
                1200
            )
        end

        RemoveBookEffect(ply, "bhc")

        ApplyBookEffect(
            ply,
            "bhd",
            "Black Hole Detonation",
            10.5,
            Color(44,44,44,255)
        )

        timer.Simple(10.5, function()
            if IsValid(ply) then
                ApplyBookEffect(
                    ply,
                    "bh",
                    "Black Hole Cooldown",
                    10,
                    Color(22,22,22,255)
                )

                RemoveBookEffect(ply, "bhd")
            end
        end)

        timer.Simple(20, function()
            if IsValid(ply) then
                RemoveBookEffect(ply, "bh")
            end
        end)
    end)
end
function SWEP:Think()

    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if self.IsCastingBlackHole == true then 

						                        ply:ViewPunch(Angle(math.Rand(-2,2), math.Rand(-2,2), math.Rand(-2,2)))

	end



end
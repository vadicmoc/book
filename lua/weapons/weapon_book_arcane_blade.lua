AddCSLuaFile()

SWEP.ViewModelBoneMods = {}
SWEP.SCKMaterials = {}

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

SWEP.IronSightsPos = Vector(0, 0, 0.04)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name515"] = { type = "Model", model = "models/props_c17/gravestone001a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666", pos = Vector(0, 0, -3.019), angle = Angle(0, 0, 180), size = Vector(0.1, 0.04, 0.06), color = Color(248, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} },
	["element_name5156"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name666", pos = Vector(-0.117, -0.491, -0.658), angle = Angle(0, 0, 70.189), size = Vector(0.3, 0.3, 0.3), color = Color(232, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_c17/canister01a.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-2.013, 0, 0.5), angle = Angle(90, -15.849, 0), size = Vector(0.1, 0.1, 0.05), color = Color(223, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.837, 3.989, -3.446), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.75, 0.75, 0.75), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name515"] = { type = "Model", model = "models/props_c17/gravestone001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666", pos = Vector(0, 0, -3.019), angle = Angle(0, 0, 180), size = Vector(0.1, 0.04, 0.06), color = Color(248, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} },
	["element_name5156"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name666", pos = Vector(-0.117, -0.491, -0.658), angle = Angle(0, 0, 70.189), size = Vector(0.3, 0.3, 0.3), color = Color(232, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = true, nocull = false, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} },
	["element_name666"] = { type = "Model", model = "models/props_c17/canister01a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-2.013, 0, 0.5), angle = Angle(90, -15.849, 0), size = Vector(0.1, 0.1, 0.05), color = Color(223, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props/cs_office/clouds", skin = 0, bodygroup = {} }
}

SWEP.Base = "weapon_book_base"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Combat"
SWEP.PrintName = "Book of Arcane Blade"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose = "Summons a temporary arcane blade for 1 minute. Costs 8 mana."

SWEP.Primary.DefaultClip = 8
SWEP.ManaCost       = 8
SWEP.SwordDuration  = 60
SWEP.SwordClass     = "weapon_book_arcane_sword"

-- =========================================================
-- HUD-эффект «меч существует»
-- =========================================================
local EFFECT_ID    = "arcane_blade_sword"
local EFFECT_NAME  = "Arcane Blade"
local EFFECT_COLOR = Color(223, 0, 255)

-- =========================================================
-- Initialize
-- =========================================================
function SWEP:Initialize()
    self.NextPrimaryUse = 0
    if CLIENT then
        self.VElements = table.FullCopy(self.VElements)
        self.WElements = table.FullCopy(self.WElements)
        self.ViewModelBoneMods = table.FullCopy(self.ViewModelBoneMods)
        self:CreateModels(self.VElements)
        self:CreateModels(self.WElements)

        if IsValid(self:GetOwner()) and not self.Owner:IsNPC() then
            local vm = self:GetOwner():GetViewModel()
            if IsValid(vm) then
                self:ResetBonePositions(vm)
                if self.ShowViewModel == nil or self.ShowViewModel then
                    vm:SetColor(Color(255, 255, 255, 255))
                else
                    vm:SetColor(Color(255, 255, 255, 1))
                    vm:SetMaterial("debug/debugtranslucentvertexcolor")
                end
            end
        end
    end
end

-- =========================================================
-- Think: только на сервере
-- =========================================================
function SWEP:Think()
    if CLIENT then return end

    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if not ply:Alive() then return end
    if self._busy then return end

    if CurTime() < (self.NextPrimaryUse or 0) then return end

    -- Проверка маны (если система включена)
    if GetConVar("lotb_mana_system"):GetBool() then
        if ply:GetAmmoCount("book_mana") < self.ManaCost then return end
    end

    if not ply:KeyPressed(IN_ATTACK) then return end

    self._busy = true
    self:SummonBlade(ply)
    self._busy = nil
end

-- =========================================================
-- Призыв меча
-- =========================================================
function SWEP:SummonBlade(ply)
    if not IsValid(ply) then return end

    local cv = GetConVar("lotb_mana_system")
    local manaOn = cv and cv:GetBool()

    if manaOn then
        if ply:GetAmmoCount("book_mana") < self.ManaCost then return end
        ply:RemoveAmmo(self.ManaCost, "book_mana")
    end

    local sid = ply:SteamID64()
    local timerName = "BookDota_ArcaneSword_" .. sid

    -- =====================================================
    -- HUD: показать эффект «меч существует»
    -- =====================================================
    local function ShowBladeEffect()
        if type(ApplyBookEffect) == "function" then
            ApplyBookEffect(ply, EFFECT_ID, EFFECT_NAME, self.SwordDuration, EFFECT_COLOR)
        end
    end

    -- =====================================================
    -- HUD: убрать эффект
    -- =====================================================
    local function HideBladeEffect()
        if IsValid(ply) and type(RemoveBookEffect) == "function" then
            RemoveBookEffect(ply, EFFECT_ID)
        end
    end

    -- =====================================================
    -- Таймер истечения меча
    -- =====================================================
    local function StartExpireTimer()
        timer.Remove(timerName)
        timer.Create(timerName, self.SwordDuration, 1, function()
            if not IsValid(ply) then return end
            local sw = ply:GetWeapon(self.SwordClass)
            if IsValid(sw) then
                if ply:GetActiveWeapon() == sw then
                    ply:SelectWeapon("weapon_book_arcane_blade")
                end
                ply:StripWeapon(self.SwordClass)
                ply:ChatPrint("Your Arcane Blade has faded.")
            end

            -- HUD: снять эффект при истечении
            HideBladeEffect()
        end)
    end

    -- =====================================================
    -- Меч уже есть — продлеваем
    -- =====================================================
    local existing = ply:GetWeapon(self.SwordClass)
    if IsValid(existing) then
        existing.ExpireTime = CurTime() + self.SwordDuration
        StartExpireTimer()

        -- HUD: обновить длительность
        ShowBladeEffect()

        ply:SelectWeapon(self.SwordClass)
        ply:EmitSound("ambient/energy/zap" .. math.random(5, 9) .. ".wav", 75, 100)
        return
    end

    -- =====================================================
    -- Создаём меч
    -- =====================================================
    ply:Give(self.SwordClass)
    local sword = ply:GetWeapon(self.SwordClass)
    if not IsValid(sword) then
        ply:ChatPrint("Failed to give sword.")
        return
    end

    sword.ExpireTime = CurTime() + self.SwordDuration
    sword.SourceBook = self
    ply:SelectWeapon(self.SwordClass)

    local pos = ply:GetPos() + Vector(0, 0, 40)
    local ed = EffectData()
    ed:SetOrigin(pos)
    ed:SetScale(2)
    util.Effect("ManhackSparks", ed, true, true)

    ply:EmitSound("ambient/energy/zap" .. math.random(5, 9) .. ".wav", 75, 100)

    -- HUD: показать эффект
    ShowBladeEffect()

    StartExpireTimer()
end

-- =========================================================
-- Пустые атаки — всё через Think
-- =========================================================
function SWEP:PrimaryAttack()   end
function SWEP:SecondaryAttack() end
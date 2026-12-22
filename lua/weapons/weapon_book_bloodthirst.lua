if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "'Bloodthirst' Sanguine Sword"
SWEP.CustomDrawSound = "weapons/book_sword_draw.ogg"
SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Artifacts"

SWEP.Spawnable = true
SWEP.AdminOnly = false

-- Bloodthirst не получает Blood Leech за урон по объектам карты.
-- Крипы не входят в этот список и продолжают давать Leech/Blood Armor.
local BLOODTHIRST_NO_LEECH_CLASSES = {
    book_dota_tree = true,
    book_dota_rock = true,
    book_dota_rock_border = true,
    thaum_tower = true,
    thaum_fountain = true,
}

local function BloodthirstCanGenerateLeech(ent)
    return IsValid(ent)
        and not BLOODTHIRST_NO_LEECH_CLASSES[ent:GetClass()]
end



SWEP.HoldType = "melee2"
SWEP.ViewModelFOV = 72.975609756098
SWEP.ViewModelFOV_Default = 72.975609756098
SWEP.ViewModelFOV_Charged = 92
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/cstrike/c_knife_t.mdl"
SWEP.WorldModel = "models/weapons/w_knife_t.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 18.305, 0) },
	["ValveBiped.Bip01_L_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 28.475, 0) },
	["ValveBiped.Bip01_L_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 32.542, 0) },
	["ValveBiped.Bip01_L_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 8.136, 0) },
	["ValveBiped.Bip01_L_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(-7.904, -10.06, -7.186), angle = Angle(14.237, -8.136, -38.644) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-4.311, -23.713, -2.034) },
	["ValveBiped.Bip01_L_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(4.671, -6.826, 5.749), angle = Angle(8.623, 32.335, 21) },
	["ValveBiped.Bip01_R_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(12.203, -10.169, 56.949) },
	["ValveBiped.Bip01_R_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 43.114, 0) },
	["ValveBiped.Bip01_R_Finger11"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 47.425, 0) },
	["ValveBiped.Bip01_R_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 40.958, 0) },
	["ValveBiped.Bip01_R_Finger21"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 40.958, 0) },
	["ValveBiped.Bip01_R_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 45.269, 0) },
	["ValveBiped.Bip01_R_Finger31"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 28.024, 0) },
	["ValveBiped.Bip01_R_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 53.892, 0) },
	["ValveBiped.Bip01_R_Finger41"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 30.18, 0) },
	["ValveBiped.Bip01_R_Forearm"] = { scale = Vector(1, 1, 1), pos = Vector(7.186, 14.371, 1.796), angle = Angle(10.778, 6.467, 92.695) },
	["ValveBiped.Bip01_R_UpperArm"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -4.068, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(-1.64, 0, 0.44)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.804, 1.462, 1.681), angle = Angle(-11.321, 120, -20.377), size = Vector(1, 0.5, 1.1), color = Color(142, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1.051, 1.804, 6.747), angle = Angle(176.604, 129.05701, 79.245), size = Vector(1, 1.5, 0.5), color = Color(129, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(3.382, -1.752, 7.965), angle = Angle(0, 129.05701, 117.736), size = Vector(0.9, 1.4, 0.5), color = Color(142, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-3.018, 3.168, 5.381), angle = Angle(0, -56.604, 140.377), size = Vector(0.9, 1.4, 0.5), color = Color(146, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -9.127), angle = Angle(90, 0, 136), size = Vector(0.1, 0.1, 0.15), color = Color(144, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/hgibs/spine", skin = 0, bodygroup = {} },
	["element_name11+"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -9.127), angle = Angle(90, 0, 136), size = Vector(0.095, 0.095, 0.15), color = Color(146, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/hgibs/spine", skin = 0, bodygroup = {} },
	["element_name11++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -9.127), angle = Angle(90, 0, 136), size = Vector(0.09, 0.09, 0.15), color = Color(142, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/hgibs/spine", skin = 0, bodygroup = {} },
	["element_name11+++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -9.127), angle = Angle(90, 0, 136), size = Vector(0.085, 0.085, 0.15), color = Color(150, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/hgibs/spine", skin = 0, bodygroup = {} },
	["element_name11++++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -9.127), angle = Angle(90, 0, 136), size = Vector(0.08, 0.08, 0.15), color = Color(148, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/hgibs/spine", skin = 0, bodygroup = {} },
	["element_name11+++++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -9.127), angle = Angle(90, 0, 136), size = Vector(0.105, 0.105, 0.15), color = Color(144, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/hgibs/spine", skin = 0, bodygroup = {} },
	["element_name11++++++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -9.127), angle = Angle(90, 0, 136), size = Vector(0.11, 0.11, 0.15), color = Color(148, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/hgibs/spine", skin = 0, bodygroup = {} },
	["element_name11+++++++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -9.127), angle = Angle(90, 0, 136), size = Vector(0.115, 0.115, 0.15), color = Color(146, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/hgibs/spine", skin = 0, bodygroup = {} },
	["element_name5115"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 0), angle = Angle(-144.90601, 180, 0), size = Vector(0.6, 0.6, 0.6), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/tprings_globe", skin = 0, bodygroup = {} },
	["long"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1.185, 1.128, -51.586), angle = Angle(0, 135.849, -10), size = Vector(0.25, 2, 5), color = Color(38, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["long+"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(2.466, -2.399, -50.486), angle = Angle(0, -45, -10), size = Vector(0.25, 2, 5), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["sku"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 2.978, 0.491), angle = Angle(180, 9.057, 65.66), size = Vector(1, 1, 1), color = Color(50, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["sku11"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "long+", pos = Vector(-6.467, 2.914, 35.019), angle = Angle(-180, 0, 43.114)},
	["sku11+"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "long", pos = Vector(-6.467, 2.914, 35.019), angle = Angle(-180, 0, 43.114)}
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.192, 1.134, -0.109), angle = Angle(6.792, -70.189, 0), size = Vector(1, 0.5, 1.1), color = Color(142, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1.051, 1.804, 6.747), angle = Angle(176.604, 129.05701, 79.245), size = Vector(1, 1.5, 0.5), color = Color(129, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1+"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(3.382, -1.752, 7.965), angle = Angle(0, 129.05701, 117.736), size = Vector(0.9, 1.4, 0.5), color = Color(142, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name1++"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-3.018, 3.168, 5.381), angle = Angle(0, -56.604, 140.377), size = Vector(0.9, 1.4, 0.5), color = Color(146, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -9.127), angle = Angle(90, 0, 136), size = Vector(0.1, 0.1, 0.15), color = Color(144, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/hgibs/spine", skin = 0, bodygroup = {} },
	["element_name11+"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -9.127), angle = Angle(90, 0, 136), size = Vector(0.095, 0.095, 0.15), color = Color(146, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/hgibs/spine", skin = 0, bodygroup = {} },
	["element_name11++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -9.127), angle = Angle(90, 0, 136), size = Vector(0.09, 0.09, 0.15), color = Color(142, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/hgibs/spine", skin = 0, bodygroup = {} },
	["element_name11+++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -9.127), angle = Angle(90, 0, 136), size = Vector(0.085, 0.085, 0.15), color = Color(150, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/hgibs/spine", skin = 0, bodygroup = {} },
	["element_name11++++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -9.127), angle = Angle(90, 0, 136), size = Vector(0.08, 0.08, 0.15), color = Color(148, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/hgibs/spine", skin = 0, bodygroup = {} },
	["element_name11+++++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -9.127), angle = Angle(90, 0, 136), size = Vector(0.105, 0.105, 0.15), color = Color(144, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/hgibs/spine", skin = 0, bodygroup = {} },
	["element_name11++++++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -9.127), angle = Angle(90, 0, 136), size = Vector(0.11, 0.11, 0.15), color = Color(148, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/hgibs/spine", skin = 0, bodygroup = {} },
	["element_name11+++++++"] = { type = "Model", model = "models/hunter/tubes/tube2x2x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, -9.127), angle = Angle(90, 0, 136), size = Vector(0.115, 0.115, 0.15), color = Color(146, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/hgibs/spine", skin = 0, bodygroup = {} },
	["element_name5115"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 0), angle = Angle(-144.90601, 180, 0), size = Vector(0.6, 0.6, 0.6), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/tprings_globe", skin = 0, bodygroup = {} },
	["long"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-1.185, 1.128, -51.586), angle = Angle(0, 135.849, -10), size = Vector(0.25, 2, 5), color = Color(38, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["long+"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(2.466, -2.399, -50.486), angle = Angle(0, -45, -10), size = Vector(0.25, 2, 5), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["sku"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 2.978, 0.491), angle = Angle(180, 9.057, 65.66), size = Vector(1, 1, 1), color = Color(50, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["sku11"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "long+", pos = Vector(-6.467, 2.914, 35.019), angle = Angle(-180, 0, 43.114)},
	["sku11+"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "long", pos = Vector(-6.467, 2.914, 35.019), angle = Angle(-180, 0, 43.114)}
}













SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = false

SWEP.LMB_Damage   = 18
SWEP.LMB_Range    = 90
SWEP.LMB_Angle    = math.cos(math.rad(20))

-- Обычное комбо
SWEP.ComboHitCooldown = 0.24
SWEP.ComboFinishCooldown = 0.72
SWEP.ComboResetTime = 0.72

-- Заряженный удар
SWEP.ChargeStartTime = 0.33
SWEP.ChargeMaxTime = 1.2

SWEP.ChargeMinDamage = 28
SWEP.ChargeMaxDamage = 56

SWEP.ChargeMinRange = 90
SWEP.ChargeMaxRange = 180

SWEP.LMB_Cooldown = 0.25

-- Удержание ЛКМ дольше этого времени переключает атаку на направленный взмах.
SWEP.DirectionalSwingInputDelay = 0.18
SWEP.DirectionalSwingMinAngle = 0 -- любое удержание считается взмахом, даже без движения мыши
SWEP.DirectionalSwingDamageMultiplier = 1.15


SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"

SWEP.Purpose      = "Forged from the flesh and bones of Thralls — servants of the vampires — this cursed blade hungers for blood. With every strike, it absorbs the blood of its victims, feeding its wielder's thirst for slaughter."
SWEP.Instructions = "Fast LMB - Combo Slash (3 hits); Hold LMB - Charge horizontal slash; Release LMB - Horizontal Slash; RMB - Bloodbath Rampage (requires 33 Leech); Reload - Switch Hysteria (requires 15 Leech); Passive - Generate Leech Stacks; Hysteria drains your health at the cost of increased combat stats."

-- =========================================================
-- INITIALIZATION
-- =========================================================

function SWEP:Initialize()

    if self.BaseClass.Initialize then
        self.BaseClass.Initialize(self)
    end
	self.BloodFrenzyNextUse = 0
    self.ComboStep = 0
    self.ComboHits = 0
    self.ComboLastAttack = 0

    self.ChargeStart = nil
    self.Charging = false
    self.ChargeReleased = false
	self.ClientChargeStart = nil
	self.AutoChargeNext = false
    self:SetHoldType(self.HoldType)
	self.Idle = 0
self.IdleTimer = CurTime() + 1
	-- other initialize code goes here

	if CLIENT then
		-- Create a new table for every weapon instance
		self.VElements = table.FullCopy( self.VElements )
		self.WElements = table.FullCopy( self.WElements )
		self.ViewModelBoneMods = table.FullCopy( self.ViewModelBoneMods )

		self:CreateModels(self.VElements) -- create viewmodels
		self:CreateModels(self.WElements) -- create worldmodels

		-- init view model bone build function
		if IsValid(self:GetOwner()) and (!self.Owner:IsNPC()) then
			local vm = self:GetOwner():GetViewModel()
			if IsValid(vm) then
				self:ResetBonePositions(vm)

				-- Necrossin: Beware, this is old and terrible! Please use PostDrawViewModel and stuff to handle this
				
				-- Init viewmodel visibility
				if (self.ShowViewModel == nil or self.ShowViewModel) then
					vm:SetColor(Color(255,255,255,255))
				else
					-- we set the alpha to 1 instead of 0 because else ViewModelDrawn stops being called
					vm:SetColor(Color(255,255,255,1))
					-- ^ stopped working in GMod 13 because you have to do Entity:SetRenderMode(1) for translucency to kick in
					-- however for some reason the view model resets to render mode 0 every frame so we just apply a debug material to prevent it from drawing
					vm:SetMaterial("debug/debugtranslucentvertexcolor") -- swapped from "debug/hsv" because that doesn't work for some reason???
				end
			end
		end

	end
	
end


-- =========================================================
-- RESET COMBO
-- =========================================================

function SWEP:ResetCombo()

    self.ComboStep = 0
    self.ComboHits = 0
    self.ComboLastAttack = 0

end


-- =========================================================
-- BLOODTHIRST DIRECTIONAL SWING
-- =========================================================

function SWEP:GetDirectionalSwingDamage(tr, damage)
    local ent = tr.Entity
    local healthBefore = IsValid(ent) and ent.Health and ent:Health() or 0
    return damage * (self.DirectionalSwingDamageMultiplier or 1.15), {
        healthBefore = healthBefore
    }
end

function SWEP:OnDirectionalSwingHit(tr, damage, hitData)
    if not SERVER then return end

    local ent = tr.Entity
    local ply = self:GetOwner()
    if not IsValid(ent) or not IsValid(ply) then return end
    if not BloodthirstCanGenerateLeech(ent) then return end

    local healthBefore = hitData and hitData.healthBefore or 0
    local healthAfter = ent.Health and ent:Health() or healthBefore
    local actualDamage = math.max(healthBefore - healthAfter, 0)

    if actualDamage > 0 and AddBloodLeechFromDamage then
        AddBloodLeechFromDamage(ply, actualDamage)
    end
end

function SWEP:OnDirectionalSwingAnimation()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
    ply:EmitSound("weapons/iceaxe/iceaxe_swing1.wav", 90, 65)
end

-- =========================================================
-- NORMAL SLASH
-- =========================================================

function SWEP:DoSimpleSlash(damageMultiplier)
    local ply = self:GetOwner()
    if not IsValid(ply) then return false end

    damageMultiplier = damageMultiplier or 1

    local baseDamage = self.LMB_Damage * damageMultiplier

    -- Используем TraceMelee + ApplyMeleeHit в цикле по нескольким целям,
    -- потому что нужно накапливать Blood Leech от фактического урона.
    local startPos = ply:GetShootPos()
    local forward = ply:GetAimVector()

    local range = self.LMB_Range
    local hitEnts = {}
    local didHit = false
    local totalActualDamage = 0

    for i = 1, 5 do
        local tr = util.TraceHull({
            start  = startPos,
            endpos = startPos + forward * range,
            filter = function(ent)
                return ent ~= ply and not hitEnts[ent]
            end,
            mins = Vector(-12, -12, -12),
            maxs = Vector(12, 12, 12),
            mask = MASK_SHOT_HULL,
        })

        local ent = tr.Entity
        if not self:IsDamageableEntity(ent) then
            break
        end

        hitEnts[ent] = true
        didHit = true

        local damage = baseDamage * (1 - (i - 1) * 0.2)

        local hpBefore = ent.Health and ent:Health() or 0

        if SERVER then
            local dmg = DamageInfo()
            dmg:SetDamage(damage)
            dmg:SetAttacker(ply)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_SLASH)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
            dmg:SetDamageForce(forward * 600)
            dmg:SetDamagePosition(tr.HitPos)
            ent:TakeDamageInfo(dmg)
        end

        local hpAfter = (IsValid(ent) and ent.Health) and ent:Health() or 0
        local actualDamage = math.max(hpBefore - hpAfter, 0)
        if BloodthirstCanGenerateLeech(ent) then
            totalActualDamage = totalActualDamage + actualDamage
        end

        -- Эффекты
        if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
            for c = 1, 8 do
                timer.Simple(c * 0.02, function()
                    if not IsValid(ent) then return end
                    local eff = EffectData()
                    eff:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 20)
                    eff:SetNormal(VectorRand():GetNormalized())
                    eff:SetScale(12)
                    util.Effect("BloodImpact", eff, true, true)
                end)
            end

            if ent:IsPlayer() then
                ent:ViewPunch(Angle(
                    math.Rand(-15, 15),
                    math.Rand(-15, 15),
                    math.Rand(-15, 15)
                ))
            end
        else
            local eff = EffectData()
            eff:SetOrigin(tr.HitPos)
            eff:SetNormal(tr.HitNormal)
            util.Effect("cball_explode", eff, true, true)
        end

        ent:EmitSound("weapons/knife/knife_hit1.wav", 90, 70)

        startPos = tr.HitPos + forward * 10
        range = self.LMB_Range - (startPos - ply:GetShootPos()):Length()
		self:DoHitFx(ent, damage, tr, DMG_BULLET) 
        if range <= 0 then break end
    end

    -- Blood Leech от общего фактического урона
    if SERVER and totalActualDamage > 0 and AddBloodLeechFromDamage then
        AddBloodLeechFromDamage(ply, totalActualDamage * 2)
    end

    self.Idle = 0
    if IsValid(ply:GetViewModel()) then
        self.IdleTimer = CurTime() + ply:GetViewModel():SequenceDuration()
    end

    return didHit
end

-- =========================================================
-- CHARGED HORIZONTAL SLASH
-- =========================================================

function SWEP:DoChargedSlash(chargeTime)
    local ply = self:GetOwner()
    if not IsValid(ply) then return false end

    chargeTime = math.Clamp(chargeTime, self.ChargeStartTime, self.ChargeMaxTime)

    local chargeFrac = math.Clamp(
        (chargeTime - self.ChargeStartTime) / (self.ChargeMaxTime - self.ChargeStartTime),
        0, 1
    )
    local power = chargeFrac ^ 0.8

    local damage = Lerp(power, self.ChargeMinDamage, self.ChargeMaxDamage)
    local range  = Lerp(power, self.ChargeMinRange,  self.ChargeMaxRange)

    local aim = ply:GetAimVector()
    local horizontalForward = Vector(aim.x, aim.y, 0)

    if horizontalForward:LengthSqr() <= 0.001 then
        horizontalForward = ply:GetForward()
        horizontalForward.z = 0
    end
    horizontalForward:Normalize()

    local side = Vector(-horizontalForward.y, horizontalForward.x, 0)

    local startPos = ply:GetShootPos()
    local hitEnts = {}
    local didHit = false
    local totalActualDamage = 0

    local arcSteps = 9

    for i = 1, arcSteps do
        local frac = (i - 1) / (arcSteps - 1)
        local angle = Lerp(frac, -55, 55)
        local rad = math.rad(angle)

        local direction = horizontalForward * math.cos(rad) + side * math.sin(rad)

        local tr = util.TraceHull({
            start  = startPos,
            endpos = startPos + direction * range,
            filter = function(ent)
                return ent ~= ply and not hitEnts[ent]
            end,
            mins = Vector(-10, -10, -10),
            maxs = Vector(10, 10, 10),
            mask = MASK_SHOT_HULL,
        })

        local ent = tr.Entity
        if not self:IsDamageableEntity(ent) then continue end

        hitEnts[ent] = true
        didHit = true

        local hpBefore = ent.Health and ent:Health() or 0

        if SERVER then
            local dmg = DamageInfo()
            dmg:SetDamage(damage)
            dmg:SetAttacker(ply)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_SLASH)
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.PHYSICAL) end
            dmg:SetDamagePosition(ent:WorldSpaceCenter())
            dmg:SetDamageForce(direction * 900)
            ent:TakeDamageInfo(dmg)
        end

        local hpAfter = (IsValid(ent) and ent.Health) and ent:Health() or 0
        local actualDamage = math.max(hpBefore - hpAfter, 0)
        if BloodthirstCanGenerateLeech(ent) then
            totalActualDamage = totalActualDamage + actualDamage
        end

        if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then
            for c = 1, 6 do
                timer.Simple(c * 0.025, function()
                    if not IsValid(ent) then return end
                    local eff = EffectData()
                    eff:SetOrigin(ent:WorldSpaceCenter() + VectorRand() * 25)
                    eff:SetNormal(VectorRand():GetNormalized())
                    eff:SetScale(16 + power * 10)
                    util.Effect("BloodImpact", eff, true, true)
                end)
            end

            if ent:IsPlayer() then
                ent:ViewPunch(Angle(
                    math.Rand(-20, 20),
                    math.Rand(-20, 20),
                    math.Rand(-20, 20)
                ))
            end
        else
            local eff = EffectData()
            eff:SetOrigin(ent:WorldSpaceCenter())
            eff:SetScale(1)
            util.Effect("cball_explode", eff, true, true)
        end
		 self:DoHitFx(ent, damage, nil, DMG_BULLET) 
        ent:EmitSound("weapons/knife/knife_hit1.wav", 90, 55)
    end

    -- Blood Leech от фактического урона
    if SERVER and totalActualDamage > 0 and AddBloodLeechFromDamage then
        AddBloodLeechFromDamage(ply, totalActualDamage)
    end

    -- Эффект разреза
    local eff = EffectData()
    eff:SetOrigin(startPos + horizontalForward * math.min(range * 0.65, 180))
    eff:SetNormal(horizontalForward)
    eff:SetScale(1 + power)
    util.Effect("BloodImpact", eff, true, true)

    ply:EmitSound(
        "weapons/knife/knife_slash1.wav", 95,
        math.Clamp(120 - power * 30, 75, 120)
    )

    self.Idle = 0
    if IsValid(ply:GetViewModel()) then
        self.IdleTimer = CurTime() + ply:GetViewModel():SequenceDuration()
    end

    return didHit
end

-- =========================================================
-- START ATTACK
-- =========================================================

function SWEP:PrimaryAttack()
    if not IsFirstTimePredicted() then return end

    local ply = self:GetOwner()
    if not IsValid(ply) or ply.GhostActive then return end
    if CurTime() < self:GetNextPrimaryFire() then return end

    -- Короткое нажатие станет комбо-ударом.
    -- Если ЛКМ удерживается дольше порога, запускаем направленный взмах.
    self.BloodthirstPendingAttack = true
    self.BloodthirstAttackStart = CurTime()
    self.BloodthirstSwingStartAngle = ply:EyeAngles()
    self:SetNextPrimaryFire(CurTime() + 0.05)
end


-- =========================================================
-- RELEASE / CHARGE THINK
-- =========================================================

function SWEP:Think()

    if not IsValid(self:GetOwner()) then
        return
    end

    local ply = self:GetOwner()

    -- Выбор режима атаки: короткий клик = комбо, удержание = взмах.
    if self.BloodthirstPendingAttack then
        local heldTime = CurTime() - (self.BloodthirstAttackStart or CurTime())

        if not ply:KeyDown(IN_ATTACK) then
            self.BloodthirstPendingAttack = nil
            self.BloodthirstAttackStart = nil
            if SERVER then
                self:PerformPrimaryAttack(0)
            end
        elseif heldTime >= (self.DirectionalSwingInputDelay or 0.18) then
            self.BloodthirstPendingAttack = nil
            self.BloodthirstAttackStart = nil
            -- Отдельный взмах не продолжает и не продвигает комбо.
            self:ResetCombo()
            self.DirectionalSwingLength = self.LMB_Range * 1.15
            self:StartDirectionalSwing()
        end
    end

    -- Базовый directional melee сам завершит взмах при отпускании ЛКМ.
    if self.DirectionalSwingActive then
        self:UpdateDirectionalSwing()
    end

    -- =====================================================
    -- ЗАРЯД
    -- =====================================================

    if self.Charging then

    local heldTime =
        CurTime() -
        self.ChargeStart




        -- =================================================
        -- АВТОМАТИЧЕСКИЙ ВЫПУСК НА 2 СЕКУНДЕ
        -- =================================================
		 if heldTime >= 0.56 then
self:SetHoldType("magic")
end
        if heldTime >= self.ChargeMaxTime then

    self:SetHoldType("melee2")

    -- Сбрасываем FOV
    self.ViewModelFOV = self.ViewModelFOV_Default

    self.Charging = false
    self.ChargeReleased = true
	if CLIENT then
    self.ClientChargeStart = nil
end
    -- Разрешаем после КД начать новый заряд,
    -- если ЛКМ всё ещё удерживается.
    self.AutoChargeNext = true

    if SERVER then

        self:PerformPrimaryAttack(
            self.ChargeMaxTime
        )

    end

    -- КД самого заряженного удара
    self:SetNextPrimaryFire(
        CurTime() +
        self.ComboFinishCooldown
    )

    return

end


        -- =================================================
        -- ОТПУСКАНИЕ ЛКМ
        -- =================================================

        if not ply:KeyDown(IN_ATTACK) then
			self:SetHoldType("melee2")
		 self.ViewModelFOV = self.ViewModelFOV_Default
            self.Charging = false
            self.ChargeReleased = true
			self.Owner:SetAnimation(PLAYER_ATTACK1)
            if SERVER then

                self:PerformPrimaryAttack(
                    heldTime
                )

            end

            return

        end

    end

-- =========================================================
-- АВТОМАТИЧЕСКИЙ НОВЫЙ ЗАРЯД ПОСЛЕ ЗАРЯЖЕННОГО УДАРА
-- =========================================================

if self.AutoChargeNext
and not self.Charging
and CurTime() >= self:GetNextPrimaryFire() then

    -- Если игрок всё ещё держит ЛКМ —
    -- начинаем новый цикл зарядки.
    if ply:KeyDown(IN_ATTACK) then

        self.AutoChargeNext = false

        self.Charging = true
        self.ChargeStart = CurTime()
        self.ChargeReleased = false

        -- Небольшой prediction-кд
        self:SetNextPrimaryFire(
            CurTime() + 0.05
        )

    else

        -- ЛКМ отпустили во время КД.
        -- Больше автоматически ничего не запускаем.
        self.AutoChargeNext = false

    end

end
    -- =====================================================
    -- СБРОС КОМБО ПО ТАЙМАУТУ
    -- =====================================================

    if self.ComboStep > 0
    and not self.Charging
    and CurTime() - self.ComboLastAttack >
        self.ComboResetTime then

        self:ResetCombo()

    end



	if self.IdleTimer <= CurTime() then
if self.Idle == 0 then
self.Idle = 1
end
if SERVER and self.Idle == 1 then
self.Weapon:SendWeaponAnim( ACT_VM_IDLE )
end
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end

if CLIENT then

    local ply = self:GetOwner()

    if IsValid(ply) then

        local curTime = CurTime()

        -----------------------------------------------------
        -- НАЧАЛО КЛИЕНТСКОГО ЗАРЯДА
        -----------------------------------------------------
        -- Не используем self.ChargeStart.
        -- Клиент самостоятельно отслеживает момент, когда
        -- игрок держит ЛКМ И КД уже закончился.
        -----------------------------------------------------

        if ply:KeyDown(IN_ATTACK)
        and curTime >= self:GetNextPrimaryFire() then

            if not self.ClientChargeStart then

                self.ClientChargeStart = curTime

            end

        else

            self.ClientChargeStart = nil

        end


        -----------------------------------------------------
        -- FOV ЗАРЯДА
        -----------------------------------------------------

        if self.ClientChargeStart then

            local startFOV = 72
            local endFOV = 52

            local chargeTime =
                math.Clamp(
                    curTime - self.ClientChargeStart,
                    0,
                    self.ChargeMaxTime
                )

            local progress =
                math.Clamp(
                    chargeTime / self.ChargeMaxTime,
                    0,
                    1
                )

            self.ViewModelFOV =
                Lerp(
                    progress,
                    startFOV,
                    endFOV
                )

        else

            self.ViewModelFOV = 72

        end

    end

end
end


-- =========================================================
-- ACTUAL PRIMARY ATTACK
-- =========================================================

function SWEP:PerformPrimaryAttack(heldTime)

    local ply = self:GetOwner()

    if not IsValid(ply) then
        return
    end


    -- Длинное удержание теперь обрабатывается directional swing в Think.
    -- Эта функция вызывается только для коротких нажатий.

    -- =====================================================
    -- ОЧЕНЬ БЫСТРЫЙ КЛИК = ОБЫЧНЫЙ КОМБО-УДАР
    -- =====================================================

    self.ComboStep =
        self.ComboStep + 1

    if self.ComboStep > 3 then
        self.ComboStep = 1
    end


    -- Проверяем третий удар.
    local damageMultiplier = 1

    if self.ComboStep == 3
    and self.ComboHits >= 2 then

        damageMultiplier = 1.5

    end


 ply:SetAnimation(PLAYER_ATTACK1)

    self:SendWeaponAnim(
        ACT_VM_SECONDARYATTACK
    )

    ply:EmitSound(
        "weapons/iceaxe/iceaxe_swing1.wav",
        90,
        70
    )

    ply:ViewPunch(
        Angle(
            math.Rand(-10,10),
            math.Rand(-10,10),
            math.Rand(-10,10)
        )
    )


    local hit = self:DoSimpleSlash(
        damageMultiplier
    )


    -- Учитываем попадание этого удара.
    if hit then
        self.ComboHits = self.ComboHits + 1
    end


    self.ComboLastAttack =
        CurTime()


    -- =====================================================
    -- ПОСЛЕ 3-ГО УДАРА БОЛЬШОЙ КД
    -- =====================================================

    if self.ComboStep == 3 then

        self:SetNextPrimaryFire(
            CurTime() +
            self.ComboFinishCooldown
        )

        -- Следующее нажатие начинает новое комбо.
        self.ComboStep = 0
        self.ComboHits = 0

    else

        self:SetNextPrimaryFire(
            CurTime() +
            self.ComboHitCooldown
        )

    end

end

-- =========================================================
-- BLOOD TELEPORT ATTACK
-- =========================================================

SWEP.RMB_Cooldown = 12

SWEP.BloodTeleportRequiredLeech = 33
SWEP.BloodTeleportRadius = 666

-- Расстояние за спиной врага
SWEP.BloodTeleportBackDistance = 55

-- Пауза между телепортами / ударами
SWEP.BloodTeleportDelay = 0.33

-- Сколько времени способность максимум может длиться
SWEP.BloodTeleportMaxDuration = 8

-- =========================================================
-- BLOOD TELEPORT ATTACK
-- =========================================================

function SWEP:GetBloodTeleportTargets()
    local ply = self:GetOwner()
    if not IsValid(ply) then return {} end

    local origin = ply:GetPos()
    local targets = {}

    for _, ent in ipairs(ents.FindInSphere(origin, self.BloodTeleportRadius)) do
        if not IsValid(ent) or ent == ply then continue end
        if not self:IsDamageableEntity(ent) then continue end

        table.insert(targets, ent)
    end

    table.sort(targets, function(a, b)
        if not IsValid(a) then return false end
        if not IsValid(b) then return true end
        return origin:DistToSqr(a:GetPos()) < origin:DistToSqr(b:GetPos())
    end)

    return targets
end

-- =========================================================
-- TELEPORT BEHIND TARGET
-- =========================================================

function SWEP:BloodTeleportBehind(ent)
    local ply = self:GetOwner()
    if not IsValid(ply) then return false end
    if not IsValid(ent) then return false end

    local targetPos = ent:WorldSpaceCenter()
    local targetForward = ent:GetForward()
    targetForward.z = 0

    if targetForward:LengthSqr() <= 0.001 then
        targetForward = ply:GetForward()
        targetForward.z = 0
    end
    targetForward:Normalize()

    local teleportPos = ent:GetPos() - targetForward * self.BloodTeleportBackDistance
    teleportPos.z = ent:GetPos().z + 4

    local tr = util.TraceHull({
        start  = teleportPos + Vector(0, 0, 20),
        endpos = teleportPos,
        filter = { ply, ent },
        mins   = Vector(-16, -16, 0),
        maxs   = Vector(16, 16, 72),
        mask   = MASK_PLAYERSOLID,
    })

    if tr.Hit then
        teleportPos = ent:GetPos() - targetForward * (self.BloodTeleportBackDistance + 20)
    end

    ply:SetPos(teleportPos)

    local lookDir = targetPos - ply:GetShootPos()
    local ang = lookDir:Angle()
    ply:SetEyeAngles(Angle(ang.p, ang.y, 0))

    return true
end

-- =========================================================
-- START BLOOD TELEPORT ATTACK
-- =========================================================

function SWEP:StartBloodTeleportAttack()

    local ply = self:GetOwner()

    if not IsValid(ply) then
        return
    end

    if self.BloodTeleportActive then
        return
    end


    -- =====================================================
    -- LEECH CHECK
    -- Нужно больше 42 стаков
    -- =====================================================

    local leech =
        ply:GetNWFloat(
            "BloodLeech",
            0
        )

  

    -- =====================================================
    -- FIND TARGETS
    -- =====================================================

    local targets =
        self:GetBloodTeleportTargets()

    if #targets <= 0

    then

        ply:EmitSound(
            "buttons/button10.wav",
            70,
            70
        )

        return

    end


    -- =====================================================
    -- CONSUME ALL LEECH
    -- =====================================================

    ply:SetNWFloat(
        "BloodLeech",
        0
    )
  ply:SetNWFloat(
        "BloodArmor",
        0
    )

    -- =====================================================
    -- SAVE STATE
    -- =====================================================

    self.BloodTeleportActive = true

    self.BloodTeleportTargets = targets
    self.BloodTeleportIndex = 1
    self.BloodTeleportExtraHits = 0

    self.BloodTeleportStartTime =
        CurTime()

    self.BloodTeleportReturnPos =
        ply:GetPos()

    self.BloodTeleportReturnAng =
        ply:EyeAngles()

    self.BloodTeleportOldMoveType =
        ply:GetMoveType()

    self.BloodTeleportOldGod =
        ply:HasGodMode()


    -- =====================================================
    -- CANCEL CHARGE / COMBO
    -- =====================================================

    self.Charging = false
    self.ChargeStart = nil
    self.ChargeReleased = true

    self:ResetCombo()


    -- =====================================================
    -- IMMUNITY
    -- =====================================================

    ply:GodEnable()


    -- =====================================================
    -- REMOVE MOVEMENT CONTROL
    -- =====================================================

    ply:SetMoveType(
        MOVETYPE_NONE
    )


    -- =====================================================
    -- START
    -- =====================================================

    ply:SetAnimation(
        PLAYER_ATTACK1
    )

    ply:EmitSound(
        "weapons/knife/knife_slash1.wav",
        100,
        45
    )


    -- Первый телепорт сразу
    self:BloodTeleportNextTarget()

end


-- =========================================================
-- NEXT TARGET
-- =========================================================

function SWEP:BloodTeleportNextTarget()

    if not self.BloodTeleportActive then
        return
    end

    local ply = self:GetOwner()

    if not IsValid(ply) then
        self:EndBloodTeleportAttack()
        return
    end


    -- =====================================================
    -- MAX DURATION SAFETY
    -- =====================================================

    if CurTime() -
        self.BloodTeleportStartTime >
        self.BloodTeleportMaxDuration then

        self:EndBloodTeleportAttack()
        return

    end


    -- =====================================================
    -- FIND NEXT VALID TARGET
    -- =====================================================

    local target = nil

    while self.BloodTeleportIndex <=
          #self.BloodTeleportTargets do

        local candidate =
            self.BloodTeleportTargets[
                self.BloodTeleportIndex
            ]

        self.BloodTeleportIndex =
            self.BloodTeleportIndex + 1

        if IsValid(candidate) then

            if candidate:IsPlayer() then

                if candidate:Alive() then
                    target = candidate
                    break
                end

            elseif candidate:IsNPC() then

                if candidate:Health() > 0 then
                    target = candidate
                    break
                end

            end

        end

    end


    -- =====================================================
    -- NO MORE TARGETS
    -- =====================================================

    if not IsValid(target) then

        self:EndBloodTeleportAttack()
        return

    end


    -- =====================================================
    -- TELEPORT
    -- =====================================================

    self:BloodTeleportBehind(target)


    -- =====================================================
    -- ATTACK
    -- =====================================================

    ply:SetAnimation(
        PLAYER_ATTACK1
    )

    self:SendWeaponAnim(
        ACT_VM_SECONDARYATTACK
    )

    ply:EmitSound(
        "weapons/knife/knife_slash1.wav",
        95,
        60
    )


    -- Сохраняем здоровье цели
    local hpBefore =
        target:Health()


    -- =====================================================
    -- FIRST HIT
    -- =====================================================

    local hit =
        self:DoSimpleSlash(1)


    -- =====================================================
    -- ПРОВЕРЯЕМ, УМЕР ЛИ ВРАГ
    -- =====================================================

    local hpAfter =
        IsValid(target)
        and target:Health()
        or 0

    local killed =
        hpBefore > 0
        and hpAfter <= 0


    -- =====================================================
    -- ЕСЛИ УБИЛ — СЛЕДУЮЩЕМУ +1 УДАР
    -- =====================================================

    if killed then

        self.BloodTeleportExtraHits =
            self.BloodTeleportExtraHits + 1

    end


    -- =====================================================
    -- ДОПОЛНИТЕЛЬНЫЕ УДАРЫ
    -- =====================================================

    local extraHits =
        self.BloodTeleportExtraHits

    self.BloodTeleportExtraHits = 0


    if extraHits > 0 then

        for i = 1, extraHits do

            if not IsValid(target) then
                break
            end

            -- Небольшая задержка между ударами
            timer.Simple(
                i * 0.06,
                function()

                    if not IsValid(self) then
                        return
                    end

                    if not self.BloodTeleportActive then
                        return
                    end

                    if not IsValid(target) then
                        return
                    end

                    self:DoSimpleSlash(1)

                end
            )

        end

    end


    -- =====================================================
    -- NEXT TARGET
    -- =====================================================

    timer.Simple(
        self.BloodTeleportDelay +
        extraHits * 0.06,
        function()

            if not IsValid(self) then
                return
            end

            if not self.BloodTeleportActive then
                return
            end

            self:BloodTeleportNextTarget()

        end
    )

end


-- =========================================================
-- END BLOOD TELEPORT ATTACK
-- =========================================================

function SWEP:EndBloodTeleportAttack()

    if not self.BloodTeleportActive then
        return
    end

    local ply = self:GetOwner()


    self.BloodTeleportActive = false
    self.BloodTeleportTargets = nil
    self.BloodTeleportIndex = nil
    self.BloodTeleportExtraHits = 0


    if not IsValid(ply) then
        return
    end


    -- =====================================================
    -- RETURN TO ORIGINAL POSITION
    -- =====================================================

    if self.BloodTeleportReturnPos then

        ply:SetPos(
            self.BloodTeleportReturnPos
        )

    end

    if self.BloodTeleportReturnAng then

        ply:SetEyeAngles(
            self.BloodTeleportReturnAng
        )

    end


    -- =====================================================
    -- RESTORE MOVEMENT
    -- =====================================================

    ply:SetMoveType(
        self.BloodTeleportOldMoveType
        or MOVETYPE_WALK
    )


    -- =====================================================
    -- RESTORE GOD MODE
    -- =====================================================

    if self.BloodTeleportOldGod then
        ply:GodEnable()
    else
        ply:GodDisable()
    end
		RemoveBookEffect(ply, "BLOODTHIRST")

	ApplyBookEffect(ply, "BLOODTHIRSTcd", "Bloodbath Rampage Cooldown", 12, Color(106, 0, 10,255))
timer.Simple(12,function()
		RemoveBookEffect(ply, "BLOODTHIRSTcd")

end)
    self.BloodTeleportReturnPos = nil
    self.BloodTeleportReturnAng = nil
    self.BloodTeleportOldMoveType = nil
    self.BloodTeleportOldGod = nil


    -- =====================================================
    -- COOLDOWN
    -- =====================================================

    self:SetNextPrimaryFire(
        CurTime() + 0.15
    )

    self:SetNextSecondaryFire(
        CurTime() + self.RMB_Cooldown
    )


    self:ResetCombo()

end

function SWEP:SecondaryAttack()

    if not IsFirstTimePredicted() then
        return
    end

    local ply = self:GetOwner()

    if not IsValid(ply) then
        return
    end

    if ply.GhostActive then
        return
    end

    if self.BloodTeleportActive then
        return
    end

    if CurTime() <
        self:GetNextSecondaryFire() then

        return
    end


    -- =====================================================
    -- ПРОВЕРКА LEECH
    -- Нужно БОЛЬШЕ 42 стаков
    -- =====================================================

    local leech =
        ply:GetNWFloat(
            "BloodLeech",
            0
        )

    if leech <= self.BloodTeleportRequiredLeech then

        ply:EmitSound(
            "buttons/button10.wav",
            70,
            70
        )

        return

    end


    -- =====================================================
    -- НЕ ДАЁМ ПКМ ВМЕШАТЬСЯ В ЗАРЯД ЛКМ
    -- =====================================================

    if self.Charging then

        self.Charging = false
        self.ChargeStart = nil
        self.ChargeReleased = true

    end


    -- =====================================================
    -- КД ТОЛЬКО ПОСЛЕ УСПЕШНОЙ ПРОВЕРКИ
    -- =====================================================

    self:SetNextSecondaryFire(
        CurTime() + self.RMB_Cooldown
    )


    -- =====================================================
    -- ЭФФЕКТ BLOODTHIRST
    -- =====================================================

    ApplyBookEffect(
        ply,
        "BLOODTHIRST",
        "Bloodbath Rampage",
        8,
        Color(146, 0, 10, 255)
    )


    -- =====================================================
    -- ЗАПУСК СПОСОБНОСТИ
    -- =====================================================

    if SERVER then

        self:StartBloodTeleportAttack()

    end

end
SWEP.BloodFrenzyLeechCost = 15
SWEP.BloodFrenzyCooldown = 7

-- Урон по себе за каждый тик
SWEP.BloodFrenzySelfDamagePerSecond = 0.85
SWEP.BloodFrenzySelfDamageInterval = 0.15

-- Минимум HP, ниже которого способность автоматически выключается
SWEP.BloodFrenzyMinHealth = 16

SWEP.BloodFrenzyDamage = 36
SWEP.BloodFrenzyRange = 80
SWEP.BloodFrenzyComboHitCooldown = 0.22
SWEP.BloodFrenzyComboFinishCooldown = 0.5
-- =========================================================
-- BLOOD FRENZY TOGGLE (правильное отслеживание нажатия R)
-- =========================================================

if SERVER then
    util.AddNetworkString("Bloodthirst_ToggleFrenzy")

    net.Receive("Bloodthirst_ToggleFrenzy", function(len, ply)

        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()

        if not IsValid(wep) then return end
        if wep:GetClass() ~= "weapon_book_bloodthirst" then return end
        if not wep.ToggleBloodFrenzy then return end

        wep:ToggleBloodFrenzy()

    end)
end

if CLIENT then

    hook.Add("KeyPress", "Bloodthirst_FrenzyToggle", function(ply, key)

        if key ~= IN_RELOAD then return end
        if ply ~= LocalPlayer() then return end

        local wep = ply:GetActiveWeapon()

        if not IsValid(wep) then return end
        if wep:GetClass() ~= "weapon_book_bloodthirst" then return end

        net.Start("Bloodthirst_ToggleFrenzy")
        net.SendToServer()

    end)

end

---------------------------------------------------------
-- BLOOD FRENZY
---------------------------------------------------------

function SWEP:ActivateBloodFrenzy()

    local ply = self:GetOwner()

    if not IsValid(ply) then
        return false
    end

    if self.BloodFrenzyActive then
        return false
    end

    -----------------------------------------------------
    -- LEECH CHECK
    -----------------------------------------------------

    local leech = ply:GetNWFloat("BloodLeech", 0)

    if leech < self.BloodFrenzyLeechCost then

        ply:EmitSound("buttons/button10.wav", 70, 70)
        return false

    end

    -----------------------------------------------------
    -- HP CHECK
    -----------------------------------------------------

    if ply:Health() <= self.BloodFrenzyMinHealth then

        ply:EmitSound("buttons/button10.wav", 70, 70)
        return false

    end

    -----------------------------------------------------
    -- CONSUME LEECH (HP больше НЕ отнимаем сразу)
    -----------------------------------------------------

    ply:SetNWFloat(
        "BloodLeech",
        math.max(leech - self.BloodFrenzyLeechCost, 0)
    )

    -----------------------------------------------------
    -- SAVE ORIGINAL VALUES
    -----------------------------------------------------

    self.BloodFrenzyOldDamage =
        self.LMB_Damage

    self.BloodFrenzyOldRange =
        self.LMB_Range

    self.BloodFrenzyOldComboHitCooldown =
        self.ComboHitCooldown

    self.BloodFrenzyOldComboFinishCooldown =
        self.ComboFinishCooldown

    -----------------------------------------------------
    -- CHANGE WEAPON STATS
    -----------------------------------------------------
 
    self.LMB_Damage =
        self.BloodFrenzyDamage

    self.LMB_Range =
        self.BloodFrenzyRange

    self.ComboHitCooldown =
        self.BloodFrenzyComboHitCooldown

    self.ComboFinishCooldown =
        self.BloodFrenzyComboFinishCooldown

    -----------------------------------------------------
    -- STATE
    -----------------------------------------------------

    self.BloodFrenzyActive = true
    self.BloodFrenzyStartTime = CurTime()

    -----------------------------------------------------
    -- BLOOD VISUAL
    -----------------------------------------------------

    self.BloodFrenzyOldColor = ply:GetColor()

    ply:SetColor(Color(180, 0, 0, 255))
 if SERVER then
        ply:SetNWBool("Bloodthirst_Hysteria", true)
    end
    local bloodTimerName =
        "BloodFrenzyBlood_" .. ply:EntIndex()

    timer.Create(
        bloodTimerName,
        0.12,
        0,
        function()

            if not IsValid(ply) then
                timer.Remove(bloodTimerName)
                return
            end

            if not self.BloodFrenzyActive then
                timer.Remove(bloodTimerName)
                return
            end

            local effectdata = EffectData()

            local pos =
                ply:GetPos() +
                Vector(
                    math.Rand(-18, 18),
                    math.Rand(-18, 18),
                    math.Rand(10, 75)
                )

            effectdata:SetOrigin(pos)

            effectdata:SetNormal(
                Vector(
                    math.Rand(-0.5, 0.5),
                    math.Rand(-0.5, 0.5),
                    math.Rand(0.2, 1)
                ):GetNormalized()
            )

            effectdata:SetScale(math.Rand(0.5, 1.2))

            util.Effect("BloodImpact", effectdata, true, true)

        end
    )

      -----------------------------------------------------
    -- SELF DAMAGE TIMER (5 HP раз в секунду, как урон)
    -----------------------------------------------------

    local selfDamageTimerName =
        "BloodFrenzySelfDamage_" .. ply:EntIndex()

    timer.Create(
        selfDamageTimerName,
        self.BloodFrenzySelfDamageInterval,
        0,
        function()

            if not IsValid(self) then
                timer.Remove(selfDamageTimerName)
                return
            end

            if not self.BloodFrenzyActive then
                timer.Remove(selfDamageTimerName)
                return
            end

            local owner = self:GetOwner()

            if not IsValid(owner) then
                timer.Remove(selfDamageTimerName)
                self:DeactivateBloodFrenzy()
                return
            end

            local hp = owner:Health()

            -- Автоматическое выключение, если HP уже ниже порога
            if hp <= self.BloodFrenzyMinHealth then

                timer.Remove(selfDamageTimerName)
                self:DeactivateBloodFrenzy()
                return

            end

            -------------------------------------------------
            -- НАНОСИМ УРОН КАК УДАР
            -------------------------------------------------

            local dmg = DamageInfo()

            dmg:SetDamage(self.BloodFrenzySelfDamagePerSecond)
            dmg:SetAttacker(owner)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_DIRECT) -- self-inflicted Blood Frenzy backlash
            if LOTB_SetDamageType then LOTB_SetDamageType(dmg, LOTB_DAMAGE_TYPES.MAGICAL) end
            dmg:SetDamagePosition(owner:WorldSpaceCenter())
            dmg:SetDamageForce(Vector(0, 0, 0))

            owner:TakeDamageInfo(dmg)

            -------------------------------------------------
            -- ПРОВЕРКА HP ПОСЛЕ УРОНА
            -------------------------------------------------

            if not IsValid(owner) then
                timer.Remove(selfDamageTimerName)
                self:DeactivateBloodFrenzy()
                return
            end

            if owner:Health() <= self.BloodFrenzyMinHealth then

                timer.Remove(selfDamageTimerName)
                self:DeactivateBloodFrenzy()

            end

        end
    )

    -----------------------------------------------------
    -- EFFECT
    -----------------------------------------------------

    ApplyBookEffect(
        ply,
        "BLOODFRENZY",
        "Hysteria",
        0,
        Color(170, 0, 10, 255)
    )

    -----------------------------------------------------
    -- SOUND
    -----------------------------------------------------

    ply:EmitSound(
        "weapons/Deathknight_Hysteria.ogg",
        100,
        100
    )

    ply:EmitSound(
        "player/heartbeat1.wav",
        100,
        70
    )

    -----------------------------------------------------
    -- SIMPLE BLOOD EFFECT
    -----------------------------------------------------

    local effectdata = EffectData()

    effectdata:SetOrigin(
        ply:GetPos() +
        Vector(0, 0, 35)
    )

    effectdata:SetNormal(Vector(0, 0, 1))
    effectdata:SetScale(2)

    util.Effect("BloodImpact", effectdata, true, true)

    return true

end

---------------------------------------------------------
-- DEACTIVATE BLOOD FRENZY
---------------------------------------------------------

function SWEP:DeactivateBloodFrenzy()

    if not self.BloodFrenzyActive then
        return
    end

    -----------------------------------------------------
    -- RESTORE ORIGINAL STATS
    -----------------------------------------------------

    self.LMB_Damage =
        self.BloodFrenzyOldDamage

    self.LMB_Range =
        self.BloodFrenzyOldRange

    self.ComboHitCooldown =
        self.BloodFrenzyOldComboHitCooldown

    self.ComboFinishCooldown =
        self.BloodFrenzyOldComboFinishCooldown

    -----------------------------------------------------
    -- CLEAR STATE
    -----------------------------------------------------

    self.BloodFrenzyActive = false
    self.BloodFrenzyStartTime = nil

    self.BloodFrenzyOldDamage = nil
    self.BloodFrenzyOldRange = nil
    self.BloodFrenzyOldComboHitCooldown = nil
    self.BloodFrenzyOldComboFinishCooldown = nil

    -----------------------------------------------------
    -- STOP TIMERS
    -----------------------------------------------------

    local ply = self:GetOwner()
	    -- Репликация состояния на клиент
    if SERVER then
        ply:SetNWBool("Bloodthirst_Hysteria", false)
    end
    if IsValid(ply) then

        local bloodTimerName =
            "BloodFrenzyBlood_" .. ply:EntIndex()

        local selfDamageTimerName =
            "BloodFrenzySelfDamage_" .. ply:EntIndex()

        timer.Remove(bloodTimerName)
        timer.Remove(selfDamageTimerName)

        -----------------------------------------------------
        -- RESTORE BLOOD VISUAL
        -----------------------------------------------------

        if self.BloodFrenzyOldColor then
            ply:SetColor(self.BloodFrenzyOldColor)
        else
            ply:SetColor(Color(255, 255, 255, 255))
        end

        -----------------------------------------------------
        -- STOP SOUND
        -----------------------------------------------------

        ply:StopSound("player/heartbeat1.wav")

        -----------------------------------------------------
        -- REMOVE EFFECT
        -----------------------------------------------------

        RemoveBookEffect(ply, "BLOODFRENZY")
  ply:EmitSound(
        "weapons/Deathknight_MindFreeze.ogg",
        100,
        100
    )
        ApplyBookEffect(
            ply,
            "BLOODFRENZYcd",
            "Hysteria Cooldown",
            7,
            Color(76, 0, 10, 255)
        )

        timer.Simple(7, function()
            RemoveBookEffect(ply, "BLOODFRENZYcd")
        end)

    end

    -----------------------------------------------------
    -- COOLDOWN ЗАПУСКАЕТСЯ ТЕПЕРЬ ЗДЕСЬ
    -----------------------------------------------------

    if IsValid(self) then
        self.BloodFrenzyNextUse =
            CurTime() + self.BloodFrenzyCooldown
    end

end

---------------------------------------------------------
-- R - BLOOD FRENZY (toggle)
---------------------------------------------------------
-- =========================================================
-- TOGGLE BLOOD FRENZY (вызывается через net)
-- =========================================================

function SWEP:ToggleBloodFrenzy()

    if not SERVER then return end

    local ply = self:GetOwner()

    if not IsValid(ply) then return end
    if ply.GhostActive then return end

    -- Если активно — выключаем
    if self.BloodFrenzyActive then

        self:DeactivateBloodFrenzy()
        return

    end

    -- КД блокирует только включение
    if CurTime() < (self.BloodFrenzyNextUse or 0) then
        return
    end

    self:ActivateBloodFrenzy()

end
function SWEP:Reload()
    -- Перехватывается через KeyPress хук
end
-- =========================================================
-- HYSTERIA HUD ICON (пульсирующая иконка снизу экрана)
-- =========================================================

if CLIENT then

    -- Кэш материала, чтобы не создавать его каждый кадр
    local HYSTERIA_MATERIAL = Material("icons/spell_deathknight_bladedarmor.png", "mips smooth")

    -- Размеры и позиция иконки
    local ICON_SIZE      = 96
    local ICON_BOTTOM    = 96   -- отступ снизу
    local PULSE_SPEED    = 2     -- скорость пульсации
    local PULSE_MIN      = 0.9  -- минимальный масштаб
    local PULSE_MAX      = 1.1  -- максимальный масштаб
    local PULSE_ALPHA_MIN = 255  -- минимальная прозрачность
    local PULSE_ALPHA_MAX = 255  -- максимальная прозрачность

    hook.Add("HUDPaint", "Bloodthirst_HysteriaIcon", function()

        local ply = LocalPlayer()

        if not IsValid(ply) then return end
        if not ply:Alive() then return end

        local wep = ply:GetActiveWeapon()

        if not IsValid(wep) then return end
      --  if wep:GetClass() ~= "weapon_book_bloodthirst" then return end

        -- Иконка показывается только при активной Hysteria
if not ply:GetNWBool("Bloodthirst_Hysteria", false) then return end

        -----------------------------------------------------
        -- ПУЛЬСАЦИЯ
        -----------------------------------------------------

        local t = CurTime() * PULSE_SPEED

        -- Плавная синусоида 0..1
        local pulse = (math.sin(t) + 1) * 0.5

        local scale = Lerp(pulse, PULSE_MIN, PULSE_MAX)
        local alpha = Lerp(pulse, PULSE_ALPHA_MIN, PULSE_ALPHA_MAX)

        local size  = ICON_SIZE * scale
        local x     = ScrW() * 0.5 - size * 0.5
        local y     = ScrH() - ICON_BOTTOM - size

        -----------------------------------------------------
        -- ФОНОВАЯ ПОДЛОЖКА (мягкое красное свечение)
        -----------------------------------------------------

        surface.SetDrawColor(120, 0, 0, alpha * 0.35)
        surface.SetMaterial(HYSTERIA_MATERIAL)
        surface.DrawTexturedRect(x - 6, y - 6, size + 12, size + 12)

        -----------------------------------------------------
        -- ОСНОВНАЯ ИКОНКА
        -----------------------------------------------------

        surface.SetDrawColor(255, 255, 255, alpha)
        surface.SetMaterial(HYSTERIA_MATERIAL)
        surface.DrawTexturedRect(x, y, size, size)

    end)

end
-- =========================================================
-- BLOOD FRENZY KILL REWARD
-- =========================================================

if SERVER then

    hook.Add("PostEntityTakeDamage", "Bloodthirst_BloodFrenzyKillReward", function(ent, dmginfo, tookDamage)

        if not IsValid(ent) then return end
        if not BloodthirstCanGenerateLeech(ent) then return end

        -- Награда только если сущность действительно умерла
        if ent:Health() > 0 then return end

        local attacker = dmginfo:GetAttacker()

        if not IsValid(attacker) then return end
        if not attacker:IsPlayer() then return end

        -- Ищем Bloodthirst в руках игрока
        local weapon = attacker:GetActiveWeapon()

        if not IsValid(weapon) then return end
        if weapon:GetClass() ~= "weapon_book_bloodthirst" then return end

        -- Blood Frenzy должна быть активна
        if not weapon.BloodFrenzyActive then return end

        -- Защита от повторной выдачи за одну смерть
        if ent.BloodthirstFrenzyRewardGiven then return end
        ent.BloodthirstFrenzyRewardGiven = true

        -- +10 HP
        attacker:SetHealth(attacker:Health() + 5)

        -- +5 Leech
        local leech = attacker:GetNWFloat("BloodLeech", 0)

        attacker:SetNWFloat(
            "BloodLeech",
            leech + 5
        )

    end)

end
if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end

SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "Thaumometer"

SWEP.Purpose      = "A lens of resonant crystal that reveals the hidden aspects within all matter. What the eye cannot see, the Thaumometer will show — and what it shows, you will never forget."
SWEP.Instructions = "Hover on prop/entity - Scan for aspects"

SWEP.Category = "Library of the Banished"
SWEP.SubCategory = "Other"

SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo = "none"

SWEP.HoldType = "slam"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/W_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-4.311, -23.713, -40.958) },
	["ValveBiped.Bip01_R_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -12.934, 0) },
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, -1.437, 0), angle = Angle(-4.311, 40.958, 0) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(0, 0, 0)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/hunter/plates/plate05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.553, 5.972, -1.833), angle = Angle(0, 0, 0), size = Vector(0.75, 0.47, 0.75), color = Color(255, 178, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "MODELS/SHINY", skin = 0, bodygroup = {} },
	["element_name+"] = { type = "Model", model = "models/hunter/plates/plate05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.636, 11.963, -4.815), angle = Angle(0, 0, 67.925), size = Vector(0.75, 0.41, 0.75), color = Color(255, 178, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "MODELS/SHINY", skin = 0, bodygroup = {} },
	["element_name++"] = { type = "Model", model = "models/hunter/plates/plate05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.72, 11.801, -11.734), angle = Angle(0, 0, 117.736), size = Vector(0.75, 0.4, 0.75), color = Color(255, 178, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "MODELS/SHINY", skin = 0, bodygroup = {} },
	["element_name+++"] = { type = "Model", model = "models/hunter/plates/plate05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.749, 6.662, -16.92), angle = Angle(0, 0, 0), size = Vector(0.75, 0.4, 0.75), color = Color(255, 178, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "MODELS/SHINY", skin = 0, bodygroup = {} },
	["element_name++++"] = { type = "Model", model = "models/hunter/plates/plate05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.631, 1.516, -5.293), angle = Angle(0, 0, -63.396), size = Vector(0.75, 0.42, 0.75), color = Color(255, 178, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "MODELS/SHINY", skin = 0, bodygroup = {} },
	["element_name+++++"] = { type = "Model", model = "models/hunter/plates/plate05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.688, 1.536, -11.709), angle = Angle(0, 0, -120), size = Vector(0.75, 0.4, 0.75), color = Color(255, 178, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "MODELS/SHINY", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/hunter/misc/cone2x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.371, 0.483, -5.935), angle = Angle(0, -90, 90), size = Vector(0.16, 0.16, 0.1), color = Color(0, 63, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "models/dog/eyeglass", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.773, 5.364, 1.011), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(250, 217, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/grey_chrome", skin = 0, bodygroup = {} },
	["element_name11+"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.766, -3.654, 0.939), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(220, 0, 255, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/grey_chrome", skin = 0, bodygroup = {} },
	["element_name11++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.821, -3.324, -14.002), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(36, 170, 5, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/grey_chrome", skin = 0, bodygroup = {} },
	["element_name11+++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.724, 4.858, -14.086), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(0, 255, 245, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/grey_chrome", skin = 0, bodygroup = {} },
	["element_name11++++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.834, 8.664, -6.7), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 0, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/grey_chrome", skin = 0, bodygroup = {} },
	["element_name11+++++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.877, -7.344, -6.799), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 251, 0, 255), surpresslightning = true, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/grey_chrome", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/hunter/plates/plate05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.569, 6.232, -1.723), angle = Angle(0, 0, 0), size = Vector(0.75, 0.47, 0.75), color = Color(255, 178, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "MODELS/SHINY", skin = 0, bodygroup = {} },
	["element_name+"] = { type = "Model", model = "models/hunter/plates/plate05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.619, 12.033, -4.936), angle = Angle(0, 0, 67.925), size = Vector(0.75, 0.4, 0.75), color = Color(255, 178, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "MODELS/SHINY", skin = 0, bodygroup = {} },
	["element_name++"] = { type = "Model", model = "models/hunter/plates/plate05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.72, 11.801, -11.734), angle = Angle(0, 0, 117.736), size = Vector(0.75, 0.4, 0.75), color = Color(255, 178, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "MODELS/SHINY", skin = 0, bodygroup = {} },
	["element_name+++"] = { type = "Model", model = "models/hunter/plates/plate05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.749, 6.662, -16.92), angle = Angle(0, 0, 0), size = Vector(0.75, 0.4, 0.75), color = Color(255, 178, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "MODELS/SHINY", skin = 0, bodygroup = {} },
	["element_name++++"] = { type = "Model", model = "models/hunter/plates/plate05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.631, 1.516, -5.293), angle = Angle(0, 0, -63.396), size = Vector(0.75, 0.4, 0.75), color = Color(255, 178, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "MODELS/SHINY", skin = 0, bodygroup = {} },
	["element_name+++++"] = { type = "Model", model = "models/hunter/plates/plate05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.688, 1.536, -11.709), angle = Angle(0, 0, -120), size = Vector(0.75, 0.4, 0.75), color = Color(255, 178, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "MODELS/SHINY", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/hunter/misc/cone2x05.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0.371, 0.483, -5.935), angle = Angle(0, -90, 90), size = Vector(0.16, 0.16, 0.1), color = Color(0, 2, 240, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/dog/eyeglass", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.799, 5.244, 0.892), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(250, 217, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/grey_chrome", skin = 0, bodygroup = {} },
	["element_name11+"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.799, -4.244, 0.892), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(220, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/grey_chrome", skin = 0, bodygroup = {} },
	["element_name11++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.799, -3.244, -13.892), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(36, 170, 5, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/grey_chrome", skin = 0, bodygroup = {} },
	["element_name11+++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.799, 4.244, -13.892), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(0, 255, 245, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/grey_chrome", skin = 0, bodygroup = {} },
	["element_name11++++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.799, 8.244, -6.4), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/grey_chrome", skin = 0, bodygroup = {} },
	["element_name11+++++"] = { type = "Model", model = "models/hunter/misc/sphere025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-0.799, -7.244, -6.4), angle = Angle(0, 0, 0), size = Vector(0.2, 0.2, 0.2), color = Color(255, 251, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/grey_chrome", skin = 0, bodygroup = {} }
}





SWEP.DrawAmmo = false
SWEP.DrawCrosshair = true
SWEP.Primary.Automatic = true
SWEP.Primary.Delay = 1.65
SWEP.Primary.Range = 120

function SWEP:Deploy()
 
    self:SetWeaponHoldType( self.HoldType )
    self.Weapon:SendWeaponAnim( ACT_SLAM_DETONATOR_THROW_DRAW )
    self.Idle = 0
    self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
    return true
end

function SWEP:Initialize()
    self:SetHoldType(self.HoldType)

    self.Idle = 0
    self.IdleTimer = CurTime() + 1
    if SERVER then
        self.NextAbility = 0
    end

    if CLIENT then
        self.VElements = table.FullCopy( self.VElements )
        self.WElements = table.FullCopy( self.WElements )
        self.ViewModelBoneMods = table.FullCopy( self.ViewModelBoneMods )

        self:CreateModels(self.VElements)
        self:CreateModels(self.WElements)

        if IsValid(self:GetOwner()) and (!self.Owner:IsNPC()) then
            local vm = self:GetOwner():GetViewModel()
            if IsValid(vm) then
                self:ResetBonePositions(vm)

                if (self.ShowViewModel == nil or self.ShowViewModel) then
                    vm:SetColor(Color(255,255,255,255))
                else
                    vm:SetColor(Color(255,255,255,1))
                    vm:SetMaterial("debug/debugtranslucentvertexcolor")
                end
            end
        end
    end
end


function SWEP:Think()

if self.IdleTimer <= CurTime() then
if self.Idle == 0 then
self.Idle = 1
end
if SERVER and self.Idle == 1 then
self.Weapon:SendWeaponAnim( ACT_SLAM_THROW_IDLE )
end
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end

end

if CLIENT then

    -- =========================================================
    -- ШРИФТЫ
    -- =========================================================
    surface.CreateFont("ThaumometerTitle", {
        font = "Trebuchet MS",
        size = 24,
        weight = 700,
        antialias = true,
    })

    surface.CreateFont("ThaumometerName", {
        font = "Trebuchet MS",
        size = 20,
        weight = 700,
        antialias = true,
    })

    surface.CreateFont("ThaumometerAmount", {
        font = "Trebuchet MS",
        size = 18,
        weight = 500,
        antialias = true,
    })

    surface.CreateFont("ThaumometerTag", {
        font = "Trebuchet MS",
        size = 18,
        weight = 400,
        antialias = true,
    })

    local SCAN_DISTANCE = 250

    -- =========================================================
    -- ПОЛУЧЕНИЕ АСПЕКТОВ СУЩНОСТИ (только чтение)
    -- =========================================================
    local function GetEntityAspects(ent)
        if not IsValid(ent) then return nil, nil end

        local class = ent:GetClass()
        local mdl   = string.lower(ent:GetModel() or "")

        -- 1. Эссенции первостихий
        if THAUM_ESSENCE_ASPECTS and THAUM_ESSENCE_ASPECTS[class] then
            local aspect = THAUM_ESSENCE_ASPECTS[class]
            return { [aspect] = 2 }, aspect
        end

        -- 2. Пропы
        if class == "prop_physics" then
            if THAUM_ASPECT_ITEMS[mdl] then
                return THAUM_ASPECT_ITEMS[mdl], nil
            end

            if THAUM_ITEM_RULES then
                for _, rule in ipairs(THAUM_ITEM_RULES) do
                    if string.match(mdl, rule.pattern) then
                        return rule.aspects, nil
                    end
                end
            end

            if THAUM_SURFACEPROP_ASPECTS then
                local phys = ent:GetPhysicsObject()
                if IsValid(phys) then
                    local sp = phys:GetMaterial()
                    if sp and THAUM_SURFACEPROP_ASPECTS[string.lower(sp)] then
                        return THAUM_SURFACEPROP_ASPECTS[string.lower(sp)], nil
                    end
                end
            end
        end

        return nil, nil
    end

    -- =========================================================
    -- ИКОНКА АСПЕКТА
    -- =========================================================
    local function GetAspectIcon(aspectId)
        if _G.ASPECT_ICONS and _G.ASPECT_ICONS[aspectId] then
            return Material(_G.ASPECT_ICONS[aspectId])
        end
        return Material("icon16/error.png")
    end

    -- =========================================================
    -- ОТРИСОВКА КАРТОЧКИ АСПЕКТА
    -- =========================================================
    local CARD_W  = 360
    local CARD_H  = 96
    local CARD_GAP = 16

    local function DrawAspectCard(x, y, aspectId, amount)
        local data = THAUM_ASPECTS and THAUM_ASPECTS[aspectId]
        if not data then return end

        -- Фон карточки
        draw.RoundedBox(8, x, y, CARD_W, CARD_H, Color(28, 28, 28, 220))
        surface.SetDrawColor(70, 70, 70, 200)
        surface.DrawOutlinedRect(x, y, CARD_W, CARD_H, 1)

        -- Иконка (слева)
        local iconSize = 56
        local iconX = x + 14
        local iconY = y + (CARD_H - iconSize) * 0.5
        local iconMat = GetAspectIcon(aspectId)
        surface.SetMaterial(iconMat)
        surface.SetDrawColor(255, 255, 255, 255)
        surface.DrawTexturedRect(iconX, iconY, iconSize, iconSize)

        -- Название и количество (справа от иконки)
        local textX = iconX + iconSize + 14

        local name = data.name or aspectId
        draw.SimpleText(name, "ThaumometerName", textX, y + 12, Color(245, 245, 245), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        -- Количество (справа от названия, но в той же строке)
        draw.SimpleText("×" .. tostring(amount), "ThaumometerAmount", x + CARD_W - 14, y + 14, Color(180, 220, 180), TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)

        -- Тэги в столбик
        if data.tags and #data.tags > 0 then
            local tagY = y + 40
            for i = 1, math.min(#data.tags, 3) do
                local tag = data.tags[i]
                draw.SimpleText("• " .. tag, "ThaumometerTag", textX, tagY, Color(150, 150, 150), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
                tagY = tagY + 15
            end
        end
    end

    -- =========================================================
    -- ОТРИСОВКА СПИСКА
    -- =========================================================
    local function DrawAspectList(aspectsTable, title)
        if not aspectsTable or table.IsEmpty(aspectsTable) then return end

        local scrW, scrH = ScrW(), ScrH()

        -- Собираем список
        local list = {}
        for aspect, amount in pairs(aspectsTable) do
            if amount and amount > 0 then
                table.insert(list, { id = aspect, amount = amount })
            end
        end
        if #list == 0 then return end
        table.sort(list, function(a, b) return a.id < b.id end)

        -- Рассчитываем общую высоту
        local totalH = #list * (CARD_H + CARD_GAP) - CARD_GAP
        local titleH = 40
        local startY = scrH * 0.5 - (totalH + titleH) * 0.5
        local startX = scrW * 0.5 - CARD_W * 0.5

        -- Заголовок
        draw.SimpleText(title, "ThaumometerTitle", scrW * 0.5, startY, Color(240, 240, 240), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

        -- Карточки
        local y = startY + titleH
        for _, item in ipairs(list) do
            DrawAspectCard(startX, y, item.id, item.amount)
            y = y + CARD_H + CARD_GAP
        end
    end

    -- =========================================================
    -- HUD
    -- =========================================================
    hook.Add("HUDPaint", "Thaumometer_Scan", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) or wep:GetClass() ~= "weapon_book_thaumometer" then return end

        local tr = ply:GetEyeTrace()
        if not tr.Hit then return end
        if tr.HitPos:Distance(ply:EyePos()) > SCAN_DISTANCE then return end

        local ent = tr.Entity
        if not IsValid(ent) then return end

        local aspects, essenceType = GetEntityAspects(ent)
        if not aspects then return end

        local title = "Thaumic Scan"
        if essenceType then
            local essData = THAUM_ASPECTS and THAUM_ASPECTS[essenceType]
            title = "Essence of " .. (essData and essData.name or essenceType)
        else
            local mdl = ent:GetModel()
            title = "Scan: " .. (mdl and string.GetFileFromFilename(mdl) or ent:GetClass())
        end

        DrawAspectList(aspects, title)
    end)
end
-- =========================================================
-- СЕРВЕРНАЯ ЧАСТЬ: минимальная (атака-заглушка)
-- =========================================================
function SWEP:PrimaryAttack()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end
    if not IsFirstTimePredicted() then return end

    -- Просто анимация удара, без урона (это сканер)
    ply:SetAnimation(PLAYER_ATTACK1)
    self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)

    self:SetNextPrimaryFire(CurTime() + 1)
end

function SWEP:SecondaryAttack() end
function SWEP:Reload() end
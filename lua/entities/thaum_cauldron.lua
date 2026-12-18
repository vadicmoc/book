AddCSLuaFile()

ENT.Type = "anim"
ENT.Base        = "ent_book_sck_base"
ENT.PrintName = "Cauldron"
ENT.Author = "Vadicmoc"
ENT.Category = "Library of the Banished"
ENT.SubCategory = "Thaumaturgy"
ENT.Spawnable = true
ENT.AdminOnly = true

ENT.Model = "models/hunter/tubes/tube1x1x1.mdl"
ENT.WElements = {

	["1element_name"] = { type = "Model", model = "models/props_phx/construct/wood/wood_wire_angle360x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 7), angle = Angle(180, 0, 0), size = Vector(0.65, 0.65, 0.15), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/metalgibs/metal_gibs", skin = 0, bodygroup = {} },
	["1element_name+1"] = { type = "Model", model = "models/props_phx/construct/wood/wood_wire_angle360x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 47.296), angle = Angle(180, 0, 0), size = Vector(0.3, 0.3, 0.3), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/metalgibs/metal_gibs", skin = 0, bodygroup = {} },
	["1element_name11"] = { type = "Model", model = "models/phxtended/tri1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name+1", pos = Vector(18.113, -3, 0), angle = Angle(0, 0, 90), size = Vector(0.2, 0.4, 1), color = Color(116, 116, 116, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/simplyMetallic1", skin = 0, bodygroup = {} },
	["1element_name11+"] = { type = "Model", model = "models/phxtended/tri1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name+1", pos = Vector(-18.113, 3, 0), angle = Angle(0, 180, 90), size = Vector(0.2, 0.4, 1), color = Color(116, 116, 116, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/simplyMetallic1", skin = 0, bodygroup = {} },
	["1element_name11++"] = { type = "Model", model = "models/phxtended/tri1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name+1", pos = Vector(-3, -18.113, 0), angle = Angle(0, 90, 90), size = Vector(0.2, 0.4, 1), color = Color(116, 116, 116, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/simplyMetallic1", skin = 0, bodygroup = {} },
	["1element_name11+++"] = { type = "Model", model = "models/phxtended/tri1x1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "1element_name+1", pos = Vector(3, 18.113, 0), angle = Angle(0, -90, 90), size = Vector(0.2, 0.4, 1), color = Color(116, 116, 116, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "phoenix_storms/simplyMetallic1", skin = 0, bodygroup = {} },
	["1element_name111"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 9.057), angle = Angle(0, 0, 0), size = Vector(0.6, 0.6, 0.6), color = Color(0, 216, 1, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
	["1element_name111+"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 9.057), angle = Angle(0, 15, 0), size = Vector(0.6, 0.6, 0.6), color = Color(0, 216, 1, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
	["1element_name111++"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 9.057), angle = Angle(0, 30, 0), size = Vector(0.6, 0.6, 0.6), color = Color(0, 216, 1, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
	["1element_name111+++"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 9.057), angle = Angle(0, 45, 0), size = Vector(0.6, 0.6, 0.6), color = Color(0, 216, 1, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
	["1element_name111++++++"] = { type = "Model", model = "models/hunter/tubes/circle2x2.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(0, 0, 10), angle = Angle(0, 90, 0), size = Vector(0.6, 0.6, 0.6), color = Color(0, 216, 1, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/weapons/v_slam/new light2", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/hunter/misc/shell2x2a.mdl", bone = "static_prop", rel = "", pos = Vector(0, 0, 47.5), angle = Angle(180, 0, 0), size = Vector(0.65, 0.65, 0.8), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/gibs/metalgibs/metal_gibs", skin = 0, bodygroup = {} }



}

ENT.WElementsJiggle = {
    ["Base"] = true,
}

-- =========================================================
-- НАСТРОЙКИ
-- =========================================================
ENT.AbsorbRadius      = 27    -- радиус сферы над котлом
ENT.AbsorbCenterZ     = 40    -- высота центра сферы над базой котла
ENT.AbsorbInterval    = 1     -- как часто проверяет пропы (сек)
ENT.CraftInterval     = 0.5   -- как часто проверяет уникальные рецепты
ENT.EjectForce        = 400   -- сила выброса результата


-- =========================================================
-- РЕЦЕПТЫ ПО АСПЕКТАМ (1 в 1)
-- =========================================================
ENT.AspectRecipes = {
    -- thaum_cloth из 2 cognitio + 2 pannus
    ["thaum_cloth"] = {
        aspects = {
            ["cognitio"] = 2,
            ["pannus"]   = 2,
        },
        result = "thaum_cloth",
    },
}

-- =========================================================
-- РЕЦЕПТЫ ПО ЭНТИТИ (энтити в Contents + аспекты)
-- =========================================================
-- Формат: ingredients = { ["class"] = count }, aspects = { ["aspect"] = count } (опционально)
ENT.EntityRecipes = {
    -- weapon_book_mantle из 4 thaum_cloth + 6 ordo
    ["weapon_book_mantle"] = {
        ingredients = {
            ["thaum_cloth"] = 4,
        },
        aspects = {
            ["ordo"] = 6,
        },
        result = "weapon_book_mantle",
    },
}

-- =========================================================
-- ЭНТИТИ, КОТОРЫЕ НЕ РАСПАДАЮТСЯ НА АСПЕКТЫ
-- =========================================================
ENT.KeepAsEntity = {
    ["thaum_cloth"] = true,
}

-- =========================================================
-- СЕРВЕР
-- =========================================================
if SERVER then
util.AddNetworkString("Thaum_Cauldron_Sync")

function ENT:SyncAspects()
    net.Start("Thaum_Cauldron_Sync")
        net.WriteEntity(self)
        net.WriteTable(self.Aspects or {})

        local contentList = self.Contents or {}
        net.WriteUInt(#contentList, 16)
        for _, item in ipairs(contentList) do
            net.WriteString(item.class or "")
            net.WriteString(item.name or item.class or "")
        end
    net.Broadcast()
end
function ENT:Initialize()
    self:SetModel(self.Model)
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
    self:SetMaterial("Models/effects/vol_light001")
    self:SetColor(Color(255, 255, 255, 255))
    self:SetRenderMode(1)

    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
        phys:Wake()
		 phys:EnableMotion(false)
    end

    -- Аспекты
    self.Aspects = {}
    if THAUM_ASPECTS then
        for aspect, _ in pairs(THAUM_ASPECTS) do
            self.Aspects[aspect] = 0
        end
    end

    -- Содержимое котла
    self.Contents = {}

    -- Кто уже получал Thaumonomicon (по SteamID)
    self._thaumonomiconGiven = {}

    -- Таймеры
    self.NextAbsorbTime = CurTime() + self.AbsorbInterval
    self.NextCraftTime  = CurTime() + self.CraftInterval
end
    ---------------------------------------------------------
    -- THINK
    ---------------------------------------------------------
    function ENT:Think()
        local now = CurTime()

        if now >= self.NextAbsorbTime then
            self:AbsorbNearbyProps()
            self.NextAbsorbTime = now + self.AbsorbInterval
        end

        if now >= self.NextCraftTime then
            self:TryCraft()
            self.NextCraftTime = now + self.CraftInterval
        end

        self:NextThink(now)
        return true
    end

    ---------------------------------------------------------
    -- ПОГЛОЩЕНИЕ ПРОПОВ И ЭССЕНЦИЙ
    ---------------------------------------------------------
   function ENT:AbsorbNearbyProps()
    local entPos = self:GetPos()
    local sphereCenter = entPos + Vector(0, 0, self.AbsorbCenterZ)

    for _, ent in ipairs(ents.FindInSphere(sphereCenter, self.AbsorbRadius)) do
        if not IsValid(ent) then continue end
        if ent == self then continue end
        if ent:IsPlayer() then continue end
        if ent:IsNPC() then continue end

        local class = ent:GetClass()
        local data = nil

        -- Эссенции
        if THAUM_ESSENCE_ASPECTS and THAUM_ESSENCE_ASPECTS[class] then
            local aspect = THAUM_ESSENCE_ASPECTS[class]
            local amount = math.random(1, 4)
            data = { [aspect] = amount }
        elseif class == "prop_physics" then
            local mdl = string.lower(ent:GetModel() or "")
            data = THAUM_ASPECT_ITEMS[mdl]

            if not data and THAUM_ITEM_RULES then
                for _, rule in ipairs(THAUM_ITEM_RULES) do
                    if string.match(mdl, rule.pattern) then
                        data = rule.aspects
                        break
                    end
                end
            end

            if not data and THAUM_SURFACEPROP_ASPECTS then
                local phys = ent:GetPhysicsObject()
                if IsValid(phys) then
                    local sp = phys:GetMaterial()
                    if sp then
                        data = THAUM_SURFACEPROP_ASPECTS[string.lower(sp)]
                    end
                end
            end
        end

        -- Энтити, которые не распадаются на аспекты — просто «всасываем»
        if self.KeepAsEntity[class] then
            self.Contents[#self.Contents + 1] = {
                class = class,
                name  = ent.PrintName or class,
            }

            local eff = EffectData()
            eff:SetOrigin(ent:GetPos())
            eff:SetScale(1.5)
            eff:SetNormal(Vector(0, 0, 1))
            util.Effect("cball_explode", eff, true, true)

            ent:Remove()
            continue
        end

        if not data then continue end

        for aspect, amount in pairs(data) do
            self.Aspects[aspect] = (self.Aspects[aspect] or 0) + amount
        end

        local eff = EffectData()
        eff:SetOrigin(ent:GetPos())
        eff:SetScale(1.5)
        eff:SetNormal(Vector(0, 0, 1))
        util.Effect("cball_explode", eff, true, true)

        ent:Remove()
    end

    self:SyncAspects()
end
    ---------------------------------------------------------
    -- КРАФТ УНИКАЛЬНЫХ ЭНТИТИ
    ---------------------------------------------------------
        ---------------------------------------------------------
    -- КРАФТ ПО АСПЕКТАМ
    ---------------------------------------------------------
function ENT:TryCraft()
    ---------------------------------------------------------
    -- 1. РЕЦЕПТЫ ПО ЭНТИТИ (Contents + аспекты)
    ---------------------------------------------------------
    if not table.IsEmpty(self.Contents) then
        local counts = {}
        for _, item in ipairs(self.Contents) do
            counts[item.class] = (counts[item.class] or 0) + 1
        end

        for recipeKey, recipe in pairs(self.EntityRecipes) do
            local canCraft = true

            -- Проверка: все нужные энтити есть в достатке
            for class, need in pairs(recipe.ingredients or {}) do
                if (counts[class] or 0) < need then
                    canCraft = false
                    break
                end
            end
            if not canCraft then continue end

            -- Проверка: нет ЛИШНИХ энтити (тех классов, которых нет в рецепте)
            if canCraft then
                for class, cnt in pairs(counts) do
                    if cnt > 0 and not (recipe.ingredients and recipe.ingredients[class]) then
                        canCraft = false
                        break
                    end
                end
            end
            if not canCraft then continue end

            -- Проверка: все нужные аспекты есть в достатке
            if canCraft and recipe.aspects then
                for aspect, need in pairs(recipe.aspects) do
                    if (self.Aspects[aspect] or 0) < need then
                        canCraft = false
                        break
                    end
                end
            end
            if not canCraft then continue end

            -- Проверка: нет ЛИШНИХ аспектов (которых нет в рецепте)
            if canCraft then
                for aspect, cnt in pairs(self.Aspects) do
                    if cnt > 0 and not (recipe.aspects and recipe.aspects[aspect]) then
                        canCraft = false
                        break
                    end
                end
            end
            if not canCraft then continue end

            -- Крафт
            local needToRemove = table.Copy(recipe.ingredients or {})
            local newContents = {}

            for _, item in ipairs(self.Contents) do
                if (needToRemove[item.class] or 0) > 0 then
                    needToRemove[item.class] = needToRemove[item.class] - 1
                else
                    newContents[#newContents + 1] = item
                end
            end
            self.Contents = newContents

            for aspect, need in pairs(recipe.aspects or {}) do
                self.Aspects[aspect] = self.Aspects[aspect] - need
            end

            self:SyncAspects()
            self:SpawnResult(recipe.result)
            return
        end
    end

    ---------------------------------------------------------
    -- 2. РЕЦЕПТЫ ПО АСПЕКТАМ (1 в 1)
    ---------------------------------------------------------
    local current = {}
    for aspect, count in pairs(self.Aspects) do
        if count > 0 then
            current[aspect] = count
        end
    end

    if table.IsEmpty(current) then return end

    -- Если в котле есть энтити — аспектный крафт не должен срабатывать
    if not table.IsEmpty(self.Contents) then return end

    for recipeKey, recipe in pairs(self.AspectRecipes) do
        local needed = recipe.aspects
        local canCraft = true

        for aspect, need in pairs(needed) do
            if (current[aspect] or 0) < need then
                canCraft = false
                break
            end
        end
        if not canCraft then continue end

        -- Нет лишних аспектов
        for aspect, cnt in pairs(current) do
            if cnt > 0 and not needed[aspect] then
                canCraft = false
                break
            end
        end
        if not canCraft then continue end

        for aspect, need in pairs(needed) do
            self.Aspects[aspect] = self.Aspects[aspect] - need
        end

        self:SyncAspects()
        self:SpawnResult(recipe.result)
        return
    end
end
    -- СПАВН РЕЗУЛЬТАТА
    ---------------------------------------------------------
    function ENT:SpawnResult(class)
        local pos = self:GetPos() + Vector(0, 0, 80)
        local angle = math.Rand(0, math.pi * 2)
        local dir = Vector(math.cos(angle), math.sin(angle), 0.5):GetNormalized()

        local ent = ents.Create(class)
        if not IsValid(ent) then return end

        ent:SetPos(pos)
        ent:SetAngles(Angle(0, math.Rand(0, 360), 0))
        ent:Spawn()
        ent:Activate()

        -- Владелец
        if ent.SetOwnerPlayer and IsValid(self.OwnerPlayer) then
            ent:SetOwnerPlayer(self.OwnerPlayer)
        end

        local phys = ent:GetPhysicsObject()
        if IsValid(phys) then
            phys:SetVelocity(dir * self.EjectForce)
        end

        -- Эффект
        local eff = EffectData()
        eff:SetOrigin(pos)
        eff:SetScale(3)
        eff:SetNormal(Vector(0, 0, 1))
        util.Effect("cball_explode", eff, true, true)

        self:EmitSound("ambient/energy/zap" .. math.random(1, 9) .. ".wav", 100, 100)
    end

    ---------------------------------------------------------
    -- УСТАНОВКА ВЛАДЕЛЬЦА
    ---------------------------------------------------------
    function ENT:SetOwnerPlayer(ply)
        self.OwnerPlayer = ply
    end

    function ENT:GetOwnerPlayer()
        return self.OwnerPlayer
    end

    ---------------------------------------------------------
    -- ИСПОЛЬЗОВАНИЕ (открытие меню аспектов)
    ---------------------------------------------------------
    ---------------------------------------------------------
    -- ВЫМЫВАНИЕ АСПЕКТОВ (Shift+E)
    ---------------------------------------------------------
    ---------------------------------------------------------
    -- ВЫМЫВАНИЕ АСПЕКТОВ (Shift+E) — урон всем в радиусе 150
    ---------------------------------------------------------
function ENT:FlushAspects(ply)
    if not IsValid(ply) then return end

    self.NextFlushTime = self.NextFlushTime or {}
    local now = CurTime()
    if (self.NextFlushTime[ply] or 0) > now then return end
    self.NextFlushTime[ply] = now + 1.5

    local total = 0
    for _, count in pairs(self.Aspects) do
        total = total + count
    end

    if total <= 0 and table.IsEmpty(self.Contents) then
        ply:ChatPrint("[Cauldron] Nothing to flush.")
        return
    end

    -- Урон
    local damage = total * math.random(1, 3)
    local entPos = self:GetPos()

    if total > 0 then
        for _, target in ipairs(player.GetAll()) do
            if not IsValid(target) then continue end
            if not target:Alive() then continue end
            if target:GetPos():DistToSqr(entPos) > 150 * 150 then continue end

            local dmg = DamageInfo()
            dmg:SetDamage(damage)
            dmg:SetAttacker(ply)
            dmg:SetInflictor(self)
            dmg:SetDamageType(DMG_ACID)
            dmg:SetDamagePosition(target:WorldSpaceCenter())
            dmg:SetDamageForce(Vector(0, 0, 0))
            target:TakeDamageInfo(dmg)
        end
    end

    -- Очистка аспектов
    for aspect in pairs(self.Aspects) do
        self.Aspects[aspect] = 0
    end

    -- Очистка содержимого (энтити в котле)
    self.Contents = {}

    self:SyncAspects()

    ply:ChatPrint("[Cauldron] Flushed " .. total .. " aspects and all contents.")

    -- Эффекты (как было)
    local eff = EffectData()
    eff:SetOrigin(entPos + Vector(0, 0, 40))
    eff:SetScale(4)
    eff:SetNormal(Vector(0, 0, 1))
    util.Effect("cball_explode", eff, true, true)

    for i = 1, 24 do
        local angle = (i / 24) * math.pi * 2
        local offset = Vector(math.cos(angle), math.sin(angle), 0) * 150

        local eff2 = EffectData()
        eff2:SetOrigin(entPos + offset + Vector(0, 0, 10))
        eff2:SetScale(2)
        eff2:SetNormal(Vector(0, 0, 1))
        util.Effect("StunstickImpact", eff2, true, true)
    end

    self:EmitSound("menus/spill.ogg", 120, 100)
end
    ---------------------------------------------------------
    -- ИСПОЛЬЗОВАНИЕ
    ---------------------------------------------------------
function ENT:Use(ply)
    if not IsValid(ply) then return end

    -- КД на использование E (чтобы чат не спамился при удержании)
    self.NextUseTime = self.NextUseTime or {}
    local now = CurTime()
    if (self.NextUseTime[ply] or 0) > now then return end
    self.NextUseTime[ply] = now + 1.0
   self._thaumonomiconGiven = self._thaumonomiconGiven or {}
    local steamid = ply:SteamID()

    if not self._thaumonomiconGiven[steamid] then
        self._thaumonomiconGiven[steamid] = true

        if not ply:HasWeapon("weapon_book_thaumonomicon") then
            ply:Give("weapon_book_thaumonomicon")
            ply:ChatPrint("[Thaum] You received a Thaumonomicon.")
        end
    end

    -- Shift+E — вымывание аспектов
    if ply:KeyDown(IN_SPEED) then
        self:FlushAspects(ply)
        return
    end
    -- Shift+E — вымывание аспектов
    if ply:KeyDown(IN_SPEED) then
        self:FlushAspects(ply)
        return
    end

    ---------------------------------------------------------
    -- Содержимое (энтити в котле) — { class, name }
    ---------------------------------------------------------
    local contentList = {}
    for _, item in ipairs(self.Contents or {}) do
        if item and item.class then
            contentList[#contentList + 1] = {
                class = item.class,
                name  = item.name or item.class,
            }
        end
    end

    ---------------------------------------------------------
    -- Аспекты
    ---------------------------------------------------------
    local aspectList = {}
    for aspect, count in pairs(self.Aspects) do
        if count > 0 then
            aspectList[#aspectList + 1] = { id = aspect, count = count }
        end
    end

    if #contentList == 0 and #aspectList == 0 then
        ply:ChatPrint("[Cauldron] Empty.")
        return
    end

    -- Содержимое
    if #contentList > 0 then
        ply:ChatPrint("[Cauldron] Contents:")
        local grouped = {}
        local totalContents = 0
        for _, item in ipairs(contentList) do
            local key = item.class
            grouped[key] = grouped[key] or { name = item.name, count = 0 }
            grouped[key].count = grouped[key].count + 1
            totalContents = totalContents + 1
        end
        local sortedContent = {}
        for class, data in pairs(grouped) do
            sortedContent[#sortedContent + 1] = { class = class, name = data.name, count = data.count }
        end
        table.sort(sortedContent, function(a, b) return a.class < b.class end)
        for _, item in ipairs(sortedContent) do
            ply:ChatPrint("  • " .. item.name .. " (" .. item.class .. ") ×" .. item.count)
        end
        ply:ChatPrint("[Cauldron] Total contents: " .. totalContents)
    end

    -- Аспекты
    if #aspectList > 0 then
        table.sort(aspectList, function(a, b) return a.id < b.id end)

        ply:ChatPrint("[Cauldron] Stored aspects:")
        for _, item in ipairs(aspectList) do
            local data = THAUM_ASPECTS and THAUM_ASPECTS[item.id]
            local name = (data and data.name) or item.id
            ply:ChatPrint("  • " .. name .. " ×" .. item.count)
        end

        local total = 0
        for _, item in ipairs(aspectList) do
            total = total + item.count
        end
        ply:ChatPrint("[Cauldron] Total aspects: " .. total)
    end
end

end


-- =========================================================
-- КЛИЕНТ
-- =========================================================
if CLIENT then

    local ASPECT_ICONS = {
        aer = "aspects/tile1.png",
        praecantatio = "aspects/tile2.png",
        aqua = "aspects/tile3.png",
        arbor = "aspects/tile4.png",
        auram = "aspects/tile5.png",
        bestia = "aspects/tile6.png",
        cognitio = "aspects/tile7.png",
        corpus = "aspects/tile8.png",
        exanimis = "aspects/tile9.png",
        fabrico = "aspects/tile10.png",
        ira = "aspects/tile11.png",
        vitreus = "aspects/tile12.png",
        herba = "aspects/tile13.png",
        humanus = "aspects/tile14.png",
        ignis = "aspects/tile15.png",
        instrumentum = "aspects/tile16.png",
        iter = "aspects/tile17.png",
        limus = "aspects/tile18.png",
        lucrum = "aspects/tile19.png",
        lux = "aspects/tile20.png",
        machina = "aspects/tile21.png",
        messis = "aspects/tile22.png",
        metallum = "aspects/tile23.png",
        meto = "aspects/tile24.png",
        mortuus = "aspects/tile25.png",
        motus = "aspects/tile26.png",
        ordo = "aspects/tile27.png",
        pannus = "aspects/tile28.png",
        perfodio = "aspects/tile59.png",
        permutatio = "aspects/tile30.png",
        potentia = "aspects/tile31.png",
        praemunio = "aspects/tile32.png",
        tempestas = "aspects/tile33.png",
        sano = "aspects/tile34.png",
        sensus = "aspects/tile35.png",
        spiritus = "aspects/tile36.png",
        telum = "aspects/tile37.png",
        tenebrae = "aspects/tile39.png",
        terra = "aspects/tile40.png",
        tutamen = "aspects/tile41.png",
        vacuos = "aspects/tile42.png",
        venenum = "aspects/tile43.png",
        victus = "aspects/tile44.png",
        vinculum = "aspects/tile45.png",
        vitium = "aspects/tile46.png",
        volatus = "aspects/tile47.png",
        alienis = "aspects/tile48.png",
        exanimis_alt = "aspects/tile49.png",
        fames = "aspects/tile50.png",
        infernus = "aspects/tile51.png",
        granum = "aspects/tile52.png",
        superbia = "aspects/tile53.png",
        tempus = "aspects/tile54.png",
        volatus_alt = "aspects/tile55.png",
        electrum = "aspects/tile56.png",
        strontio = "aspects/tile57.png",
        lucrum_alt = "aspects/tile58.png",
        perditio = "aspects/tile29.png",
        cognitio_alt = "aspects/tile60.png",
        tela = "aspects/tile61.png",
        vapor = "aspects/tile62.png",
        caelum = "aspects/tile63.png",
        esuria = "aspects/tile64.png",
        saxum = "aspects/tile65.png",
        gula = "aspects/tile66.png",
        tonitrus = "aspects/tile67.png",
        vitreus_alt = "aspects/tile68.png",
        luxuria = "aspects/tile69.png",
        radio = "aspects/tile70.png",
        nebrisum = "aspects/tile71.png",
        obscurus = "aspects/tile72.png",
        ignis_alt = "aspects/tile73.png",
        arcanum = "aspects/tile74.png",
        draco = "aspects/tile75.png",
        aer_alt = "aspects/tile76.png",
        banished = "aspects/tile0.png",
    }

    local ICON_MATS = {}
    for id, path in pairs(ASPECT_ICONS) do
        ICON_MATS[id] = Material(path, "noclamp smooth mips")
    end

    local BG_MAT = Material("models/effects/portalrift_sheet")

-- Кеш клиентских моделей для превью содержимого
-- Кеш PNG-иконок содержимого
local CONTENT_ICONS = {}
local CONTENT_ICON_PATH = "entities/%s.png"  -- materials/entities/<class>.png

local function GetContentIcon(class)
    if CONTENT_ICONS[class] ~= nil then
        return CONTENT_ICONS[class] or nil
    end

    local path = string.format(CONTENT_ICON_PATH, class)
    if not file.Exists("materials/" .. path, "GAME") then
        CONTENT_ICONS[class] = false
        return nil
    end

    local mat = Material(path, "noclamp smooth mips")
    if not mat or mat:IsError() then
        CONTENT_ICONS[class] = false
        return nil
    end

    CONTENT_ICONS[class] = mat
    return mat
end

   net.Receive("Thaum_Cauldron_Sync", function()
    local ent = net.ReadEntity()
    if not IsValid(ent) then return end

    ent.ClientAspects = net.ReadTable() or {}

    local count = net.ReadUInt(16)
    ent.ClientContents = {}
    for i = 1, count do
        local class = net.ReadString()
        local name  = net.ReadString()
        ent.ClientContents[i] = { class = class, name = name }
    end
end)

    local SPRITE_SIZE = 18
    local PER_ROW     = 4
    local GAP_X       = 26
    local GAP_Y       = 26

    -- Иконки рисуем в ENT:Draw (спрайты работают нормально)
function ENT:Draw()
    self:DrawModel()

    local ply = LocalPlayer()
    if not IsValid(ply) then return end

    local center = self:GetPos() + Vector(0, 0, self.AbsorbCenterZ or 40)
    if ply:EyePos():Distance(center) > 800 then return end

    render.SetColorMaterial()
    render.DrawSphere(center, self.AbsorbRadius or 27, 12, 12, Color(0, 255, 150, 15))

    local contents = self.ClientContents or {}
    local contentList = {}
    for _, item in ipairs(contents) do
        contentList[#contentList + 1] = item
    end

    local aspects = self.ClientAspects or {}
    local aspectList = {}
    for aspect, count in pairs(aspects) do
        if count > 0 then
            aspectList[#aspectList + 1] = { id = aspect, count = count }
        end
    end
    table.sort(aspectList, function(a, b) return a.id < b.id end)

    if #contentList == 0 and #aspectList == 0 then return end

    local totalWidth = (PER_ROW - 1) * GAP_X
    local startX = -totalWidth * 0.5
    local basePos = self:GetPos() + Vector(0, 0, 85)

    local ang = (ply:EyePos() - basePos):Angle()
    ang:RotateAroundAxis(ang:Right(), 90)

    local aspectRows = math.ceil(#aspectList / PER_ROW)
    local CONTENT_ROW_HEIGHT = GAP_Y + 22
    local contentBaseOffset = -(aspectRows * GAP_Y) - 10

    ---------------------------------------------------------
    -- Содержимое (PNG-иконки)
    ---------------------------------------------------------
    -- Группируем для отображения: одинаковые классы — один значок с ×N
    local contentGroups = {}
    for _, item in ipairs(contentList) do
        local key = item.class
        contentGroups[key] = contentGroups[key] or { name = item.name, count = 0 }
        contentGroups[key].count = contentGroups[key].count + 1
    end

    local contentUnique = {}
    for class, data in pairs(contentGroups) do
        contentUnique[#contentUnique + 1] = { class = class, name = data.name, count = data.count }
    end
    table.sort(contentUnique, function(a, b) return a.class < b.class end)

    for i, item in ipairs(contentUnique) do
        local row = math.floor((i - 1) / PER_ROW)
        local col = (i - 1) % PER_ROW

        local iconPos = basePos
            + ang:Right() * (startX + col * GAP_X)
            + ang:Up()    * (contentBaseOffset - row * CONTENT_ROW_HEIGHT)

        render.SetMaterial(BG_MAT)
        render.DrawSprite(iconPos, SPRITE_SIZE + 6, SPRITE_SIZE + 6, Color(0, 0, 0, 220))

        local icon = GetContentIcon(item.class)
        if icon then
            render.SetMaterial(icon)
            render.DrawSprite(iconPos, SPRITE_SIZE, SPRITE_SIZE, Color(255, 255, 255, 255))
        else
            render.SetMaterial(BG_MAT)
            render.DrawSprite(iconPos, SPRITE_SIZE, SPRITE_SIZE, Color(120, 120, 120, 220))
        end
    end

    ---------------------------------------------------------
    -- Аспекты
    ---------------------------------------------------------
    for i, item in ipairs(aspectList) do
        local mat = ICON_MATS[item.id]
        if not mat or mat:IsError() then continue end

        local row = math.floor((i - 1) / PER_ROW)
        local col = (i - 1) % PER_ROW

        local iconPos = basePos
            + ang:Right() * (startX + col * GAP_X)
            + ang:Up()    * (-row * GAP_Y)

        render.SetMaterial(BG_MAT)
        render.DrawSprite(iconPos, SPRITE_SIZE + 2, SPRITE_SIZE + 2, Color(0, 0, 0, 200))

        render.SetMaterial(mat)
        render.DrawSprite(iconPos, SPRITE_SIZE, SPRITE_SIZE, Color(255, 255, 255, 255))
    end
end
hook.Add("HUDPaint", "Thaum_Cauldron_Labels", function()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end

    for _, ent in ipairs(ents.FindByClass("thaum_cauldron")) do
        if not IsValid(ent) then continue end

        local center = ent:GetPos() + Vector(0, 0, ent.AbsorbCenterZ or 40)
        if ply:EyePos():Distance(center) > 800 then continue end

        local aspects = ent.ClientAspects or {}
        local aspectList = {}
        for aspect, count in pairs(aspects) do
            if count > 0 then
                aspectList[#aspectList + 1] = { id = aspect, count = count }
            end
        end
        table.sort(aspectList, function(a, b) return a.id < b.id end)

        local contents = ent.ClientContents or {}

        if #aspectList == 0 and #contents == 0 then continue end

        local totalWidth = (PER_ROW - 1) * GAP_X
        local startX = -totalWidth * 0.5
        local basePos = ent:GetPos() + Vector(0, 0, 85)

        local ang = (ply:EyePos() - basePos):Angle()
        ang:RotateAroundAxis(ang:Right(), 90)

        local aspectRows = math.ceil(#aspectList / PER_ROW)
        local CONTENT_ROW_HEIGHT = GAP_Y + 22
        local contentBaseOffset = -(aspectRows * GAP_Y) - 10

        ---------------------------------------------------------
        -- Подписи содержимого
        ---------------------------------------------------------
        local contentGroups = {}
        for _, item in ipairs(contents) do
            local key = item.class
            contentGroups[key] = contentGroups[key] or { name = item.name, count = 0 }
            contentGroups[key].count = contentGroups[key].count + 1
        end

        local contentUnique = {}
        for class, data in pairs(contentGroups) do
            contentUnique[#contentUnique + 1] = { class = class, name = data.name, count = data.count }
        end
        table.sort(contentUnique, function(a, b) return a.class < b.class end)

        for i, item in ipairs(contentUnique) do
            local row = math.floor((i - 1) / PER_ROW)
            local col = (i - 1) % PER_ROW

            local iconPos = basePos
                + ang:Right() * (startX + col * GAP_X)
                + ang:Up()    * (contentBaseOffset - row * CONTENT_ROW_HEIGHT)

            local textPos = iconPos - ang:Right() * (SPRITE_SIZE * 0.75)
            local screen = textPos:ToScreen()
            if not screen.visible then continue end

            draw.SimpleText(
                "×" .. item.count,
                "DermaDefaultBold",
                screen.x, screen.y,
                Color(255, 240, 180),
                TEXT_ALIGN_RIGHT,
                TEXT_ALIGN_CENTER
            )
        end

        ---------------------------------------------------------
        -- Подписи аспектов
        ---------------------------------------------------------
        for i, item in ipairs(aspectList) do
            local row = math.floor((i - 1) / PER_ROW)
            local col = (i - 1) % PER_ROW

            local iconPos = basePos
                + ang:Right() * (startX + col * GAP_X)
                + ang:Up()    * (-row * GAP_Y)

            local textPos = iconPos + ang:Right() * (SPRITE_SIZE * 0.75)
            local screen = textPos:ToScreen()
            if not screen.visible then continue end

            draw.SimpleText(
                "×" .. item.count,
                "DermaDefaultBold",
                screen.x, screen.y,
                Color(255, 255, 255),
                TEXT_ALIGN_LEFT,
                TEXT_ALIGN_CENTER
            )
        end
    end
end)


end
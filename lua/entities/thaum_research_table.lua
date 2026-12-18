AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "ent_book_sck_base"
ENT.PrintName = "Thaumaturgy Table"
ENT.Author = "Vadicmoc"
ENT.Category = "Library of the Banished"
ENT.SubCategory = "Thaumaturgy"
ENT.Spawnable = true
ENT.AdminOnly = false
ENT.Model       = "models/props_c17/FurnitureTable003a.mdl"

if CLIENT then
    function ENT:Draw()
        self:DrawModel()

        local ang = LocalPlayer():EyeAngles()
        local pos = self:GetPos() + Vector(0,0,30)
        cam.Start3D2D(pos, Angle(0, ang.y-90, 90), 0.2)
            draw.SimpleText("Thaumaturgy Table", "DermaLarge", 0, 0, Color(155,0,155), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        cam.End3D2D()
    end
end
ENT.WElements = {
	["1element_name1"] = { type = "Model", model = "models/hunter/plates/plate025x025.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name+++", pos = Vector(0.21, 0.102, -1.665), angle = Angle(0, 0, 0), size = Vector(0.98, 1.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_combine/stasisfield_beam", skin = 0, bodygroup = {} },
	["element_name"] = { type = "Model", model = "models/props_c17/metalPot001a.mdl", bone = "static_prop", rel = "", pos = Vector(-0.26, -17.447, 14.375), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+"] = { type = "Model", model = "models/props_c17/lamp001a.mdl", bone = "static_prop", rel = "", pos = Vector(0, 16.842, 21.51), angle = Angle(0, 0, 0), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++"] = { type = "Model", model = "models/props_junk/TrashDumpster02b.mdl", bone = "static_prop", rel = "", pos = Vector(-0.25, 0.791, 10.853), angle = Angle(0, 0, 0), size = Vector(0.25, 0.4, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+++"] = { type = "Model", model = "models/props_junk/MetalBucket02a.mdl", bone = "static_prop", rel = "", pos = Vector(-5.145, -0.178, 14.782), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++++"] = { type = "Model", model = "models/props_c17/furnitureStove001a.mdl", bone = "static_prop", rel = "", pos = Vector(7.07, 0, 10.88), angle = Angle(0, 0, 0), size = Vector(0.3, 0.3, 0.01), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+++++"] = { type = "Model", model = "models/props_junk/glassjug01.mdl", bone = "static_prop", rel = "", pos = Vector(4.062, 3.408, 11.139), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 234, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++++++"] = { type = "Model", model = "models/props_junk/glassjug01.mdl", bone = "static_prop", rel = "", pos = Vector(4.062, -3.408, 11.139), angle = Angle(0, 113.208, 0), size = Vector(0.5, 0.5, 0.5), color = Color(0, 255, 27, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+++++++"] = { type = "Model", model = "models/props_junk/glassjug01.mdl", bone = "static_prop", rel = "", pos = Vector(8.062, -3.408, 11.139), angle = Angle(0, -18.113, 0), size = Vector(0.5, 0.5, 0.5), color = Color(248, 0, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++++++++"] = { type = "Model", model = "models/props_junk/glassjug01.mdl", bone = "static_prop", rel = "", pos = Vector(8.062, 3.408, 11.139), angle = Angle(0, -101.887, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+++++++++"] = { type = "Model", model = "models/props_junk/garbage_plasticbottle003a.mdl", bone = "static_prop", rel = "", pos = Vector(-7.344, -12.922, 16.723), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name++++++++++"] = { type = "Model", model = "models/props_junk/garbage_plasticbottle002a.mdl", bone = "static_prop", rel = "", pos = Vector(-6.211, 12.61018, 15.407), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name+++++++++++"] = { type = "Model", model = "models/props_lab/jar01a.mdl", bone = "static_prop", rel = "", pos = Vector(7.607, -12.815, 15.157), angle = Angle(0, -36.226, 0), size = Vector(0.5, 0.5, 0.6), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }

}

ENT.WElementsJiggle = {
    ["Base"] = true,
}

-- =========================================================
-- ЗВУКИ (ЗАМЕНИТЕ ПУТИ НА СВОИ)
-- =========================================================
local THAUM_SOUNDS = {
    open         = { "menus/craftstart.ogg" },
    close        = { "menus/craftfail.ogg" },
    cancel       = { "menus/wandfail.ogg" },
    start        = { 
	"menus/wand1.ogg",
	"menus/wand2.ogg",
	"menus/wand3.ogg"
	},
    complete     = { "menus/learn.ogg" },
    place        = { 
		"menus/write1.ogg",
	"menus/write2.ogg"
	},
    remove       = { "menus/erase.ogg" },
    clear        = { "menus/erase.ogg" },
    sacrifice    = { "menus/jacobs.ogg" },
    scroll       = { "menus/upgrade.ogg" },
    craft_insert = {
	"menus/bubble1.ogg",
	"menus/bubble2.ogg",
	"menus/bubble3.ogg",
	"menus/bubble4.ogg"
	},
    craft_click  = {
	"menus/bubble1.ogg",
	"menus/bubble2.ogg",
	"menus/bubble3.ogg",
	"menus/bubble4.ogg"
	},
    hover        = {
        "menus/hober.ogg"
    }
}
local function PickThaumSound(soundKey)
    local list = THAUM_SOUNDS[soundKey]
    if not list or #list == 0 then return nil end
    return list[math.random(#list)]
end
-- =========================================================
-- СЕТЕВОЙ ЗВУК
-- =========================================================
if SERVER then
    util.AddNetworkString("Thaum_PlaySound")

    -- Кулдаун по ключу звука (в секундах)
    local THAUM_SOUND_COOLDOWN = {
        open         = 0.5,
        close        = 0.5,
        cancel       = 0.5,
        start        = 0.5,
        complete     = 0.5,
        place        = 3,
        remove       = 0.1,
        clear        = 0.3,
        sacrifice    = 0.3,
        scroll       = 0.5,
        craft_insert = 0.1,
        craft_click  = 0.3,
        hover        = 0.15,
    }

      function ENT:PlayThaumSound(soundKey, ply)
        local sound = PickThaumSound(soundKey)
        if not sound then return end

        self._thaumSoundCooldowns = self._thaumSoundCooldowns or {}
        local cd = THAUM_SOUND_COOLDOWN[soundKey] or 0.2
        local now = CurTime()

        if (self._thaumSoundCooldowns[soundKey] or 0) > now then
            return
        end
        self._thaumSoundCooldowns[soundKey] = now + cd

        net.Start("Thaum_PlaySound")
            net.WriteString(sound)
            net.WriteEntity(self)
        if IsValid(ply) then
            net.Send(ply)
        else
            net.Broadcast()
        end
    end
end

if CLIENT then
    -- Кулдаун на клиенте — чтобы не спамить локальные звуки
    local THAUM_SOUND_COOLDOWN_CL = {
        open         = 0.5,
        close        = 0.5,
        cancel       = 0.5,
        start        = 0.5,
        complete     = 0.5,
        place        = 0.1,
        remove       = 0.1,
        clear        = 0.3,
        sacrifice    = 0.3,
        scroll       = 0.5,
        craft_insert = 0.1,
        craft_click  = 0.3,
        hover        = 0.15,
    }

    net.Receive("Thaum_PlaySound", function()
        local sound = net.ReadString()
        local ent   = net.ReadEntity()

        if not sound or sound == "" then return end

        if IsValid(ent) then
            ent:EmitSound(sound, 75, 100)
        else
            surface.PlaySound(sound)
        end
    end)

    -- Клиентская версия PlayThaumSound: играет локально, с кулдауном
       function ENT:PlayThaumSound(soundKey, ply)
        local sound = PickThaumSound(soundKey)
        if not sound then return end

        self._thaumSoundCooldownsCL = self._thaumSoundCooldownsCL or {}
        local cd = THAUM_SOUND_COOLDOWN_CL[soundKey] or 0.2
        local now = CurTime()

        if (self._thaumSoundCooldownsCL[soundKey] or 0) > now then
            return
        end
        self._thaumSoundCooldownsCL[soundKey] = now + cd

        if IsValid(self) then
            self:EmitSound(sound, 75, 100)
        else
            surface.PlaySound(sound)
        end
    end
end

-- =========================================================
-- СЕРВЕРНАЯ ЧАСТЬ
-- =========================================================
if SERVER then
    util.AddNetworkString("Thaum_CompleteResearch")
    util.AddNetworkString("Thaum_CancelResearch")
    util.AddNetworkString("Thaum_PlaceAspect")
    util.AddNetworkString("Thaum_RemoveAspect")
    util.AddNetworkString("Thaum_ClearBoard")
    util.AddNetworkString("Thaum_Craft")
    util.AddNetworkString("Thaum_OpenResearchMenu")

    net.Receive("Thaum_PlaceAspect", function(_, ply)
        -- буфер чисто клиентский
    end)

    -- Завершение исследования
    net.Receive("Thaum_CompleteResearch", function(_, ply)
        local ent = net.ReadEntity()
        local board = net.ReadTable()

        if not IsValid(ent) then return end
        if ent:GetClass() ~= "thaum_research_table" then return end
        if not ply:Alive() then return end

        if not ent.ActiveResearch or not ent.ActiveResearch.id then return end

        local nodes = ent.ActiveResearch.nodes or {}
        local corners = {
            {x = 0, y = 7},
            {x = 7, y = 0},
            {x = 0, y = 0},
            {x = 7, y = 7}
        }

         local function IsValidEdge(a, b)
            if not a or not b then return false end
            if a == b then return false end

            local dataA = THAUM_ASPECTS and THAUM_ASPECTS[a]
            local dataB = THAUM_ASPECTS and THAUM_ASPECTS[b]

            if not dataA or not dataB then return false end
            if not dataA.tags or not dataB.tags then return false end

            for _, tA in ipairs(dataA.tags) do
                for _, tB in ipairs(dataB.tags) do
                    if tA == tB then return true end
                end
            end

            return false
        end

        local nodeList = {}
        for i = 1, math.min(#nodes, 4) do
            local corner = corners[i]
            local key = corner.x .. "_" .. corner.y
            if board[key] then
                table.insert(nodeList, {x = corner.x, y = corner.y, aspect = board[key]})
            end
        end

        if #nodeList < 2 then
            ply:ChatPrint("[Thaum] Not enough research nodes on board")
            return
        end

        local visited = {}
        local queue = { nodeList[1] }
        visited[nodeList[1].x .. "_" .. nodeList[1].y] = true

        local head = 1
        while head <= #queue do
            local cur = queue[head]
            head = head + 1

            local offsets = { {1,0}, {-1,0}, {0,1}, {0,-1} }
            for _, ofs in ipairs(offsets) do
                local nx, ny = cur.x + ofs[1], cur.y + ofs[2]
                local nkey = nx .. "_" .. ny
                if board[nkey] and not visited[nkey] then
                    if IsValidEdge(cur.aspect, board[nkey]) then
                        visited[nkey] = true
                        table.insert(queue, {x = nx, y = ny, aspect = board[nkey]})
                    end
                end
            end
        end

        for _, node in ipairs(nodeList) do
            if not visited[node.x .. "_" .. node.y] then
                ply:ChatPrint("[Thaum] Research nodes are not connected!")
                return
            end
        end

        local needed = {}
        for _, aspect in pairs(board or {}) do
            if aspect and aspect ~= "" then
                needed[aspect] = (needed[aspect] or 0) + 1
            end
        end

        for aspect, count in pairs(needed) do
            if (ent.Aspects[aspect] or 0) < count then
                ply:ChatPrint("[Thaum] Not enough " .. aspect .. " (need " .. count .. ")")
                return
            end
        end

        for aspect, count in pairs(needed) do
            ent.Aspects[aspect] = ent.Aspects[aspect] - count
        end

        local researchId = ent.ActiveResearch.id

        ent.ActiveResearch.completed = true
        ent.ActiveResearch.placedAspects = board

        local researchData = THAUM_RESEARCHES and THAUM_RESEARCHES[researchId]

        if researchData and researchData.reward then
            local ok, err = pcall(researchData.reward, ply, ent)
            if not ok then
                print("[THAUM-SV] Reward error:", err)
            end
        end

               -- ЗВУК: завершение исследования
        ent:PlayThaumSound("complete", ply)

        ---------------------------------------------------------
        -- СПАВН «ВЕЧНОГО» СВИТКА С ЭТИМ ЖЕ ИССЛЕДОВАНИЕМ
        ---------------------------------------------------------
        local scrollClass = "thaum_scroll"
        if researchData and researchData.tier then
            scrollClass = "thaum_scroll_t" .. researchData.tier
        end

        -- Если такого класса нет — fallback на базовый
        if not scripted_ents.GetStored(scrollClass) then
            scrollClass = "thaum_scroll"
        end

                local scroll = ents.Create(scrollClass)
        if IsValid(scroll) then
            local spawnPos = ent:GetPos() + ent:GetForward() * 40 + Vector(0, 0, 10)

            scroll:SetPos(spawnPos)
            scroll:SetAngles(Angle(0, ent:GetAngles().y, 0))

            -- Помечаем как «вечный» и фиксируем исследование
            scroll.NoConsume   = true
            scroll.ResearchId  = researchId
            scroll.Tier        = researchData and researchData.tier or 1

            -- Название свитка = название исследования
            scroll.CustomName = researchData and researchData.name or researchId

            scroll:Spawn()
            scroll:Activate()

            ply:ChatPrint("[Thaum] A reusable scroll \"" .. (scroll.CustomName or researchId) .. "\" has appeared near the table.")
        end

        net.Start("Thaum_OpenResearchMenu")
            net.WriteEntity(ent)
            net.WriteTable(ent.Aspects or {})
            net.WriteTable(ent.ActiveResearch or {})
        net.Send(ply)

        print("[THAUM-SV] Research completed:", ent.ActiveResearch.name)
    end)

    -- Отмена исследования
    net.Receive("Thaum_CancelResearch", function(_, ply)
        local ent = net.ReadEntity()

        if not IsValid(ent) then return end
        if ent:GetClass() ~= "thaum_research_table" then return end

        ent.ActiveResearch = {
            id = nil,
            name = nil,
            completed = false,
            nodes = {},
            placedAspects = {}
        }

        -- ЗВУК: отмена исследования
        ent:PlayThaumSound("cancel", ply)

        net.Start("Thaum_OpenResearchMenu")
            net.WriteEntity(ent)
            net.WriteTable(ent.Aspects or {})
            net.WriteTable(ent.ActiveResearch or {})
        net.Send(ply)

        print("[THAUM-SV] Research cancelled")
    end)

    function ENT:Initialize()
        self:SetModel("models/props_c17/FurnitureTable003a.mdl")

        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)

        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
        end

        self.Aspects = {}

        if THAUM_ASPECTS then
            for aspect, _ in pairs(THAUM_ASPECTS) do
                self.Aspects[aspect] = 0
            end
        else
            print("[THAUM] ERROR: THAUM_ASPECTS is nil")
        end

        self.ActiveResearch = {
            id = nil,
            name = nil,
            completed = false,
            nodes = {},
            placedAspects = {}
        }
    end
function ENT:GetNearbyResearchProp()
    local radius = 150

    for _, ent in ipairs(ents.FindInSphere(self:GetPos(), radius)) do
        if not IsValid(ent) then continue end

        -- 0. Эссенции первостихий
        if THAUM_ESSENCE_ASPECTS and THAUM_ESSENCE_ASPECTS[ent:GetClass()] then
            return ent
        end

        -- Дальше только prop_physics
        if ent:GetClass() ~= "prop_physics" then continue end

        local mdl = string.lower(ent:GetModel() or "")

        if THAUM_ASPECT_ITEMS[mdl] then
            return ent
        end

        if THAUM_ITEM_RULES then
            for _, rule in ipairs(THAUM_ITEM_RULES) do
                if string.match(mdl, rule.pattern) then
                    return ent
                end
            end
        end

        if THAUM_SURFACEPROP_ASPECTS then
            local phys = ent:GetPhysicsObject()
            if IsValid(phys) then
                local sp = phys:GetMaterial()
                if sp and THAUM_SURFACEPROP_ASPECTS[string.lower(sp)] then
                    return ent
                end
            end
        end
    end

    return nil
end
    function ENT:GetNearbyResearchScroll()
        for _, ent in ipairs(ents.FindInSphere(self:GetPos(), 100)) do
            if not IsValid(ent) then continue end
            if ent:GetClass() == "thaum_scroll" 
                or string.StartWith(ent:GetClass(), "thaum_scroll_t") then
                return ent
            end
        end
        return nil
    end
	    function ENT:StartResearchById(researchId)
        local data = THAUM_RESEARCHES and THAUM_RESEARCHES[researchId]
        if not data then
            print("[THAUM] Research data missing: " .. tostring(researchId))
            return false
        end

        self.ActiveResearch = {
            id = researchId,
            name = data.name,
            tier = data.tier,
            completed = false,
            nodes = table.Copy(data.nodes or {}),
            placedAspects = {},
            rewardText = data.rewardText,
        }

        print("[THAUM] Started research:", researchId)
        return true
    end

    function ENT:StartRandomResearch(scrollTier)
        scrollTier = scrollTier or 1

        local pool = THAUM_RESEARCH_TIERS and THAUM_RESEARCH_TIERS[scrollTier]

        if not pool or #pool <= 0 then
            pool = {}
            for id, _ in pairs(THAUM_RESEARCHES) do
                table.insert(pool, id)
            end
        end

        if #pool <= 0 then
            print("[THAUM] No researches found for tier " .. tostring(scrollTier))
            return false
        end

        local id = table.Random(pool)
        return self:StartResearchById(id)
    end

function ENT:GetSurfacePropAspects(ent)
    if not IsValid(ent) then return nil end

    local phys = ent:GetPhysicsObject()
    if not IsValid(phys) then return nil end

    local surfaceProp = phys:GetMaterial()
    if not surfaceProp or surfaceProp == "" then return nil end

    local aspects = THAUM_SURFACEPROP_ASPECTS[string.lower(surfaceProp)]
    return aspects
end

function ENT:ConsumeProp(ent)
    if not IsValid(ent) then return false end

    local class = ent:GetClass()
    local data  = nil

    ---------------------------------------------------------
    -- 0. ЭССЕНЦИИ ПЕРВОСТИХИЙ
    ---------------------------------------------------------
    if THAUM_ESSENCE_ASPECTS and THAUM_ESSENCE_ASPECTS[class] then
        local aspect = THAUM_ESSENCE_ASPECTS[class]
        local amount = math.random(1, 4)
        data = { [aspect] = amount }
    end

    ---------------------------------------------------------
    -- 1. prop_physics: THAUM_ASPECT_ITEMS / RULES / surfaceprop
    ---------------------------------------------------------
    if not data and class == "prop_physics" then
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

    if not data then return false end

    for aspect, amount in pairs(data) do
        self.Aspects[aspect] = (self.Aspects[aspect] or 0) + amount
    end

    local effect = EffectData()
    effect:SetOrigin(ent:GetPos())
    util.Effect("cball_explode", effect)

    ent:Remove()

    self:PlayThaumSound("sacrifice")

    return true
end
        function ENT:Use(ply)
        if not IsValid(ply) then return end

        -- Выдача таумометра при первом открытии
        if not self._thaumometerGiven then
            self._thaumometerGiven = {}
        end

        if not self._thaumometerGiven[ply] then
            self._thaumometerGiven[ply] = true

            if not ply:HasWeapon("weapon_book_thaumometer") then
                ply:Give("weapon_book_thaumometer")
                ply:ChatPrint("[Thaum] You received a Thaumometer.")
            end
        end

        -- ЗВУК: открытие стола
        self:PlayThaumSound("open", ply)

        net.Start("Thaum_OpenResearchMenu")
            net.WriteEntity(self)
            net.WriteTable(self.Aspects or {})
            net.WriteTable(self.ActiveResearch or {})
        net.Send(ply)
    end

    net.Receive("Thaum_Craft", function(_, ply)
        local ent   = net.ReadEntity()
        local left  = net.ReadString()
        local right = net.ReadString()

        if not IsValid(ent) then return end
        if ent:GetClass() ~= "thaum_research_table" then return end
        if not ply:Alive() then return end

        local function TakeAspectSafe(id)
            if ent.Aspects[id] and ent.Aspects[id] > 0 then
                ent.Aspects[id] = ent.Aspects[id] - 1
                return true
            end
            return false
        end

        if not left or not right then return end

        if not TakeAspectSafe(left) then return end
        if not TakeAspectSafe(right) then return end

        local result = THAUM_RECIPES and THAUM_RECIPES[left .. "_" .. right]
            or THAUM_RECIPES[right .. "_" .. left]
            or "banished"

        ent.Aspects[result] = (ent.Aspects[result] or 0) + 1

        -- ЗВУК: нажатие кнопки крафта
        ent:PlayThaumSound("craft_click", ply)

        net.Start("Thaum_OpenResearchMenu")
            net.WriteEntity(ent)
            net.WriteTable(ent.Aspects)
            net.WriteTable(ent.ActiveResearch or {})
        net.Send(ply)
    end)

    hook.Add("KeyPress", "ThaumResearchConsume", function(ply, key)
        if key ~= IN_RELOAD then return end

        local tr = ply:GetEyeTrace()
        local ent = tr.Entity

        if not IsValid(ent) then return end
        if ent:GetClass() ~= "thaum_research_table" then return end

        local scroll = ent:GetNearbyResearchScroll()

        if IsValid(scroll) then
            if not ent.ActiveResearch.id then
                -- Если свиток задаёт конкретное исследование — используем его
                if scroll.ResearchId then
                    ent:StartResearchById(scroll.ResearchId)
                else
                    ent:StartRandomResearch(scroll.Tier or 1)
                end

                ent:PlayThaumSound("scroll", ply)

                -- Не тратим свиток, если NoConsume = true
                if not scroll.NoConsume then
                    scroll:Remove()
                end
            end
            return
        end

        local prop = ent:GetNearbyResearchProp()

        if IsValid(prop) then
            ent:ConsumeProp(prop)
        end
    end)

    function ENT:GetAspectAmount(id)
        return self.Aspects[id] or 0
    end

    function ENT:AddAspect(id, amount)
        self.Aspects[id] = (self.Aspects[id] or 0) + amount
    end

    function ENT:TakeAspect(id, amount)
        local current = self:GetAspectAmount(id)
        if current < amount then
            return false
        end
        self.Aspects[id] = current - amount
        return true
    end
end

THAUM_RECIPES = {
    -- =====================================================
    -- ПЕРВОСТИХИИ (базовые)
    -- =====================================================
    -- aer, aqua, ignis, terra, ordo, perditio — не крафтятся.

    -- =====================================================
    -- УРОВЕНЬ 1: пары базовых
    -- =====================================================
    aer_ignis       = "praecantatio",
    aer_aqua        = "tempestas",
    aer_terra       = "motus",
    aer_ordo        = "caelum",
    aer_perditio    = "vacuos",

    aqua_ignis      = "vapor",
    aqua_terra      = "limus",
    aqua_ordo       = "sano",
    aqua_perditio   = "venenum",

    ignis_terra     = "saxum",
    ignis_ordo      = "lux",
    ignis_perditio  = "infernus",

    terra_ordo      = "metallum",
    ordo_perditio   = "permutatio",

    -- =====================================================
    -- УРОВЕНЬ 2: базовый + уровень 1
    -- =====================================================
    -- Природа
    terra_vapor     = "herba",
    aqua_herba      = "arbor",
    terra_herba     = "granum",
    herba_terra     = "arbor",          -- альтернатива
    terra_granum    = "messis",
    terra_victus    = "corpus",
    aqua_bestia     = "bestia",
    terra_bestia    = "corpus",         -- альтернатива
    herba_victus    = "granum",         -- альтернатива
    granum_messis   = "messis",         -- альтернатива

    -- Смерть
    corpus_perditio = "mortuus",
    mortuus_spiritus = "exanimis",
    corpus_aqua     = "spiritus",
    spiritus_aer    = "auram",
    exanimis_tenebrae = "exanimis_alt",

    -- Магия
    praecantatio_cognitio = "arcanum",
    praecantatio_tenebrae = "vitium",
    praecantatio_vacuos   = "alienis",
    praecantatio_lux      = "auram",    -- альтернатива

    -- Знания
    humanus_ordo    = "cognitio",
    ordo_tempus     = "tempus",
    cognitio_tempus = "cognitio_alt",
    cognitio_sensus = "sensus",

    -- Ремесло
    humanus_instrumentum = "fabrico",
    metallum_fabrico     = "instrumentum",
    instrumentum_motus   = "machina",
    ordo_metallum        = "electrum",
    metallum_electrum    = "electrum",  -- альтернатива

    -- Движение
    motus_aer       = "volatus",
    motus_iter      = "iter",
    iter_terra      = "perfodio",
    volatus_caelum  = "volatus_alt",
    aer_volatus     = "volatus_alt",    -- альтернатива

    -- Бой
    ignis_telum     = "ira",
    metallum_telum  = "telum",
    instrumentum_telum = "telum",       -- альтернатива
    ordo_tutamen    = "praemunio",
    terra_tutamen   = "tutamen",
    tela_vinculum   = "vinculum",

    -- Стихии
    tempestas_ignis = "tonitrus",
    ignis_infernus  = "ignis_alt",
    vapor_ignis     = "ignis_alt",      -- альтернатива

    -- Материя
    vitreus_ignis   = "vitreus_alt",
    saxum_metallum  = "perfodio",
    limus_terra     = "saxum",          -- альтернатива
    permutatio_metallum = "electrum",   -- альтернатива

    -- Тьма
    tenebrae_ordo   = "obscurus",
    tenebrae_mortuus = "obscurus",      -- альтернатива
    infernus_tenebrae = "obscurus",     -- альтернатива

    -- Яды и пороки
    victus_venenum  = "fames",
    fames_esuria    = "esuria",
    victus_gula     = "gula",
    luxuria_vitium  = "luxuria",
    potentia_superbia = "superbia",
    lux_potentia    = "superbia",       -- альтернатива

    -- Прочее
    motus_potentia  = "potentia",
    lucrum_fortuna  = "lucrum_alt",
    corpus_pannus   = "pannus",
    radio_strontio  = "strontio",
    potentia_draco  = "draco",
    bestia_terra    = "nebrisum",

    -- =====================================================
    -- ДОПОЛНИТЕЛЬНЫЕ АЛЬТЕРНАТИВНЫЕ РЕЦЕПТЫ (для доступности)
    -- =====================================================

    -- Природа
    herba_aqua      = "arbor",          -- дерево = трава + вода
    herba_terra2    = "granum",         -- зерно = трава + земля
    granum_terra    = "messis",         -- урожай = зерно + земля
    victus_terra    = "corpus",         -- тело = пища + земля
    victus_aqua     = "bestia",         -- животное = пища + вода

    -- Смерть
    mortuus_corpus  = "exanimis",       -- нежить = смерть + тело
    exanimis_ordo   = "exanimis_alt",   -- высшая нежить = нежить + порядок
    spiritus_mortuus = "exanimis",      -- нежить = дух + смерть
    auram_spiritus  = "auram",          -- аура = аура + дух (не используется)

    -- Магия
    arcanum_lux     = "praecantatio",   -- магия = тайное + свет (не используется)
    vitium_praecantatio = "vitium",     -- (не используется)
    alienis_auram   = "alienis",        -- (не используется)

    -- Знания
    tempus_cognitio = "cognitio_alt",   -- древнее познание = время + познание
    sensus_humanus  = "cognitio",       -- познание = восприятие + человек
    tempus_ordo2    = "tempus",         -- время = время + порядок (не используется)

    -- Ремесло
    fabrico_instrumentum = "machina",   -- машина = ремесло + инструмент
    instrumentum_ordo = "fabrico",      -- ремесло = инструмент + порядок
    machina_electrum = "electrum",      -- электричество = машина + (не используется)

    -- Движение
    volatus_motus   = "volatus",        -- (не используется)
    perfodio_saxum  = "perfodio",       -- (не используется)
    iter_motus      = "iter",           -- (не используется)
    volatus_alt_caelum = "volatus_alt", -- (не используется)

    -- Бой
    telum_metallum  = "telum",          -- (не используется)
    telum_instrumentum = "telum",       -- (не используется)
    tutamen_ordo    = "tutamen",        -- (не используется)
    tutamen_terra   = "praemunio",      -- защита = щит + земля
    vinculum_tela   = "vinculum",       -- (не используется)

    -- Стихии
    tonitrus_tempestas = "tonitrus",    -- (не используется)
    ignis_alt_infernus = "ignis_alt",   -- (не используется)

    -- Материя
    vitreus_alt_ignis = "vitreus_alt",  -- (не используется)
    saxum_terra     = "saxum",          -- (не используется)
    limus_saxum     = "limus",          -- (не используется)
    electrum_ordo   = "electrum",       -- (не используется)

    -- Тьма
    obscurus_tenebrae = "obscurus",     -- (не используется)
    obscurus_infernus = "obscurus",     -- (не используется)
    obscurus_mortuus = "obscurus",      -- (не используется)

    -- Яды и пороки
    esuria_fames    = "esuria",         -- (не используется)
    gula_victus     = "gula",           -- (не используется)
    luxuria_vitium2 = "luxuria",        -- (не используется)
    superbia_potentia2 = "superbia",    -- (не используется)
    superbia_lux    = "superbia",       -- (не используется)

    -- Прочее
    potentia_motus  = "potentia",       -- (не используется)
    lucrum_alt_lucrum = "lucrum_alt",   -- (не используется)
    pannus_corpus2  = "pannus",         -- (не используется)
    strontio_radio  = "strontio",       -- (не используется)
    draco_potentia  = "draco",          -- (не используется)
    nebrisum_bestia = "nebrisum",       -- (не используется)

}

-- =========================================================
-- КЛИЕНТ
-- =========================================================
if CLIENT then
 THAUM_RECIPE_MENU = nil
  THAUM_GUIDE_MENU = nil
 

    local function GetAspectMaterial(aspect)
        local path = ASPECT_ICONS[aspect] or "icon16/error.png"
        return Material(path)
    end

       local function AreRelated(a, b)
        if not a or not b then return false end
        if a == b then return false end

        local dataA = THAUM_ASPECTS and THAUM_ASPECTS[a]
        local dataB = THAUM_ASPECTS and THAUM_ASPECTS[b]

        if not dataA or not dataB then return false end
        if not dataA.tags or not dataB.tags then return false end

        for _, tagA in ipairs(dataA.tags) do
            for _, tagB in ipairs(dataB.tags) do
                if tagA == tagB then
                    return true
                end
            end
        end

        return false
    end

    local function GetCraftResult(a, b)
        if not a or not b then return nil end
        local key1 = a .. "_" .. b
        local key2 = b .. "_" .. a
        if THAUM_RECIPES then
            return THAUM_RECIPES[key1] or THAUM_RECIPES[key2]
        end
        return nil
    end

    local function PaintSection(self, w, h, title)
        draw.RoundedBox(6, 0, 0, w, h, Color(38, 38, 38, 245))
        surface.SetDrawColor(90, 90, 90)
        surface.DrawOutlinedRect(0, 0, w, h, 1)

        draw.SimpleText(
            title,
            "DermaDefaultBold",
            10, 8,
            Color(230, 230, 230)
        )
    end

    -- =====================================================
    -- THAUM GUIDE
    -- =====================================================
    local function OpenThaumGuide()

        if IsValid(THAUM_GUIDE_MENU) then
            THAUM_GUIDE_MENU:Remove()
        end

        local frame = vgui.Create("DFrame")
        THAUM_GUIDE_MENU = frame

        frame:SetSize(math.min(700, ScrW() * 0.6), math.min(600, ScrH() * 0.8))
        frame:Center()
        frame:SetTitle("")
        frame:ShowCloseButton(false)
        frame:MakePopup()

        function frame:Paint(w, h)
            draw.RoundedBox(8, 0, 0, w, h, Color(25, 25, 25, 250))
            surface.SetDrawColor(120, 120, 120)
            surface.DrawOutlinedRect(0, 0, w, h, 2)

            draw.SimpleText(
                "Thaumaturgy Guide",
                "DermaLarge",
                15, 10,
                Color(240, 240, 240)
            )
        end

        local closeBtn = vgui.Create("DButton", frame)
        closeBtn:SetSize(30, 30)
        closeBtn:SetPos(frame:GetWide() - 40, 10)
        closeBtn:SetText("X")
        closeBtn.DoClick = function() frame:Remove() end

        local scroll = vgui.Create("DScrollPanel", frame)
        scroll:Dock(FILL)
        scroll:DockMargin(10, 50, 10, 10)

        local guideText = [[
THAUMATURGY GUIDE
=================

1. STORING ASPECTS
------------------
Place items near the table and press R (Reload) while looking at the table.
The table consumes the item and stores its aspects.

Examples:
- Wooden crate -> Arbor
- Oil drum -> Metallum + Ignis
- Glass bottle -> Vitreus + Aqua
- Essence entities -> 1-4 of their aspect

2. CRAFTING ASPECTS
-------------------
Drag aspects from the "Stored Aspects" panel into the two slots.
If a valid recipe exists, press CRAFT to combine them.

Check the "Recipes" button for the full list.

3. RESEARCH
-----------
Place a Thaum Scroll near the table and press R to start a research.
Research nodes appear in the corners of the board.

You must connect all nodes through aspect chains:
- Each neighbor must be "related" (shared tag or valid recipe).
- Click "Complete Research" when all nodes are connected.

4. THAUMOMETER
--------------
The table gives you a Thaumometer on first use.
Hold it and look at any prop to see its aspects and tags.
]]

        local label = vgui.Create("DLabel", scroll)
        label:SetText(guideText)
        label:SetFont("DermaDefault")
        label:SetTextColor(Color(220, 220, 220))
        label:SetWrap(true)
        label:SetAutoStretchVertical(true)
        label:Dock(TOP)
        label:DockMargin(10, 10, 10, 10)
    end
	    -- =====================================================
    -- RECIPE BOOK
    -- =====================================================
    local function OpenRecipeBook()

        if IsValid(THAUM_RECIPE_MENU) then
            THAUM_RECIPE_MENU:Remove()
        end

        local frame = vgui.Create("DFrame")
        THAUM_RECIPE_MENU = frame

        frame:SetSize(math.min(800, ScrW() * 0.7), math.min(700, ScrH() * 0.85))
        frame:Center()
        frame:SetTitle("")
        frame:ShowCloseButton(false)
        frame:MakePopup()

        function frame:Paint(w, h)
            draw.RoundedBox(8, 0, 0, w, h, Color(25, 25, 25, 250))
            surface.SetDrawColor(120, 120, 120)
            surface.DrawOutlinedRect(0, 0, w, h, 2)

            draw.SimpleText(
                "Thaumaturgy Recipes",
                "DermaLarge",
                15, 10,
                Color(240, 240, 240)
            )
        end

        local closeBtn = vgui.Create("DButton", frame)
        closeBtn:SetSize(30, 30)
        closeBtn:SetPos(frame:GetWide() - 40, 10)
        closeBtn:SetText("X")
        closeBtn.DoClick = function() frame:Remove() end

        -- =====================================================
        -- ПОИСК
        -- =====================================================
        local searchEntry = vgui.Create("DTextEntry", frame)
        searchEntry:SetPos(10, 50)
        searchEntry:SetSize(frame:GetWide() - 20, 30)
        searchEntry:SetPlaceholderText("Search by aspect, tag or id...")
        searchEntry:SetFont("DermaDefault")

        -- =====================================================
        -- СПИСОК РЕЦЕПТОВ
        -- =====================================================
        local scroll = vgui.Create("DScrollPanel", frame)
        scroll:Dock(FILL)
        scroll:DockMargin(10, 90, 10, 10)

        -- Собираем все рецепты в массив { {a=..., b=..., result=...}, ... }
        local allRecipes = {}

        if THAUM_RECIPES then
            for key, result in pairs(THAUM_RECIPES) do
                local a, b = key:match("^(.+)_(.+)$")
                if a and b and result then
                    table.insert(allRecipes, {a = a, b = b, result = result})
                end
            end
        end

        -- Сортируем по имени результата (по алфавиту)
        table.sort(allRecipes, function(x, y)
            return tostring(x.result) < tostring(y.result)
        end)

        -- =====================================================
        -- ОТРИСОВКА ОДНОГО РЕЦЕПТА
        -- =====================================================
        local function CreateRecipeRow(parent, a, b, result)
            local row = parent:Add("DPanel")
            row:SetTall(70)
            row:Dock(TOP)
            row:DockMargin(0, 0, 0, 4)

            function row:Paint(w, h)
                draw.RoundedBox(4, 0, 0, w, h, Color(40, 40, 40))
                surface.SetDrawColor(70, 70, 70)
                surface.DrawOutlinedRect(0, 0, w, h)
            end

            -- Иконка A
            local iconA = vgui.Create("DPanel", row)
            iconA:SetSize(50, 50)
            iconA:SetPos(10, 10)
            function iconA:Paint(w, h)
                local mat = GetAspectMaterial(a)
                surface.SetMaterial(mat)
                surface.SetDrawColor(255, 255, 255)
                surface.DrawTexturedRect(0, 0, w, h)
            end

            -- Имя A
            local nameA = vgui.Create("DLabel", row)
            nameA:SetPos(10, 60)
            nameA:SetSize(50, 10)
            nameA:SetText(a or "?")
            nameA:SetFont("DermaDefault")
            nameA:SetColor(Color(200, 200, 200))
            nameA:SetContentAlignment(5)

            -- Плюс
            local plus = vgui.Create("DLabel", row)
            plus:SetPos(70, 25)
            plus:SetSize(20, 20)
            plus:SetText("+")
            plus:SetFont("DermaLarge")
            plus:SetColor(Color(180, 180, 180))
            plus:SetContentAlignment(5)

            -- Иконка B
            local iconB = vgui.Create("DPanel", row)
            iconB:SetSize(50, 50)
            iconB:SetPos(100, 10)
            function iconB:Paint(w, h)
                local mat = GetAspectMaterial(b)
                surface.SetMaterial(mat)
                surface.SetDrawColor(255, 255, 255)
                surface.DrawTexturedRect(0, 0, w, h)
            end

            -- Имя B
            local nameB = vgui.Create("DLabel", row)
            nameB:SetPos(100, 60)
            nameB:SetSize(50, 10)
            nameB:SetText(b or "?")
            nameB:SetFont("DermaDefault")
            nameB:SetColor(Color(200, 200, 200))
            nameB:SetContentAlignment(5)

            -- Стрелка
            local arrow = vgui.Create("DLabel", row)
            arrow:SetPos(165, 25)
            arrow:SetSize(30, 20)
            arrow:SetText("→")
            arrow:SetFont("DermaLarge")
            arrow:SetColor(Color(180, 180, 180))
            arrow:SetContentAlignment(5)

            -- Иконка результата
            local iconR = vgui.Create("DPanel", row)
            iconR:SetSize(50, 50)
            iconR:SetPos(205, 10)
            function iconR:Paint(w, h)
                local mat = GetAspectMaterial(result)
                surface.SetMaterial(mat)
                surface.SetDrawColor(255, 255, 255)
                surface.DrawTexturedRect(0, 0, w, h)
            end

            -- Имя результата
            local nameR = vgui.Create("DLabel", row)
            nameR:SetPos(205, 60)
            nameR:SetSize(50, 10)
            nameR:SetText(result or "?")
            nameR:SetFont("DermaDefault")
            nameR:SetColor(Color(220, 220, 220))
            nameR:SetContentAlignment(5)

            -- Тэги результата
            local dataR = THAUM_ASPECTS and THAUM_ASPECTS[result]
            if dataR and dataR.tags then
                local tagsLabel = vgui.Create("DLabel", row)
                tagsLabel:SetPos(270, 10)
                tagsLabel:SetSize(400, 50)
                tagsLabel:SetText(table.concat(dataR.tags, ", "))
                tagsLabel:SetFont("DermaDefault")
                tagsLabel:SetColor(Color(160, 160, 160))
                tagsLabel:SetWrap(true)
            end

            -- Название результата (человеческое)
            if dataR and dataR.name then
                local titleLabel = vgui.Create("DLabel", row)
                titleLabel:SetPos(270, 0)
                titleLabel:SetSize(400, 20)
                titleLabel:SetText(dataR.name)
                titleLabel:SetFont("DermaDefaultBold")
                titleLabel:SetColor(Color(240, 240, 240))
            end
        end

        -- =====================================================
        -- ФИЛЬТРАЦИЯ И ПЕРЕСТРОЙКА
        -- =====================================================
        local function GetAspectSearchText(aspectId)
            if not aspectId then return "" end

            local data = THAUM_ASPECTS and THAUM_ASPECTS[aspectId]
            local parts = { string.lower(aspectId) }

            if data then
                if data.name then
                    table.insert(parts, string.lower(data.name))
                end
                if data.tags then
                    for _, tag in ipairs(data.tags) do
                        table.insert(parts, string.lower(tag))
                    end
                end
            end

            return table.concat(parts, " ")
        end

        local function RecipeMatches(recipe, query)
            if query == "" then return true end

            local textA = GetAspectSearchText(recipe.a)
            local textB = GetAspectSearchText(recipe.b)
            local textR = GetAspectSearchText(recipe.result)

            return textA:find(query, 1, true) ~= nil
                or textB:find(query, 1, true) ~= nil
                or textR:find(query, 1, true) ~= nil
        end

        local function RebuildList()
            scroll:Clear()

            local query = string.lower(string.Trim(searchEntry:GetValue() or ""))

            local shown = 0

            for _, r in ipairs(allRecipes) do
                if RecipeMatches(r, query) then
                    CreateRecipeRow(scroll, r.a, r.b, r.result)
                    shown = shown + 1
                end
            end

            if shown == 0 then
                local empty = vgui.Create("DLabel", scroll)
                empty:SetText("No recipes found.")
                empty:SetFont("DermaLarge")
                empty:SetColor(Color(180, 180, 180))
                empty:SetPos(20, 20)
                empty:SetSize(400, 30)
            end
        end

        -- Первая отрисовка
        RebuildList()

        -- Реакция на ввод
        searchEntry.OnChange = function()
            RebuildList()
        end

        searchEntry.OnEnter = function()
            RebuildList()
        end
    end
	-- =====================================================
    -- МЕНЮ
    -- =====================================================
    net.Receive("Thaum_OpenResearchMenu", function()

        local ent      = net.ReadEntity()
        local aspects  = net.ReadTable() or {}
        local research = net.ReadTable() or {}

        if not IsValid(ent) then return end

        if IsValid(THAUM_MENU) then
            -- ЗВУК: закрытие старого стола при переоткрытии
            THAUM_MENU:Remove()
        end

        local bufferedAspects = table.Copy(aspects)

        local leftAspect  = nil
        local rightAspect = nil
        local leftSlot, rightSlot
        local iconGrid
        local BoardCells = {}

        local function GetCell(x, y)
            for _, cell in ipairs(BoardCells) do
                if cell.GridX == x and cell.GridY == y then
                    return cell
                end
            end
            return nil
        end

        local CreateAspectButton

        local function RebuildInventory()
            if not IsValid(iconGrid) then return end
            iconGrid:Clear()

            for aspectName, amount in pairs(bufferedAspects) do
                if amount > 0 then
                    CreateAspectButton(iconGrid, aspectName, amount)
                end
            end
        end

        local frame = vgui.Create("DFrame")
        THAUM_MENU = frame

        frame:SetSize(
            math.min(1400, ScrW() * 0.9),
            math.min(850, ScrH() * 0.9)
        )
        frame:Center()
        frame:SetTitle("")
        frame:ShowCloseButton(false)
        frame:MakePopup()

        frame.OnRemove = function()
            -- ЗВУК: закрытие стола (по X)
            if IsValid(ent) then
                ent:PlayThaumSound("close")
            end
        end

        function frame:Paint(w, h)
            draw.RoundedBox(8, 0, 0, w, h, Color(25, 25, 25, 250))
            surface.SetDrawColor(120, 120, 120)
            surface.DrawOutlinedRect(0, 0, w, h, 2)

            draw.SimpleText(
                "Thaumaturgy Research Table",
                "DermaLarge",
                15, 10,
                Color(240, 240, 240)
            )
        end

                local closeButton = vgui.Create("DButton", frame)
        closeButton:SetSize(30, 30)
        closeButton:SetPos(frame:GetWide() - 40, 10)
        closeButton:SetText("X")
        closeButton.DoClick = function()
            if IsValid(ent) then
                ent:PlayThaumSound("close")
            end
            frame:Remove()
        end

        ---------------------------------------------------------
        -- HELP BUTTON (?)
        ---------------------------------------------------------
        local helpButton = vgui.Create("DButton", frame)
        helpButton:SetSize(30, 30)
        helpButton:SetPos(frame:GetWide() - 80, 10)
        helpButton:SetText("?")
        helpButton.DoClick = function()
            OpenThaumGuide()
        end

        local content = vgui.Create("DPanel", frame)
        content:SetPos(10, 50)
        content:SetSize(frame:GetWide() - 20, frame:GetTall() - 60)
        function content:Paint() end

        local leftSide = vgui.Create("DPanel", content)
        leftSide:Dock(LEFT)
        leftSide:SetWide(480)
        function leftSide:Paint() end

        local rightSide = vgui.Create("DPanel", content)
        rightSide:Dock(FILL)
        function rightSide:Paint() end

        ---------------------------------------------------------
        -- ХРАНИЛИЩЕ
        ---------------------------------------------------------
        local aspectPanel = vgui.Create("DPanel", leftSide)
        aspectPanel:Dock(TOP)
        aspectPanel:DockMargin(0, 0, 0, 10)
        aspectPanel:SetTall(330)
        function aspectPanel:Paint(w, h)
            PaintSection(self, w, h, "Stored Aspects")
        end

        local scroll = vgui.Create("DScrollPanel", aspectPanel)
        scroll:Dock(FILL)
        scroll:DockMargin(8, 28, 8, 8)

        iconGrid = vgui.Create("DIconLayout", scroll)
        iconGrid:Dock(FILL)
        iconGrid:SetSpaceX(6)
        iconGrid:SetSpaceY(6)

        ---------------------------------------------------------
        -- ИКОНКА АСПЕКТА (с hover-звуком)
        ---------------------------------------------------------
        CreateAspectButton = function(parent, aspectName, amount)
            local btn = parent:Add("DButton")
            btn:SetSize(60, 60)
            btn:SetText("")
            btn.Aspect = aspectName
            btn.Amount = amount
            btn._hovered = false

            local data = THAUM_ASPECTS and THAUM_ASPECTS[aspectName]
            if data then
                local tooltip = data.name
                if data.tags and #data.tags > 0 then
                    tooltip = tooltip .. "\n\nTags:\n" .. table.concat(data.tags, ", ")
                end
                btn:SetTooltip(tooltip)
            else
                btn:SetTooltip(aspectName)
            end

            btn:Droppable("ThaumAspect")

            function btn:Paint(w, h)
                draw.RoundedBox(6, 0, 0, w, h, Color(55, 55, 55))
                surface.SetDrawColor(120, 120, 120)
                surface.DrawOutlinedRect(0, 0, w, h)

                local mat = GetAspectMaterial(self.Aspect)
                surface.SetMaterial(mat)
                surface.SetDrawColor(255, 255, 255)
                surface.DrawTexturedRect(10, 10, 40, 40)

                draw.SimpleText(
                    tostring(self.Amount),
                    "DermaDefaultBold",
                    5, h - 5,
                    color_white,
                    TEXT_ALIGN_LEFT,
                    TEXT_ALIGN_BOTTOM
                )
            end

            function btn:OnCursorEntered()
                if not self._hovered then
                    self._hovered = true
                    if IsValid(ent) then
                        ent:PlayThaumSound("hover")
                    end
                end
            end

            function btn:OnCursorExited()
                self._hovered = false
            end

            function btn:OnMousePressed()
                self:DragMousePress(MOUSE_LEFT)
            end

            function btn:OnMouseReleased()
                self:DragMouseRelease(MOUSE_LEFT)
            end

            return btn
        end

        RebuildInventory()

        local function PaintAspectInfo(panel, aspect)
            if not aspect then return end

            local data = THAUM_ASPECTS and THAUM_ASPECTS[aspect]
            if not data then return end

            local mat = GetAspectMaterial(aspect)
            surface.SetMaterial(mat)
            surface.SetDrawColor(255, 255, 255)
            surface.DrawTexturedRect(0, 0, 32, 32)

            draw.SimpleText(
                data.name or aspect,
                "DermaDefaultBold",
                40, 0,
                Color(240, 240, 240)
            )

            local y = 20
            if data.tags then
                for _, tag in ipairs(data.tags) do
                    draw.SimpleText(
                        "• " .. tag,
                        "DermaDefault",
                        40, y,
                        Color(180, 180, 180)
                    )
                    y = y + 16
                end
            end
        end
        ---------------------------------------------------------
        -- ПАНЕЛЬ КОМБИНАЦИИ
        ---------------------------------------------------------
        local combinePanel = vgui.Create("DPanel", leftSide)
        combinePanel:Dock(FILL)
        combinePanel:DockMargin(0, 10, 0, 0)
        function combinePanel:Paint(w, h)
            PaintSection(self, w, h, "Aspect Combination")
        end

        local infoPanel = vgui.Create("DPanel", combinePanel)
        infoPanel:SetPos(0, 130)
        infoPanel:SetSize(480, 180)
        function infoPanel:Paint() end

                -- Левая колонка: описание левого аспекта
        local leftInfo = vgui.Create("DPanel", infoPanel)
        leftInfo:SetPos(10, 0)
        leftInfo:SetSize(220, 180)
        function leftInfo:Paint()
            PaintAspectInfo(self, leftSlot and leftSlot.StoredAspect or nil)
        end

        -- Правая колонка: описание правого аспекта
        local rightInfo = vgui.Create("DPanel", infoPanel)
        rightInfo:SetPos(250, 0)
        rightInfo:SetSize(220, 180)
        function rightInfo:Paint()
            PaintAspectInfo(self, rightSlot and rightSlot.StoredAspect or nil)
        end

        local resultInfo = vgui.Create("DPanel", infoPanel)
        resultInfo:SetPos(10, 100)
        resultInfo:SetSize(460, 80)
        function resultInfo:Paint() end


        ---------------------------------------------------------
        -- ЛЕВЫЙ СЛОТ
        ---------------------------------------------------------
        leftSlot = vgui.Create("DPanel", combinePanel)
        leftSlot:SetSize(64, 64)
        leftSlot:SetPos(25, 55)
        leftSlot.StoredAspect = nil

        function leftSlot:Paint(w, h)
            draw.RoundedBox(4, 0, 0, w, h, Color(55, 55, 55))
            surface.DrawOutlinedRect(0, 0, w, h)
            if self.StoredAspect then
                local mat = GetAspectMaterial(self.StoredAspect)
                surface.SetMaterial(mat)
                surface.SetDrawColor(255, 255, 255)
                surface.DrawTexturedRect(10, 10, w - 20, h - 20)
            end
        end

        leftSlot:Receiver("ThaumAspect", function(panel, droppedPanels, isDropped)
            if not isDropped then return end
            local pnl = droppedPanels[1]
            if not pnl then return end
            leftAspect = pnl.Aspect
            leftSlot.StoredAspect = pnl.Aspect

            -- ЗВУК: вставка аспекта в слот крафта
            if IsValid(ent) then
                ent:PlayThaumSound("craft_insert")
            end
        end)

        function leftSlot:DoClick()
            self.StoredAspect = nil
            leftAspect = nil
        end

        ---------------------------------------------------------
        -- ПРАВЫЙ СЛОТ
        ---------------------------------------------------------
        rightSlot = vgui.Create("DPanel", combinePanel)
        rightSlot:SetSize(64, 64)
        rightSlot:SetPos(380, 55)
        rightSlot.StoredAspect = nil

        function rightSlot:Paint(w, h)
            draw.RoundedBox(4, 0, 0, w, h, Color(55, 55, 55))
            surface.DrawOutlinedRect(0, 0, w, h)
            if self.StoredAspect then
                local mat = GetAspectMaterial(self.StoredAspect)
                surface.SetMaterial(mat)
                surface.SetDrawColor(255, 255, 255)
                surface.DrawTexturedRect(10, 10, w - 20, h - 20)
            end
        end

        rightSlot:Receiver("ThaumAspect", function(panel, droppedPanels, isDropped)
            if not isDropped then return end
            local pnl = droppedPanels[1]
            if not pnl then return end
            rightAspect = pnl.Aspect
            rightSlot.StoredAspect = pnl.Aspect

            -- ЗВУК: вставка аспекта в слот крафта
            if IsValid(ent) then
                ent:PlayThaumSound("craft_insert")
            end
        end)

        function rightSlot:DoClick()
            self.StoredAspect = nil
            rightAspect = nil
        end

        ---------------------------------------------------------
        -- КНОПКА КРАФТА
        ---------------------------------------------------------
        local craftButton = vgui.Create("DButton", combinePanel)
        craftButton:SetSize(120, 42)
        craftButton:SetText("")

        combinePanel.PerformLayout = function(self)
            local w = self:GetWide()
            craftButton:SetPos((w - 120) * 0.5, 66)
            infoPanel:SetSize(w, 180)
        end

        function craftButton:Paint(w, h)
            local result = GetCraftResult(leftAspect, rightAspect)
            local canCraft = result ~= nil
            local col = canCraft and Color(90, 200, 90) or Color(60, 60, 60)

            draw.RoundedBox(6, 0, 0, w, h, col)

            draw.SimpleText(
                result and "CRAFT" or "NO RECIPE",
                "DermaDefaultBold",
                w / 2, h / 2,
                color_white,
                TEXT_ALIGN_CENTER,
                TEXT_ALIGN_CENTER
            )
        end

        function resultInfo:Paint(w, h)
            local result = GetCraftResult(leftAspect, rightAspect)
            if not result then return end

            local data = THAUM_ASPECTS and THAUM_ASPECTS[result]

            local mat = GetAspectMaterial(result)
            surface.SetMaterial(mat)
            surface.SetDrawColor(255, 255, 255)
            surface.DrawTexturedRect(0, 0, 32, 32)

            draw.SimpleText(
                (data and data.name) or result,
                "DermaDefaultBold",
                40, 0,
                Color(240, 240, 240)
            )

            if data and data.tags then
                local x = 40
                local y = 20
                for i, tag in ipairs(data.tags) do
                    draw.SimpleText(
                        "• " .. tag,
                        "DermaDefault",
                        x, y,
                        Color(180, 180, 180)
                    )
                    y = y + 16
                    if i % 1 == 0 then
                        x = x + 60
                        y = 20
                    end
                end
            end
        end

        function craftButton:DoClick()
            if not leftAspect or not rightAspect then return end

            net.Start("Thaum_Craft")
                net.WriteEntity(ent)
                net.WriteString(leftAspect)
                net.WriteString(rightAspect)
            net.SendToServer()

            leftAspect = nil
            rightAspect = nil

            if IsValid(leftSlot) then leftSlot.StoredAspect = nil end
            if IsValid(rightSlot) then rightSlot.StoredAspect = nil end
        end

        ---------------------------------------------------------
        -- ЗАГОЛОВОК ИССЛЕДОВАНИЯ
        ---------------------------------------------------------
        local researchHeader = vgui.Create("DPanel", rightSide)
        researchHeader:Dock(TOP)
        researchHeader:SetTall(55)

        function researchHeader:Paint(w, h)
            draw.RoundedBox(6, 0, 0, w, h, Color(38, 38, 38))
            surface.SetDrawColor(90, 90, 90)
            surface.DrawOutlinedRect(0, 0, w, h)

                    local researchName = "No Active Research"
            if research and research.name then
                researchName = research.name
                if research.tier then
                    researchName = researchName .. " (Tier " .. research.tier .. ")"
                end
            end
            if research and research.completed then
                researchName = researchName .. " [COMPLETED]"
            end

            draw.SimpleText(
                researchName,
                "DermaLarge",
                w / 2, h / 2 - 10,
                Color(230, 230, 230),
                TEXT_ALIGN_CENTER,
                TEXT_ALIGN_CENTER
            )

            if research and research.rewardText then
                draw.SimpleText(
                    "Reward: " .. research.rewardText,
                    "DermaDefault",
                    w / 2, h / 2 + 12,
                    Color(180, 180, 180),
                    TEXT_ALIGN_CENTER,
                    TEXT_ALIGN_CENTER
                )
            end
        end

        ---------------------------------------------------------
        -- ДОСКА
        ---------------------------------------------------------
        local GRID_SIZE = 8
        local CELL_SIZE = 64

        local boardPanel = vgui.Create("DPanel", rightSide)
        boardPanel:Dock(FILL)
        boardPanel:DockMargin(0, 10, 0, 10)
        function boardPanel:Paint(w, h)
            draw.RoundedBox(4, 0, 0, w, h, Color(35, 35, 35, 200))
        end

        for x = 0, GRID_SIZE - 1 do
            for y = 0, GRID_SIZE - 1 do

                local cell = vgui.Create("DPanel", boardPanel)
                cell.GridX = x
                cell.GridY = y
                cell.StoredAspect = nil

                function cell:Paint(w, h)
                    draw.RoundedBox(0, 0, 0, w, h, Color(50, 50, 50))
                    surface.SetDrawColor(90, 90, 90)
                    surface.DrawOutlinedRect(0, 0, w, h)

                    if self.StoredAspect then
                        local mat = GetAspectMaterial(self.StoredAspect)
                        surface.SetMaterial(mat)
                        surface.SetDrawColor(255, 255, 255)
                        surface.DrawTexturedRect(8, 8, w - 16, h - 16)

                        local cx, cy = w * 0.5, h * 0.5

                        local right = GetCell(self.GridX + 1, self.GridY)
                        if IsValid(right) and right.StoredAspect
                            and AreRelated(self.StoredAspect, right.StoredAspect) then
                            surface.SetDrawColor(200, 180, 80, 220)
                            surface.DrawRect(w - 2, cy - 1, 4, 2)
                        end

                        local below = GetCell(self.GridX, self.GridY + 1)
                        if IsValid(below) and below.StoredAspect
                            and AreRelated(self.StoredAspect, below.StoredAspect) then
                            surface.SetDrawColor(200, 180, 80, 220)
                            surface.DrawRect(cx - 1, h - 2, 2, 4)
                        end
                    end
                end

                function cell:OnMousePressed(mouse)
                    if mouse ~= MOUSE_LEFT then return end
                    if self.IsLocked then return end
                    if not self.StoredAspect then return end

                    bufferedAspects[self.StoredAspect] =
                        (bufferedAspects[self.StoredAspect] or 0) + 1

                    self.StoredAspect = nil
                    RebuildInventory()

                    -- ЗВУК: убрать аспект с ячейки
                    if IsValid(ent) then
                        ent:PlayThaumSound("remove")
                    end
                end

                table.insert(BoardCells, cell)
            end
        end

        ---------------------------------------------------------
        -- RESEARCH-УЗЛЫ
        ---------------------------------------------------------
        local function ApplyResearchNodes()
            if not research or not research.nodes then return end

            local corners = {
                {x = 0, y = 7},
                {x = 7, y = 0},
                {x = 0, y = 0},
                {x = 7, y = 7}
            }

            for i, node in ipairs(research.nodes) do
                local corner = corners[i]
                if not corner then break end

                local aspect = node.aspect or node
                local cell = GetCell(corner.x, corner.y)

                if cell then
                    cell.StoredAspect = aspect
                    cell.IsLocked = true
                end
            end
        end

        boardPanel.PerformLayout = function(self)
            local boardSize = CELL_SIZE * GRID_SIZE
            local startX = (self:GetWide() - boardSize) * 0.5
            local startY = (self:GetTall() - boardSize) * 0.5

            for _, cell in ipairs(BoardCells) do
                cell:SetSize(CELL_SIZE, CELL_SIZE)
                cell:SetPos(
                    startX + cell.GridX * CELL_SIZE,
                    startY + cell.GridY * CELL_SIZE
                )
            end

            if not self._appliedResearch then
                self._appliedResearch = true
                ApplyResearchNodes()
            end
        end

        ---------------------------------------------------------
        -- ПРАВИЛА
        ---------------------------------------------------------
        local function HasValidNeighbour(cell, aspect)
            local offsets = {
                { 1, 0}, {-1, 0}, { 0, 1}, { 0,-1}
            }

            local foundNeighbour = false

            for _, ofs in ipairs(offsets) do
                local neighbour = GetCell(cell.GridX + ofs[1], cell.GridY + ofs[2])

                if IsValid(neighbour) and neighbour.StoredAspect then
                    foundNeighbour = true
                    if not AreRelated(aspect, neighbour.StoredAspect) then
                        return false
                    end
                end
            end

            return foundNeighbour
        end

        local function IsTouchingResearchNode(panel, aspect)
            if not research or not research.nodes then return false end

            local corners = {
                {x = 0, y = 7},
                {x = 7, y = 0},
                {x = 0, y = 0},
                {x = 7, y = 7}
            }

            for i, node in ipairs(research.nodes) do
                local corner = corners[i]
                if corner then
                    local dx = math.abs(corner.x - panel.GridX)
                    local dy = math.abs(corner.y - panel.GridY)

                    if dx + dy == 1 then
                        local targetAspect = node.aspect or node
                        if AreRelated(aspect, targetAspect) then
                            return true
                        end
                    end
                end
            end

            return false
        end

        local function GetResearchNodeCells()
            if not research or not research.nodes then return {} end

            local corners = {
                {x = 0, y = 7},
                {x = 7, y = 0},
                {x = 0, y = 0},
                {x = 7, y = 7}
            }

            local result = {}

            for i, node in ipairs(research.nodes) do
                local corner = corners[i]
                if corner then
                    local cell = GetCell(corner.x, corner.y)
                    if IsValid(cell) then
                        table.insert(result, cell)
                    end
                end
            end

            return result
        end

        local function AreAllResearchNodesConnected()
            local nodeCells = GetResearchNodeCells()

            if #nodeCells < 2 then return true end

            for _, cell in ipairs(nodeCells) do
                if not cell.StoredAspect then return false end
            end

            local visited = {}
            local queue = { nodeCells[1] }
            visited[nodeCells[1]] = true

            local head = 1
            while head <= #queue do
                local cur = queue[head]
                head = head + 1

                local offsets = { {1,0}, {-1,0}, {0,1}, {0,-1} }
                for _, ofs in ipairs(offsets) do
                    local nb = GetCell(cur.GridX + ofs[1], cur.GridY + ofs[2])
                    if IsValid(nb) and not visited[nb] and nb.StoredAspect then
                        if AreRelated(cur.StoredAspect, nb.StoredAspect) then
                            visited[nb] = true
                            table.insert(queue, nb)
                        end
                    end
                end
            end

            for _, cell in ipairs(nodeCells) do
                if not visited[cell] then
                    return false
                end
            end

            return true
        end

        for _, cell in ipairs(BoardCells) do

            cell:Receiver("ThaumAspect", function(panel, droppedPanels, isDropped)
                if not isDropped then return end

                local dragged = droppedPanels[1]
                if not IsValid(dragged) then return end

                local aspect = dragged.Aspect
                if not aspect then return end

                if panel.StoredAspect or panel.IsLocked then return end

                if (bufferedAspects[aspect] or 0) <= 0 then
                    surface.PlaySound("menus/jar4.ogg")
                    return
                end

                local touchingNode = IsTouchingResearchNode(panel, aspect)

                if not touchingNode and not HasValidNeighbour(panel, aspect) then
                    surface.PlaySound("menus/jar4.ogg")
                    return
                end

                bufferedAspects[aspect] = bufferedAspects[aspect] - 1
                panel.StoredAspect = aspect

                RebuildInventory()

                -- ЗВУК: поставить аспект в ячейку
                if IsValid(ent) then
                    ent:PlayThaumSound("place")
                end
            end)
        end

        ---------------------------------------------------------
        -- ФУТЕР
        ---------------------------------------------------------
        local footer = vgui.Create("DPanel", rightSide)
        footer:Dock(BOTTOM)
        footer:SetTall(80)
        function footer:Paint() end

        local cancelButton = vgui.Create("DButton", footer)
        cancelButton:SetSize(180, 50)
        cancelButton:SetPos(20, 15)
        cancelButton:SetText("Cancel Research")

        cancelButton.DoClick = function()
            net.Start("Thaum_CancelResearch")
                net.WriteEntity(ent)
            net.SendToServer()
        end

        local clearButton = vgui.Create("DButton", footer)
        clearButton:SetSize(180, 50)
        clearButton:SetPos(210, 15)
        clearButton:SetText("Clear Board")

        clearButton.DoClick = function()
            for _, cell in ipairs(BoardCells) do
                if not cell.IsLocked and cell.StoredAspect then
                    bufferedAspects[cell.StoredAspect] =
                        (bufferedAspects[cell.StoredAspect] or 0) + 1
                    cell.StoredAspect = nil
                end
            end
            RebuildInventory()

            -- ЗВУК: убрать все аспекты
            if IsValid(ent) then
                ent:PlayThaumSound("clear")
            end
        end

        ---------------------------------------------------------
        -- RECIPES BUTTON
        ---------------------------------------------------------
        local recipesButton = vgui.Create("DButton", footer)
        recipesButton:SetSize(180, 50)
        recipesButton:SetPos(400, 15)
        recipesButton:SetText("Recipes")

        recipesButton.DoClick = function()
            OpenRecipeBook()
        end

        local completeButton = vgui.Create("DButton", footer)
        completeButton:SetSize(180, 50)
        completeButton:SetText("")

        function completeButton:Paint(w, h)
            local canComplete = research
                and research.id
                and not research.completed
                and AreAllResearchNodesConnected()

            local col = canComplete and Color(90, 180, 90) or Color(70, 70, 70)

            draw.RoundedBox(6, 0, 0, w, h, col)
            surface.SetDrawColor(120, 120, 120)
            surface.DrawOutlinedRect(0, 0, w, h)

            draw.SimpleText(
                research and research.completed and "COMPLETED" or "Complete Research",
                "DermaDefaultBold",
                w / 2, h / 2,
                color_white,
                TEXT_ALIGN_CENTER,
                TEXT_ALIGN_CENTER
            )
        end

        completeButton.DoClick = function()
            if research and research.completed then return end
            if not research or not research.id then
                surface.PlaySound("menus/jar4.ogg")
                return
            end

            if not AreAllResearchNodesConnected() then
                surface.PlaySound("menus/jar4.ogg")
                chat.AddText(
                    Color(200, 50, 50), "[Thaum] ",
                    Color(255, 255, 255),
                    "All research nodes must be connected before completing!"
                )
                return
            end

            local board = {}
            for _, cell in ipairs(BoardCells) do
                if cell.StoredAspect then
                    board[cell.GridX .. "_" .. cell.GridY] = cell.StoredAspect
                end
            end

            net.Start("Thaum_CompleteResearch")
                net.WriteEntity(ent)
                net.WriteTable(board)
            net.SendToServer()
        end

        footer.PerformLayout = function(self)
            completeButton:SetPos(self:GetWide() - 200, 15)
        end

    end)
end
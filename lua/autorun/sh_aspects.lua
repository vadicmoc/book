if SERVER then
    AddCSLuaFile()
end

THAUM_ASPECT_ITEMS = THAUM_ASPECT_ITEMS or {}
THAUM_RESEARCHES   = THAUM_RESEARCHES   or {}
THAUM_ASPECTS      = THAUM_ASPECTS      or {}
THAUM_ITEM_RULES  = THAUM_ITEM_RULES      or {}
THAUM_SURFACEPROP_ASPECTS = THAUM_SURFACEPROP_ASPECTS  or {}
THAUM_ESSENCE_ASPECTS = THAUM_ESSENCE_ASPECTS or {}
-- =========================================================
-- ЭССЕНЦИИ ПЕРВОСТИХИЙ (ent'ы)
-- =========================================================
THAUM_ESSENCE_ASPECTS = {
    thaum_essence_ignis = "ignis",
    thaum_essence_aqua  = "aqua",
    thaum_essence_terra = "terra",
    thaum_essence_aer   = "aer",
	thaum_essence_ordo = "ordo",
    thaum_essence_perditio   = "perditio",
}
-- =========================================================
-- FALLBACK: поверхностные свойства → аспекты
-- =========================================================
THAUM_SURFACEPROP_ASPECTS = {
    -- Металл
    metal               = { metallum = 2 },
    metal_barrel        = { metallum = 2, ignis = 1 },
    metalpanel          = { metallum = 2 },
    metalgrate          = { metallum = 2 },
    metalvent           = { metallum = 2, aer = 1 },
    metalvehicle        = { metallum = 2, machina = 1 },
    canister            = { metallum = 2, ignis = 1 },
    chain               = { metallum = 2, vinculum = 1 },
    chainlink           = { metallum = 2, vinculum = 1 },
    crowbar             = { metallum = 2, instrumentum = 1 },
    weapon              = { metallum = 1, telum = 2 },
    popcan              = { metallum = 1, perditio = 1 },
    paintcan            = { metallum = 1, permutatio = 1 },
    solidmetal          = { metallum = 3 },
    slipperymetal       = { metallum = 2, aqua = 1 },
    combine_metal       = { metallum = 2, machina = 1 },

    -- Дерево
    wood                = { arbor = 2 },
    wood_crate          = { arbor = 3 },
    wood_box            = { arbor = 3 },
    wood_furniture      = { arbor = 2, pannus = 1 },
    wood_plank          = { arbor = 2 },
    wood_panel          = { arbor = 2 },
    wood_solid          = { arbor = 3 },
    wood_lowdensity     = { arbor = 1, perditio = 1 },

    -- Стекло
    glass               = { vitreus = 2 },
    glassbottle         = { vitreus = 2, aqua = 1 },
    combine_glass       = { vitreus = 2, electrum = 1 },

    -- Пластик
    plastic             = { pannus = 1, perditio = 1 },
    plastic_barrel      = { pannus = 1, perditio = 1 },

    -- Камень / бетон
    concrete            = { saxum = 2 },
    brick               = { saxum = 2, terra = 1 },
    rock                = { saxum = 2, terra = 1 },
    stone               = { saxum = 2, terra = 1 },

    -- Ткань / мягкое
    cloth               = { pannus = 2 },
    carpet              = { pannus = 2 },
    paper               = { pannus = 1, cognitio = 1 },
    cardboard           = { pannus = 2, arbor = 1 },

    -- Жидкости / грязь
    water               = { aqua = 2 },
    slime               = { limus = 2, aqua = 1 },
    blood               = { corpus = 1, aqua = 1 },
    dirt                = { terra = 2, perditio = 1 },

    -- Органика
    flesh               = { corpus = 2 },
    alienflesh          = { corpus = 2, alienis = 1 },
    blood_flesh         = { corpus = 2, mortuus = 1 },

    -- Электроника
    computer            = { machina = 2, electrum = 1 },
    electronics         = { machina = 2, electrum = 1 },
}
THAUM_ITEM_RULES = {
    -- Металл
    { pattern = "^models/props_c17/oildrum",       aspects = { metallum = 3, ignis = 1 } },
    { pattern = "^models/props_c17/canister",      aspects = { metallum = 2, ignis = 1 } },
    { pattern = "^models/props_c17/metal",         aspects = { metallum = 2 } },
    { pattern = "^models/props_c17/tools_",        aspects = { metallum = 2, instrumentum = 2 } },
    { pattern = "^models/props_c17/pipe",          aspects = { metallum = 2 } },
    { pattern = "^models/props_c17/handrail",      aspects = { metallum = 2 } },
    { pattern = "^models/props_c17/truss",         aspects = { metallum = 2 } },
    { pattern = "^models/props_c17/fence",         aspects = { metallum = 2, ordo = 1 } },
    { pattern = "^models/props_junk/ibeam",        aspects = { metallum = 3 } },
    { pattern = "^models/props_junk/metalbucket",  aspects = { metallum = 2 } },
    { pattern = "^models/props_junk/garbage_metalcan", aspects = { metallum = 2, perditio = 1 } },
    { pattern = "^models/props_junk/trashdumpster", aspects = { metallum = 2, perditio = 1 } },
    { pattern = "^models/props_junk/trashbin",     aspects = { metallum = 2, perditio = 1 } },
    { pattern = "^models/props_junk/propane",      aspects = { metallum = 2, ignis = 2 } },
    { pattern = "^models/props_junk/gascan",       aspects = { metallum = 2, ignis = 2 } },
    { pattern = "^models/props_junk/sawblade",     aspects = { metallum = 2, telum = 1 } },
    { pattern = "^models/props_junk/shovel",       aspects = { metallum = 1, instrumentum = 2, terra = 1 } },
    { pattern = "^models/props_junk/wheebarrow",   aspects = { metallum = 2, instrumentum = 1 } },
    { pattern = "^models/props_junk/harpoon",      aspects = { metallum = 2, telum = 1 } },
    { pattern = "^models/props_junk/meathook",     aspects = { metallum = 2, corpus = 1 } },

    -- Дерево
    { pattern = "^models/props_junk/wood_crate",   aspects = { arbor = 3 } },
    { pattern = "^models/props_junk/wood_pallet",  aspects = { arbor = 3 } },
    { pattern = "^models/props_c17/furniturechair", aspects = { arbor = 2 } },
    { pattern = "^models/props_c17/furnituretable", aspects = { arbor = 2, instrumentum = 1 } },
    { pattern = "^models/props_c17/furnituredrawer", aspects = { arbor = 2 } },
    { pattern = "^models/props_c17/furnitureshelf", aspects = { arbor = 2 } },
    { pattern = "^models/props_c17/furniturebed",  aspects = { arbor = 2, pannus = 1 } },
    { pattern = "^models/props_c17/furniturecouch", aspects = { arbor = 1, pannus = 2 } },
    { pattern = "^models/props_c17/furniturearmchair", aspects = { arbor = 1, pannus = 2 } },
    { pattern = "^models/props_c17/furnituremattress", aspects = { pannus = 3 } },
    { pattern = "^models/props_c17/furniturecupboard", aspects = { arbor = 2 } },
    { pattern = "^models/props_c17/furnituredresser", aspects = { arbor = 2 } },
    { pattern = "^models/props_c17/furniturevanity", aspects = { arbor = 2 } },
    { pattern = "^models/props_debris/wood_",      aspects = { arbor = 2, perditio = 1 } },
    { pattern = "^models/props_c17/bench",         aspects = { arbor = 2 } },
    { pattern = "^models/props_c17/shelfunit",     aspects = { arbor = 2 } },
    { pattern = "^models/props_c17/playground",    aspects = { arbor = 1, metallum = 1 } },

    -- Стекло
    { pattern = "^models/props_junk/glassbottle",  aspects = { vitreus = 2, aqua = 1 } },
    { pattern = "^models/props_junk/glassjug",     aspects = { vitreus = 2, aqua = 1 } },
    { pattern = "^models/props_junk/garbage_glassbottle", aspects = { vitreus = 1, perditio = 1 } },
    { pattern = "^models/props_junk/garbage_coffeemug", aspects = { vitreus = 1, perditio = 1 } },
    { pattern = "^models/props_lab/jar",           aspects = { vitreus = 2, aqua = 1 } },
    { pattern = "^models/props_lab/monitor",       aspects = { machina = 2, vitreus = 1, electrum = 1 } },
    { pattern = "^models/props_lab/teleport",      aspects = { machina = 2, praecantatio = 2, electrum = 1 } },
    { pattern = "^models/props_lab/reciever",      aspects = { machina = 2, electrum = 1 } },
    { pattern = "^models/props_lab/harddrive",     aspects = { metallum = 2, machina = 2, cognitio = 1 } },
    { pattern = "^models/props_lab/servers",       aspects = { machina = 3, cognitio = 2, electrum = 1 } },
    { pattern = "^models/props_lab/powerbox",      aspects = { machina = 2, electrum = 2 } },
    { pattern = "^models/props_lab/keypad",        aspects = { machina = 1, cognitio = 1, electrum = 1 } },
    { pattern = "^models/props_lab/desklamp",      aspects = { metallum = 1, lux = 2 } },
    { pattern = "^models/props_lab/binder",        aspects = { pannus = 1, cognitio = 2 } },
    { pattern = "^models/props_lab/clipboard",     aspects = { pannus = 1, cognitio = 1 } },
    { pattern = "^models/props_lab/corkboard",     aspects = { pannus = 1, cognitio = 1, arbor = 1 } },
    { pattern = "^models/props_lab/cactus",        aspects = { herba = 2, terra = 1 } },
    { pattern = "^models/props_lab/chess",         aspects = { arbor = 1, cognitio = 2 } },
    { pattern = "^models/props_c17/computer",      aspects = { machina = 2, electrum = 1, cognitio = 1 } },

    -- Еда и органика
    { pattern = "^models/props_junk/watermelon",   aspects = { herba = 2, aqua = 2, terra = 1 } },
    { pattern = "^models/props_junk/garbage_milkcarton", aspects = { victus = 1, perditio = 1 } },
    { pattern = "^models/props_junk/garbage_takeoutcarton", aspects = { victus = 1, perditio = 1 } },
    { pattern = "^models/props_junk/popcan",       aspects = { metallum = 1, perditio = 1 } },
    { pattern = "^models/props_junk/garbage_bag",  aspects = { pannus = 2, perditio = 1 } },
    { pattern = "^models/props_junk/garbage_newspaper", aspects = { pannus = 1, cognitio = 1 } },
    { pattern = "^models/props_junk/cardboard_box", aspects = { pannus = 2, arbor = 1 } },
    { pattern = "^models/props_junk/garbage_carboard", aspects = { pannus = 1, perditio = 1 } },
    { pattern = "^models/props_junk/terracotta",   aspects = { terra = 2, saxum = 1 } },
    { pattern = "^models/props_junk/cinderblock",  aspects = { saxum = 2 } },
    { pattern = "^models/props_junk/rock",         aspects = { saxum = 2, terra = 1 } },
    { pattern = "^models/props_lab/bigrock",       aspects = { saxum = 3, terra = 1 } },

    -- Ткань / бумага
    { pattern = "^models/props_c17/paper",         aspects = { pannus = 1, cognitio = 1 } },
    { pattern = "^models/props_c17/doll",          aspects = { pannus = 2, humanus = 1 } },
    { pattern = "^models/props_c17/briefcase",     aspects = { pannus = 1, lucrum = 1 } },
    { pattern = "^models/props_c17/suitcase",      aspects = { pannus = 1, iter = 1 } },

    -- Оружие (пропы)
    { pattern = "^models/weapons/w_crowbar",       aspects = { metallum = 2, telum = 1, instrumentum = 1 } },
    { pattern = "^models/weapons/w_pistol",        aspects = { metallum = 2, telum = 2 } },
    { pattern = "^models/weapons/w_smg1",          aspects = { metallum = 2, telum = 2, machina = 1 } },
    { pattern = "^models/weapons/w_shotgun",       aspects = { metallum = 2, telum = 2, arbor = 1 } },

    -- Свет
    { pattern = "^models/props_c17/lamp",          aspects = { lux = 2, metallum = 1 } },
    { pattern = "^models/props_c17/light_",        aspects = { lux = 2, metallum = 1 } },
    { pattern = "^models/props_c17/lamppost",      aspects = { lux = 2, metallum = 2 } },
    { pattern = "^models/props_c17/lampshade",     aspects = { lux = 1, pannus = 1 } },
    { pattern = "^models/props_interiors/lightbulb", aspects = { lux = 2, vitreus = 1 } },
    { pattern = "^models/props_interiors/lightsconce", aspects = { lux = 2, metallum = 1 } },
    { pattern = "^models/props_interiors/lights_florescent", aspects = { lux = 2, electrum = 1 } },

    -- Мусор / хаос
    { pattern = "^models/props_debris/",           aspects = { perditio = 2, saxum = 1 } },
    { pattern = "^models/props_junk/garbage",      aspects = { perditio = 2 } },
    { pattern = "^models/props_junk/trashcluster", aspects = { perditio = 2, pannus = 1 } },

    -- Природа
    { pattern = "^models/props_foliage/tree",      aspects = { arbor = 3, herba = 1 } },
    { pattern = "^models/props_foliage/oak",       aspects = { arbor = 3 } },
    { pattern = "^models/props_foliage/shrub",     aspects = { herba = 2, arbor = 1 } },
    { pattern = "^models/props_foliage/bramble",   aspects = { herba = 2, perditio = 1 } },
    { pattern = "^models/props_foliage/cattails",  aspects = { herba = 2, aqua = 1 } },
    { pattern = "^models/props_foliage/ivy",       aspects = { herba = 2, arbor = 1 } },
    { pattern = "^models/props_foliage/driftwood", aspects = { arbor = 1, aqua = 1, perditio = 1 } },

    -- Гробы / смерть
    { pattern = "^models/props_c17/gravestone",    aspects = { saxum = 2, mortuus = 2 } },
    { pattern = "^models/props_c17/coffin",        aspects = { arbor = 2, mortuus = 2 } },

    -- Мебель / интерьер
    { pattern = "^models/props_interiors/refrigerator", aspects = { metallum = 2, machina = 1 } },
    { pattern = "^models/props_interiors/sink",    aspects = { metallum = 1, aqua = 1 } },
    { pattern = "^models/props_interiors/radiator", aspects = { metallum = 2, ignis = 1 } },
    { pattern = "^models/props_c17/furniturefridge", aspects = { metallum = 2, machina = 1 } },
    { pattern = "^models/props_c17/furnituresink",  aspects = { metallum = 1, aqua = 1 } },
    { pattern = "^models/props_c17/furnitur bathingtub", aspects = { metallum = 1, aqua = 2 } },
    { pattern = "^models/props_c17/furnituretoilet", aspects = { metallum = 1, aqua = 1, perditio = 1 } },
    { pattern = "^models/props_c17/furniturestove", aspects = { metallum = 2, ignis = 1 } },
    { pattern = "^models/props_c17/furniturewashingmachine", aspects = { metallum = 2, machina = 1, aqua = 1 } },
    { pattern = "^models/props_c17/furniturefireplace", aspects = { saxum = 2, ignis = 2 } },
    { pattern = "^models/props_c17/furnitureboiler", aspects = { metallum = 2, aqua = 1, ignis = 1 } },
    { pattern = "^models/props_c17/furnitureradiator", aspects = { metallum = 2, ignis = 1 } },
    { pattern = "^models/props_c17/furniturepipecluster", aspects = { metallum = 2, aqua = 1 } },
    { pattern = "^models/props_c17/furniturebathtub", aspects = { metallum = 1, aqua = 2 } },

    -- Статуи / декор
    { pattern = "^models/props_c17/statue",        aspects = { saxum = 2, humanus = 1 } },
    { pattern = "^models/props_c17/column",        aspects = { saxum = 2, ordo = 1 } },
    { pattern = "^models/props_c17/pillarcluster", aspects = { saxum = 2, ordo = 1 } },
    { pattern = "^models/props_c17/fountain",      aspects = { saxum = 1, aqua = 2 } },
    { pattern = "^models/props_c17/frame",         aspects = { arbor = 1, lux = 1 } },
    { pattern = "^models/props_c17/clock",         aspects = { machina = 1, tempus = 2 } },

    -- Двери / ворота
    { pattern = "^models/props_c17/door",          aspects = { arbor = 2, ordo = 1 } },
    { pattern = "^models/props_c17/gate_door",     aspects = { metallum = 2, ordo = 1 } },
    { pattern = "^models/props_c17/fence",         aspects = { metallum = 2, ordo = 1 } },
    { pattern = "^models/props_c17/signpole",      aspects = { metallum = 1, cognitio = 1 } },
    { pattern = "^models/props_c17/streetsign",    aspects = { metallum = 1, cognitio = 1 } },
    { pattern = "^models/props_c17/traffic_light", aspects = { metallum = 1, lux = 1, ordo = 1 } },
    { pattern = "^models/props_c17/utilitypole",   aspects = { arbor = 1, electrum = 1 } },
    { pattern = "^models/props_c17/utilityconnecter", aspects = { electrum = 2, metallum = 1 } },
    { pattern = "^models/props_c17/gaspipes",      aspects = { metallum = 2, ignis = 1 } },
    { pattern = "^models/props_c17/gasmeter",      aspects = { metallum = 2, ignis = 1 } },
    { pattern = "^models/props_c17/substation",    aspects = { metallum = 2, electrum = 2 } },
    { pattern = "^models/props_c17/trappropeller", aspects = { metallum = 2, motus = 1 } },
    { pattern = "^models/props_c17/trap_crush",    aspects = { metallum = 2, telum = 1 } },
    { pattern = "^models/props_c17/pulley",        aspects = { metallum = 2, motus = 1 } },
    { pattern = "^models/props_c17/metalladder",   aspects = { metallum = 2 } },
    { pattern = "^models/props_c17/lockers",       aspects = { metallum = 2, ordo = 1 } },
    { pattern = "^models/props_c17/tools_",        aspects = { metallum = 2, instrumentum = 2 } },
    { pattern = "^models/props_c17/grinderclamp",  aspects = { metallum = 2, machina = 1 } },
    { pattern = "^models/props_c17/consolebox",    aspects = { metallum = 1, machina = 1, cognitio = 1 } },
    { pattern = "^models/props_c17/tv_monitor",    aspects = { machina = 2, lux = 1, electrum = 1 } },
    { pattern = "^models/props_c17/cashregister",  aspects = { metallum = 1, lucrum = 2 } },

    -- Медицина
    { pattern = "^models/items/healthkit",         aspects = { sano = 2, corpus = 1 } },
    { pattern = "^models/items/battery",           aspects = { electrum = 2 } },
    { pattern = "^models/items/boxbuckshot",       aspects = { metallum = 1, telum = 1 } },
    { pattern = "^models/items/boxflares",         aspects = { ignis = 1, lux = 1 } },
    { pattern = "^models/items/flare",             aspects = { ignis = 1, lux = 2 } },
    { pattern = "^models/items/combine_rifle_ammo", aspects = { metallum = 1, telum = 2 } },

    -- Гибы / смерть
    { pattern = "^models/gibs/hgibs",              aspects = { corpus = 2, mortuus = 2 } },
    { pattern = "^models/gibs/metal_gib",          aspects = { metallum = 2, perditio = 1 } },
    { pattern = "^models/gibs/wood_gib",           aspects = { arbor = 2, perditio = 1 } },
    { pattern = "^models/gibs/glass_shard",        aspects = { vitreus = 2, perditio = 1 } },
    { pattern = "^models/humans/",                 aspects = { humanus = 3, corpus = 1 } },
}

THAUM_ASPECT_ITEMS["models/props_junk/watermelon01.mdl"] = {
    herba = 2,
    aqua = 2,
    terra = 1
}

THAUM_ASPECT_ITEMS["models/props_c17/oildrum001.mdl"] = {
    metallum = 3,
    ignis = 1
}

THAUM_ASPECT_ITEMS["models/props_junk/garbage_glassbottle003a.mdl"] = {
    aer = 10,
    praecantatio = 10,
    aqua = 10,
    arbor = 10,
    auram = 10,
    bestia = 10,
    cognitio = 10,
    corpus = 10,
    exanimis = 10,
    fabrico = 10,
    ira = 10,
    vitreus = 10,
    herba = 10,
    humanus = 10,
    ignis = 10,
    instrumentum = 10,
    iter = 10,
    limus = 10,
    lucrum = 10,
    lux = 10,
    machina = 10,
    messis = 10,
    metallum = 10,
    meto = 10,
    mortuus = 10,
    motus = 10,
    ordo = 10,
    pannus = 10,
    perfodio = 10,
    permutatio = 10,
    potentia = 10,
    praemunio = 10,
    tempestas = 10,
    sano = 10,
    sensus = 10,
    spiritus = 10,
    telum = 10,
    tenebrae = 10,
    terra = 10,
    tutamen = 10,
    vacuos = 10,
    venenum = 10,
    victus = 10,
    vinculum = 10,
    vitium = 10,
    volatus = 10,
    alienis = 10,
    exanimis_alt = 10,
    fames = 10,
    infernus = 10,
    granum = 10,
    superbia = 10,
    tempus = 10,
    volatus_alt = 10,
    electrum = 10,
    strontio = 10,
    lucrum_alt = 10,
    perditio = 10,
    cognitio_alt = 10,
    tela = 10,
    vapor = 10,
    caelum = 10,
    esuria = 10,
    saxum = 10,
    gula = 10,
    tonitrus = 10,
    vitreus_alt = 10,
    luxuria = 10,
    radio = 10,
    nebrisum = 10,
    obscurus = 10,
    ignis_alt = 10,
    arcanum = 10,
    draco = 10,
    aer_alt = 10,
    banished = 10,
}


-- =========================================================
-- ТИРЫ ИССЛЕДОВАНИЙ
-- =========================================================
THAUM_RESEARCH_TIERS = THAUM_RESEARCH_TIERS or {}

-- Какие исследования доступны с какого тира свитка
THAUM_RESEARCH_TIERS[1] = { "basic_alchemy" , "Conjure_Refreshment" ,"reservoir"}
THAUM_RESEARCH_TIERS[2] = { "golem", "advanced" }
THAUM_RESEARCH_TIERS[3] = { }

THAUM_RESEARCHES["Conjure_Refreshment"] = {
    name = "Conjure Refreshment",
	  rewardText = "2 Health Kits, Suit Chargers, Mana Bottles and Blood Vials",
	   tier = 1,
    nodes = {
        {aspect = "ignis"},
        {aspect = "aqua"}
    },

    -- Награда за завершение
    reward = function(ply, ent)


        -- Спавн аптечки рядом со столом
        local heal = ents.Create("item_healthkit")
        if IsValid(heal) then
            local pos = ent:GetPos() + ent:GetForward() * 40 + Vector(10, 0, 10)
            heal:SetPos(pos)
            heal:SetAngles(Angle(0, ent:GetAngles().y, 0))
            heal:Spawn()
            heal:Activate()
        end
		local heal1 = ents.Create("item_healthkit")
        if IsValid(heal1) then
            local pos = ent:GetPos() + ent:GetForward() * 60 + Vector(10, 0, 10)
            heal1:SetPos(pos)
            heal1:SetAngles(Angle(0, ent:GetAngles().y, 0))
            heal1:Spawn()
            heal1:Activate()
        end
		local heal2 = ents.Create("blood_armor_pickup")
        if IsValid(heal2) then
            local pos = ent:GetPos() + ent:GetForward() * 40 + Vector(-10, 0, 10)
            heal2:SetPos(pos)
            heal2:SetAngles(Angle(0, ent:GetAngles().y, 0))
            heal2:Spawn()
            heal2:Activate()
        end
		local heal3 = ents.Create("blood_armor_pickup")
        if IsValid(heal3) then
            local pos = ent:GetPos() + ent:GetForward() * 60 + Vector(-10, 0, 10)
            heal3:SetPos(pos)
            heal3:SetAngles(Angle(0, ent:GetAngles().y, 0))
            heal3:Spawn()
            heal3:Activate()
        end
		local heal4 = ents.Create("item_battery")
        if IsValid(heal4) then
            local pos = ent:GetPos() + ent:GetForward() * 40 + Vector(0, 0, 10)
            heal4:SetPos(pos)
            heal4:SetAngles(Angle(0, ent:GetAngles().y, 0))
            heal4:Spawn()
            heal4:Activate()
        end
		local heal5 = ents.Create("item_battery")
        if IsValid(heal5) then
            local pos = ent:GetPos() + ent:GetForward() * 60 + Vector(0, 0, 10)
            heal5:SetPos(pos)
            heal5:SetAngles(Angle(0, ent:GetAngles().y, 0))
            heal5:Spawn()
            heal5:Activate()
        end
		
			local heal6 = ents.Create("mana_bottle")
        if IsValid(heal6) then
            local pos = ent:GetPos() + ent:GetForward() * 40 + Vector(0, 10, 10)
            heal6:SetPos(pos)
            heal6:SetAngles(Angle(0, ent:GetAngles().y, 0))
            heal6:Spawn()
            heal6:Activate()
        end
		
			local heal7 = ents.Create("mana_bottle")
        if IsValid(heal7) then
            local pos = ent:GetPos() + ent:GetForward() * 60 + Vector(0, -10, 10)
            heal7:SetPos(pos)
            heal7:SetAngles(Angle(0, ent:GetAngles().y, 0))
            heal7:Spawn()
            heal7:Activate()
        end

        ply:ChatPrint("[Thaum] Reward: 2 Health Kits, Suit Chargers, Mana Bottles and Blood Vials")
    end
}

THAUM_RESEARCHES["golem"] = {
    name = "Golemancy",
    rewardText = "Clay Golem",
	 tier = 2,
    nodes = {
        {aspect = "ignis"},
		{aspect = "terra"},
        {aspect = "aqua"}
    },

    reward = function(ply, ent)
        if not IsValid(ply) then return end
        if not IsValid(ent) then return end

        -- Позиция перед столом, от лица игрока
        local pos = ent:GetPos()
        local ang = ply:EyeAngles().y

        -- Направление "вперёд" от игрока (по горизонтали)
        local forward = Angle(0, ang, 0):Forward()

        -- Спавн голема перед столом
        local skel = ents.Create("npc_golem")
        if not IsValid(skel) then
            ply:ChatPrint("[Thaum] Failed to create golem (npc_golem not found)")
            return
        end

        skel:SetPos(pos + forward * 60 + Vector(0, 0, 5))
        skel:SetAngles(Angle(0, ang, 0))
        skel.OwnerPlayer = ply
        skel:Spawn()
        skel:Activate()

        timer.Simple(300, function()
            if IsValid(skel) then
                skel:Remove()
            end
        end)

        ply:ChatPrint("[Thaum] Reward: Clay Golem")
    end
}

THAUM_RESEARCHES["advanced"] = {
    name = "Warding Ritual",
	  rewardText = "Warding Stone",
	   tier = 2,
    nodes = {
        {aspect = "metallum"},
        {aspect = "perditio"},
        {aspect = "terra"}
    },

    -- Награда за завершение
reward = function(ply, ent)
        if not IsValid(ply) then return end
        if not IsValid(ent) then return end

        local pos = ent:GetPos() + ent:GetForward() * 80 + Vector(0, 0, 10)

        local stone = ents.Create("thaum_stone")
        if not IsValid(stone) then return end

        stone:SetPos(pos)
        stone:SetAngles(Angle(0, ent:GetAngles().y, 0))
        stone:SetOwnerPlayer(ply) -- явно задаём владельца
        stone:Spawn()
        stone:Activate()

        ply:ChatPrint("[Thaum] Reward: Thaumic Warding Stone")
    end
}

THAUM_RESEARCHES["reservoir"] = {
    name = "Water Infusion",
	  rewardText = "Arcane Reservoir",
	   tier = 1,
    nodes = {
        {aspect = "aqua"},
        {aspect = "terra"}
    },

    -- Награда за завершение
reward = function(ply, ent)
        if not IsValid(ply) then return end
        if not IsValid(ent) then return end

        local pos = ent:GetPos() + ent:GetForward() * 80 + Vector(0, 0, 10)

        local reservoir = ents.Create("thaum_reservoir")
        if not IsValid(reservoir) then return end

        reservoir:SetPos(pos)
        reservoir:SetAngles(Angle(0, ent:GetAngles().y, 0))
        reservoir:Spawn()
        reservoir:Activate()

        ply:ChatPrint("[Thaum] Reward: Thaumic Arcane Reservoir")
    end
}

THAUM_RESEARCHES["basic_alchemy"] = {
    name = "Basic Alchemy",
	  rewardText = "Arcane Reservoir",
	   tier = 1,
    nodes = {
        {aspect = "aqua"},
        {aspect = "metallum"}
    },

    -- Награда за завершение
reward = function(ply, ent)
        if not IsValid(ply) then return end
        if not IsValid(ent) then return end

        local pos = ent:GetPos() + ent:GetForward() * 80 + Vector(0, 0, 10)

        local reservoir = ents.Create("thaum_cauldron")
        if not IsValid(reservoir) then return end

        reservoir:SetPos(pos)
        reservoir:SetAngles(Angle(0, ent:GetAngles().y, 0))
        reservoir:Spawn()
        reservoir:Activate()

        ply:ChatPrint("[Thaum] Reward: Thaumic Arcane Reservoir")
    end
}
-- =========================================================
-- АСПЕКТЫ
-- =========================================================

-- ПЕРВОСТИХИИ

THAUM_ASPECTS["aer"] = {
    name = "Aer",
    tags = {"air", "movement", "freedom"}
}

THAUM_ASPECTS["aqua"] = {
    name = "Aqua",
    tags = {"water", "life", "flow"}
}

THAUM_ASPECTS["ignis"] = {
    name = "Ignis",
    tags = {"fire", "heat", "energy"}
}

THAUM_ASPECTS["terra"] = {
    name = "Terra",
    tags = {"earth", "stability", "matter"}
}

THAUM_ASPECTS["ordo"] = {
    name = "Ordo",
    tags = {"order", "control", "structure"}
}

THAUM_ASPECTS["perditio"] = {
    name = "Perditio",
    tags = {"entropy", "decay", "destruction"}
}

-- ПРИРОДА

THAUM_ASPECTS["herba"] = {
    name = "Herba",
    tags = {"plant", "growth", "nature"}
}

THAUM_ASPECTS["arbor"] = {
    name = "Arbor",
    tags = {"wood", "tree", "nature"}
}

THAUM_ASPECTS["bestia"] = {
    name = "Bestia",
    tags = {"animal", "instinct", "life"}
}

THAUM_ASPECTS["victus"] = {
    name = "Victus",
    tags = {"food", "survival", "life"}
}

THAUM_ASPECTS["granum"] = {
    name = "Granum",
    tags = {"crop", "food", "growth"}
}

THAUM_ASPECTS["messis"] = {
    name = "Messis",
    tags = {"harvest", "crop", "growth"}
}

THAUM_ASPECTS["meto"] = {
    name = "Meto",
    tags = {"harvest", "tool", "work"}
}

THAUM_ASPECTS["sano"] = {
    name = "Sano",
    tags = {"healing", "purity", "life"}
}

-- СМЕРТЬ

THAUM_ASPECTS["mortuus"] = {
    name = "Mortuus",
    tags = {"death", "decay", "darkness"}
}

THAUM_ASPECTS["exanimis"] = {
    name = "Exanimis",
    tags = {"undead", "death", "spirit"}
}

THAUM_ASPECTS["exanimis_alt"] = {
    name = "Greater Exanimis",
    tags = {"undead", "soul", "darkness"}
}

THAUM_ASPECTS["spiritus"] = {
    name = "Spiritus",
    tags = {"spirit", "soul", "energy"}
}

THAUM_ASPECTS["corpus"] = {
    name = "Corpus",
    tags = {"body", "flesh", "life"}
}

THAUM_ASPECTS["humanus"] = {
    name = "Humanus",
    tags = {"human", "mind", "civilization"}
}

-- МАГИЯ

THAUM_ASPECTS["praecantatio"] = {
    name = "Praecantatio",
    tags = {"magic", "arcane", "energy"}
}

THAUM_ASPECTS["auram"] = {
    name = "Auram",
    tags = {"aura", "magic", "air"}
}

THAUM_ASPECTS["arcanum"] = {
    name = "Arcanum",
    tags = {"arcane", "knowledge", "magic"}
}

THAUM_ASPECTS["alienis"] = {
    name = "Alienis",
    tags = {"eldritch", "void", "alien"}
}

THAUM_ASPECTS["vacuos"] = {
    name = "Vacuos",
    tags = {"void", "emptiness", "space"}
}

THAUM_ASPECTS["vitium"] = {
    name = "Vitium",
    tags = {"corruption", "chaos", "magic"}
}

-- ЗНАНИЯ

THAUM_ASPECTS["cognitio"] = {
    name = "Cognitio",
    tags = {"knowledge", "mind", "learning"}
}

THAUM_ASPECTS["cognitio_alt"] = {
    name = "Ancient Cognitio",
    tags = {"knowledge", "secret", "mind"}
}

THAUM_ASPECTS["sensus"] = {
    name = "Sensus",
    tags = {"sense", "perception", "mind"}
}

THAUM_ASPECTS["tempus"] = {
    name = "Tempus",
    tags = {"time", "change", "knowledge"}
}

-- РЕМЕСЛО

THAUM_ASPECTS["fabrico"] = {
    name = "Fabrico",
    tags = {"craft", "creation", "tool"}
}

THAUM_ASPECTS["instrumentum"] = {
    name = "Instrumentum",
    tags = {"tool", "craft", "work"}
}

THAUM_ASPECTS["machina"] = {
    name = "Machina",
    tags = {"machine", "technology", "craft"}
}

THAUM_ASPECTS["metallum"] = {
    name = "Metallum",
    tags = {"metal", "matter", "craft"}
}

THAUM_ASPECTS["electrum"] = {
    name = "Electrum",
    tags = {"electricity", "energy", "technology"}
}

-- ДВИЖЕНИЕ

THAUM_ASPECTS["motus"] = {
    name = "Motus",
    tags = {"movement", "force", "energy"}
}

THAUM_ASPECTS["iter"] = {
    name = "Iter",
    tags = {"travel", "movement", "path"}
}

THAUM_ASPECTS["volatus"] = {
    name = "Volatus",
    tags = {"flight", "air", "movement"}
}

THAUM_ASPECTS["volatus_alt"] = {
    name = "Greater Volatus",
    tags = {"flight", "freedom", "sky"}
}

THAUM_ASPECTS["caelum"] = {
    name = "Caelum",
    tags = {"sky", "air", "weather"}
}

-- БОЙ

THAUM_ASPECTS["ira"] = {
    name = "Ira",
    tags = {"anger", "combat", "destruction"}
}

THAUM_ASPECTS["telum"] = {
    name = "Telum",
    tags = {"weapon", "combat", "violence"}
}

THAUM_ASPECTS["tela"] = {
    name = "Tela",
    tags = {"web", "trap", "binding"}
}

THAUM_ASPECTS["praemunio"] = {
    name = "Praemunio",
    tags = {"protection", "defense", "order"}
}

THAUM_ASPECTS["tutamen"] = {
    name = "Tutamen",
    tags = {"shield", "protection", "defense"}
}

-- СТИХИИ

THAUM_ASPECTS["tempestas"] = {
    name = "Tempestas",
    tags = {"storm", "weather", "energy"}
}

THAUM_ASPECTS["tonitrus"] = {
    name = "Tonitrus",
    tags = {"lightning", "storm", "energy"}
}

THAUM_ASPECTS["vapor"] = {
    name = "Vapor",
    tags = {"steam", "water", "heat"}
}

THAUM_ASPECTS["ignis_alt"] = {
    name = "Infernal Fire",
    tags = {"fire", "magic", "destruction"}
}

-- МАТЕРИЯ

THAUM_ASPECTS["vitreus"] = {
    name = "Vitreus",
    tags = {"glass", "crystal", "matter"}
}

THAUM_ASPECTS["vitreus_alt"] = {
    name = "Crystal Vitreus",
    tags = {"crystal", "magic", "matter"}
}

THAUM_ASPECTS["saxum"] = {
    name = "Saxum",
    tags = {"stone", "earth", "matter"}
}

THAUM_ASPECTS["limus"] = {
    name = "Limus",
    tags = {"slime", "water", "earth"}
}

THAUM_ASPECTS["perfodio"] = {
    name = "Perfodio",
    tags = {"mining", "earth", "tool"}
}

THAUM_ASPECTS["permutatio"] = {
    name = "Permutatio",
    tags = {"change", "alchemy", "transformation"}
}

-- ТЬМА

THAUM_ASPECTS["tenebrae"] = {
    name = "Tenebrae",
    tags = {"darkness", "shadow", "void"}
}

THAUM_ASPECTS["obscurus"] = {
    name = "Obscurus",
    tags = {"darkness", "secret", "shadow"}
}

THAUM_ASPECTS["infernus"] = {
    name = "Infernus",
    tags = {"hell", "fire", "darkness"}
}

-- ЯДЫ И ПОРОКИ

THAUM_ASPECTS["venenum"] = {
    name = "Venenum",
    tags = {"poison", "decay", "corruption"}
}

THAUM_ASPECTS["fames"] = {
    name = "Fames",
    tags = {"hunger", "survival", "decay"}
}

THAUM_ASPECTS["esuria"] = {
    name = "Esuria",
    tags = {"hunger", "instinct", "desire"}
}

THAUM_ASPECTS["gula"] = {
    name = "Gula",
    tags = {"gluttony", "desire", "food"}
}

THAUM_ASPECTS["luxuria"] = {
    name = "Luxuria",
    tags = {"desire", "temptation", "corruption"}
}

THAUM_ASPECTS["superbia"] = {
    name = "Superbia",
    tags = {"pride", "mind", "power"}
}

-- ПРОЧЕЕ

THAUM_ASPECTS["potentia"] = {
    name = "Potentia",
    tags = {"power", "energy", "force"}
}

THAUM_ASPECTS["lucrum"] = {
    name = "Lucrum",
    tags = {"wealth", "trade", "civilization"}
}

THAUM_ASPECTS["lucrum_alt"] = {
    name = "Fortuna",
    tags = {"wealth", "luck", "trade"}
}

THAUM_ASPECTS["pannus"] = {
    name = "Pannus",
    tags = {"cloth", "craft", "civilization"}
}

THAUM_ASPECTS["vinculum"] = {
    name = "Vinculum",
    tags = {"binding", "control", "trap"}
}

THAUM_ASPECTS["radio"] = {
    name = "Radio",
    tags = {"radiation", "energy", "technology"}
}

THAUM_ASPECTS["strontio"] = {
    name = "Strontio",
    tags = {"radiation", "matter", "energy"}
}

THAUM_ASPECTS["draco"] = {
    name = "Draco",
    tags = {"dragon", "magic", "power"}
}

THAUM_ASPECTS["nebrisum"] = {
    name = "Nebrisum",
    tags = {"beast", "magic", "instinct"}
}

THAUM_ASPECTS["lux"] = {
    name = "Lux",
    tags = {"light", "energy", "purity"}
}

THAUM_ASPECTS["aer_alt"] = {
    name = "Greater Aer",
    tags = {"air", "freedom", "sky"}
}

THAUM_ASPECTS["banished"] = {
    name = "Banished Fragment",
    tags = {"eldritch", "corruption", "void"}
}
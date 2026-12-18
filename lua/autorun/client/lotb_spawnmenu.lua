AddCSLuaFile()


---------------------------------------------------------
-- LIBRARY OF THE BANISHED
-- WEAPON SUBCATEGORIES
---------------------------------------------------------

local LOTB_CATEGORIES = {
    ["Combat"]       = { filter = function(wep) return wep.SubCategory == "Combat"       end },
    ["Special"]      = { filter = function(wep) return wep.SubCategory == "Special"      end },
    ["Agility"]      = { filter = function(wep) return wep.SubCategory == "Agility"      end },
    ["Support"]      = { filter = function(wep) return wep.SubCategory == "Support"      end },
    ["Morphs"]       = { filter = function(wep) return wep.SubCategory == "Morphs"       end },
    ["Summoning"]    = { filter = function(wep) return wep.SubCategory == "Summoning"    end },
    ["Artifacts"]    = { filter = function(wep) return wep.SubCategory == "Artifacts"    end },
	["Ranged"]    = { filter = function(wep) return wep.SubCategory == "Ranged"    end },
    ["Fleshcrafting"]= { filter = function(wep) return wep.SubCategory == "Fleshcrafting"end },
    ["Other"]        = { filter = function(wep) return wep.SubCategory == "Other"        end },
}

local LOTB_CATEGORIES_ORDER = {
    "Artifacts",
	"Ranged",
    "Combat",
	"Morphs",
    "Support",
    "Agility",
    "Summoning",
    "Fleshcrafting",
    "Special",
    "Other",
}


---------------------------------------------------------
-- POPULATE WEAPONS
---------------------------------------------------------

hook.Add(
    "PopulateWeapons",
    "LOTB_SubCategories",
    function(pnlContent, tree)

        if not IsValid(pnlContent) then
            return
        end

        if not tree or not tree.Root then
            return
        end


        timer.Simple(0, function()

            if not tree or not tree.Root then
                return
            end


            local root = tree:Root()

            if not IsValid(root) then
                return
            end


            local weapons_list =
                list.Get("Weapon") or {}


            -------------------------------------------------
            -- FIND LOTB CATEGORY
            -------------------------------------------------

            for _, node in ipairs(
                root:GetChildNodes() or {}
            ) do

                if node:GetText() ==
                    "Library of the Banished"
                then

                    node.DoPopulate = function(self)

                        if IsValid(self.PropPanel) then
                            return
                        end


                        -------------------------------------------------
                        -- CONTENT CONTAINER
                        -------------------------------------------------

                        self.PropPanel =
                            vgui.Create(
                                "ContentContainer",
                                pnlContent
                            )

                        if not IsValid(self.PropPanel) then
                            return
                        end


                        self.PropPanel:SetVisible(false)

                        self.PropPanel:SetTriggerSpawnlistChange(
                            false
                        )


                        -------------------------------------------------
                        -- IMPORTANT FOR NEW GMOD
                        --
                        -- The updated Sandbox spawnmenu expects
                        -- ContentContainer.SubCategories to exist
                        -- during auto-refresh.
                        -------------------------------------------------

                        self.PropPanel.SubCategories = {}


                        -------------------------------------------------
                        -- CREATE SUBCATEGORIES
                        -------------------------------------------------

                       for _, catName in ipairs(LOTB_CATEGORIES_ORDER) do
    local data = LOTB_CATEGORIES[catName]
    if not data then continue end

                            local weps = {}


                            -------------------------------------------------
                            -- FIND WEAPONS
                            -------------------------------------------------

                            for _, wep in pairs(
                                weapons_list
                            ) do

                                if wep.Category ==
                                    "Library of the Banished"
                                then

                                    local wepTable =
                                        weapons.Get(
                                            wep.ClassName
                                        )


                                    if wepTable
                                    and data.filter(wepTable)
                                    then

                                        weps[#weps + 1] =
                                            wep

                                    end

                                end

                            end


                            -------------------------------------------------
                            -- CATEGORY HAS WEAPONS
                            -------------------------------------------------

                            if #weps > 0 then

                                -------------------------------------------------
                                -- HEADER
                                -------------------------------------------------

                                local header =
                                    vgui.Create(
                                        "ContentHeader",
                                        self.PropPanel
                                    )

                                header:SetText(
                                    catName
                                )

                                header:SetAutoStretchVertical(
                                    true
                                )

                                self.PropPanel:Add(
                                    header
                                )


                                -------------------------------------------------
                                -- REGISTER SUBCATEGORY
                                -------------------------------------------------

                                local subCatItems = {
                                    header
                                }

                                self.PropPanel.SubCategories[
                                    catName
                                ] = subCatItems


                                -------------------------------------------------
                                -- CREATE WEAPON ICONS
                                -------------------------------------------------

                                for _, wep in ipairs(
                                    weps
                                ) do

                                    local icon =
                                        spawnmenu.CreateContentIcon(
                                            wep.ScriptedEntityType
                                                or "weapon",

                                            self.PropPanel,

                                            {
                                                nicename =
                                                    wep.PrintName
                                                    or wep.ClassName,

                                                spawnname =
                                                    wep.ClassName,

                                                material =
                                                    "entities/"
                                                    .. wep.ClassName
                                                    .. ".png",

                                                admin =
                                                    wep.AdminOnly
                                            }
                                        )


                                    if IsValid(icon) then

                                        table.insert(
                                            subCatItems,
                                            icon
                                        )

                                    end

                                end

                            end

                        end

                    end

                    break

                end

            end

        end)

    end
)
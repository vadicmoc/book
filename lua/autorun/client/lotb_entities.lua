AddCSLuaFile()


---------------------------------------------------------
-- LIBRARY OF THE BANISHED
-- ENTITY SUBCATEGORIES
---------------------------------------------------------

local LOTB_ENTITY_CATEGORIES = {
    ["Cabinets"]    = { filter = function(ent) return ent.SubCategory == "Cabinets"    end },
    ["Mana Sources"]= { filter = function(ent) return ent.SubCategory == "Mana Sources"end },
    ["Stations"]    = { filter = function(ent) return ent.SubCategory == "Stations"    end },
    ["Fleshcraft"]  = { filter = function(ent) return ent.SubCategory == "Fleshcraft"  end },
    ["Thaumaturgy"] = { filter = function(ent) return ent.SubCategory == "Thaumaturgy" end },
    ["Other"]       = { filter = function(ent) return ent.SubCategory == "Other"       end },
}

local LOTB_ENTITY_CATEGORIES_ORDER = {
    "Thaumaturgy",
	"Mana Sources",
	"Other",
	"Fleshcraft",
    "Cabinets",
    "Stations",
}


---------------------------------------------------------
-- POPULATE ENTITIES
---------------------------------------------------------

hook.Add(
    "PopulateEntities",
    "LOTB_EntitySubCategories",
    function(pnlContent, tree)

        if not IsValid(pnlContent) then return end
        if not tree or not tree.Root then return end


        timer.Simple(0, function()

            if not tree or not tree.Root then return end


            local root = tree:Root()

            if not IsValid(root) then
                return
            end


            local entities_list =
                list.Get("SpawnableEntities") or {}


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
                        -- IMPORTANT:
                        -- GMod now expects this table during
                        -- spawnmenu auto-refresh.
                        -------------------------------------------------

                        self.PropPanel.SubCategories = {}


                        -------------------------------------------------
                        -- CREATE CATEGORIES
                        -------------------------------------------------

                       for _, catName in ipairs(LOTB_ENTITY_CATEGORIES_ORDER) do
    local data = LOTB_ENTITY_CATEGORIES[catName]
    if not data then continue end

                            local ents = {}


                            -------------------------------------------------
                            -- FIND ENTITIES
                            -------------------------------------------------

                            for className, entData in pairs(
                                entities_list
                            ) do

                                if entData.Category ==
                                    "Library of the Banished"
                                then

                                    local entTable =
                                        scripted_ents.Get(
                                            className
                                        )


                                    if entTable
                                    and data.filter(entTable)
                                    then

                                        table.insert(
                                            ents,
                                            {
                                                ClassName =
                                                    className,

                                                PrintName =
                                                    entData.PrintName,

                                                AdminOnly =
                                                    entData.AdminOnly
                                            }
                                        )

                                    end

                                end

                            end


                            -------------------------------------------------
                            -- CATEGORY EXISTS
                            -------------------------------------------------

                            if #ents > 0 then

                                local header =
                                    vgui.Create(
                                        "ContentHeader",
                                        self.PropPanel
                                    )

                                header:SetText(catName)

                                header:SetAutoStretchVertical(
                                    true
                                )

                                self.PropPanel:Add(header)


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
                                -- CREATE ICONS
                                -------------------------------------------------

                                for _, ent in ipairs(ents) do

                                    local icon =
                                        spawnmenu.CreateContentIcon(
                                            "entity",
                                            self.PropPanel,
                                            {
                                                nicename =
                                                    ent.PrintName
                                                    or ent.ClassName,

                                                spawnname =
                                                    ent.ClassName,

                                                material =
                                                    "entities/"
                                                    .. ent.ClassName
                                                    .. ".png",

                                                admin =
                                                    ent.AdminOnly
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
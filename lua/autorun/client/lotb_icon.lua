if not CLIENT then return end

local function SetLOTBIcon(tree)
    if not IsValid(tree) then return end
    if not tree.Root then return end

    local root = tree:Root()
    if not IsValid(root) then return end
    if not root.GetChildNodes then return end

    for _, node in pairs(root:GetChildNodes()) do
        if IsValid(node) and node.GetText and node:GetText() == "Library of the Banished" then
            if node.SetIcon then
                node:SetIcon("materials/icon16/book_addresses.png")
            end
            return
        end
    end
end

hook.Add("PopulateWeapons", "LOTB_CategoryIcon", function(pnlContent, tree)
    timer.Simple(0, function()
        SetLOTBIcon(tree)
    end)
end)

hook.Add("PopulateEntities", "LOTB_EntitiesCategoryIcon", function(pnlContent, tree)
    timer.Simple(0, function()
        SetLOTBIcon(tree)
    end)
end)
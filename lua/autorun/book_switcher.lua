if SERVER then
    AddCSLuaFile("autorun/book_switcher.lua")
end

CreateConVar(
    "lotb_book_switcher",
    "1",
    FCVAR_ARCHIVE + FCVAR_REPLICATED,
    "Enable book switcher system"
)

if SERVER then
    util.AddNetworkString("Book_OpenMenu")
    util.AddNetworkString("Book_Switch")

    local function IsBookWeapon(wep)
        if not wep then return false end
        if wep.Spawnable == false then return false end

        local base = wep.Base
        return base == "weapon_book_base"
            or base == "weapon_book_base_flesh"
    end

    local function NormalizeCategory(cat)
        if not cat then return "other" end

        cat = string.lower(tostring(cat))

        local map = {
            morphs = true,
            agility = true,
            combat = true,
            support = true,
            fleshcrafting = true,
            summoning = true
        }

        if map[cat] then
            return cat
        end

        return "other"
    end

    local function GetBookWeapons()
        local list = {}

        for class, wep in pairs(weapons.GetList()) do
            if not wep then continue end

            local className = wep.ClassName or class
            local real = weapons.Get(className)

            if not real then continue end
            if not IsBookWeapon(real) then continue end

            list[#list + 1] = {
                class = className,
                name = real.PrintName or className,
                subcategory = NormalizeCategory(real.SubCategory),
                icon = "entities/" .. className .. ".png",
                model = real.WorldModel or "models/props_lab/binderblue.mdl",
                desc = real.Purpose or "No description",
                mana = (real.Primary and real.Primary.DefaultClip) or 0
            }
        end

        return list
    end

    function OpenBookMenu(ply)
        if not GetConVar("lotb_book_switcher"):GetBool() then return end

        net.Start("Book_OpenMenu")
            net.WriteTable(GetBookWeapons() or {})
        net.Send(ply)
    end

    net.Receive("Book_Switch", function(_, ply)
        if not GetConVar("lotb_book_switcher"):GetBool() then return end

        local class = net.ReadString()
        local cur = ply:GetActiveWeapon()
        local curmana = ply:GetAmmoCount("book_mana")

        if IsValid(cur) then
            ply:StripWeapon(cur:GetClass())
        end

        ply:Give(class)

        timer.Simple(0, function()
            if not IsValid(ply) then return end

            ply:SetAmmo(curmana, "book_mana")
            ply:SelectWeapon(class)
        end)
    end)
end

if CLIENT then
    local favourites = {}
    local HoverSound = "weapons/misc1.ogg"
    local TabSound = "weapons/misc2.ogg"
    local AmbientSound = "weapons/skilltree_ambiance.ogg"
    local SelectSound = "weapons/eyeflash.ogg"
    local ambientChannel

    local function LoadFavourites()
        local data = cookie.GetString("book_favourites", "")
        favourites = util.JSONToTable(data) or {}
    end

    local function StartAmbient()
        if ambientChannel then return end

        sound.PlayFile("sound/" .. AmbientSound, "noplay noblock", function(channel, err)
            if not IsValid(channel) then return end

            ambientChannel = channel
            channel:SetVolume(0.4)
            channel:Play()
            channel:SetPlaybackRate(1)
            channel:EnableLooping(true)
        end)
    end

    local function StopAmbient()
        timer.Remove("Book_AmbientLoop")

        if ambientChannel then
            ambientChannel:Stop()
            ambientChannel = nil
        end
    end

    local function SaveFavourites()
        cookie.Set("book_favourites", util.TableToJSON(favourites))
    end

    local function IsFavourite(class)
        return favourites[class] == true
    end

    local function ToggleFavourite(class)
        favourites[class] = not favourites[class]
        SaveFavourites()
    end

    net.Receive("Book_OpenMenu", function()
        local enabled = GetConVar("lotb_book_switcher")
        if not enabled or not enabled:GetBool() then return end

        StartAmbient()
        LoadFavourites()

        local list = net.ReadTable() or {}

        local categories = {
            favourites = {},
            morphs = {},
            agility = {},
            combat = {},
            support = {},
            fleshcrafting = {},
            summoning = {},
            other = {}
        }

        for _, data in ipairs(list) do
            local cat = string.lower(data.subcategory or "other")
            if not categories[cat] then cat = "other" end

            table.insert(categories[cat], data)

            if IsFavourite(data.class) then
                table.insert(categories.favourites, data)
            end
        end

        local fr = vgui.Create("DFrame")
        fr:SetSize(520, 620)
        fr:Center()
        fr:SetTitle("Library of the Library of the Banished")
        fr:MakePopup()

        fr.OnClose = function()
            StopAmbient()
        end

        local search = vgui.Create("DTextEntry", fr)
        search:Dock(TOP)
        search:SetTall(30)
        search:SetPlaceholderText("Search book...")

        local sheet = vgui.Create("DPropertySheet", fr)
        sheet:Dock(FILL)

        local allButtons = {}
        local CategoryColors = {
            agility = Color(60, 200, 60),
            support = Color(80, 140, 255),
            combat = Color(220, 60, 60),
            morphs = Color(120, 0, 0),
            summoning = Color(230, 200, 40),
            fleshcrafting = Color(120, 0, 40),
            other = Color(120, 120, 120)
        }

        local function CreatePanel(items)
            local scroll = vgui.Create("DScrollPanel")

            for _, data in ipairs(items) do
                local btn = vgui.Create("DButton", scroll)
                btn.HoverScale = 1
                btn._wasHovered = false

                btn.Think = function(self)
                    if self:IsHovered() then
                        if not self._wasHovered then
                            surface.PlaySound(HoverSound)
                        end
                        self._wasHovered = true
                    else
                        self._wasHovered = false
                    end
                end

                btn:Dock(TOP)
                btn:SetTall(50)
                btn:DockMargin(5, 5, 5, 0)
                btn:SetText("")
                btn:SetToolTip(data.name .. "\n\n" .. data.desc)

                local cat = string.lower(data.subcategory or "other")
                local borderColor = CategoryColors[cat] or CategoryColors.other

                btn.Paint = function(self, w, h)
                    if self:IsHovered() then
                        self.HoverScale = Lerp(FrameTime() * 8, self.HoverScale, 1.05)
                    else
                        self.HoverScale = Lerp(FrameTime() * 8, self.HoverScale, 1)
                    end

                    local scale = self.HoverScale

                    surface.SetDrawColor(40, 40, 40, 220)
                    surface.DrawRect(
                        w * (1 - scale) / 2,
                        h * (1 - scale) / 2,
                        w * scale,
                        h * scale
                    )

                    surface.SetDrawColor(borderColor)
                    surface.DrawOutlinedRect(
                        w * (1 - scale) / 2,
                        h * (1 - scale) / 2,
                        w * scale,
                        h * scale,
                        2
                    )
                end

                btn._searchName = string.lower(data.name or "")
                btn._class = data.class

                local icon = vgui.Create("DImage", btn)
                icon:SetSize(40, 40)
                icon:SetPos(5, 5)
                icon:SetImage(data.icon or "icon16/book.png")

                local lbl = vgui.Create("DLabel", btn)
                lbl:SetPos(55, 15)
                lbl:SetText(data.name or "unknown")
                lbl:SetTextColor(Color(255, 255, 255))
                lbl:SetExpensiveShadow(1, Color(0, 0, 0, 150))
                lbl:SizeToContents()

                local mana = vgui.Create("DLabel", btn)
                mana:SetPos(55, 30)
                mana:SetText("Mana Cost: " .. tostring(data.mana or 0))
                mana:SetTextColor(Color(120, 200, 255))
                mana:SetFont("DermaDefaultBold")
                mana:SizeToContents()

                local fav = vgui.Create("DImageButton", btn)
                fav:SetSize(24, 24)
                fav:SetPos(440, 13)

                local function UpdateHeart()
                    if IsFavourite(data.class) then
                        fav:SetImage("icon16/heart_delete.png")
                    else
                        fav:SetImage("icon16/heart_add.png")
                    end
                end

                UpdateHeart()

                fav.DoClick = function()
                    ToggleFavourite(data.class)
                    UpdateHeart()
                end

                btn.DoClick = function()
                    surface.PlaySound(SelectSound)

                    net.Start("Book_Switch")
                        net.WriteString(data.class)
                    net.SendToServer()

                    fr:Close()
                end

                table.insert(allButtons, btn)
            end

            return scroll
        end

        local order = {
            "favourites",
            "morphs",
            "agility",
            "combat",
            "support",
            "fleshcrafting",
            "summoning",
            "other"
        }

        for _, cat in ipairs(order) do
            local items = categories[cat]

            if items and #items > 0 then
                local tab = sheet:AddSheet(string.upper(cat), CreatePanel(items))

                tab.Tab.DoClick = function(self)
                    surface.PlaySound(TabSound)
                    self:GetPropertySheet():SetActiveTab(self)
                end
            end
        end

        search.OnValueChange = function(_, value)
            value = string.lower(value or "")

            for _, btn in ipairs(allButtons) do
                if value == "" then
                    btn:SetVisible(true)
                else
                    btn:SetVisible(string.find(btn._searchName, value, 1, true) ~= nil)
                end
            end
        end
    end)
end
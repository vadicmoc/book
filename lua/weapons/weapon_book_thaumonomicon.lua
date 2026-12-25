AddCSLuaFile()
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(200, 0, 200, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} }
}
SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(200, 100, 100, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} }
}
SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Thaumonomicon"
SWEP.Spawnable = false
SWEP.AdminOnly = false
SWEP.Author = "???"
SWEP.Primary.DefaultClip 	= 0
SWEP.ManaCost = 0
SWEP.Cooldown = 0
SWEP.NextUseTime = 0
function SWEP:PrimaryAttack() end
function SWEP:SecondaryAttack() end
function SWEP:Reload() end

if CLIENT then
 function SWEP:Think()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    if self.Owner:KeyPressed(IN_ATTACK) or self.Owner:KeyPressed(IN_ATTACK2) then
        if IsValid(self.BookFrame) then return end
        if CurTime() < (self.NextOpenTime or 0) then return end
        self.NextOpenTime = CurTime() + 0.5
        self:OpenBookGUI()
        ply:EmitSound("weapons/page.ogg", 75, 100)
    end
end

    local contentBackground = Material("entities/gui_researchback.png")

    local SECTIONS = {
        {
            title = "Your first steps in alchemy",
            page = [[
THE CAULDRON
============
The Cauldron is the most basic instrument of Thaumaturgy. It does not require fuel, incantations, or ritual circles — only raw matter and the will to dissolve it.

How it works:
- Place any prop, essence, or crafted item into the glowing sphere above the Cauldron.
- Once absorbed, the item breaks down into its constituent aspects, which are stored inside the vessel.
- Some items — such as arcane cloth — are too refined to dissolve. These are kept whole in the Cauldron's contents instead of being reduced to aspects.

Every item carries its own aspect signature. A wooden crate yields Arbor; an oil drum yields Metallum and Ignis; a glass bottle yields Vitreus and Aqua. Press E on the Cauldron to inspect what it currently holds. Hold Shift and press E to flush the Cauldron — this empties both the stored aspects and any held items, releasing them as a violent burst of acidic energy. Do not stand close.

Crafting requires precision. A recipe succeeds only if the Cauldron contains exactly the required aspects and ingredients — no more, no less. Any foreign aspect or unwelcome item will spoil the process. Extra quantities of a required component are tolerated; they simply remain in the Cauldron after the craft.

ARCANE CLOTH
============
Arcane Cloth is the first stable material an apprentice learns to weave. It is not spun from thread, but from knowledge made tangible.

Requirements:
- 2x Cognitio
- 2x Pannus

GLIMMER CAPE
============
The Glimmer Cape is the first true artifact a thaumaturge may forge. It is a cloak of moonlight and shadow, woven so finely that light itself forgets to touch it.

Requirements:
- 4x Arcane Cloth
- 6x Ordo

A word of caution: the Glimmer does not hide sound, nor footprints, nor the keen eyes of the observant.
]],
            flag = nil,
        },
        
    }

    local DEFAULT_PAGE = ""

    function SWEP:OpenBookGUI()
        if IsValid(self.BookFrame) then
            self.BookFrame:Remove()
            self.BookFrame = nil
        end

        local frame = vgui.Create("DFrame")
        self.BookFrame = frame

        frame:SetSize(math.min(760, ScrW() * 0.7), math.min(700, ScrH() * 0.85))
        frame:Center()
        frame:SetTitle("")
        frame:ShowCloseButton(false)
        frame:MakePopup()

        frame.Paint = function(self, w, h)
            draw.RoundedBox(8, 0, 0, w, h, Color(18, 10, 26, 250))
            surface.SetDrawColor(110, 70, 140)
            surface.DrawOutlinedRect(0, 0, w, h, 2)

            draw.SimpleText(
                "Thaumonomicon",
                "DermaLarge",
                w / 2, 14,
                Color(225, 200, 240),
                TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP
            )

            surface.SetDrawColor(110, 70, 140)
            surface.DrawRect(0, 44, w, 1)
        end

        ---------------------------------------------------------
        -- Кнопка закрытия
        ---------------------------------------------------------
        local close = vgui.Create("DButton", frame)
        close:SetSize(30, 30)
        close:SetPos(frame:GetWide() - 38, 8)
        close:SetText("X")
        close:SetFont("DermaDefaultBold")
        close:SetTextColor(Color(225, 200, 240))
        close.DoClick = function()
            surface.PlaySound("weapons/page.ogg")
            frame:Remove()
        end

        ---------------------------------------------------------
        -- Левая панель — главы
        ---------------------------------------------------------
        local leftWidth = 200

        local leftPanel = vgui.Create("DPanel", frame)
        leftPanel:SetPos(10, 55)
        leftPanel:SetSize(leftWidth, frame:GetTall() - 65)
        leftPanel.Paint = function(self, w, h)
            draw.RoundedBox(4, 0, 0, w, h, Color(26, 14, 38, 230))
            surface.SetDrawColor(80, 55, 110)
            surface.DrawOutlinedRect(0, 0, w, h, 1)
        end

        local leftScroll = vgui.Create("DScrollPanel", leftPanel)
        leftScroll:Dock(FILL)
        leftScroll:DockMargin(6, 6, 6, 6)

        ---------------------------------------------------------
        -- Правая панель — содержимое
        ---------------------------------------------------------
        local rightPanel = vgui.Create("DPanel", frame)
        rightPanel:SetPos(10 + leftWidth + 10, 55)
        rightPanel:SetSize(frame:GetWide() - (leftWidth + 30), frame:GetTall() - 65)
        rightPanel.Paint = function(self, w, h)
            draw.RoundedBox(4, 0, 0, w, h, Color(26, 14, 38, 230))
            surface.SetDrawColor(80, 55, 110)
            surface.DrawOutlinedRect(0, 0, w, h, 1)
        end

        local contentBgPanel = vgui.Create("DPanel", rightPanel)
        contentBgPanel:Dock(FILL)
        contentBgPanel:DockMargin(4, 4, 4, 4)
        contentBgPanel.Paint = function(self, w, h)
            if contentBackground and not contentBackground:IsError() then
                surface.SetDrawColor(255, 255, 255, 255)
                surface.SetMaterial(contentBackground)
                surface.DrawTexturedRect(0, 0, w, h)
                draw.RoundedBox(0, 0, 0, w, h, Color(15, 5, 25, 130))
            end
        end

        ---------------------------------------------------------
        -- Контент — DTextEntry multiline readonly (скроллится сам)
        ---------------------------------------------------------
        local contentEntry = vgui.Create("DTextEntry", contentBgPanel)
        contentEntry:Dock(FILL)
        contentEntry:DockMargin(14, 14, 14, 14)
        contentEntry:SetMultiline(true)
        contentEntry:SetEditable(false)
        contentEntry:SetFont("DermaDefault")
        contentEntry:SetTextColor(Color(225, 215, 240))
        contentEntry:SetDrawBackground(false)
        contentEntry:SetDrawBorder(false)
        contentEntry:SetCursorColor(Color(0, 0, 0, 0))
contentEntry:SetHighlightColor(Color(85, 40, 115, 120))
        contentEntry:SetText(DEFAULT_PAGE)

        local function SetPage(text)
            contentEntry:SetText(text or "")
            contentEntry:SetCaretPos(0)
        end

        ---------------------------------------------------------
        -- Кнопки глав
        ---------------------------------------------------------
        local chapterButtons = {}

        local function SelectChapter(index)
            for i, btn in ipairs(chapterButtons) do
                btn._selected = (i == index)
            end
        end

        for i, sec in ipairs(SECTIONS) do
            local allowed = true
            if sec.flag then
                allowed = self.Owner:GetNWBool(sec.flag, false)
            end

            local btn = vgui.Create("DButton", leftScroll)
            btn:Dock(TOP)
            btn:DockMargin(0, 0, 0, 4)
            btn:SetTall(34)
            btn:SetText("")
            btn._selected = false
            btn._allowed = allowed

            btn.Paint = function(self2, w, h)
                local bg
                if not self2._allowed then
                    bg = Color(22, 18, 30, 200)
                elseif self2._selected then
                    bg = Color(85, 40, 115, 230)
                elseif self2:IsHovered() then
                    bg = Color(60, 30, 80, 230)
                else
                    bg = Color(40, 22, 55, 220)
                end

                draw.RoundedBox(4, 0, 0, w, h, bg)
                surface.SetDrawColor(100, 70, 140)
                surface.DrawOutlinedRect(0, 0, w, h, 1)

                local txtCol = self2._allowed and Color(225, 210, 240) or Color(105, 100, 115)
                draw.SimpleText(
                    sec.title,
                    "DermaDefaultBold",
                    10, h / 2,
                    txtCol,
                    TEXT_ALIGN_LEFT,
                    TEXT_ALIGN_CENTER
                )
            end

            if allowed then
                btn.DoClick = function()
                    SelectChapter(i)
                    SetPage(sec.page)
                    surface.PlaySound("weapons/page.ogg")
                end
            else
                btn.DoClick = function()
                    surface.PlaySound("weapons/page.ogg")
                    SetPage("This chapter remains sealed to you.\n\nThe Banished do not reveal their secrets to the uninitiated.")
                end
            end

            chapterButtons[i] = btn
        end

        SetPage(DEFAULT_PAGE)
    end
end
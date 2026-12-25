AddCSLuaFile()
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(200, 100, 100, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} }
}
SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(200, 100, 100, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} }
}
SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Unknown Book"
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
function SWEP:Equip(ply)
    if SERVER and IsValid(ply) then
         ply:SetFlag("ritual_next_step", true)
		 ply:SetFlag("ThirdTrialUnlocked", true)
    end
end
if CLIENT then
    function SWEP:Think()
	    local ply = self:GetOwner()
        if self.Owner:KeyPressed(IN_ATTACK) or self.Owner:KeyPressed(IN_ATTACK2) then
            self:OpenBookGUI()
			ply:EmitSound("weapons/page.ogg", 75, 100)
        end
    end
end
if CLIENT then
    local bookBackground = Material("entities/sss.png")
    local contentBackground = Material("entities/sss.png") -- если хочешь отдельный фон для контента — замени путь

    local SECTIONS = {
        {
            title = "First Whispers",
            page = "The Banished knew that the path back was forever closed. Cast out from the lands they once called home, they wandered the edges of the world, carrying with them the weight of a people abandoned. In their desperation, the last of their high mages embarked on a monumental task: the creation of arcane seals, intricate and eternal, designed to anchor the essence of their race within the very fabric of the world's matrix. Centuries have passed since those seals were forged. The lands that once echoed with the voices of the Exiles now know only silence. Even the memory of their kind has begun to fade, and the world itself has almost forgotten that such a people ever existed. Yet the seals remain, hidden and steadfast, a quiet testament to the ambition and sorrow of a race that refused to vanish entirely.",
            flag = nil,
        },
        {
            title = "Knowledge of the Banished",
            page = "To gain dominion over the ancient seals, the Banished devised arcane rituals capable of dissolving the fragile boundary between reality and madness. Those who dare perform these rites, mere mortals in the eyes of the world, begin to expand their consciousness gradually, drawing upon the forbidden knowledge of the Banished. With each ritual, their minds stretch beyond the limits of ordinary perception, glimpsing the hidden threads of existence. It is through this harrowing path of enlightenment that a mortal may come to wield control over the seals—artifacts that conceal the deepest truths and secret machinations of the Banished themselves. Yet, such power comes at a cost: to understand the world as the Banished do is to risk losing oneself entirely to its inscrutable patterns.",
            flag = nil,
        },
        {
            title = "The First and Second Trials",
            page = "By the time you reach this manuscript, you have already endured two trials, the echoes of which are described below.\n\nThe first trial, the Flesh-Gathering Spell, was among the earliest crafted by the Banished. Its study inadvertently shattered the veil between worlds. Even now, it remains the initial step for any mortal seeking communion with the ancients.\n\nThe second trial tested the mind and spirit. Those who attempted the first ritual endured prolonged headaches, nightmares, and vivid hallucinations—visions invariably haunted by the High Undead: the Behemoth and its relentless pursuit of the forbidden Manamelon. Many could not endure the torment, succumbing to despair, while only the resolute pressed on, aware that the transformation often bore horrifying consequences.",
            flag = nil,
        },
        {
            title = "The Third Trial",
            page = "Every disciple of the Banished was required to construct a personal altar. These were not temples of stone, but ritual circles that constantly exhaled the darkest matter, as if the Abyss itself was breathing through them.\n\nThe true method of their creation is only partially known, preserved through the fragmented testimonies of deserters. It is said that the apprentice would spill their own blood beside a minor mineral source of mana, offering it to the void beyond.\n\nYet one question remains unanswered: how can blood be given to another world? How can it cross into the Abyss? No scripture provides a clear answer.\n\nWhat is certain, however, is this — once the circle is formed, there is no return. Neither heaven nor hell will claim you, for you have already forged a pact with the Abyss.\n\nPerhaps you should be grateful that the blades of the Banished have vanished.",
            flag = nil,
        },
        {
            title = "The Fourth Trial",
            page = "The Fourth Ritual demanded more than blood alone. Every apprentice was required to offer not only their lifeblood, but a fragment of their spiritual strength as well.In addition, the ritual circle had to be fed with five souls, sent directly into the Abyss through the edge of a ritual blade.Such requirements seemed simple in writing, yet many failed. The ritual of transformation required a very specific condition of the soul — it had to be filled with specific amount of arcane energy.Only the most devoted and knowledgeable apprentices managed to absorb enough of this power and not way too much to survive the ritual and continue the path.",
            flag = "FourthTrialUnlocked",
        },
        {
            title = "Ritual Knives",
            page = "For their forbidden rites, the Banished wielded ritual blades unlike any weapon forged by mortal hands. These daggers were shaped from the purest veins of the accursed Mana-Surge Mineral, a substance born when luminous mana was violently inverted upon itself. In that profane inversion, light did not merely fade — it transformed. Thus emerged the first source of dark mana, unstable and ravenous, yet obedient to those who understood its language.\n\nA blade forged from this mineral was more than steel. It was a fracture given form. With a single deliberate cut, such a weapon could tear the membrane separating our reality from the Abyss beyond. Where ordinary rituals strained against the laws of existence, these blades simply ignored them. They did not open doors — they wounded the world until it bled darkness.\n\nTragically, all known ritual blades have been lost to time. Some were shattered in desperate battles, others seized and destroyed by the Great Inquisition.",
            flag = nil,
        },
        {
            title = "Gravekeeper",
            page = "Fate rarely obeys those who believe themselves victorious.\n\nIt is said that destiny bends in quiet circles, guiding the chosen toward the instruments of their awakening. The path may take many forms — chance discovery, inherited relics, or the unraveling of one’s own sanity.\n\nHave you heard the tale of the gravedigger cursed by the Banished? As his mind deteriorated under unseen whispers, he wandered from village to village, leaving only silence in his wake. Dozens of settlements were emptied before anyone understood the horror unfolding among them. Rumors persist that his shovel — twisted by forbidden rites — is bound to the ancient Seals. Some claim it does not serve the man who wields it, but rather the will of the Seals themselves.\n\nPerhaps relics are never truly lost.\n\nPerhaps they are merely waiting.",
            flag = nil,
        },
        {
            title = "Heresiarchs",
            page = "The founders of abyssal magic were known as the Heresiarchs. Their names are now erased from history, not without the tireless efforts of the Great Inquisition.What mattered most about their order was its structure — there were thirty-seven of them. No more, no less.Each Heresiarch possessed a personal book, a volume that no other was permitted to read. Within these texts were vast and dangerous teachings, so extensive that scholars believe many branches of modern spellcraft were born from them.The most famous example is the book of the High Heresiarch, from which the art now known as Fleshcrafting first emerged.",
            flag = nil,
        },
    }

    local DEFAULT_PAGE = "It feels warm.\n\nIt feels observed.\n\nBless those who were forbidden."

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
            draw.RoundedBox(8, 0, 0, w, h, Color(20, 10, 10, 250))
            surface.SetDrawColor(120, 80, 80)
            surface.DrawOutlinedRect(0, 0, w, h, 2)
            draw.SimpleText("B̞̬̳͉͕̜̳̥͓̓̀́͊̋̍̒̽͠Ạ̞̭͖̞͇̩̯̯̲̗̓̿̏͐̾̾̆̎͌̚͠N̢͚̪̯̥͉̘̟̭̰̻͉̫̒̏̒̏̌͊̑̃͒͒̍̌͌Î͚̭̤͓͖̬̓̒̃̆̑͜͝Ş̠͈͔̗̖̯͗͐͒͆̍͑̏H̺̭͕̤̲̲͚̍͋̌͊̔̓͠Ȩ̼͔̩͇͙͆̀̔̈́̓̚D͇̜̪̟̙̹̞̠̟̤̟̊̃͂́̋̏̂́̄̕͡ ̧̲̪̖̲̭̪̟͕̝̋͋͑̊̿̒͛̐̑̈͢͡M̭̥̲͈̮̭̖͓̣͇͖̰͂̑͊̑͗͑͛͆̃́͒̾Á̡̱̲̝̭̫̭̮̝̗̦̞̀́̅͌̓͆̕̕̚͘͢͞͡N̨̫̭͍̜̞͔͔̆̍́̈̿̎̊͘Ǐ͚̮͔͎͎̘̰̓̆̆͒̈́̓F̢̟͓͓͔̙̙͉̼̝̥͓̽͌͑͛̒͒̈̏̾̍̀͟͡͝E̥̟̞̣̰̭͖͎͋̑́̏̋̉̇̇S̛͉̰̖̗̻͇̙͌͒̆̿̐̕T̨̛̛̼̤͔̻̙̬̪͖̙͇̟͐̇͌͌̆̆̈́̾̋̑̓ͅ", "DermaLarge", w / 2, 15, Color(240,0,0), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
			draw.SimpleText("B̞̬̳͉͕̜̳̥͓̓̀́͊̋̍̒̽͠Ạ̞̭͖̞͇̩̯̯̲̗̓̿̏͐̾̾̆̎͌̚͠N̢͚̪̯̥͉̘̟̭̰̻͉̫̒̏̒̏̌͊̑̃͒͒̍̌͌Î͚̭̤͓͖̬̓̒̃̆̑͜͝Ş̠͈͔̗̖̯͗͐͒͆̍͑̏H̺̭͕̤̲̲͚̍͋̌͊̔̓͠Ȩ̼͔̩͇͙͆̀̔̈́̓̚D͇̜̪̟̙̹̞̠̟̤̟̊̃͂́̋̏̂́̄̕͡ ̧̲̪̖̲̭̪̟͕̝̋͋͑̊̿̒͛̐̑̈͢͡M̭̥̲͈̮̭̖͓̣͇͖̰͂̑͊̑͗͑͛͆̃́͒̾Á̡̱̲̝̭̫̭̮̝̗̦̞̀́̅͌̓͆̕̕̚͘͢͞͡N̨̫̭͍̜̞͔͔̆̍́̈̿̎̊͘Ǐ͚̮͔͎͎̘̰̓̆̆͒̈́̓F̢̟͓͓͔̙̙͉̼̝̥͓̽͌͑͛̒͒̈̏̾̍̀͟͡͝E̥̟̞̣̰̭͖͎͋̑́̏̋̉̇̇S̛͉̰̖̗̻͇̙͌͒̆̿̐̕T̨̛̛̼̤͔̻̙̬̪͖̙͇̟͐̇͌͌̆̆̈́̾̋̑̓ͅ", "DermaLarge", w / 2, 14, Color(0,0,0), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

            surface.SetDrawColor(120, 80, 80)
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
        close:SetTextColor(Color(240, 200, 200))
        close.DoClick = function()
            surface.PlaySound("weapons/page.ogg")
            frame:Remove()
        end

        ---------------------------------------------------------
        -- Левая панель — главы (сверху вниз)
        ---------------------------------------------------------
        local leftWidth = 200

        local leftPanel = vgui.Create("DPanel", frame)
        leftPanel:SetPos(10, 55)
        leftPanel:SetSize(leftWidth, frame:GetTall() - 65)
        leftPanel.Paint = function(self, w, h)
            draw.RoundedBox(4, 0, 0, w, h, Color(30, 15, 15, 230))
            surface.SetDrawColor(90, 60, 60)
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
            draw.RoundedBox(4, 0, 0, w, h, Color(30, 15, 15, 230))
            surface.SetDrawColor(90, 60, 60)
            surface.DrawOutlinedRect(0, 0, w, h, 1)
        end

        -- Фон содержимого (если файл существует)
        local contentBgPanel = vgui.Create("DPanel", rightPanel)
        contentBgPanel:Dock(FILL)
        contentBgPanel:DockMargin(4, 4, 4, 4)
        contentBgPanel.Paint = function(self, w, h)
            if contentBackground and not contentBackground:IsError() then
                surface.SetDrawColor(255, 255, 255, 255)
                surface.SetMaterial(contentBackground)
                surface.DrawTexturedRect(0, 0, w, h)
                draw.RoundedBox(0, 0, 0, w, h, Color(20, 0, 0, 120))
            end
        end

        local contentScroll = vgui.Create("DScrollPanel", contentBgPanel)
        contentScroll:Dock(FILL)
        contentScroll:DockMargin(14, 14, 14, 14)

        local contentLabel = vgui.Create("DLabel", contentScroll)
        contentLabel:Dock(TOP)
        contentLabel:SetWrap(true)
        contentLabel:SetAutoStretchVertical(true)
        contentLabel:SetFont("DermaDefault")
        contentLabel:SetTextColor(Color(230, 210, 210))
        contentLabel:SetText(DEFAULT_PAGE)

        local function SetPage(text)
            contentLabel:SetText(text or "")
            contentScroll:InvalidateLayout(true)
            contentScroll:GetVBar():SetScroll(0)
        end

        ---------------------------------------------------------
        -- Создание кнопок глав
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
                    bg = Color(25, 20, 20, 200)
                elseif self2._selected then
                    bg = Color(90, 30, 30, 230)
                elseif self2:IsHovered() then
                    bg = Color(70, 25, 25, 230)
                else
                    bg = Color(45, 20, 20, 220)
                end

                draw.RoundedBox(4, 0, 0, w, h, bg)
                surface.SetDrawColor(110, 70, 70)
                surface.DrawOutlinedRect(0, 0, w, h, 1)

                local txtCol = self2._allowed and Color(235, 210, 210) or Color(110, 100, 100)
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

        ---------------------------------------------------------
        -- Начальная страница
        ---------------------------------------------------------
        SetPage(DEFAULT_PAGE)
    end
end
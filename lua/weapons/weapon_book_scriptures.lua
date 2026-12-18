AddCSLuaFile()
SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} }
}
SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 0, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} }
}
SWEP.Base = "weapon_book_base"
SWEP.PrintName = "The Blasphemous Scriptures"
SWEP.Spawnable = false
SWEP.AdminOnly = false
SWEP.Author = "???"
SWEP.Primary.DefaultClip 	= 0
SWEP.ManaCost = 0
SWEP.Cooldown = 0
SWEP.NextUseTime = 0
function SWEP:Deploy()
local ply = self:GetOwner()
if ply:HasFlag("arg") then
ply:StripWeapon("weapon_book_scriptures")
ply:Give("weapon_book_lesserwep")
ply:EmitSound("garrysmod/save_load1.wav", 100, 15)
    ply:ScreenFade(SCREENFADE.IN, Color(120,0,0,100), 0.4, 0)
end
end
function SWEP:Equip(ply)
    if SERVER and IsValid(ply) then
         ply:SetFlag("ritual_next_step", true)
    end
end
if CLIENT then
    function SWEP:Think()
	    local ply = self:GetOwner()
        if self.Owner:KeyPressed(IN_ATTACK) or self.Owner:KeyPressed(IN_ATTACK2) then
            self:OpenBookGUI()
			ply:EmitSound("weapons/page.wav", 75, 100)		
        end
    end
end
if CLIENT then
    local bookBackground = Material("entities/sss.png") 
    function SWEP:OpenBookGUI()
        if IsValid(self.BookFrame) then
            self.BookFrame:Remove()
        end
        local frame = vgui.Create("DFrame")
        frame:SetSize(700, 500)
        frame:Center()
        frame:SetTitle("")
        frame:MakePopup()
        frame:ShowCloseButton(false)
        self.BookFrame = frame
        local close = vgui.Create("DLabel", frame)
        close:SetText("Close")
        close:SetFont("DermaDefaultBold")
        close:SetTextColor(Color(255,200,200))
        close:SizeToContents()
        close:SetPos(610,10)
        close:SetMouseInputEnabled(true)
        close.Paint = function() end
        close.OnMousePressed = function()
		surface.PlaySound("weapons/page.wav")
        frame:Remove()
        end
        frame.Paint = function(self, w, h)
            surface.SetDrawColor(255, 255, 255, 255)
            surface.SetMaterial(bookBackground)
            surface.DrawTexturedRect(0, 0, w, h)
            draw.SimpleText("The Blasphemous Scriptures", "DermaLarge", w/2, 30, Color(240,0,0), TEXT_ALIGN_CENTER)
			draw.SimpleText("The Blasphemous Scriptures", "DermaLarge", w/2, 28, Color(0,0,0), TEXT_ALIGN_CENTER)
        end
         local content = vgui.Create("DPanel", frame)
        content:SetSize(660, 350)
        content:SetPos(20, 80)
        content.Paint = function(self,w,h)
        draw.RoundedBox(4,0,0,w,h,Color(50,0,0,200))
        end
        local function SetPage(text)
            content:Clear()
            local label = vgui.Create("DLabel", content)
            label:SetPos(20,20)
            label:SetSize(620,310)
            label:SetWrap(true)
            label:SetText(text)
            label:SetTextColor(Color(200,150,150))
        end
   local sections = {
    {text="Dark Transition", page="The true form of the book, lost to time, reveals itself through a simple transfer of the object between worlds. It would seem strange that such a minor jump between realms could break the false appearance held together by ancient seals...\n\nHowever, the transition changes more than just the book.\n\nAlong with its true contents, your mind begins to shift as well. Words that once seemed meaningless now take shape, and thoughts gain a depth you were never prepared to face.\n\nBe cautious.\n\nEvery step along this path reveals not only the secrets of the book, but also parts of your own mind that perhaps should have remained untouched.\n\nThe consequences have already begun.", flag=nil},
    {text="The Fifth Trial", page="Those who reached the Fifth Ritual had already proven themselves worthy in the eyes of their teachers. With this achievement came trust, respect, and access to the armory of war.\n\nArmed with a special ritual combat sword, the student was expected to demonstrate not only intellect, but mastery over the blade. Knowledge alone was never enough for the Banished.\n\nThus the initiates were sent to face a deadly trial — a battle against the guard caste of the predatory insects that once infested the lands of the Banished. These creatures were relentless hunters, bred only to protect their hive and destroy intruders.\n\nYet the ritual required something even more dangerous: the student had to be on the brink of death and fully clean from any magic energy inside during the battle. Only in that moment could the sword transmit the wielder's soul into the Abyss.\n\nSadly, the ritual combat swords of the present age have lost their connection to the Abyss...", flag=nil},
	{text="Blade and Sorcery", page="The Banished devoted much of their lives to martial discipline, particularly the mastery of the blade. Their warriors infused their swords with dark magic, unlocking abilities far beyond ordinary combat. A skilled wielder could dissolve into shadow itself — passing through enemies and marking them with a lingering shadow sigil. Against such techniques, few opponents had any chance of survival.\n\nHowever, the blades that have survived to the present day are but remnants of their former power. The deep connection between the sword and the Abyss has largely faded with time.\n\nStill, rumors persist that one true blade remains — a weapon that has retained its full strength. The method of obtaining it is unknown.\n\nSome whisper that it rests within a spatial suitcase — an object that may appear when one reverse exchanges places with an ordinary cabinet, the same kind where librarians store their combat spellbooks.", flag=nil},
	{text="The Sixth Trial", page="Having survived the duel, the student is deemed worthy of the Sixth Trial. From that moment, they are guided by the same artifact that once transformed this very book.\n\nThe true nature of the ritual remains unknown. Those who successfully completed it never returned to the world of the living to speak of what they saw. And those who failed… became nothing more than food for the worms.", flag="FifthTrialDone"},
    {text="The Seventh Trial", page="Last, the seventh ritual.\n\nIts foundation is the summoning of a portal to the Abyss through an ancient artifact. However, only a few were able to understand the true essence of the ritual condition. How many souls have failed this trial, unable to guess the rules left behind by the Banished before their disappearance? No one knows.\n\nYet one hint is known.\n\nTo receive approval for the binding with the Abyss, the apprentice must be under the close observation of the Banished. And do not hope that successfully completing the previous trials would have earned their interest", flag="ritual_complete"},
    {text="The World After", page="After the disappearance of the Banished, the world changed forever.\n\nThe Great Inquisition took responsibility for the disappearance of the Banished, and because of this gained the approval of the rulers of many nations. Ordinary people rejoiced, believing that the threat of the world's fracture was finally gone.\n\nOnly the researchers of secret magic were disappointed. \n\nAs the explorers of the Forbidden Frontier later discovered, the Banished left behind all of their creations — their magical seals, their artifacts, and most importantly, a journal that described methods of crossing the boundary between worlds to escape into the Abyss.\n\nHowever, these treasure hunters are nothing more than lesser, foolish beings. Upon seeing a spell that summons a servant of the Banished, they will undoubtedly speak it aloud — and without realizing it, offer their souls to the higher patrons.\n\nDoes this book truly spare no one?\n\nNot even the most devoted?", flag="ritual_complete"},
    {text="Observation and Observation", page="What is it like to be watched?\n\nIt drives people mad. A person may begin to believe that higher powers have interfered in their life.\n\nBut what is it like to be watched by the Banished?\n\nAnyone would be horrified to learn the truth. They would search for hundreds of rituals of liberation, desperately trying to escape such attention.\n\nBut you, reader… you are not like them, are you?\n\nThe gaze of the patrons is a gift, and while they watch you, you must prove that you are a loyal disciple.\n\nKnow this, disciple: the Banished are deeply curious about what their chosen are willing to endure for them.\n\nUnderstand this well — the willingness to give your life for your patrons is the highest proof of loyalty.\n\nAnd a true warrior of the Banished is ready to endure wounds that no mortal should survive… wounds that can only be endured while the charm known as the Marrow Sorbent still protects its bearer.", flag="ritual_complete"},
    {text="No Devil Lived On", page="The Banished have acknowledged your resolve.\n\nNow… break the veil.\n\nThe artifact that once summoned an object from the Abyss is ready once more.\n\nIt awaits your will.\n\nAccept the challenge. You better begin it in a open space.", flag="final_ready"} 
}
local buttonsPerRow = 4
local buttonSpacingX = 160
local buttonSpacingY = 40
local startX = 20
local startY = 440
  for i, v in ipairs(sections) do
            local allowed = true
            if v.flag then
                allowed = self.Owner:GetNWBool(v.flag, false) 
            end
            local label = vgui.Create("DLabel", frame)
            label:SetText(v.text)
            label:SetFont("DermaDefaultBold")
            label:SetTextColor(allowed and Color(200,180,180) or Color(100,100,100))
            label:SizeToContents()
            local row = math.floor((i-1)/4)
            local col = (i-1)%4
            label:SetPos(20 + col*180, 440 + row*35)
            label:SetMouseInputEnabled(allowed) 
            label.Paint = function(self,w,h)
                if allowed and self:IsHovered() then
                    draw.RoundedBox(0,0,0,w,h,Color(255,100,100,50))
                end
            end
            if allowed then
                label.OnMousePressed = function()
                    SetPage(v.page)
                    surface.PlaySound("weapons/page.wav")
                end
            end
        end
        SetPage("It feels cold.\n\nIt feels empty.\n\nCurse those who banished and forbid us.")
    end
end
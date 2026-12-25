AddCSLuaFile()

SWEP.ViewModel = "models/weapons/c_slam.mdl"
SWEP.WorldModel = "models/weapons/w_slam.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(1.987, 2.967, -0.55), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },		["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.627, 3.454, -1.183), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },
	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/weapons/w_irifle.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(1.5, 1.2, 1), angle = Angle(180, 147.17, 90), size = Vector(0.08, 0.08, 0.08), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/weapons/w_smg1.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(-1.3, -1.2, 1), angle = Angle(0, -40.755, -90), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "element_name11", pos = Vector(0, 0, 1), angle = Angle(54.34, 180, 0), size = Vector(0.25, 0.25, 0.25), color = Color(246, 255, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/props/CS_militia/bottle03.mdl", bone = "ValveBiped.Bip01_L_Hand", rel = "", pos = Vector(2.506, 2.784, -0.966), angle = Angle(-13.335, -27.685, -28.144), size = Vector(0.65, 0.65, 0.65), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }, ["element_name1"] = { type = "Model", model = "models/props_junk/wood_pallet001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(4.663, 3.69, -0.662), angle = Angle(-113.208, -138.11301, 0), size = Vector(0.112, 0.07, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_c17/paper01", skin = 0, bodygroup = {} },	["element_name11"] = { type = "Model", model = "models/hunter/blocks/cube075x075x075.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(0, 0.3, 0), angle = Angle(0.467, -0.082, -1.274), size = Vector(0.2, 0.13, 0.03), color = Color(255, 140, 140, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/props_pipes/GutterMetal01a", skin = 0, bodygroup = {} },
	["element_name666+"] = { type = "Model", model = "models/weapons/w_irifle.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(1.5, 1.2, 1), angle = Angle(180, 147.17, 90), size = Vector(0.08, 0.08, 0.08), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666++"] = { type = "Model", model = "models/weapons/w_smg1.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(-1.3, -1.2, 1), angle = Angle(0, -40.755, -90), size = Vector(0.1, 0.1, 0.1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["element_name666+++"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name11", pos = Vector(0, 0, 1), angle = Angle(54.34, 180, 0), size = Vector(0.25, 0.25, 0.25), color = Color(246, 255, 0, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} }
}






SWEP.Base = "weapon_book_base"
SWEP.PrintName = "Book of Honor Duel"
SWEP.Category = "Library of the Banished"
SWEP.Spawnable = true
SWEP.AdminOnly = false
SWEP.Purpose 			= "Activate to start charging up a Duel. Then, receive a 15 seconds buff that makes first NPC/Player to attack you to start a duel with you. Your attacker will be teleported in front of you and then the duel will begin. While duel is active you both can't damage/get damaged from other Players/NPCs. The only way to end a duel is death. If player started duel, then before starting the duel you both will be freezed for 3 seconds."

SWEP.SubCategory = "Combat"

SWEP.Primary.DefaultClip 	= 8
SWEP.AmmoType = "book_mana"
SWEP.ManaCost = 8
SWEP.ReadSound = "npc/turret_floor/active.wav"
SWEP.Cooldown = 20

SWEP.NextUseTime = 0


local DUEL_PREPARE_DELAY = 1.5
local DUEL_FREEZE_TIME   = 3


local function CreateDuelSkull(ply)
    if not IsValid(ply) or IsValid(ply.DuelSkull) then return end

    local skull = ents.Create("prop_dynamic")
    if not IsValid(skull) then return end

    skull:SetModel("models/Gibs/HGIBS.mdl")
    skull:SetSolid(SOLID_NONE)
    skull:SetMoveType(MOVETYPE_NONE)
    skull:SetModelScale(2.5, 0)
    skull:SetColor(Color(255, 220, 50))
    skull:Spawn()
    ply.DuelSkull = skull
ParticleEffectAttach("burning_gib_01", PATTACH_ABSORIGIN_FOLLOW, skull, 0)

    local rot = 0

    timer.Create("DuelSkullThink_" .. ply:EntIndex(), 0.02, 0, function()
        if not IsValid(ply) or not ply.DuelReady or not IsValid(skull) then
            if IsValid(skull) then skull:Remove() end
            timer.Remove("DuelSkullThink_" .. ply:EntIndex())
            return
        end

        
        local pos = ply:GetPos() + Vector(0, 0, 90)
        skull:SetPos(pos)

       
        rot = (rot + 2) % 360
        skull:SetAngles(Angle(0, rot, 0))
    end)
end

local function RemoveDuelSkull(ply)
    if not IsValid(ply) then return end

    timer.Remove("DuelSkullRotate_" .. ply:EntIndex())

    if IsValid(ply.DuelSkull) then
        ply.DuelSkull:Remove()
    end

    ply.DuelSkull = nil
end






local function EndDuel(ply)
    if not IsValid(ply) then return end
    local opponent = ply.DuelOpponent

    timer.Remove("duel_prep_"   .. ply:EntIndex())
    timer.Remove("duel_active_" .. ply:EntIndex())

    ply.InDuel = false
    ply.DuelOpponent = nil
    RemoveDuelSkull(ply)
	ply:EmitSound("bot/oh_yea2.wav", 75, 100)
	
			timer.Remove( "duelactive" )
			
    if IsValid(opponent) then
        opponent.InDuel = false
        opponent.DuelOpponent = nil
    end
end

local function StartDuel(owner, attacker)
    if not IsValid(owner) or not IsValid(attacker) then return end
    if owner.InDuel or attacker.InDuel then return end

    -- Убираем подготовку/готовность (если дуэль запущена именно через эту книгу)
    timer.Remove("duel_prep_"   .. owner:EntIndex())
    timer.Remove("duel_active_" .. owner:EntIndex())

    owner.InDuel = true
    attacker.InDuel = true
    RemoveDuelSkull(owner)
    owner.DuelReady = false
    owner.DuelOpponent = attacker
    attacker.DuelOpponent = owner

    local forward = owner:GetForward()
    local pos = owner:GetPos() + forward * 80
    attacker:SetPos(pos)
    attacker:SetAngles((owner:GetPos() - attacker:GetPos()):Angle())
	        owner:EmitSound("bot/come_out_and_fight_like_a_man.wav", 75, 100)
			timer.Remove( "duelactive" )
										RemoveBookEffect(owner, "duel1")
	
    if attacker:IsPlayer() then
        owner:Freeze(true)
        attacker:Freeze(true)
		owner:SetHealth(100)
		owner:SetArmor(60)
		attacker:SetHealth(100)
		attacker:SetArmor(50)
								ApplyBookEffect(owner, "duel2", "Duel Beginning...", 3, Color(255, 255, 0))

        timer.Simple(DUEL_FREEZE_TIME, function()
            if IsValid(owner) then owner:Freeze(false) end
            if IsValid(attacker) then attacker:Freeze(false) end
				        owner:EmitSound("radio/com_go.wav", 75, 100)
													RemoveBookEffect(owner, "duel2")

        end)
    end
end


hook.Add("EntityTakeDamage", "BookDuelDamageControl", function(ent, dmginfo)
    local attacker = dmginfo:GetAttacker()

    if not IsValid(ent) or not IsValid(attacker) then return end

    if ent.DuelReady and not ent.InDuel then
        if attacker:IsPlayer() or attacker:IsNPC() then
            StartDuel(ent, attacker)
            ent.DuelReady = false
        end
    end

    if ent.InDuel then
        local opponent = ent.DuelOpponent

        if attacker ~= opponent then
            dmginfo:SetDamage(0)
            return true
        end
    end

    if attacker.InDuel then
        local opponent = attacker.DuelOpponent

        if ent ~= opponent then
            dmginfo:SetDamage(0)
            return true
        end
    end
end)

hook.Add("PlayerDeath", "BookDuelPlayerDeath", function(ply)
    if ply.InDuel then
        EndDuel(ply)
    end
end)

hook.Add("OnNPCKilled", "BookDuelNPCDeath", function(npc)
    if npc.InDuel then

        EndDuel(npc)
					

    end
end)


function SWEP:ApplyBookAbilityEffect(ply)
    if not SERVER or not IsValid(ply) then return end
    if ply.InDuel then return end
    if ply.DuelReady then return end

    -- Ключ подготовки уникален для игрока: если его уберут из рук,
    -- мы снимем таймер и очистим состояние.
    local prepKey = "duel_prep_" .. ply:EntIndex()
    local activeKey = "duel_active_" .. ply:EntIndex()

    ply:EmitSound("radio/com_getinpos.wav", 75, 100)
    ApplyBookEffect(ply, "duel", "Duel Preparation...", DUEL_PREPARE_DELAY, Color(100, 100, 0))
    ApplyBookEffect(ply, "duelcd", "Duel Cooldown", self.Cooldown, Color(20, 20, 0))

    timer.Create(prepKey, DUEL_PREPARE_DELAY, 1, function()
        if not IsValid(ply) then return end
        if ply.InDuel then return end

        ply.DuelReady = true
        CreateDuelSkull(ply)
        ply:EmitSound("radio/go.wav", 75, 100)
        RemoveBookEffect(ply, "duel")
        ApplyBookEffect(ply, "duel1", "Duel Ready", 15, Color(200, 200, 0))

        -- Готовность истекает через 15 сек
        timer.Create(activeKey, 15, 1, function()
            if not IsValid(ply) then return end
            ply.DuelReady = false
            RemoveDuelSkull(ply)
            ply:EmitSound("bot/do_not_mess_with_me.wav", 75, 100)
            RemoveBookEffect(ply, "duel1")
        end)
    end)

    -- Кулдаун сам снимет эффект через свой срок
    timer.Simple(self.Cooldown, function()
        if IsValid(ply) then
            RemoveBookEffect(ply, "duelcd")
        end
    end)
end
-- =========================================================
-- ОЧИСТКА ПОДГОТОВКИ / ГОТОВНОСТИ
-- (дуэль НЕ трогаем — она идёт до смерти)
-- =========================================================
-- =========================================================
-- ОЧИСТКА ПОДГОТОВКИ (только фаза "Duel Preparation...")
--   Если игрок убрал книгу ДО появления скелета — отменяем,
--   иначе он мог бы активировать книгу и сразу спрятать,
--   получив кулдаун «бесплатно».
--
--   Если игрок убрал книгу ПОСЛЕ появления скелета —
--   НЕ трогаем: готовность должна пережить свап оружия,
--   иначе пропадает весь смысл книги (её нельзя носить
--   в руках постоянно, игрок должен свапать).
-- =========================================================
function SWEP:CancelDuelPrepareOnly()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    -- Если уже готов/в дуэли — не трогаем ничего
    if ply.InDuel or ply.DuelReady then return end

    timer.Remove("duel_prep_" .. ply:EntIndex())
    ply.DuelReady = false
    RemoveDuelSkull(ply)
    RemoveBookEffect(ply, "duel")
end

-- =========================================================
-- ПОЛНАЯ ОЧИСТКА (используется OnRemove, смерть и т.п.)
--   Отменяет всё, кроме кулдауна.
-- =========================================================
function SWEP:CancelDuelPrepare()
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    timer.Remove("duel_prep_"   .. ply:EntIndex())
    timer.Remove("duel_active_" .. ply:EntIndex())

    if not ply.InDuel then
        ply.DuelReady = false
        RemoveDuelSkull(ply)
        RemoveBookEffect(ply, "duel")
        RemoveBookEffect(ply, "duel1")
        -- "duelcd" не трогаем: кулдаун должен продолжать идти
    end
end

function SWEP:Holster()
    -- Отменяем ТОЛЬКО фазу подготовки.
    -- Готовность (DuelReady + скелет) и дуэль переживают свап книги.
    self:CancelDuelPrepareOnly()

    -- Вызываем базовую логику (сброс костей viewmodel, Idle-таймера и т.п.)
    local base = self.BaseClass and self.BaseClass.Holster
    if base then
        return base(self)
    end
    return true
end

function SWEP:OnRemove()
    -- При удалении книги из мира — полная очистка,
    -- иначе скелет и DuelReady могут остаться «сиротами»
    -- (например, если книгу у игрока забрали через StripWeapon
    -- во время подготовки или готовности).
    self:CancelDuelPrepare()

    local base = self.BaseClass and self.BaseClass.OnRemove
    if base then
        base(self)
    end
end
function SWEP:PrimaryAttack()
    if not SERVER then return end
    local ply = self:GetOwner()
    if not IsValid(ply) then return end

    -- Кулдаун храним на игроке, а не на книге,
    -- чтобы дроп/подбор не сбрасывал его.
    if CurTime() < (ply.DuelNextUseTime or 0) then
        return
    end

    if GetConVar("lotb_mana_system"):GetBool() == true then
        if ply:GetAmmoCount(self.AmmoType) < self.ManaCost then
            return
        end
    end

    ply.DuelNextUseTime = CurTime() + self.Cooldown

    self:ApplyBookAbilityEffect(ply)

    if GetConVar("lotb_mana_system"):GetBool() == true then
        ply:RemoveAmmo(self.ManaCost, self.AmmoType)
    end
end
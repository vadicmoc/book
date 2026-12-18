if SERVER then
    AddCSLuaFile()
    include("weapon_book_base_melee.lua")
end


SWEP.Base = "weapon_book_base_melee"
SWEP.PrintName = "Behemoth's Crowbar"
SWEP.Spawnable = true
SWEP.Category     = "Library of the Banished"
SWEP.SubCategory     = "Other"
SWEP.Purpose      = "Simple melee with mediocre damage. Being airborne for at least 0.65 seconds grants Crushing Blow. Being airborne also grants small range boost."

SWEP.Instructions = "LMB - Attack, RBM - Fast Switch to Behemoth's Rocket Launcher, R - Taunt: 1.67s timer to receive 0.67s of double crowbar damage, Passive - Crushing Blow grants 2.75x Damage, Airborne targets receive 3x damage, both conditions grant 9x damage."

SWEP.HoldType = "melee"
SWEP.ViewModelFOV = 70
SWEP.ViewModelFlip = false
SWEP.ViewModel = "models/weapons/c_crowbar.mdl"
SWEP.WorldModel = "models/weapons/w_crowbar.mdl"
SWEP.ShowViewModel = false
SWEP.ShowWorldModel = false
SWEP.UseHands = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.Bip01_R_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, -5.389, 3.593), angle = Angle(-21.557, 66.826, 19.401) }
}

SWEP.SCKMaterials = {}

SWEP.IronSightsPos = Vector(-0.08, 0, 0.12)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.VElements = {
	["element_name"] = { type = "Model", model = "models/weapons/w_crowbar.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.797, -0.677, -10.836), angle = Angle(102.648, 105.724, -47.163), size = Vector(1.25, 2, 2), color = Color(112, 112, 112, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-2.172, 2.786, 4.704), angle = Angle(-36.226, -86.038, -90.566), size = Vector(1, 2, 1), color = Color(155, 155, 155, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(-2.623, -1.64, -10.257), angle = Angle(0, 0, 118.563)},
	["element_name1111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-11.104, -1.181, 5.951), angle = Angle(-6.451, -40.974, -145.599)}
}

SWEP.WElements = {
	["element_name"] = { type = "Model", model = "models/weapons/w_crowbar.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(3.797, -0.677, -10.836), angle = Angle(102.648, 105.724, -47.163), size = Vector(1.25, 2, 2), color = Color(112, 112, 112, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name1"] = { type = "Model", model = "models/props_junk/meathook001a.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-2.172, 2.786, 4.704), angle = Angle(-36.226, -86.038, -90.566), size = Vector(1, 2, 1), color = Color(155, 155, 155, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "models/flesh", skin = 0, bodygroup = {} },
	["element_name111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name1", pos = Vector(-2.623, -1.64, -10.257), angle = Angle(0, 0, 118.563)},
	["element_name1111"] = { type = "ClipPlane", bone = "ValveBiped.Bip01_R_Hand", rel = "element_name", pos = Vector(-11.104, -1.181, 5.951), angle = Angle(-6.451, -40.974, -145.599)},
	["rocket"] = { type = "Model", model = "models/weapons/w_missile_closed.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-8.702, 2.868, -0.945), angle = Angle(-1.41, -106.183, 30.821), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["rocket+"] = { type = "Model", model = "models/weapons/w_missile_closed.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-9.45, 2.388, 1.377), angle = Angle(4.153, -115.37, 32.364), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["rocket++"] = { type = "Model", model = "models/weapons/w_missile_closed.mdl", bone = "ValveBiped.Bip01_Pelvis", rel = "", pos = Vector(-9.142, 2.16, 4.359), angle = Angle(16.21, -113.443, 37.868), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["rocketl"] = { type = "Model", model = "models/weapons/w_rocket_launcher.mdl", bone = "ValveBiped.Bip01_Spine1", rel = "", pos = Vector(-10.851, 6.781, 5.767), angle = Angle(-32.167, 12.248, 2.225), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["spine"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(2.64, 3.428, 3.793), angle = Angle(54.34, 63.396, 45.283), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["spine+"] = { type = "Model", model = "models/Gibs/HGIBS_spine.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(1.175, 2.448, -5.743), angle = Angle(126.792, 61.132, 45.283), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
		["skull"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(9.217, -0.973, 0.645), angle = Angle(-2.707, 80.399, 95.935), size = Vector(1.5, 1.5, 1.5), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["skull+"] = { type = "Model", model = "models/Gibs/HGIBS.mdl", bone = "ValveBiped.Bip01_Spine4", rel = "", pos = Vector(4.898, -3.865, 0.47), angle = Angle(178.65401, -88.594, 87.605), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, bonemerge = false, highrender = false, nocull = false, material = "", skin = 0, bodygroup = {} },
	["skulleff"] = { type = "Sprite", sprite = "effects/brightglow_y", bone = "ValveBiped.Bip01_R_Hand", rel = "skull", pos = Vector(4.149, 2.252, 1.153), size = { x = 3, y = 3 }, color = Color(255, 87, 87, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false},
	["skulleff+"] = { type = "Sprite", sprite = "effects/brightglow_y", bone = "ValveBiped.Bip01_R_Hand", rel = "skull", pos = Vector(3.928, -2.536, 0.988), size = { x = 3, y = 3 }, color = Color(255, 87, 87, 255), nocull = true, additive = true, vertexalpha = true, vertexcolor = true, ignorez = false}

}








SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "none"
SWEP.Primary.Delay = 1 

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Ammo = "none"
SWEP.Secondary.Automatic = false

SWEP.HitRange = 80 
SWEP.BaseDamage = 17 
SWEP.pitch = 100


function SWEP:Think()
    local owner = self:GetOwner()
	
    if not IsValid(owner) then return end

if owner:IsOnGround() then
    owner.BehemothAirStartTime = nil
else
    if not owner.BehemothAirStartTime then
        owner.BehemothAirStartTime = CurTime()
    end
end
	
	 if owner.BehemothAirStartTime and
   (CurTime() - owner.BehemothAirStartTime >= 0.65) then
            self.HitRange = 140
			self.pitch = 30
			else
			self.HitRange = 80
			self.pitch = 80
        end
		
		if self.IdleTimer <= CurTime() then
if self.Idle == 0 then
self.Idle = 1
end
if SERVER and self.Idle == 1 then
self.Weapon:SendWeaponAnim( ACT_VM_IDLE )
end
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end
end

function SWEP:PrimaryAttack()
    local owner = self:GetOwner()
    if not IsValid(owner) then return end
	owner:EmitSound("weapons/iceaxe/iceaxe_swing1.wav",100,66)
    self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)
    self:SendWeaponAnim(ACT_VM_HITKILL)
    owner:SetAnimation(PLAYER_ATTACK1)
		self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
						                        owner:ViewPunch(Angle(math.Rand(-10,25), math.Rand(-10,10), math.Rand(-10,10)))



    if SERVER then
        local tr = util.TraceHull({
            start = owner:GetShootPos(),
            endpos = owner:GetShootPos() + owner:GetAimVector() * self.HitRange,
            filter = owner,
            mins = Vector(-10,-10,-10),
            maxs = Vector(10,10,10),
            mask = MASK_SHOT_HULL
        })

        local dmg = DamageInfo()
        dmg:SetAttacker(owner)
        dmg:SetInflictor(self)
        dmg:SetDamageType(DMG_CLUB)

        local multiplier = 1
        local owner_air = false
        local target_air = false

        if owner.BehemothAirStartTime and
   (CurTime() - owner.BehemothAirStartTime >= 0.65) then
            owner_air = true
        end

        if IsValid(tr.Entity) and (tr.Entity:IsPlayer() or tr.Entity:IsNPC()) then
            target_air = not tr.Entity:IsOnGround()
        end

       if owner_air and target_air then
    multiplier = 9
elseif owner_air then
    multiplier = 2.75
elseif target_air then
    multiplier = 3.15
end

--------------------------------------------------
-- ЗАРЯЖЕННЫЙ УДАР
-- Удвоение применяется ПОВЕРХ всех множителей
--------------------------------------------------

if self.BehemothTauntBuff then
    multiplier = multiplier * self.TauntDamageMultiplier
end

dmg:SetDamage(self.BaseDamage * multiplier)

if tr.Hit then
    if IsValid(tr.Entity) and tr.Entity ~= game.GetWorld() then
	for с = 1, 4 do
                    timer.Simple(с * 0.03, function()

                        if not IsValid(tr.Entity) then return end

                        local effectdata = EffectData()
                        effectdata:SetOrigin(
                            tr.Entity:WorldSpaceCenter() +
                            VectorRand() * 20
                        )
                        effectdata:SetNormal(VectorRand():GetNormalized())
                        effectdata:SetScale(12)

                        util.Effect("BloodImpact", effectdata, true, true)

                    end)
                end
        tr.Entity:TakeDamageInfo(dmg)
		local bullet = {}
bullet.Num = 1
bullet.Src = self.Owner:GetShootPos()
bullet.Dir = self.Owner:GetAimVector()
bullet.Distance = self.Primary.Distance
bullet.Spread = Vector( 0, 0, 0 )
bullet.Tracer = 0
bullet.Force = self.Primary.Force
bullet.Damage = 0
bullet.AmmoType = "none"
self.Owner:FireBullets(bullet)	
    if tr.Entity:IsPlayer() then
                        tr.Entity:ViewPunch(Angle(math.Rand(-55,55), math.Rand(-55,55), math.Rand(-55,55)))

        end
        local bodySounds = {
            "weapons/crowbar/crowbar_impact1.wav",
            "weapons/crowbar/crowbar_impact2.wav"
        }
        tr.Entity:EmitSound(bodySounds[math.random(1,#bodySounds)], 100, self.pitch)
    else
        local worldSounds = {
            "weapons/crowbar/crowbar_impact1.wav",
            "weapons/crowbar/crowbar_impact2.wav"
        }
        self:EmitSound(worldSounds[math.random(1,#worldSounds)], 100, self.pitch)
    end
end
    end
end

function SWEP:SecondaryAttack()
    local owner = self:GetOwner()
    if not IsValid(owner) or not owner:Alive() then return end

    self:SetNextSecondaryFire(CurTime() + 0.1) 

    if SERVER then
        if not owner:HasWeapon("weapon_book_behemoth_rpg") then
          return
        end
        owner:SelectWeapon("weapon_book_behemoth_rpg")
    end
end
SWEP.TauntChargeTime = 1.67
SWEP.TauntBuffTime = 0.67
SWEP.TauntDamageMultiplier = 2
SWEP.TauntCooldown = 9
function SWEP:Reload()

    local owner = self:GetOwner()
    if not IsValid(owner) then return end
    if not owner:Alive() then return end

    -- КД перезарядки 9 секунд
    if CurTime() < (self.NextTauntTime or 0) then return end

    -- Не запускаем несколько зарядок одновременно
    if self.BehemothTauntCharging then return end

    -- Запускаем КД сразу при нажатии R
    self.NextTauntTime = CurTime() + self.TauntCooldown

    self.BehemothTauntCharging = true
	    ApplyBookEffect(owner, "tauntcdbh1", "Taunt Cooldown", 9, Color(155,0,0))
timer.Simple(9,function()
RemoveBookEffect(owner,"tauntcdbh1")
end)
    -- Старые звуки насмешки
    owner:EmitSound("vo/npc/barney/ba_laugh02.wav", 100, 45)
    owner:EmitSound("vo/npc/barney/ba_laugh02.wav", 100, 44)
    owner:EmitSound("vo/npc/barney/ba_laugh02.wav", 100, 43)

    owner:ViewPunch(
        Angle(
            math.Rand(-1, 1),
            math.Rand(-1, 1),
            math.Rand(-1, 1)
        )
    )

    --------------------------------------------------
    -- НАЧАЛО ОТСЧЁТА
    --------------------------------------------------

    timer.Simple(self.TauntChargeTime, function()

        if not IsValid(self) then return end
        if not IsValid(owner) then return end

        if not owner:Alive() then
            self.BehemothTauntCharging = false
            return
        end

        --------------------------------------------------
        -- БАФФ УСПЕШНО ЗАРЯЖЕН
        --------------------------------------------------

        self.BehemothTauntCharging = false
        self.BehemothTauntBuff = true

        -- Звук готовности
        owner:EmitSound("npc/fast_zombie/claw_miss2.wav", 100, 150)

        --------------------------------------------------
        -- БАФФ ДЛИТСЯ 0.67 СЕКУНДЫ
        --------------------------------------------------

        timer.Simple(self.TauntBuffTime, function()

            if not IsValid(self) then return end

            self.BehemothTauntBuff = false

        end)

    end)

end
function SWEP:Initialize()
    self:SetHoldType("melee")
	self.Idle = 0
self.IdleTimer = CurTime() + 1
	-- other initialize code goes here

	if CLIENT then
		-- Create a new table for every weapon instance
		self.VElements = table.FullCopy( self.VElements )
		self.WElements = table.FullCopy( self.WElements )
		self.ViewModelBoneMods = table.FullCopy( self.ViewModelBoneMods )

		self:CreateModels(self.VElements) -- create viewmodels
		self:CreateModels(self.WElements) -- create worldmodels

		-- init view model bone build function
		if IsValid(self:GetOwner()) and (!self.Owner:IsNPC()) then
			local vm = self:GetOwner():GetViewModel()
			if IsValid(vm) then
				self:ResetBonePositions(vm)

				-- Necrossin: Beware, this is old and terrible! Please use PostDrawViewModel and stuff to handle this
				
				-- Init viewmodel visibility
				if (self.ShowViewModel == nil or self.ShowViewModel) then
					vm:SetColor(Color(255,255,255,255))
				else
					-- we set the alpha to 1 instead of 0 because else ViewModelDrawn stops being called
					vm:SetColor(Color(255,255,255,1))
					-- ^ stopped working in GMod 13 because you have to do Entity:SetRenderMode(1) for translucency to kick in
					-- however for some reason the view model resets to render mode 0 every frame so we just apply a debug material to prevent it from drawing
					vm:SetMaterial("debug/debugtranslucentvertexcolor") -- swapped from "debug/hsv" because that doesn't work for some reason???
				end
			end
		end

	end

end


if CLIENT then
	
    hook.Add("HUDPaint", "BehemothCrowbar_AirAttackHUD", function()

        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) then return end
        if wep:GetClass() ~= "weapon_book_behemoth_crowbar" then return end

        if not ply.BehemothAirStartTime then return end

if CurTime() - ply.BehemothAirStartTime < 0.65 then return end

        local alpha = 180 + math.sin(CurTime() * 8) * 75

        draw.SimpleTextOutlined(
            "CRUSHING BLOW READY",
            "Trebuchet24",
            ScrW() / 2,
            ScrH() / 2 + 120,
            Color(255, 50, 50, 255),
            TEXT_ALIGN_CENTER,
            TEXT_ALIGN_CENTER,
            2,
            Color(0,0,0,255)
        )

    end)
	
	  hook.Add("HUDPaint", "BehemothCrowbar_Rage", function()

        local ply = LocalPlayer()
        if not IsValid(ply) then return end

        local wep = ply:GetActiveWeapon()
        if not IsValid(wep) then return end
        if wep:GetClass() ~= "weapon_book_behemoth_crowbar" then return end


if wep.BehemothTauntBuff then

    local alpha = 180 + math.sin(CurTime() * 15) * 75

    draw.SimpleTextOutlined(
        "POWER STRIKE READY",
        "Trebuchet24",
        ScrW() / 2,
        ScrH() / 2 + 145,
        Color(255, 80, 50, 255),
        TEXT_ALIGN_CENTER,
        TEXT_ALIGN_CENTER,
        2,
        Color(0, 0, 0, 255)
    )
end
end)

end

SWEP.BehemothMeatCrowbarCount = 5
SWEP.BehemothMeatRocketCount = 1
SWEP.BehemothMeatLifetime = 10
SWEP.BehemothMeatExplosionDamage = 11

if SERVER then

    --------------------------------------------------
    -- НАСТРОЙКИ МЯСА БЕГЕМОТА
    --------------------------------------------------

    local MEAT_MODEL = "models/Gibs/HGIBS.mdl"

    local MEAT_FROM_CROWBAR = 5
    local MEAT_FROM_RPG_MIN = 1
    local MEAT_FROM_RPG_MAX = 3

    local MEAT_ROCKETS = 1
    local MEAT_LIFETIME = 10
    local MEAT_EXPLOSION_DAMAGE = 11


    --------------------------------------------------
    -- ВЗРЫВ МЯСА
    --------------------------------------------------

    local function ExplodeBehemothMeat(meat)

        if not IsValid(meat) then return end
        if meat.BehemothMeatExploded then return end

        meat.BehemothMeatExploded = true

        local pos = meat:GetPos()
        local owner = meat.MeatOwner

        -- Визуальный эффект
        local effectdata = EffectData()
        effectdata:SetOrigin(pos)
        effectdata:SetScale(0.5)
        util.Effect("Explosion", effectdata, true, true)

        -- Звук
        sound.Play(
            "ambient/explosions/explode_4.wav",
            pos,
            75,
            100,
            1
        )

        -- Сам взрыв.
        -- 11 урона всем попавшим в радиус.
        util.BlastDamage(
            meat,
            IsValid(owner) and owner or meat,
            pos,
            70,
            MEAT_EXPLOSION_DAMAGE
        )

        meat:Remove()
    end


    --------------------------------------------------
    -- СОЗДАНИЕ ОДНОГО КУСКА МЯСА
    --------------------------------------------------

    local function SpawnBehemothMeat(owner, pos)

        if not IsValid(owner) or not owner:IsPlayer() then return end

        local meat = ents.Create("base_anim")
        if not IsValid(meat) then return end

        meat:SetModel(MEAT_MODEL)

        local offset = VectorRand() * 18
        offset.z = math.random(8, 25)

        meat:SetPos(pos + offset)
        meat:SetAngles(AngleRand())
				        meat:SetMaterial("models/flesh")

        meat:Spawn()
        meat:Activate()

        --------------------------------------------------
        -- ДАННЫЕ
        --------------------------------------------------

        meat.MeatOwner = owner
        meat.BehemothMeat = true
        meat.BehemothMeatExploded = false

        --------------------------------------------------
        -- ФИЗИКА
        --------------------------------------------------

        meat:SetMoveType(MOVETYPE_VPHYSICS)
        meat:SetSolid(SOLID_VPHYSICS)

        meat:PhysicsInit(SOLID_VPHYSICS)

        local phys = meat:GetPhysicsObject()

        if IsValid(phys) then
            phys:Wake()
            phys:SetMass(1)

            phys:SetVelocity(
                VectorRand() * 80 +
                Vector(0, 0, math.random(70, 130))
            )

            phys:AddAngleVelocity(VectorRand() * 150)
        end

        --------------------------------------------------
        -- КОЛЛИЗИЯ
        --------------------------------------------------

        -- Не сталкивается с игроками
        meat:SetCollisionGroup(COLLISION_GROUP_DEBRIS_TRIGGER)

        -- E
        meat:SetUseType(SIMPLE_USE)


        --------------------------------------------------
        -- ИСПОЛЬЗОВАНИЕ МЯСА
        --------------------------------------------------

        function meat:Use(activator, caller, useType, value)

            if self.BehemothMeatExploded then return end

            if not IsValid(activator) then return end
            if not activator:IsPlayer() then return end

            local owner = self.MeatOwner

            if not IsValid(owner) then
                ExplodeBehemothMeat(self)
                return
            end


            --------------------------------------------------
            -- ЧУЖОЙ ИГРОК
            --------------------------------------------------

            if activator ~= owner then

                -- Чужой игрок преждевременно взрывает мясо
                ExplodeBehemothMeat(self)

                return
            end


            --------------------------------------------------
            -- ВЛАДЕЛЕЦ
            --------------------------------------------------

            -- Даём одну ракету
            owner:GiveAmmo(
                MEAT_ROCKETS,
                "RPG_Round",
                true
            )

            owner:EmitSound(
                "physics/flesh/flesh_squishy_impact_hard2.wav",
                90,
                100
            )

            self.BehemothMeatExploded = true
            self:Remove()
        end


        --------------------------------------------------
        -- 10 СЕКУНД → ВЗРЫВ
        --------------------------------------------------

        timer.Simple(MEAT_LIFETIME, function()

            if not IsValid(meat) then return end

            ExplodeBehemothMeat(meat)

        end)

        return meat
    end


    --------------------------------------------------
    -- СОЗДАТЬ НЕСКОЛЬКО КУСКОВ
    --------------------------------------------------

    local function SpawnBehemothMeats(owner, pos, count)

        if not IsValid(owner) then return end

        for i = 1, count do
            SpawnBehemothMeat(owner, pos)
        end

    end


    --------------------------------------------------
    -- ОПРЕДЕЛЕНИЕ УБИЙСТВА ЛОМОМ
    --------------------------------------------------

    local function IsBehemothCrowbarWeapon(ent)

        if not IsValid(ent) then return false end

        return ent:IsWeapon()
            and ent:GetClass() == "weapon_book_behemoth_crowbar"
    end


    --------------------------------------------------
    -- ОПРЕДЕЛЕНИЕ УБИЙСТВА RPG
    --------------------------------------------------

    local function IsBehemothRocket(ent)

        if not IsValid(ent) then return false end

        local class = ent:GetClass()

        return class == "behemoth_rocket"
            or class == "behemoth_rocket_arc"
    end





    --------------------------------------------------
    -- УБИЙСТВО ИГРОКА
    --------------------------------------------------

    hook.Add("PlayerDeath", "Behemoth_MeatDrop_Player", function(
        victim,
        inflictor,
        attacker
    )

        if not IsValid(attacker) then return end
        if not attacker:IsPlayer() then return end


        --------------------------------------------------
        -- УБИЙСТВО ЛОМОМ
        --------------------------------------------------

        if IsBehemothCrowbarWeapon(inflictor) then

            local pos = victim:GetPos()

            timer.Simple(0, function()

              

            end)

            SpawnBehemothMeats(
                attacker,
                pos,
                MEAT_FROM_CROWBAR
            )

            return
        end


        --------------------------------------------------
        -- УБИЙСТВО RPG
        --------------------------------------------------

        if IsBehemothRocket(inflictor) then

            local pos = victim:GetPos()

            timer.Simple(0, function()

               

            end)

            local count = math.random(
                MEAT_FROM_RPG_MIN,
                MEAT_FROM_RPG_MAX
            )

            SpawnBehemothMeats(
                attacker,
                pos,
                count
            )

            return
        end

    end)


    --------------------------------------------------
    -- УБИЙСТВО NPC
    --------------------------------------------------

    hook.Add("OnNPCKilled", "Behemoth_MeatDrop_NPC", function(
        npc,
        attacker,
        inflictor
    )

        if not IsValid(attacker) then return end
        if not attacker:IsPlayer() then return end


        --------------------------------------------------
        -- ЛОМ
        --------------------------------------------------

        if IsBehemothCrowbarWeapon(inflictor) then

            local pos = npc:GetPos()

          

            

            SpawnBehemothMeats(
                attacker,
                pos,
                MEAT_FROM_CROWBAR
            )

            return
        end


        --------------------------------------------------
        -- RPG
        --------------------------------------------------

        if IsBehemothRocket(inflictor) then

            local pos = npc:GetPos()

         

         

            local count = math.random(
                MEAT_FROM_RPG_MIN,
                MEAT_FROM_RPG_MAX
            )

            SpawnBehemothMeats(
                attacker,
                pos,
                count
            )

            return
        end

    end)

end
game.AddAmmoType({
    name = "book_mana"
})

if CLIENT then
	language.Add("book_mana_ammo", "Dark Mana")
end

hook.Add("EntityTakeDamage", "BookSecondChance_SaveFromDeath", function(ply, dmginfo)
    if not ply:IsPlayer() then return end
    local data = ply.BookSecondChance
    if not data or not data.Active then return end
    if data.Used then return end
    if CurTime() > data.EndTime then
        ply.BookSecondChance = nil
        return
    end

    local damage = dmginfo:GetDamage()
    local hp = ply:Health()
	

    if damage >= hp then
        dmginfo:SetDamage(0)
        data.Used = true
        data.Active = false
        ply:SetHealth(1)
        ply:GodEnable()
		RemoveBookEffect(ply, "second_chance")
		ply:SetNWBool("AnkhActive", false)
        ply:EmitSound("physics/glass/glass_largesheet_break1.wav", 75, 100)
		local effectdata = EffectData()
               
        if SERVER then
            local ent = ply
            timer.Create("BookSecondChanceSmoke_"..ply:SteamID64(), 0.1, 30, function()
                if not IsValid(ent) then timer.Remove("BookSecondChanceSmoke_"..ply:SteamID64()) return end
                
            end)
        end
		
        ApplyBookEffect(ply, "second_chance2", "Broken Ankh", 2, Color(99, 15, 15, 255))

        timer.Simple(2, function()
            if IsValid(ply) then
                ply:GodDisable()
				ply:EmitSound("physics/surfaces/underwater_impact_bullet1.wav", 75, 40)
                RemoveBookEffect(ply, "second_chance2") 
            end
        end)

        ply.BookSecondChance = nil
    end
end)

hook.Add("EntityTakeDamage", "BookSkulls_AbsorbDamage", function(ply, dmginfo)
    if not ply:IsPlayer() then return end
    local data = ply.BookSkulls
    if not data or not data.Active then return end
    if data.Skulls <= 0 then return end

    dmginfo:SetDamage(0)
    data.Skulls = data.Skulls - 1

 
	ply:EmitSound("vo/ravenholm/monk_pain12.wav", 75, 160)
    if data.SkullEnts and #data.SkullEnts > 0 then
        local skull = table.remove(data.SkullEnts, 1)
        if IsValid(skull) then
            skull:Remove()
        end
    end

    if data.Skulls <= 0 then
        
		ply:EmitSound("npc/antlion/distract1.wav", 75, 80)	
		RemoveBookEffect(ply, "skulls")
    end
end)


hook.Add("Think", "BookSkulls_Rotation", function()
    for _, ply in pairs(player.GetAll()) do
        local data = ply.BookSkulls
        if not data or not data.Active then continue end
        if not data.SkullEnts then continue end

        data.AngleOffset = (data.AngleOffset or 0) + FrameTime() * 90 
        local radius = 50
        local height = 50

        local skullCount = #data.SkullEnts
        for i, ent in ipairs(data.SkullEnts) do
            if not IsValid(ent) then continue end

            local angleDeg = (360 / skullCount) * (i-1) + data.AngleOffset
            local rad = math.rad(angleDeg)
            local pos = ply:GetPos() + Vector(math.cos(rad)*radius, math.sin(rad)*radius, height)

            ent:SetPos(pos)
            ent:SetAngles((ply:GetPos() - pos):Angle()) 
        end
    end
end)


hook.Add("EntityTakeDamage", "BookReflect_Damage", function(ply, dmginfo)
    if not ply:IsPlayer() then return end
    local data = ply.BookReflect
    if not data then return end

    local dmg = dmginfo:GetDamage()
    dmginfo:SetDamage(6)

    local attacker = dmginfo:GetAttacker()
    if IsValid(attacker) and attacker ~= ply then
        local di = DamageInfo()
        di:SetDamage(dmg)
        di:SetAttacker(ply)
        di:SetInflictor(ply)
        di:SetDamageType(dmginfo:GetDamageType())
        if LOTB_SetDamageType and LOTB_DAMAGE_TYPES then
            LOTB_SetDamageType(di, LOTB_DAMAGE_TYPES.MAGICAL)
        end
        attacker:TakeDamageInfo(di)
    end
end)

hook.Add("PlayerDeath", "BookSkulls_CleanupOnDeath", function(ply)
        if not IsValid(ply) then return end

        local data = ply.BookSkulls
        if not data then return end

        if data.SkullEnts then
            for _, ent in ipairs(data.SkullEnts) do
                if IsValid(ent) then
                    ent:Remove()
                end
            end
        end

        timer.Remove("BookSkullsExpire_" .. ply:SteamID64())

        RemoveBookEffect(ply, "skulls")

        ply.BookSkulls = nil
    end)
	
	hook.Add("PlayerDisconnected", "BookSkulls_CleanupOnDisconnect", function(ply)
        if not IsValid(ply) then return end

        local data = ply.BookSkulls
        if not data then return end

        if data.SkullEnts then
            for _, ent in ipairs(data.SkullEnts) do
                if IsValid(ent) then
                    ent:Remove()
                end
            end
        end

        timer.Remove("BookSkullsExpire_" .. ply:SteamID64())
        ply.BookSkulls = nil
    end)


hook.Add("PlayerDeath", "BookReflect_DeathCleanup", function(ply)
    local data = ply.BookReflect
    if not data then return end

    if IsValid(data.Dome) then
        data.Dome:Remove()
    end

    ply.BookReflect = nil
    timer.Remove("BookReflect_End_" .. ply:SteamID64())
end)

hook.Add("PlayerDeath", "BookReturn_Cleanup", function(ply)
    if ply.BookReturn and IsValid(ply.BookReturn.Illusion) then
        ply.BookReturn.Illusion:Remove()
    end
    ply.BookReturn = nil
    timer.Remove("BookReturn_" .. ply:SteamID64())
	hook.Remove("Think", "BookReturn_IllusionAnim")
end)

hook.Add("Think", "BookReturn_IllusionAnim", function()
    for _, ply in ipairs(player.GetAll()) do
        local data = ply.BookReturn
        if not data then continue end
        local ill = data.Illusion
        if not IsValid(ill) then continue end

        ill:SetSequence(ply:GetSequence())
        ill:SetCycle(ply:GetCycle())
    end
end)

hook.Add("EntityTakeDamage", "BookSpeed_Dodge", function(ply, dmginfo)
    if not ply:IsPlayer() then return end
    local data = ply.BookSpeedEffect
    if not data then return end

    if CurTime() > data.EndTime then
        ply.BookSpeedEffect = nil
        return
    end

    if math.random(1, 100) <= 30 then
        dmginfo:SetDamage(0)

        ply:EmitSound("npc/fast_zombie/claw_miss2.wav", 60, 120)

        local ed = EffectData()
        ed:SetOrigin(ply:GetPos() + Vector(0,0,50))
        util.Effect("cball_bounce", ed)
    end
end)

hook.Add("Think", "BookHighJump_Landing", function()
    if CLIENT then return end

    for _, ply in ipairs(player.GetAll()) do
        local data = ply.BookHighJump
        if not data then continue end

        if CurTime() > data.EndTime then
            ply:SetJumpPower(data.OriginalJump)
            ply.BookHighJump = nil
            continue
        end

        local onGround = ply:OnGround()
        local velZ = ply:GetVelocity().z

        if not onGround and velZ < 0 then
            local gravMultiplier = 2
            local delta = velZ * (gravMultiplier - 1)
            ply:SetVelocity(Vector(0,0,delta))
        end

        if onGround and data.InAir and data.LastVelZ < -200 then
            local pos = ply:GetPos()

            local ed = EffectData()
            ed:SetOrigin(pos)
            util.Effect("HelicopterMegaBomb", ed)
            ply:EmitSound("npc/antlion_guard/shove1.wav", 75, 90)

            local radius = data.LandRadius or 150
            local damage = data.LandDamage or 35

            for _, ent in ipairs(ents.FindInSphere(pos, radius)) do
                if not IsValid(ent) then continue end
                if ent == ply then continue end

                local takeDmg = false
                if ent:IsPlayer() and ent:Alive() then takeDmg = true end
                if ent:IsNPC() and ent:Health() > 0 then takeDmg = true end

                if takeDmg then
                    local dmg = DamageInfo()
                    dmg:SetDamage(damage)
                    dmg:SetAttacker(ply)
                    dmg:SetInflictor(ply)
                    dmg:SetDamageType(DMG_CLUB)
                    ent:TakeDamageInfo(dmg)
                    local phys = ent:GetPhysicsObject()
                    if IsValid(phys) then ent:SetVelocity(Vector(0,0,200)) end
                end
            end
        end

        data.InAir = not onGround
        data.LastVelZ = velZ
    end
end)

hook.Add("GetFallDamage", "BookHighJump_NoFallDamage", function(ply, fallSpeed)
    if ply.BookHighJump then
        return 0 
    end
end)

hook.Add("EntityTakeDamage", "BookDamageAbsorb_Block", function(ent, dmginfo)
    if not IsValid(ent) or not ent:IsPlayer() then return end
    if not ent.DamageAbsorb then return end

    local dmg = dmginfo:GetDamage()
    if dmg > 0 then
        ent.DamageAbsorb.AccumulatedDamage =
            (ent.DamageAbsorb.AccumulatedDamage or 0) + dmg

        ent:SetNWFloat("DamageAbsorb_Accum", ent.DamageAbsorb.AccumulatedDamage)
        dmginfo:SetDamage(0)
    end
end)

hook.Add("EntityTakeDamage", "SkeletonTakeDamage", function(ent, dmginfo)
    if IsValid(ent) and ent:GetClass() == "skeletal_ally" then
        ent:TakeCustomDamage(dmginfo:GetDamage(), dmginfo:GetAttacker())
        dmginfo:SetDamage(0)
    end
end)


local PLAYER = FindMetaTable("Player")

function PLAYER:SetFlag(flag, value)
    value = value and true or false
    self:SetNWBool(flag, value) 
end

function PLAYER:HasFlag(flag)
    return self:GetNWBool(flag, false)
end

if CLIENT then
    hook.Add("Think", "RitualNextStepEffects", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end
        if not ply:HasFlag("ritual_next_step") then return end

        if not ply.NextRitualCheck then
            ply.NextRitualCheck = CurTime() + 1
        end

        if CurTime() >= ply.NextRitualCheck then
            ply.NextRitualCheck = CurTime() + 1

         
            if math.random(1,911) == 1 then
                ply:ScreenFade(SCREENFADE.IN, Color(0,0,0,200), 0.4, 0)
            end

				if math.random(1,1802) == 1 then

                ply:EmitSound("player/footsteps/woodpanel1.wav", 100, 100)
					timer.Simple(0.5, function()
					ply:EmitSound("player/footsteps/woodpanel2.wav", 100, 100)
                end)
				timer.Simple(1, function()
					ply:EmitSound("player/footsteps/woodpanel2.wav", 100, 100)
                end)
				timer.Simple(1.5, function()
					ply:EmitSound("player/footsteps/woodpanel3.wav", 100, 100)
                end)
				timer.Simple(2, function()
					ply:EmitSound("player/footsteps/woodpanel4.wav", 100, 100)
                end)
				timer.Simple(2.7, function()
					ply:EmitSound("player/footsteps/wood2.wav", 100, 100)
                end)
				timer.Simple(3, function()
					ply:EmitSound("player/footsteps/wood3.wav", 100, 100)
                end)
				timer.Simple(3.2, function()
					ply:EmitSound("player/footsteps/wood2.wav", 100, 100)
                end)
				timer.Simple(3.4, function()
					ply:EmitSound("player/footsteps/wood3.wav", 100, 100)
                end)
					timer.Simple(3.6, function()
					ply:EmitSound("player/footsteps/wood2.wav", 100, 100)
                end)
			
            end

				if math.random(1,1803) == 1 then
      chat.AddText(Color(153, 255, 204), "Player corneliusnutz has joined the game" )
				chat.PlaySound()
            end

				if math.random(1,1804) == 1 then
      chat.AddText(Color(153, 255, 204), "Player demedrogonBOY has joined the game" )
				chat.PlaySound()
            end
				if math.random(1,1805) == 1 then
      chat.AddText(Color(153, 255, 204), "Player blorix has joined the game" )
				chat.PlaySound()
            end

				if math.random(1,1806) == 1 then
      chat.AddText(Color(153, 255, 204), "Player VadicMOG has joined the game" )
				chat.PlaySound()
            end

				if math.random(1,1807) == 1 then
      chat.AddText(Color(153, 255, 204), "Player narsak has joined the game" )
				chat.PlaySound()
            end
			
				if math.random(1,1808) == 1 then
      chat.AddText(Color(153, 255, 204), "Player Chynya has joined the game" )
				chat.PlaySound()
            end

				if math.random(1,1809) == 1 then
                chat.AddText(
                    Color(255, 255, 70), "Feelon",
                    Color(255, 255, 255), ": ".."hi" 
                )
				chat.PlaySound()
				timer.Simple(3, function()
						chat.AddText(
                    Color(255, 255, 70), "Feelon", 
                    Color(255, 255, 255), ": ".."i saw u playing here so i wanted to join too"
                )
                       chat.PlaySound()
                end)
				timer.Simple(6, function()
						chat.AddText(
                    Color(255, 255, 70), "Feelon",
                    Color(255, 255, 255), ": ".."r u testing something?" 
                )
                       chat.PlaySound()
                end)
				
            end
			
				if math.random(1,1810) == 1 then
                 ply:EmitSound("ambient/forest_day.wav", 100, 80)
            end

          
				if math.random(1,1811) == 1 then
                ply:EmitSound("sfx/skidding.wav", 100, 15)
                timer.Simple(2, function()
                    if IsValid(ply) then
                        ply:StopSound("sfx/skidding.wav")
                    end
                end)
            end
        end
    end)
end



if SERVER then
local GrimVoices = {
    "vo/npc/male01/gordead_ans12.wav",
    "vo/npc/male01/answer27.wav",
    "vo/npc/male01/answer11.wav",
    "vo/npc/male01/answer01.wav",
    "vo/npc/male01/gordead_ans10.wav"
}

function GrimKillVoice(attacker)

    if not IsValid(attacker) then return end
    if not attacker:IsPlayer() then return end


    if not (
        attacker.GrimActiveExe or
        attacker.GrimActive or
        attacker.GrimActive1 or
        attacker.GrimActiveCap or
        attacker.GrimActivePursuer or
        attacker.GrimActiveDK or
        attacker.GrimActiveDE or
        attacker.GrimActiveBani or
        attacker.GrimActive2
    ) then return end
    if math.random(1,100) <= 33 then
		       local sound = GrimVoices[math.random(#GrimVoices)]

        attacker:EmitSound(sound, 100, 60)
        attacker:EmitSound(sound, 100, 59)
        attacker:EmitSound(sound, 100, 58)
    end

end


hook.Add("OnNPCKilled","GrimVoiceOnKillNPC",function(npc, attacker, inflictor)
    GrimKillVoice(attacker)
end)


hook.Add("PlayerDeath","GrimVoiceOnKillPlayer",function(victim, inflictor, attacker)
    GrimKillVoice(attacker)
end)

end
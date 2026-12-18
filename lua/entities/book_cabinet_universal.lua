AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"


ENT.Spawnable = true
ENT.PrintName = "Book Cabinet (Universal)"
ENT.Author = "Library of the Banished"
ENT.Category = "Library of the Banished"
ENT.AdminOnly = false
ENT.SubCategory = "Cabinets"

ENT.MaxBooks = 30         
ENT.ProgressTime = 9.9    
ENT.MaxDistance = 50     
ENT.BookList = {
   "weapon_book_speed","weapon_book_cursed_transmission","weapon_book_reverse_transmission","weapon_book_telelussor","weapon_book_confussion_gas","weapon_book_bone_wings","weapon_book_earthmover",
    "weapon_book_tar_juice","weapon_book_deathbounty","weapon_book_bone_lord","weapon_book_ipecac","weapon_book_skull","weapon_book_duel","weapon_book_skeletal_ritual","weapon_book_deathpact","weapon_book_impending_doom","weapon_book_deathcall","weapon_book_blademail","weapon_book_stonewrath","weapon_book_damagesponge","weapon_book_bunnyhop",
    "weapon_book_grave_shambler","weapon_book_vitality_dilutor","weapon_book_smokescreen","weapon_book_tarcurse","weapon_book_mending_light","weapon_book_transfusor","weapon_book_ankh"

}

if SERVER then
    util.AddNetworkString("BookCabinet_StartProgress4")
    util.AddNetworkString("BookCabinet_CancelProgress4")
    util.AddNetworkString("BookCabinet_ReceiveBook4")

    function ENT:Initialize()
        self:SetModel("models/props_wasteland/kitchen_fridge001a.mdl")
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_NONE)
        self:SetSolid(SOLID_VPHYSICS)
        self:SetUseType(SIMPLE_USE)
        self.RemainingBooks = self.MaxBooks
    end

    function ENT:Use(activator)
        if not IsValid(activator) or not activator:IsPlayer() then return end
        if self.RemainingBooks <= 0 then
            activator:ChatPrint("This bookshelf is empty.")
			self:EmitSound("doors/door_metal_large_close2.wav", 75, 100)
            return
        end
        if activator.CabinetInUse then return end 

        activator.CabinetInUse = true
        local selfEnt = self
        local startTime = CurTime()
        local timerName = "4BookCabinet_Progress_" .. activator:SteamID64()

        net.Start("BookCabinet_StartProgress4")
        net.Send(activator)
		self:EmitSound("doors/metal_move1.wav", 75, 100)
        timer.Create(timerName, 0.1, 0, function()
            if not IsValid(activator) or not activator:Alive() or not IsValid(selfEnt) then
                net.Start("BookCabinet_CancelProgress4")
                net.Send(activator)
                timer.Remove(timerName)
                activator.CabinetInUse = nil
                return
            end

            if activator:GetPos():DistToSqr(selfEnt:GetPos()) > (selfEnt.MaxDistance ^ 2) then
                activator:ChatPrint("You are too far from the bookshelf. Progress canceled.")
				self:EmitSound("doors/door_chainlink_close2.wav", 75, 100)
                net.Start("BookCabinet_CancelProgress4")
                net.Send(activator)
                timer.Remove(timerName)
                activator.CabinetInUse = nil
                return
            end

                    if CurTime() >= startTime + selfEnt.ProgressTime then
    timer.Remove(timerName)
    activator.CabinetInUse = nil

    net.Start("BookCabinet_CancelProgress4")
    net.Send(activator)

    if math.random(1, 100) <= 33 then
        local bookClass = table.Random(selfEnt.BookList)
        activator:Give(bookClass)
        selfEnt.RemainingBooks = selfEnt.RemainingBooks - 1
        activator:ChatPrint("You found book: " .. bookClass)
        self:EmitSound("doors/door_latch1.wav", 75, 100)

        net.Start("BookCabinet_ReceiveBook4")
        net.WriteString(bookClass)
        net.Send(activator)
    else
        activator:ChatPrint("You didn't find anything interesting.")
        self:EmitSound("doors/default_stop.wav", 75, 100)
    end
end
        end)
    end
end

if CLIENT then
    local progress = 0
    local progressTime = 0

    net.Receive("BookCabinet_StartProgress4", function()
        progress = 0
        progressTime = 10
        hook.Add("HUDPaint", "BookCabinet_ProgressHUD4", function()
            if progress < 1 then
                progress = math.min(progress + FrameTime() / progressTime, 1)
            end

            local w, h = 200, 25
            surface.SetDrawColor(0, 0, 0, 150)
            surface.DrawRect(ScrW() / 2 - w / 2, ScrH() - 100, w, h)

            surface.SetDrawColor(160, 160, 160, 200)
            surface.DrawRect(ScrW() / 2 - w / 2, ScrH() - 100, w * progress, h)

            draw.SimpleText("Searching the cabinet...", "DermaDefault", ScrW() / 2, ScrH() - 110, color_white, TEXT_ALIGN_CENTER)
        end)
    end)

    net.Receive("BookCabinet_CancelProgress4", function()
        hook.Remove("HUDPaint", "BookCabinet_ProgressHUD4")
    end)

    net.Receive("BookCabinet_ReceiveBook4", function()
        local book = net.ReadString()
        hook.Remove("HUDPaint", "BookCabinet_ProgressHUD4")
    end)

    hook.Add("PostDrawTranslucentRenderables", "DrawBookCabinetLabel4", function()
        for _, ent in pairs(ents.FindByClass("book_cabinet_universal")) do
            if not IsValid(ent) then continue end

            local ang = ent:GetAngles()
            local pos = ent:GetPos() + Vector(0,0,130) 

            ang:RotateAroundAxis(ang:Up(), 90) 
            ang:RotateAroundAxis(ang:Forward(), 90)

            cam.Start3D2D(pos, ang, 0.2)
                draw.SimpleText("Universal Cabinet", "DermaLarge", 0, 0, Color(220, 220, 220), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            cam.End3D2D()
        end
    end)
end

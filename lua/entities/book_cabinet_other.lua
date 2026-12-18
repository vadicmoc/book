AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"


ENT.Spawnable = false
ENT.PrintName = "Suitcase"
ENT.Author = "Library of the Banished"
ENT.AdminOnly = false

ENT.MaxBooks = 1        
ENT.ProgressTime = 9.9     
ENT.MaxDistance = 100     
ENT.BookList = {
"weapon_book_darkerarts"
}

if SERVER then
    util.AddNetworkString("BookCabinet_StartProgress6")
    util.AddNetworkString("BookCabinet_CancelProgress6")
    util.AddNetworkString("BookCabinet_ReceiveBook6")

    function ENT:Initialize()
        self:SetModel("models/props_c17/SuitCase001a.mdl")
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_NONE)
        self:SetSolid(SOLID_VPHYSICS)
        self:SetUseType(SIMPLE_USE)
        self.RemainingBooks = self.MaxBooks
    end

    function ENT:Use(activator)
        if not IsValid(activator) or not activator:IsPlayer() then return end
        if self.RemainingBooks <= 0 then
            activator:ChatPrint("This suitcase is empty.")
			self:EmitSound("doors/door_metal_large_close2.wav", 75, 100)
            return
        end
        if activator.CabinetInUse then return end 

        activator.CabinetInUse = true
        local selfEnt = self
        local startTime = CurTime()
        local timerName = "6BookCabinet_Progress_" .. activator:SteamID64()

        net.Start("BookCabinet_StartProgress6")
        net.Send(activator)
		self:EmitSound("doors/metal_move1.wav", 75, 100)
        timer.Create(timerName, 0.1, 0, function()
            if not IsValid(activator) or not activator:Alive() or not IsValid(selfEnt) then
                net.Start("BookCabinet_CancelProgress6")
                net.Send(activator)
                timer.Remove(timerName)
                activator.CabinetInUse = nil
                return
            end

            if activator:GetPos():DistToSqr(selfEnt:GetPos()) > (selfEnt.MaxDistance ^ 2) then
                activator:ChatPrint("You are too far from the suitcase. Progress canceled.")
				self:EmitSound("doors/door_chainlink_close2.wav", 75, 100)
                net.Start("BookCabinet_CancelProgress6")
                net.Send(activator)
                timer.Remove(timerName)
                activator.CabinetInUse = nil
                return
            end

          if CurTime() >= startTime + selfEnt.ProgressTime then
    timer.Remove(timerName)
    activator.CabinetInUse = nil

    net.Start("BookCabinet_CancelProgress6")
    net.Send(activator)

    if math.random(1, 100) <= 50 then
        local bookClass = table.Random(selfEnt.BookList)
        activator:Give(bookClass)
        selfEnt.RemainingBooks = selfEnt.RemainingBooks - 1
        activator:ChatPrint("You found ritual sword.")
        self:EmitSound("doors/door_latch1.wav", 75, 100)
		activator:EmitSound("garrysmod/save_load1.wav", 100, 15)
	    activator:ScreenFade(SCREENFADE.IN, Color(120,0,0,100), 0.4, 0)	
        net.Start("BookCabinet_ReceiveBook6")
        net.WriteString(bookClass)
        net.Send(activator)
		self:Remove()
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

    net.Receive("BookCabinet_StartProgress6", function()
        progress = 0
        progressTime = 10
        hook.Add("HUDPaint", "BookCabinet_ProgressHUD6", function()
            if progress < 1 then
                progress = math.min(progress + FrameTime() / progressTime, 1)
            end

            local w, h = 200, 25
            surface.SetDrawColor(0, 0, 0, 150)
            surface.DrawRect(ScrW() / 2 - w / 2, ScrH() - 100, w, h)

            surface.SetDrawColor(200, 0, 200, 200)
            surface.DrawRect(ScrW() / 2 - w / 2, ScrH() - 100, w * progress, h)

            draw.SimpleText("Searching the suitcase...", "DermaDefault", ScrW() / 2, ScrH() - 110, color_white, TEXT_ALIGN_CENTER)
        end)
    end)

    net.Receive("BookCabinet_CancelProgress6", function()
        hook.Remove("HUDPaint", "BookCabinet_ProgressHUD6")
    end)

    net.Receive("BookCabinet_ReceiveBook6", function()
        local book = net.ReadString()
        hook.Remove("HUDPaint", "BookCabinet_ProgressHUD6")
    end)

    hook.Add("PostDrawTranslucentRenderables", "DrawBookCabinetLabel6", function()
        for _, ent in pairs(ents.FindByClass("book_cabinet_other")) do
            if not IsValid(ent) then continue end

            local ang = ent:GetAngles()
            local pos = ent:GetPos() + Vector(0,0,15) 

            ang:RotateAroundAxis(ang:Up(), 180)
            ang:RotateAroundAxis(ang:Forward(), 90)

            cam.Start3D2D(pos, ang, 0.2)
                draw.SimpleText("Suitcase", "DermaLarge", 0, 0, Color(200, 0, 200), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            cam.End3D2D()
        end
    end)
end



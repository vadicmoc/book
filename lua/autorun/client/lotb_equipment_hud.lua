if CLIENT then

    local slotColors = {
        [1] = Color(200,200,200,100),
        [2] = Color(232,64,67),
        [3] = Color(76,177,195),
        [4] = Color(29,243,43),
        [5] = Color(255,255,0)
    }

    local frame

    concommand.Add("lotb_equipment", function()
        if IsValid(frame) then frame:Remove() end

        frame = vgui.Create("DFrame")
        frame:SetSize(600,600)
        frame:Center()
        frame:SetTitle("Equipment")
        frame:MakePopup()

        local close = vgui.Create("DButton", frame)
        close:SetText("X")
        close:SetSize(30,30)
        close:SetPos(frame:GetWide()-35,5)
        close.DoClick = function()
            frame:Remove()
        end

        for i=1,8 do
            local slot = vgui.Create("DPanel", frame)
            slot:SetSize(50,50)
            slot:SetPos(10, 50 + (i-1)*55)
            slot.Paint = function(pnl,w,h)
                draw.RoundedBox(4,0,0,w,h, slotColors[LOTB_Equipment.Slots[i]] or Color(100,100,100,100))
            end
        end

        for i=1,8 do
            local slot = vgui.Create("DPanel", frame)
            slot:SetSize(50,50)
            slot:SetPos(frame:GetWide()-60, 50 + (i-1)*55)
            slot.Paint = function(pnl,w,h)
                draw.RoundedBox(4,0,0,w,h, slotColors[LOTB_Equipment.Slots[i+8]] or Color(100,100,100,100))
            end
        end

        local model = vgui.Create("DModelPanel", frame)
        model:SetSize(500,840)
        model:SetPos(frame:GetWide()/2 - 250,-250)
        model:SetModel(LocalPlayer():GetModel())
        model:SetFOV(40)
        model:SetLookAt(Vector(0,0,60))
        model:SetCamPos(Vector(50,50,60))
    end)

    hook.Add("LOTB_EquipmentChanged","LOTB_UpdateHUD",function()
        if IsValid(frame) then
            frame:InvalidateLayout(true)
        end
    end)
end
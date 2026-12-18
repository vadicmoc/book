hook.Add("PopulateToolMenu", "LOTB_AddSettingsMenu", function()
    spawnmenu.AddToolMenuOption(
        "Utilities",
        "Library of the Banished",
        "LOTB_Settings",
        "Settings",
        "",
        "",
        function(panel)
			local ply = LocalPlayer()
            panel:ClearControls()
            panel:Help("Library of the Banished Settings")

			 if IsValid(ply) and ply:IsAdmin() then
            panel:CheckBox(
                "Enable Custom mana HUD",
                "lotb_custom_hud"
            )
            panel:Help("If disabled, all books will use default HL2 HUD. Requires Map Restart or typing console command: lua_refresh_file weapons/weapon_book_base_flesh.lua and lua_refresh_file weapons/weapon_book_base.lua")
            panel:ControlHelp(" ")
end
            
            if IsValid(ply) and ply:IsAdmin() then
                panel:CheckBox(
                    "Enable Mana System",
                    "lotb_mana_system"
                )
                panel:Help("If disabled, all books become free to cast. Requires sv_cheats 1 to be changed.")
                panel:ControlHelp(" ")
            end

 if IsValid(ply) and ply:IsAdmin() then
                panel:CheckBox(
                    "Enable Book Switcher System",
                    "lotb_book_switcher"
                )
                panel:Help("If disabled, Book Switcher will be disabled.")
                panel:ControlHelp(" ")
            end
            panel:Button(
                "Clear HUD Effects",
                "lotb_clear_effects"
            )
            panel:ControlHelp(" ")

            local img = vgui.Create("DImageButton", panel)
            img:SetSize(256,256)
            img:SetImage("entities/icon.png")
            img:Dock(TOP)
            img:DockMargin(0,10,0,0)

            img.DoClick = function()
                if math.random(1,75) == 1 then
                    print("Our benefactors knew that true disciples of heresiarchs would never forget the path hidden by flesh harvesting")
                    surface.PlaySound("friends/friend_join.wav")
                else
                    surface.PlaySound("garrysmod/content_downloaded.wav")
                end
            end

            panel:AddItem(img)
        end
    )
end)
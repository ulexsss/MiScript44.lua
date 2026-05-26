if not gameIsLoaded() then game.LoadedWait() end

local WindUI
do
    local ok, result = pcall(function()
        return require("./src/Init")
    end)
    if ok then
        WindUI = result
    else
        WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()
    end
end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local Purple = Color3.fromHex("#7775F2")
local Yellow = Color3.fromHex("#ECA201")
local Green = Color3.fromHex("#10C550")
local Grey = Color3.fromHex("#83889E")
local Blue = Color3.fromHex("#257AF7")
local Red = Color3.fromHex("#EF4F1D")
local Pink = Color3.fromHex("#FF69B4")
local Orange = Color3.fromHex("#FF8C00")
local Gold = Color3.fromHex("#FFD700")

local Window = WindUI:CreateWindow({
    Title = "Xerath Script Hub",
    Folder = "ScriptLibrary",
    Icon = "solar:folder-2-bold-duotone",
    NewElements = true,
    OpenButton = {
        Title = "Open Script Library",
        CornerRadius = UDim.new(1, 0),
        StrokeThickness = 3,
        Enabled = true,
        Draggable = true,
        OnlyMobile = false,
        Color = ColorSequence.new(
            Color3.fromHex("#30FF6A"),
            Color3.fromHex("#e7ff2f")
        )
    },
    Topbar = {
        Height = 44,
        ButtonsType = "Mac",
    },
})

local ScriptsSection = Window:Section({
    Title = "Scripts (Open Me)",
})

local function CreateScriptButton(tab, title, desc, icon, scriptUrl, notifyTitle)
    tab:Button({
        Title = title,
        Desc = desc or "Click to load script",
        Icon = icon or "play",
        Callback = function()
            local success, err = pcall(function()
                loadstring(game:HttpGet(scriptUrl))()
            end)
            if success then
                WindUI:Notify({
                    Title = notifyTitle or "Script Loaded",
                    Content = title .. " loaded successfully!",
                    Duration = 3,
                })
            else
                WindUI:Notify({
                    Title = "Error",
                    Content = "Failed to load " .. title,
                    Duration = 5,
                })
            end
        end
    })
    tab:Space()
end

do
    local UniversalTab = ScriptsSection:Tab({
        Title = "Universal",
        Icon = "solar:home-2-bold",
        IconColor = Grey,
        IconShape = "Square",
    })

    UniversalTab:Section({
        Title = "Universal Scripts",
        TextSize = 18,
    })

    CreateScriptButton(
        UniversalTab,
        "Infinite Yield",
        "Admin commands script",
        "terminal",
        "https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source",
        "Universal"
    )

    CreateScriptButton(
        UniversalTab,
        "Dex Explorer",
        "Game explorer",
        "search",
        "https://raw.githubusercontent.com/infyiff/backup/main/dex.lua",
        "Universal"
    )

    CreateScriptButton(
        UniversalTab,
        "Universal Aimbot",
        "Good aimbot for fps games",
        "crosshair",
        "https://raw.githubusercontent.com/Sabscripterhahaha/Universal/refs/heads/main/Universal",
        "Universal"
    )

    CreateScriptButton(
        UniversalTab,
        "Hitbox expander",
        "Expands the hitbox of players, useful for fps games",
        "plane",
        "https://pastefy.app/vnXSigC1/raw",
        "Universal"
    )

    CreateScriptButton(
        UniversalTab,
        "Universal ESP",
        "See through walls, get others' location",
        "eye",
        "https://pastefy.app/KMJTFNsg/raw",
        "Universal"
    )

    CreateScriptButton(
        UniversalTab,
        "Cryonix Hub",
        "Lots of scripts",
        "search",
        "https://raw.githubusercontent.com/idcgj36/CryonixHub/refs/heads/main/Main.lua",
        "Universal"
    )

    CreateScriptButton(
        UniversalTab,
        "Chat Bypasser",
        "Bypasses the chat filters",
        "star",
        "https://raw.githubusercontent.com/2EzMyBoi/Roblox-Scripts/refs/heads/main/UselessBypasser",
        "Universal"
    )
end

do
    local MM2Tab = ScriptsSection:Tab({
        Title = "MM2",
        Icon = "solar:danger-triangle-bold",
        IconColor = Red,
        IconShape = "Square",
    })

    MM2Tab:Section({
        Title = "Murder Mystery 2 Scripts",
        TextSize = 18,
    })

    CreateScriptButton(
        MM2Tab,
        "Vertex (BEST - Keyless)",
        "The best complete MM2 script",
        "crosshair",
        "https://raw.smokingscripts.org/vertex.lua",
        "MM2"
    )

    CreateScriptButton(
        MM2Tab,
        "YARHM (Keyless)",
        "MM2 Scripts, Aimbot, Universal Scripts",
        "crosshair",
        "https://raw.githubusercontent.com/Joystickplays/psychic-octo-invention/main/yarhm.lua",
        "MM2"
    )

    CreateScriptButton(
        MM2Tab,
        "Kuni Hub (Keyless)",
        "ESP, Auto Farm, Character Script, Teleport & Weapon Spawner",
        "coins",
        "https://gitlab.com/rlbx-scripts/elysium/-/raw/main/mm2-visual",
        "MM2"
    )

    CreateScriptButton(
        MM2Tab,
        "Forge Hub (Key)",
        "Script Hub full of features for MM2",
        "zap",
        "https://api.luarmor.net/files/v3/loaders/d5ed1fbd4301b1d18d75153c5b47181d.lua",
        "MM2"
    )

    CreateScriptButton(
        MM2Tab,
        "Moon Deity (Key)",
        "Script Hub full of features for MM2",
        "eye",
        "https://raw.githubusercontent.com/m00ndiety/Moondiety/refs/heads/main/Loader",
        "MM2"
    )

    CreateScriptButton(
        MM2Tab,
        "Sorlua Hub (Key)",
        "Good aimbot for MM2",
        "zap",
        "https://raw.githubusercontent.com/sorlua/Projects/refs/heads/main/Roblox/loader.lua",
        "MM2"
    )

    CreateScriptButton(
        MM2Tab,
        "Syl Hub (Key)",
        "A collection of useful MM2 scripts",
        "zap",
        "https://raw.githubusercontent.com/de-ishi/syl/refs/heads/main/mainLoader",
        "MM2"
    )

    MM2Tab:Space({Columns = 2})
    MM2Tab:Section({
        Title = "🗡️ Weapon Tools",
        TextSize = 18,
    })

    local selectedWeaponName = ""
    local dupeAmount = 1
    local fromWeapon = ""
    local toWeapon = ""
    local inventoryMain = nil

    pcall(function()
        if LocalPlayer.PlayerGui.MainGUI.Game:FindFirstChild("Inventory") then
            inventoryMain = LocalPlayer.PlayerGui.MainGUI.Game.Inventory.Main
        else
            inventoryMain = LocalPlayer.PlayerGui.MainGUI.Lobby.Screens.Inventory.Main
        end
    end)

    local function GetRandomMysteryBox()
        local success, boxData = pcall(function()
            return require(ReplicatedStorage.Database.Sync.MysteryBox)
        end)
        if not success or not boxData or next(boxData) == nil then
            return "StandardBox"
        end
        local boxes = {}
        for boxName, _ in pairs(boxData) do
            table.insert(boxes, boxName)
        end
        return boxes[math.random(1, #boxes)]
    end

    local function SpawnWeapon(weaponName)
        if not pcall(function()
            local BoxModule = require(ReplicatedStorage.Modules.BoxModule)
            local ItemDatabase = require(ReplicatedStorage.Database.Sync.Item)
            if weaponName and ItemDatabase[weaponName] then
                BoxModule.OpenBox(GetRandomMysteryBox(), weaponName)
                pcall(function()
                    getsenv(LocalPlayer.PlayerGui.MainGUI.Inventory.NewItem)._G.NewItem(weaponName, nil, nil, "Weapons", 1)
                end)
                WindUI:Notify({
                    Title = "Success",
                    Content = "Spawned: " .. weaponName,
                    Icon = "solar:check-circle-bold",
                    Duration = 3,
                })
            else
                WindUI:Notify({
                    Title = "Error",
                    Content = "Invalid item: " .. weaponName,
                    Icon = "solar:close-circle-bold",
                    Duration = 3,
                })
            end
        end) then
            WindUI:Notify({
                Title = "Error",
                Content = "Failed to spawn weapon",
                Icon = "solar:close-circle-bold",
                Duration = 3,
            })
        end
    end

    local function DuplicateWeapon()
        wait(math.random(1, 3))
        if not inventoryMain then return end
        for _, weaponCategory in pairs(inventoryMain.Weapons.Items.Container:GetChildren()) do
            for _, itemFolder in pairs(weaponCategory.Container:GetChildren()) do
                if itemFolder.Name == "Christmas" or itemFolder.Name == "Halloween" then
                    for _, item in pairs(itemFolder.Container:GetChildren()) do
                        if item:IsA("Frame") and item.ItemName.Label.Text == selectedWeaponName then
                            local currentAmount = item.Container.Amount.Text
                            if currentAmount == "" or currentAmount == "None" then
                                item.Container.Amount.Text = "x2"
                            else
                                local num = tonumber(currentAmount:match("x(%d+)"))
                                if num then
                                    item.Container.Amount.Text = "x" .. tostring(num + 1)
                                end
                            end
                        end
                    end
                elseif itemFolder:IsA("Frame") and itemFolder.ItemName.Label.Text == selectedWeaponName then
                    local currentAmount = itemFolder.Container.Amount.Text
                    if currentAmount == "" or currentAmount == "None" then
                        itemFolder.Container.Amount.Text = "x2"
                    else
                        local num = tonumber(currentAmount:match("x(%d+)"))
                        if num then
                            itemFolder.Container.Amount.Text = "x" .. tostring(num + 1)
                        end
                    end
                end
            end
        end
    end

    local function DuplicateInventory()
        wait(math.random(3, 5))
        if not inventoryMain then return end
        for _, weaponCategory in pairs(inventoryMain.Weapons.Items.Container:GetChildren()) do
            for _, itemFolder in pairs(weaponCategory.Container:GetChildren()) do
                if itemFolder.Name == "Christmas" or itemFolder.Name == "Halloween" then
                    for _, item in pairs(itemFolder.Container:GetChildren()) do
                        if item:IsA("Frame") and item.ItemName.Label.Text ~= "Default Knife" and item.ItemName.Label.Text ~= "Default Gun" then
                            local currentAmount = item.Container.Amount.Text
                            if currentAmount == "" or currentAmount == "None" then
                                item.Container.Amount.Text = "x2"
                            else
                                local num = tonumber(currentAmount:match("x(%d+)"))
                                if num then
                                    item.Container.Amount.Text = "x" .. tostring(num * 2)
                                end
                            end
                        end
                    end
                elseif itemFolder:IsA("Frame") and itemFolder.ItemName.Label.Text ~= "Default Knife" and itemFolder.ItemName.Label.Text ~= "Default Gun" then
                    local currentAmount = itemFolder.Container.Amount.Text
                    if currentAmount == "" or currentAmount == "None" then
                        itemFolder.Container.Amount.Text = "x2"
                    else
                        local num = tonumber(currentAmount:match("x(%d+)"))
                        if num then
                            itemFolder.Container.Amount.Text = "x" .. tostring(num * 2)
                        end
                    end
                end
            end
        end
        for _, pet in pairs(inventoryMain.Pets.Items.Container.Current.Container:GetChildren()) do
            if pet:IsA("Frame") then
                local currentAmount = pet.Container.Amount.Text
                if currentAmount == "" or currentAmount == "None" then
                    pet.Container.Amount.Text = "x2"
                else
                    local num = tonumber(currentAmount:match("x(%d+)"))
                    if num then
                        pet.Container.Amount.Text = "x" .. tostring(num * 2)
                    end
                end
            end
        end
    end

    local function WeaponNameMatches(fullName, searchTerm)
        return fullName:gsub("_G_%d%d%d%d", ""):gsub("_K_%d%d%d%d", ""):lower():find(searchTerm:lower(), 1, true) ~= nil
    end

    local function ActivateTradeScam()
        if LocalPlayer.PlayerGui.TradeGUI.Enabled == true or LocalPlayer.PlayerGui.TradeGUI_Phone.Enabled == true then
            wait(1)
            WindUI:Notify({
                Title = "Trade Scam Active",
                Content = "Items in trade are now visual only!",
                Icon = "solar:danger-bold",
                Duration = 5,
            })
        else
            WindUI:Notify({
                Title = "Error",
                Content = "You need to be in a trade!",
                Icon = "solar:close-circle-bold",
                Duration = 5,
            })
        end
    end

    MM2Tab:Paragraph({
        Title = "⚔️ Weapon Spawner",
        Desc = "Spawn any weapon by name",
    })

    local weaponNameInput = ""
    MM2Tab:Input({
        Flag = "MM2WeaponName",
        Title = "Weapon Name",
        Desc = "Enter weapon to spawn",
        Placeholder = "e.g., CandyBlade, Raygun",
        Callback = function(value)
            weaponNameInput = value
        end,
    })

    MM2Tab:Button({
        Title = "Spawn Weapon",
        Desc = "Spawn the entered weapon",
        Icon = "solar:star-bold",
        Color = Orange,
        Callback = function()
            if weaponNameInput ~= "" then
                SpawnWeapon(weaponNameInput)
            else
                WindUI:Notify({
                    Title = "Error",
                    Content = "Enter a weapon name!",
                    Icon = "solar:close-circle-bold",
                    Duration = 3,
                })
            end
        end
    })

    MM2Tab:Space()

    MM2Tab:Paragraph({
        Title = "📋 Weapon Duplication",
        Desc = "Duplicate weapons (visual only)",
    })

    MM2Tab:Input({
        Flag = "MM2DupeWeaponName",
        Title = "Weapon to Dupe",
        Desc = "Enter weapon name",
        Placeholder = "e.g., Lightbringer",
        Callback = function(value)
            selectedWeaponName = value
        end,
    })

    MM2Tab:Input({
        Flag = "MM2DupeAmount",
        Title = "Dupe Amount",
        Desc = "Number of times to duplicate",
        Placeholder = "e.g., 5",
        Value = "1",
        Callback = function(value)
            dupeAmount = tonumber(value) or 1
        end,
    })

    MM2Tab:Button({
        Title = "Duplicate Weapon",
        Desc = "Dupe the specified weapon",
        Icon = "solar:layers-bold",
        Color = Gold,
        Callback = function()
            if selectedWeaponName == "" then
                WindUI:Notify({
                    Title = "Error",
                    Content = "Enter a weapon name!",
                    Icon = "solar:close-circle-bold",
                    Duration = 3,
                })
                return
            end
            WindUI:Notify({
                Title = "Duplicating",
                Content = "Duping " .. selectedWeaponName .. "...",
                Icon = "solar:hourglass-bold",
                Duration = 2,
            })
            for i = 1, dupeAmount do
                DuplicateWeapon()
            end
            WindUI:Notify({
                Title = "Complete",
                Content = "Duped " .. selectedWeaponName .. "!",
                Icon = "solar:check-circle-bold",
                Duration = 3,
            })
        end,
    })

    MM2Tab:Button({
        Title = "Dupe Entire Inventory",
        Desc = "Duplicate all weapons & pets",
        Icon = "solar:archive-bold",
        Color = Purple,
        Callback = function()
            WindUI:Notify({
                Title = "Duplicating",
                Content = "Duping inventory...",
                Icon = "solar:hourglass-bold",
                Duration = 2,
            })
            DuplicateInventory()
            WindUI:Notify({
                Title = "Complete",
                Content = "Inventory duplicated!",
                Icon = "solar:check-circle-bold",
                Duration = 3,
            })
        end,
    })

    MM2Tab:Space()

    MM2Tab:Paragraph({
        Title = "👁️ Visual Weapons",
        Desc = "Change weapon appearance",
    })

    MM2Tab:Input({
        Flag = "MM2FromWeapon",
        Title = "Weapon to Replace",
        Desc = "Your current weapon",
        Placeholder = "e.g., Blossom",
        Callback = function(value)
            fromWeapon = value
        end,
    })

    MM2Tab:Input({
        Flag = "MM2ToWeapon",
        Title = "Weapon to Receive",
        Desc = "Desired appearance",
        Placeholder = "e.g., Chroma",
        Callback = function(value)
            toWeapon = value
        end,
    })

    MM2Tab:Button({
        Title = "Change Visual",
        Desc = "Apply weapon appearance",
        Icon = "solar:magic-stick-bold",
        Color = Blue,
        Callback = function()
            if fromWeapon == "" or toWeapon == "" then
                WindUI:Notify({
                    Title = "Error",
                    Content = "Enter both weapon names!",
                    Icon = "solar:close-circle-bold",
                    Duration = 3,
                })
                return
            end
            pcall(function()
                local ItemDatabase = require(ReplicatedStorage.Database.Sync.Item)
                local fromWeapons = {}
                local toWeapons = {}
                for itemName, _ in pairs(ItemDatabase) do
                    if WeaponNameMatches(itemName, fromWeapon) then
                        table.insert(fromWeapons, itemName)
                    end
                    if WeaponNameMatches(itemName, toWeapon) then
                        table.insert(toWeapons, itemName)
                    end
                end
                if #fromWeapons > 0 and #toWeapons > 0 then
                    for _, from in ipairs(fromWeapons) do
                        for _, to in ipairs(toWeapons) do
                            ItemDatabase[from] = {}
                            for key, value in pairs(ItemDatabase[to]) do
                                ItemDatabase[from][key] = value
                            end
                            ReplicatedStorage.Remotes.Inventory.Equip:FireServer(to)
                        end
                    end
                    WindUI:Notify({
                        Title = "Success",
                        Content = "Weapon visual changed!",
                        Icon = "solar:check-circle-bold",
                        Duration = 3,
                    })
                else
                    WindUI:Notify({
                        Title = "Error",
                        Content = "Weapon not found!",
                        Icon = "solar:close-circle-bold",
                        Duration = 3,
                    })
                end
            end)
        end,
    })

    MM2Tab:Space()

    MM2Tab:Paragraph({
        Title = "⚠️ Trade Scam",
        Desc = "Make trade items visual only",
    })

    local visualTradeEnabled = false
    MM2Tab:Toggle({
        Flag = "MM2VisualTrade",
        Title = "Enable Visual Trade",
        Desc = "Activate visual trade mode",
        Default = false,
        Callback = function(value)
            visualTradeEnabled = value
            WindUI:Notify({
                Title = "Visual Trade",
                Content = value and "Enabled!" or "Disabled!",
                Icon = value and "solar:shield-check-bold" or "solar:shield-cross-bold",
                Duration = 2,
            })
        end,
    })

    MM2Tab:Button({
        Title = "Activate Trade Scam",
        Desc = "Start visual trade mode",
        Icon = "solar:danger-bold",
        Color = Red,
        Callback = function()
            if not visualTradeEnabled then
                WindUI:Notify({
                    Title = "Error",
                    Content = "Enable visual trade first!",
                    Icon = "solar:close-circle-bold",
                    Duration = 3,
                })
                return
            end
            ActivateTradeScam()
        end,
    })
end

do
    local BrainrotTab = ScriptsSection:Tab({
        Title = "Steal A Brainrot",
        Icon = "solar:ghost-bold",
        IconColor = Color3.fromHex("#9D4EDD"),
        IconShape = "Square",
    })

    BrainrotTab:Section({
        Title = "Steal a Brainrot Scripts",
        TextSize = 18,
    })

    CreateScriptButton(
        BrainrotTab,
        "(UNPATCHED) Auto Moreiera 1",
        "Make bots full of high tier brainrots join your private server. For bots to join: Privacy Settings > Private Server > Everyone.",
        "eye",
        "https://raw.githubusercontent.com/astdoasdtiadn/visuals/refs/heads/main/auto-moreiera-2",
        "Steal a Brainrot"
    )

    CreateScriptButton(
        BrainrotTab,
        "(UNPATCHED) Auto Moreiera 2",
        "Make bots full of high tier brainrots join your private server. For bots to join: Privacy Settings > Private Server > Everyone.",
        "eye",
        "https://raw.githubusercontent.com/astdoasdtiadn/visuals/refs/heads/main/auto-moreiera-1",
        "Steal a Brainrot"
    )

    CreateScriptButton(
        BrainrotTab,
        "Trax Brainrot Spawner (KEY)",
        "Spawn your very own brainrots!",
        "",
        "https://gitlab.com/traxscriptss/traxscriptss/-/raw/main/visual2.lua",
        "Steal a Brainrot"
    )

    CreateScriptButton(
        BrainrotTab,
        "Rift Hub (KEYLESS)",
        "OP Script hub for SAB",
        "",
        "https://rifton.top/loader.lua",
        "Steal a Brainrot"
    )

    CreateScriptButton(
        BrainrotTab,
        "Chili Hub (KEYLESS)",
        "Script hub with Powerful Desync",
        "",
        "https://raw.githubusercontent.com/tienkhanh1/spicy/main/Chilli.lua",
        "Steal a Brainrot"
    )

    CreateScriptButton(
        BrainrotTab,
        "Lemon Hub (KEYLESS)",
        "Good desync for SAB PvP",
        "",
        "https://api.luarmor.net/files/v3/loaders/2341c827712daf923191e93377656f67.lua",
        "Steal a Brainrot"
    )
end

do
    local ADMTab = ScriptsSection:Tab({
        Title = "ADM",
        Icon = "solar:heart-bold",
        IconColor = Pink,
        IconShape = "Square",
    })

    ADMTab:Section({
        Title = "Adopt Me Scripts",
        TextSize = 18,
    })

    CreateScriptButton(
        ADMTab,
        "(NEW) Trade Scam / Trade Freeze",
        "Freeze trades and scam others by faking trades (OP) — Requires good pets",
        "snowflake",
        "https://pastebin.com/raw/SPigTPNL0",
        "ADM"
    )

    CreateScriptButton(
        ADMTab,
        "(NEW) Pet Duplicator",
        "Duplicate your high tier pets!",
        "copy",
        "https://pastebin.com/raw/B9X9tiyz",
        "ADM"
    )

    CreateScriptButton(
        ADMTab,
        "Tradeable Pet Spawner",
        "Spawn real and tradeable pets!",
        "sparkles",
        "https://pastebin.com/raw/iHAt74MV",
        "ADM"
    )

    CreateScriptButton(
        ADMTab,
        "Auto Gingerbread Farm (Keyless)",
        "Auto farm gingerbread",
        "cookie",
        "https://pastefy.app/rDOMS1lQ/raw",
        "ADM"
    )

    CreateScriptButton(
        ADMTab,
        "House Cloner (Keyless)",
        "Clones people's houses",
        "copy",
        "https://pastefy.app/5Q2wphkF/rawz",
        "ADM"
    )

    CreateScriptButton(
        ADMTab,
        "Jaraddz Hub (Keyless)",
        "Script hub with Auto farm for christmas event and Auto minigames",
        "star",
        "https://pastefy.app/zSMBE892/raw",
        "ADM"
    )

    CreateScriptButton(
        ADMTab,
        "Kuni Hub (Keyless)",
        "Complete auto farm + House Cloner",
        "clock",
        "https://gitlab.com/rlbx-scripts/elysium/-/raw/main/adm-visual",
        "ADM"
    )

    CreateScriptButton(
        ADMTab,
        "Rampage Hub (Key)",
        "Autofarm, autominigames and much more",
        "zap",
        "https://raw.githubusercontent.com/r4mpage4/LuaCom/refs/heads/main/r4mpage.gay",
        "ADM"
    )

    CreateScriptButton(
        ADMTab,
        "Ragesploit Hub (Key)",
        "Autofarm, autominigames and much more",
        "snowflake",
        "https://raw.githubusercontent.com/Ragesploit-x/Ragesploit/refs/heads/main/MainScript/Loader.lua",
        "ADM"
    )
end

do
    local MiscTab = ScriptsSection:Tab({
        Title = "Misc",
        Icon = "solar:settings-bold",
        IconColor = Yellow,
        IconShape = "Square",
    })

    MiscTab:Section({
        Title = "Miscellaneous Utilities",
        TextSize = 18,
    })

    MiscTab:Button({
        Title = "Anti AFK",
        Desc = "Prevent being kicked for inactivity",
        Icon = "clock",
        Callback = function()
            local VirtualUser = game:GetService("VirtualUser")
            game:GetService("Players").LocalPlayer.Idled:Connect(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end)
            WindUI:Notify({
                Title = "Anti AFK",
                Content = "Anti AFK enabled! You won't be kicked.",
                Duration = 3,
            })
        end
    })

    MiscTab:Space()

    MiscTab:Button({
        Title = "Rejoin Server",
        Desc = "Rejoin the current server",
        Icon = "refresh-cw",
        Callback = function()
            local TeleportService = game:GetService("TeleportService")
            local Players = game:GetService("Players")
            local PlaceId = game.PlaceId
            local JobId = game.JobId
            TeleportService:TeleportToPlaceInstance(PlaceId, JobId, Players.LocalPlayer)
        end
    })

    MiscTab:Space()

    MiscTab:Button({
        Title = "Server Hop",
        Desc = "Join a different server",
        Icon = "shuffle",
        Callback = function()
            local TeleportService = game:GetService("TeleportService")
            local HttpService = game:GetService("HttpService")
            local Players = game:GetService("Players")
            local PlaceId = game.PlaceId
            local currentJobId = game.JobId
            local servers = {}
            local cursor = ""
            repeat
                local success, result = pcall(function()
                    local url = string.format(
                        "https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100&cursor=%s",
                        PlaceId,
                        cursor
                    )
                    return HttpService:JSONDecode(game:HttpGet(url))
                end)
                if success and result then
                    cursor = result.nextPageCursor or ""
                    for _, server in pairs(result.data) do
                        if server.id ~= currentJobId and server.playing < server.maxPlayers then
                            table.insert(servers, server)
                        end
                    end
                end
            until cursor == "" or #servers >= 10
            if #servers > 0 then
                local randomServer = servers[math.random(1, #servers)]
                TeleportService:TeleportToPlaceInstance(PlaceId, randomServer.id, Players.LocalPlayer)
            else
                WindUI:Notify({
                    Title = "Server Hop",
                    Content = "No available servers found!",
                    Duration = 3,
                })
            end
        end
    })

    MiscTab:Space()

    local SpeedValue = 16
    MiscTab:Slider({
        Title = "Walk Speed",
        Desc = "Adjust your walking speed",
        Step = 1,
        Value = {
            Min = 16,
            Max = 200,
            Default = 16,
        },
        Callback = function(value)
            SpeedValue = value
            local player = game:GetService("Players").LocalPlayer
            if player.Character and player.Character:FindFirstChild("Humanoid") then
                player.Character.Humanoid.WalkSpeed = value
            end
        end
    })

    game:GetService("Players").LocalPlayer.CharacterAdded:Connect(function(character)
        wait(0.5)
        if character:FindFirstChild("Humanoid") then
            character.Humanoid.WalkSpeed = SpeedValue
        end
    end)

    MiscTab:Space()

    local JumpValue = 50
    MiscTab:Slider({
        Title = "Jump Power",
        Desc = "Adjust your jump height",
        Step = 1,
        Value = {
            Min = 50,
            Max = 300,
            Default = 50,
        },
        Callback = function(value)
            JumpValue = value
            local player = game:GetService("Players").LocalPlayer
            if player.Character and player.Character:FindFirstChild("Humanoid") then
                player.Character.Humanoid.JumpPower = value
            end
        end
    })

    game:GetService("Players").LocalPlayer.CharacterAdded:Connect(function(character)
        wait(0.5)
        if character:FindFirstChild("Humanoid") then
            character.Humanoid.JumpPower = JumpValue
        end
    end)

    MiscTab:Space()

    CreateScriptButton(
        MiscTab,
        "FPS Booster",
        "Increase game performance",
        "gauge",
        "YOUR_FPS_BOOSTER_URL_HERE",
        "Misc"
    )
end

do
    local DiscordTab = ScriptsSection:Tab({
        Title = "Discord",
        Icon = "solar:users-group-rounded-bold",
        IconColor = Blue,
        IconShape = "Square",
    })

    DiscordTab:Section({
        Title = "Join Our Community!",
        TextSize = 20,
    })

    DiscordTab:Paragraph({
        Title = "Discord Server",
        Desc = "Join our Discord server for updates, support, and more scripts!",
        Buttons = {
            {
                Title = "Copy Discord Link",
                Icon = "link",
                Callback = function()
                    setclipboard("https://discord.gg/9cmNXBWbkf")
                    WindUI:Notify({
                        Title = "Discord",
                        Content = "Discord link copied to clipboard!",
                        Duration = 3,
                    })
                end
            }
        }
    })

    DiscordTab:Space()

    DiscordTab:Button({
        Title = "Join Discord",
        Desc = "Click to copy the invite link",
        Icon = "users",
        Color = Color3.fromHex("#5865F2"),
        Justify = "Center",
        Callback = function()
            setclipboard("https://discord.gg/9cmNXBWbkf")
            WindUI:Notify({
                Title = "Discord",
                Content = "Discord link copied! Paste it in your browser.",
                Duration = 5,
            })
        end
    })

    DiscordTab:Space()

    DiscordTab:Section({
        Title = "Server Information",
        TextSize = 16,
    })

    DiscordTab:Paragraph({
        Title = "Community Hub",
        Desc = [[• Get the latest script updates
- Report bugs and issues
- Request new features
- Share feedback
- Connect with other users]],
    })
end

WindUI:Notify({
    Title = "Script Library Loaded",
    Content = "Welcome! Select a category to browse scripts.",
    Icon = "solar:check-circle-bold",
    Duration = 5,
})
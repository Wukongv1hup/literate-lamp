-- MaruHub (halowin) v3.0.0 - file gop
-- Thu tu: Core -> Controls -> Search -> Logic -> Features -> Main

local Settings = {}

local Core = (function()
    if getgenv().MaruHub and getgenv().MaruHub.Cleanup then
        pcall(function()
            getgenv().MaruHub.Cleanup()
        end)
    end

    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local UserInputService = game:GetService("UserInputService")
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local HttpService = game:GetService("HttpService")
    local Workspace = game:GetService("Workspace")
    local Lighting = game:GetService("Lighting")
    local PathfindingService = game:GetService("PathfindingService")

    local Player = Players.LocalPlayer
    local Version = "3.0.0"
    local LocalConfigFile = "MaruHub_Config.json"

    local Config = {
        Name = "MARU HUB",
        Version = Version,
        Game = "Blox Fruits",
        Logo = "rbxassetid://105974078675706",
        MenuKey = Enum.KeyCode.LeftControl,
        Window = {
            Width = 560,
            Height = 340
        },
        Colors = {
            Background = Color3.fromRGB(13, 19, 33),
            Panel = Color3.fromRGB(21, 30, 48),
            Item = Color3.fromRGB(29, 42, 65),
            Blue = Color3.fromRGB(35, 115, 220),
            White = Color3.fromRGB(240, 245, 255),
            Muted = Color3.fromRGB(155, 175, 205),
            Green = Color3.fromRGB(55, 205, 135),
            Red = Color3.fromRGB(220, 70, 80)
        }
    }

    local function Shade(color, amount)
        return Color3.new(
            color.R * (1 - amount),
            color.G * (1 - amount),
            color.B * (1 - amount)
        )
    end

    local Theme = {
        Current = "Halloween",
        List = {
            Halloween = {
                Background = Color3.fromRGB(12, 10, 14),
                Panel = Color3.fromRGB(24, 17, 19),
                Item = Color3.fromRGB(38, 25, 25),
                Accent = Color3.fromRGB(255, 122, 26),
                Text = Color3.fromRGB(255, 245, 235),
                Muted = Color3.fromRGB(196, 150, 118)
            },
            ["Maru Blue"] = {
                Background = Color3.fromRGB(13, 19, 33),
                Panel = Color3.fromRGB(21, 30, 48),
                Item = Color3.fromRGB(29, 42, 65),
                Accent = Color3.fromRGB(35, 115, 220),
                Text = Color3.fromRGB(240, 245, 255),
                Muted = Color3.fromRGB(155, 175, 205)
            },
            Dark = {
                Background = Color3.fromRGB(10, 10, 12),
                Panel = Color3.fromRGB(23, 23, 27),
                Item = Color3.fromRGB(34, 34, 39),
                Accent = Color3.fromRGB(120, 120, 130),
                Text = Color3.fromRGB(235, 235, 240),
                Muted = Color3.fromRGB(140, 140, 150)
            },
            Purple = {
                Background = Color3.fromRGB(25, 15, 40),
                Panel = Color3.fromRGB(40, 25, 60),
                Item = Color3.fromRGB(54, 34, 80),
                Accent = Color3.fromRGB(145, 75, 220),
                Text = Color3.fromRGB(245, 238, 255),
                Muted = Color3.fromRGB(185, 155, 215)
            },
            Light = {
                Background = Color3.fromRGB(225, 230, 240),
                Panel = Color3.fromRGB(245, 245, 250),
                Item = Color3.fromRGB(228, 233, 243),
                Accent = Color3.fromRGB(35, 115, 220),
                Text = Color3.fromRGB(25, 32, 48),
                Muted = Color3.fromRGB(90, 105, 130)
            }
        }
    }

    function Theme:Get(name)
        return self.List[name] or self.List["Halloween"]
    end

    function Theme.RefreshNav(ui, palette)
        for name, button in pairs(ui.TabButtons) do
            if button and button.Parent then
                local active = name == ui.ActiveTab
                button.BackgroundTransparency = active and 0 or 1
                button.BackgroundColor3 = palette.Accent
                button.TextColor3 = active and palette.Text or palette.Muted
            end
        end
    end

    function Theme.Apply(ui, name)
        local selected = Theme:Get(name)
        Theme.Current = name

        ui.Main.BackgroundColor3 = selected.Background
        ui.MainStroke.Color = selected.Accent
        ui.StrokeGradient.Color = ColorSequence.new(selected.Accent, Shade(selected.Accent, 0.45))

        ui.Sidebar.BackgroundColor3 = selected.Panel
        ui.Header.BackgroundColor3 = selected.Panel
        ui.Content.BackgroundColor3 = selected.Panel
        ui.ContentRight.BackgroundColor3 = selected.Panel
        ui.TabScroll.ScrollBarImageColor3 = selected.Accent

        ui.Profile.BackgroundColor3 = selected.Item
        ui.Avatar.BackgroundColor3 = selected.Background
        ui.ProfileName.TextColor3 = selected.Text
        ui.ProfileGame.TextColor3 = selected.Muted

        ui.Search.BackgroundColor3 = selected.Item
        ui.Search.TextColor3 = selected.Text
        ui.Search.PlaceholderColor3 = selected.Muted
        ui.Close.BackgroundColor3 = selected.Item
        ui.Close.TextColor3 = selected.Accent

        ui.Toggle.BackgroundColor3 = selected.Background
        ui.Toggle.TextColor3 = selected.Accent
        ui.ToggleStroke.Color = selected.Accent

        ui.Title.TextColor3 = selected.Text
        ui.TitleAccent.TextColor3 = selected.Accent
        ui.SubTitle.TextColor3 = selected.Muted
        ui.PageTitle.TextColor3 = selected.Text
        ui.Status.TextColor3 = selected.Accent

        Theme.RefreshNav(ui, selected)
    end

    local Tabs = {
        Order = {
            "Chính",
            "Setting Farm",
            "Auto Farm",
            "Nhiệm Vụ",
            "Sự kiện Biển",
            "Thuyền",
            "ESP",
            "Di chuyển",
            "Trái cây",
            "Vũ khí",
            "Vật phẩm",
            "Raid",
            "Boss",
            "Đua tộc",
            "Draco",
            "Sự kiện",
            "Máy chủ",
            "Cài đặt",
            "Khác",
        },
        Data = {
            ["Chính"] = {
                "AutoLoad",
                "Game",
                "Version",
                "Auto Click",
                "Remove Notifications",
                "Noti Profile",
                "White Screen",
            },
            ["Setting Farm"] = {
                "AimbotGun",
                "AimbotSkill",
                "AllowAttackPlayers",
                "AttackM1Fruits",
                "AutoKillAura",
                "AutoKillMonster",
                "DamageAura",
                "DoubleAttack",
                "KillAura",
                "MobAura",
                "BringMob",
                "AttackRange",
                "AimbotFOV",
                "Auto Aimbot Gun",
                "Auto Aimbot",
                "Aim Soru Body",
                "Auto Slap Battle",
                "Auto TTK",
                "Kill Mob",
                "Kill Aura Only Raid And Volcano",
                "Kill Aura With DragonStorm",
                "Double Damage (Blox Fruit)",
                "Use Skills + M1",
                "Auto Dodge Skill Mobs",
                "Auto Dodge Skill Terrorshark",
                "Just Use Skill when Player Active Ken",
                "Time Delay Kill",
                "Aura Farm",
            },
            ["Auto Farm"] = {
                "AutoFarmLevel",
                "AutoFarmBoss",
                "AutoFarmCakePrince",
                "AutoFarmChest",
                "AutoFarmDarkbeard",
                "AutoFarmDungeon",
                "AutoFarmMaterials",
                "AutoFarmMasteryFruit",
                "AutoFarmMasteryGun",
                "AutoFarmTyrant",
                "Auto Farm Mastery 600 Melees",
                "Farm Observation",
                "Farm Observation Hop Delay",
                "Farm Observation [ Hop Server ]",
                "Farm Health Percent",
                "% Health Player",
                "Protect Height",
                "Tween Safe if have Items",
            },
            ["Nhiệm Vụ"] = {
                "AutoBartiloQuest",
                "AutoCitizenQuest",
                "AutoDojoQuest",
                "AutoDressrosaQuest",
                "AutoSaber",
                "AutoZouQuest",
                "AutoEliteHunter",
                "Auto Quest [Katakuri/Bone/Tyrant]",
                "Auto Secret Quest",
                "Auto Quest Dragon Hunter",
                "Auto Finish Train Quest",
                "Auto Tushita",
            },
            ["Sự kiện Biển"] = {
                "AutoKillLeviathan",
                "AutoFindMirageIsland",
                "AutoFindKitsuneIsland",
                "AutoDeliverLeviathanHeart",
                "AutoOpenLeviathanGate",
                "EscapeRoughSea",
                "EscapeSeaBeast",
                "Auto Fire Shoot Heart Leviathan",
                "Use DragonStorm Leviathan",
                "Use Click M1 Skull Guitar Leviathan",
                "Use Click M1 Fruit Leviathan",
                "Multi Find Leviathan",
                "Auto Find Leviathan",
                "Auto Start Leviathan",
                "Use Dragonstorm For Sea Event",
                "Use Click M1 Skull Guitar For Sea Event",
                "Use Click M1 Fruit For Sea Event",
                "Auto Sea Event",
                "Auto Change Dragonstorm When Kill Boat",
                "Auto Spawn Kitsune Island",
            },
            ["Thuyền"] = {
                "FlyBoat",
                "AutoRepairBoat",
                "Value Speed Fly Boat",
                "FastTweenBoat Speed",
                "Speed Boat Auto Drive",
                "Auto Buy Boat Beast Hunter",
                "Tween Boat To Frozen Dimension",
            },
            ["ESP"] = {
                "ESP_Berry",
                "ESP_CursedSeed",
                "ESP_DevilFruit",
                "ESP_Gear",
                "ESP_Island",
                "ESP_Players",
            },
            ["Di chuyển"] = {
                "Fly",
                "InfGeppo",
                "InfSoru",
                "AllowFastTeleport",
                "AutoTweenSpeed",
                "MasteryFlyUp",
                "Fly Height",
                "Change WalkSpeed",
                "Input WalkSpeed",
                "Change JumpPower",
                "Will Back When over 10km",
                "Distance Teleport Y",
                "Use Portal Teleport",
                "Use Home Teleport",
                "Dịch chuyển đến đảo",
                "Ảo ảnh dịch chuyển",
            },
            ["Trái cây"] = {
                "AutoAwakeFruit",
                "AutoFindFruit",
                "AutoRandomFruit",
                "AutoSnipeFruit",
                "AutoStoreFruit",
                "AutoUnstoreFruit",
                "Random Devil Fruit",
                "Teleport To Fruit",
                "Instant Collect Fruit (RISK)",
                "Drop Fruit When Inv Full",
            },
            ["Vũ khí"] = {
                "AutoGodhuman",
                "AutoSuperhuman",
                "AutoDragonTalon",
                "AutoElectricClaw",
                "AutoDeathStep",
                "AutoSharkmanKarate",
                "AutoRainbowHaki",
                "AutoUseBuso",
                "AutoUseKen",
                "Auto Get Rainbow Haki",
                "Auto Touch Pad Haki",
                "Auto Upgrade Gun Inventory",
                "Auto Upgrade Sword Inventory",
                "Select Skills Gun X",
                "Select Skills Gun Z",
                "Select Skills Sword X",
                "Select Skills Sword Z",
                "Auto Dark Blade V3",
                "Auto Yoru Mini",
            },
            ["Vật phẩm"] = {
                "AutoCollectBone",
                "AutoFarmBerry",
                "Auto Collect Berry",
                "AutoCraftPotions",
                "AutoCraftRings",
                "Auto Craft Rod",
                "Ignore Craft Volcanic Magnet",
                "Ignore Craft Volcanic Magnet Draco",
                "Start Craft Haki Skin",
                "AutoFishing",
                "AutoSellFish",
                "Auto Sell Fishing",
                "No Fishing Animations",
                "Auto Tween To Event Fishing Spot",
                "Auto Factory",
                "Account Buy Chip",
                "Auto Buy Spy",
                "Auto Destroy IDK",
                "Auto Pull Lever",
            },
            ["Raid"] = {
                "AutoCastleRaid",
                "AutoStartRaid",
                "AutoJoinDungeon",
                "AutoReconnectDungeon",
                "PartyDungeonEnabled",
                "Auto Raid",
                "Auto Multi Raid",
                "Min Player Join Dungeon",
                "Instant Kill Boss Dungeon (RISK)",
            },
            ["Boss"] = {
                "AutoAwakenedBosses",
                "AwakenedBossHop",
                "AutoRipIndra",
                "AutoFarmSoulReaper",
                "Kill All Boss",
                "Attack Dough King",
                "Summon Dough King",
                "Farm Katakuri",
                "Attack Soul Reaper",
                "Ignore Summon and Attack Tyrant of the sky",
            },
            ["Đua tộc"] = {
                "AutoCyborgRace",
                "AutoGhoulRace",
                "AutoRaceV2",
                "AutoRaceV3",
                "AutoTurnOnRaceV4",
                "AutoSelectBuff",
                "Auto Get Cyborg",
                "Auto Get Ghoul",
                "Auto Get Cyborg Hop Collect Chest",
                "Auto Turn On V3",
                "Auto Turn On V3 Near Door",
                "Select Gear V4",
                "Auto New World",
                "Auto Third World",
            },
            ["Draco"] = {
                "AutoChooseGear",
                "AutoFinishDracoTrial",
                "AutoTrainDracoQuest",
                "AutoTrainDracoV2V3",
                "Auto Finish Train Draco Quest",
                "Auto Trial Draco",
                "Fully Trial Draco",
                "Auto Trial",
                "Kill players When complete Trial",
                "Auto Buy Gear Draco",
            },
            ["Sự kiện"] = {
                "AutoFullyPrehistoric",
                "AutoRelicEvent",
                "Auto Summon Soul Ember",
                "Auto Trade Azure Ember",
                "Values Azure Ember",
                "Webhook Find Prehistoric Island",
                "Collect Chest When Server Spawn God's Chalice or Fist of Darkness",
            },
            ["Máy chủ"] = {
                "HopFindFruit",
                "HopFarmBerry",
                "HopFarmChest",
                "JobId",
                "Hop Server Region",
                "Time Hop Server",
                "Hop Server Kitsune Island",
                "Hop Server Elite Hunter",
                "Hop Find Katakuri",
                "Hop Find Dough King",
                "Hop Sever Raid",
                "Auto Chest Hop",
                "Value Collect Chest to Hop",
            },
            ["Cài đặt"] = {
                "AutoStats",
                "StatPriority",
                "FullBright",
                "FPSBoost",
                "InterfaceTheme",
                "MaruLanguage",
                "MenuKeybind",
                "TeleportDestination",
            },
            ["Khác"] = {
                "AutoCDK",
                "AutoTradeSpy",
                "AutoResetCharacter",
                "No Frog",
            },
        },
        Defaults = {
            ["AutoLoad"] = false,
            ["Game"] = Config.Game,
            ["Version"] = Config.Version,
            ["Auto Click"] = true,
            ["Remove Notifications"] = false,
            ["Noti Profile"] = false,
            ["White Screen"] = false,
            ["AimbotGun"] = false,
            ["AimbotSkill"] = false,
            ["AllowAttackPlayers"] = false,
            ["AttackM1Fruits"] = false,
            ["AutoKillAura"] = false,
            ["AutoKillMonster"] = false,
            ["DamageAura"] = false,
            ["DoubleAttack"] = false,
            ["KillAura"] = false,
            ["MobAura"] = false,
            ["BringMob"] = false,
            ["AttackRange"] = 35,
            ["AimbotFOV"] = 120,
            ["Auto Aimbot Gun"] = false,
            ["Auto Aimbot"] = false,
            ["Aim Soru Body"] = false,
            ["Auto Slap Battle"] = false,
            ["Auto TTK"] = false,
            ["Kill Mob"] = false,
            ["Kill Aura Only Raid And Volcano"] = false,
            ["Kill Aura With DragonStorm"] = false,
            ["Double Damage (Blox Fruit)"] = false,
            ["Use Skills + M1"] = false,
            ["Auto Dodge Skill Mobs"] = false,
            ["Auto Dodge Skill Terrorshark"] = false,
            ["Just Use Skill when Player Active Ken"] = false,
            ["Time Delay Kill"] = 5,
            ["Aura Farm"] = false,
            ["AutoFarmLevel"] = false,
            ["AutoFarmBoss"] = false,
            ["AutoFarmCakePrince"] = false,
            ["AutoFarmChest"] = false,
            ["AutoFarmDarkbeard"] = false,
            ["AutoFarmDungeon"] = false,
            ["AutoFarmMaterials"] = false,
            ["AutoFarmMasteryFruit"] = false,
            ["AutoFarmMasteryGun"] = false,
            ["AutoFarmTyrant"] = false,
            ["Auto Farm Mastery 600 Melees"] = false,
            ["Farm Observation"] = false,
            ["Farm Observation Hop Delay"] = 3,
            ["Farm Observation [ Hop Server ]"] = false,
            ["Farm Health Percent"] = 25,
            ["% Health Player"] = 40,
            ["Protect Height"] = 200,
            ["Tween Safe if have Items"] = false,
            ["AutoBartiloQuest"] = false,
            ["AutoCitizenQuest"] = false,
            ["AutoDojoQuest"] = false,
            ["AutoDressrosaQuest"] = false,
            ["AutoSaber"] = false,
            ["AutoZouQuest"] = false,
            ["AutoEliteHunter"] = false,
            ["Auto Quest [Katakuri/Bone/Tyrant]"] = false,
            ["Auto Secret Quest"] = false,
            ["Auto Quest Dragon Hunter"] = false,
            ["Auto Finish Train Quest"] = false,
            ["Auto Tushita"] = false,
            ["AutoKillLeviathan"] = false,
            ["AutoFindMirageIsland"] = false,
            ["AutoFindKitsuneIsland"] = false,
            ["AutoDeliverLeviathanHeart"] = false,
            ["AutoOpenLeviathanGate"] = false,
            ["EscapeRoughSea"] = false,
            ["EscapeSeaBeast"] = false,
            ["Auto Fire Shoot Heart Leviathan"] = false,
            ["Use DragonStorm Leviathan"] = false,
            ["Use Click M1 Skull Guitar Leviathan"] = false,
            ["Use Click M1 Fruit Leviathan"] = false,
            ["Multi Find Leviathan"] = false,
            ["Auto Find Leviathan"] = false,
            ["Auto Start Leviathan"] = false,
            ["Use Dragonstorm For Sea Event"] = false,
            ["Use Click M1 Skull Guitar For Sea Event"] = false,
            ["Use Click M1 Fruit For Sea Event"] = false,
            ["Auto Sea Event"] = false,
            ["Auto Change Dragonstorm When Kill Boat"] = false,
            ["Auto Spawn Kitsune Island"] = false,
            ["FlyBoat"] = false,
            ["AutoRepairBoat"] = false,
            ["Value Speed Fly Boat"] = 250,
            ["FastTweenBoat Speed"] = 330,
            ["Speed Boat Auto Drive"] = 300,
            ["Auto Buy Boat Beast Hunter"] = false,
            ["Tween Boat To Frozen Dimension"] = false,
            ["ESP_Berry"] = false,
            ["ESP_CursedSeed"] = false,
            ["ESP_DevilFruit"] = false,
            ["ESP_Gear"] = false,
            ["ESP_Island"] = false,
            ["ESP_Players"] = false,
            ["Fly"] = false,
            ["InfGeppo"] = false,
            ["InfSoru"] = false,
            ["AllowFastTeleport"] = false,
            ["AutoTweenSpeed"] = false,
            ["MasteryFlyUp"] = false,
            ["Fly Height"] = 100,
            ["Change WalkSpeed"] = false,
            ["Input WalkSpeed"] = 200,
            ["Change JumpPower"] = false,
            ["Will Back When over 10km"] = false,
            ["Distance Teleport Y"] = 800,
            ["Use Portal Teleport"] = false,
            ["Use Home Teleport"] = false,
            ["Dịch chuyển đến đảo"] = false,
            ["Ảo ảnh dịch chuyển"] = false,
            ["AutoAwakeFruit"] = false,
            ["AutoFindFruit"] = false,
            ["AutoRandomFruit"] = false,
            ["AutoSnipeFruit"] = false,
            ["AutoStoreFruit"] = false,
            ["AutoUnstoreFruit"] = false,
            ["Random Devil Fruit"] = false,
            ["Teleport To Fruit"] = false,
            ["Instant Collect Fruit (RISK)"] = false,
            ["Drop Fruit When Inv Full"] = false,
            ["AutoGodhuman"] = false,
            ["AutoSuperhuman"] = false,
            ["AutoDragonTalon"] = false,
            ["AutoElectricClaw"] = false,
            ["AutoDeathStep"] = false,
            ["AutoSharkmanKarate"] = false,
            ["AutoRainbowHaki"] = false,
            ["AutoUseBuso"] = false,
            ["AutoUseKen"] = false,
            ["Auto Get Rainbow Haki"] = false,
            ["Auto Touch Pad Haki"] = false,
            ["Auto Upgrade Gun Inventory"] = false,
            ["Auto Upgrade Sword Inventory"] = false,
            ["Select Skills Gun X"] = true,
            ["Select Skills Gun Z"] = true,
            ["Select Skills Sword X"] = true,
            ["Select Skills Sword Z"] = true,
            ["Auto Dark Blade V3"] = false,
            ["Auto Yoru Mini"] = false,
            ["AutoCollectBone"] = false,
            ["AutoFarmBerry"] = false,
            ["Auto Collect Berry"] = false,
            ["AutoCraftPotions"] = false,
            ["AutoCraftRings"] = false,
            ["Auto Craft Rod"] = false,
            ["Ignore Craft Volcanic Magnet"] = false,
            ["Ignore Craft Volcanic Magnet Draco"] = false,
            ["Start Craft Haki Skin"] = false,
            ["AutoFishing"] = false,
            ["AutoSellFish"] = false,
            ["Auto Sell Fishing"] = false,
            ["No Fishing Animations"] = false,
            ["Auto Tween To Event Fishing Spot"] = false,
            ["Auto Factory"] = false,
            ["Account Buy Chip"] = false,
            ["Auto Buy Spy"] = false,
            ["Auto Destroy IDK"] = false,
            ["Auto Pull Lever"] = false,
            ["AutoCastleRaid"] = false,
            ["AutoStartRaid"] = false,
            ["AutoJoinDungeon"] = false,
            ["AutoReconnectDungeon"] = false,
            ["PartyDungeonEnabled"] = false,
            ["Auto Raid"] = false,
            ["Auto Multi Raid"] = false,
            ["Min Player Join Dungeon"] = 2,
            ["Instant Kill Boss Dungeon (RISK)"] = false,
            ["AutoAwakenedBosses"] = false,
            ["AwakenedBossHop"] = false,
            ["AutoRipIndra"] = false,
            ["AutoFarmSoulReaper"] = false,
            ["Kill All Boss"] = false,
            ["Attack Dough King"] = false,
            ["Summon Dough King"] = false,
            ["Farm Katakuri"] = false,
            ["Attack Soul Reaper"] = false,
            ["Ignore Summon and Attack Tyrant of the sky"] = false,
            ["AutoCyborgRace"] = false,
            ["AutoGhoulRace"] = false,
            ["AutoRaceV2"] = false,
            ["AutoRaceV3"] = false,
            ["AutoTurnOnRaceV4"] = false,
            ["AutoSelectBuff"] = false,
            ["Auto Get Cyborg"] = false,
            ["Auto Get Ghoul"] = false,
            ["Auto Get Cyborg Hop Collect Chest"] = false,
            ["Auto Turn On V3"] = false,
            ["Auto Turn On V3 Near Door"] = false,
            ["Select Gear V4"] = "Omega",
            ["Auto New World"] = false,
            ["Auto Third World"] = false,
            ["AutoChooseGear"] = false,
            ["AutoFinishDracoTrial"] = false,
            ["AutoTrainDracoQuest"] = false,
            ["AutoTrainDracoV2V3"] = false,
            ["Auto Finish Train Draco Quest"] = false,
            ["Auto Trial Draco"] = false,
            ["Fully Trial Draco"] = false,
            ["Auto Trial"] = false,
            ["Kill players When complete Trial"] = false,
            ["Auto Buy Gear Draco"] = false,
            ["AutoFullyPrehistoric"] = false,
            ["AutoRelicEvent"] = false,
            ["Auto Summon Soul Ember"] = false,
            ["Auto Trade Azure Ember"] = false,
            ["Values Azure Ember"] = 10,
            ["Webhook Find Prehistoric Island"] = false,
            ["Collect Chest When Server Spawn God's Chalice or Fist of Darkness"] = false,
            ["HopFindFruit"] = false,
            ["HopFarmBerry"] = false,
            ["HopFarmChest"] = false,
            ["JobId"] = "",
            ["Hop Server Region"] = "Any",
            ["Time Hop Server"] = 10,
            ["Hop Server Kitsune Island"] = false,
            ["Hop Server Elite Hunter"] = false,
            ["Hop Find Katakuri"] = false,
            ["Hop Find Dough King"] = false,
            ["Hop Sever Raid"] = false,
            ["Auto Chest Hop"] = false,
            ["Value Collect Chest to Hop"] = 20,
            ["AutoStats"] = false,
            ["StatPriority"] = "Melee",
            ["FullBright"] = false,
            ["FPSBoost"] = false,
            ["InterfaceTheme"] = Theme.Current,
            ["MaruLanguage"] = "English",
            ["MenuKeybind"] = "LeftControl",
            ["TeleportDestination"] = "Marine Island",
            ["AutoCDK"] = false,
            ["AutoTradeSpy"] = false,
            ["AutoResetCharacter"] = false,
            ["No Frog"] = false,
        }
    }


    local Defaults = {}
    local BooleanFeatures = {}
    local StringFeatures = {
        JobId = "",
        InterfaceTheme = "Maru Blue",
        MaruLanguage = "English",
        MenuKeybind = "LeftControl",
        StatPriority = "Melee",
        TeleportDestination = "Marine Island"
    }

    local NumericFeatures = {
        AttackRange = 35,
        AimbotFOV = 120
    }

    for _, tab in pairs(Tabs.Data) do
        for _, name in ipairs(tab) do
            if StringFeatures[name] == nil and NumericFeatures[name] == nil then
                BooleanFeatures[name] = true
            end
        end
    end

    for name in pairs(BooleanFeatures) do
        Defaults[name] = false
    end

    for name, value in pairs(StringFeatures) do
        Defaults[name] = value
    end

    for name, value in pairs(NumericFeatures) do
        Defaults[name] = value
    end

    Defaults.Game = Config.Game
    Defaults.Version = Config.Version

    local Settings = {}
    for name, value in pairs(Defaults) do
        Settings[name] = value
    end

    local SaveClient = {}

    function SaveClient.Save(settings)
        local remote = ReplicatedStorage:FindFirstChild("MaruSaveEvent")

        if remote then
            if remote:IsA("RemoteFunction") then
                pcall(function()
                    remote:InvokeServer("Save", settings)
                end)
            elseif remote:IsA("RemoteEvent") then
                pcall(function()
                    remote:FireServer("Save", settings)
                end)
            end
        end

        if writefile then
            pcall(function()
                writefile(LocalConfigFile, HttpService:JSONEncode(settings))
            end)
        end
    end

    function SaveClient.Load()
        local remote = ReplicatedStorage:FindFirstChild("MaruSaveEvent")

        if remote and remote:IsA("RemoteFunction") then
            local ok, result = pcall(function()
                return remote:InvokeServer("Load")
            end)

            if ok and type(result) == "table" then
                return result
            end
        end

        if readfile and isfile and isfile(LocalConfigFile) then
            local ok, result = pcall(function()
                local raw = readfile(LocalConfigFile)

                if type(raw) ~= "string" or #raw == 0 then
                    return {}
                end

                local decoded

                pcall(function()
                    decoded = HttpService:JSONDecode(raw)
                end)

                return type(decoded) == "table" and decoded or {}
            end)

            if ok and type(result) == "table" then
                return result
            end
        end

        return {}
    end

    local SavedSettings = SaveClient.Load()

    if SavedSettings.AutoLoad == true then
        for name, value in pairs(SavedSettings) do
            if Settings[name] ~= nil then
                if typeof(Settings[name]) == typeof(value) then
                    Settings[name] = value
                end
            end
        end
    end

    local function MakeFrame(name, parent, position, size, color)
        local frame = Instance.new("Frame")
        frame.Name = name
        frame.Position = position
        frame.Size = size
        frame.BackgroundColor3 = color
        frame.BorderSizePixel = 0
        frame.Parent = parent
        return frame
    end

    local function MakeCorner(parent, radius)
        Instance.new("UICorner", parent).CornerRadius = UDim.new(0, radius)
    end

    local function MakeLabel(name, parent, text, position, size, textSize, font, color, alignment)
        local label = Instance.new("TextLabel")
        label.Name = name
        label.Text = text
        label.Position = position
        label.Size = size
        label.BackgroundTransparency = 1
        label.TextSize = textSize
        label.Font = font
        label.TextColor3 = color
        label.TextXAlignment = alignment
        label.TextTruncate = Enum.TextTruncate.AtEnd
        label.Parent = parent
        return label
    end

    local Interface = {}

    function Interface.Create(config, parent)
        local palette = Theme:Get(Theme.Current)

        -- IgnoreGuiInset = false keeps the window below Roblox's top bar
        local gui = Instance.new("ScreenGui")
        gui.Name = "MaruHub"
        gui.ResetOnSpawn = false
        gui.IgnoreGuiInset = false
        gui.DisplayOrder = 100
        gui.Parent = parent

        local camera = Workspace.CurrentCamera
        local viewport = camera and camera.ViewportSize or Vector2.new(1280, 800)
        local width = math.min(config.Window.Width, viewport.X - 20)
        local height = math.min(config.Window.Height, viewport.Y - 80)

        local pad = 8
        local sidebarWidth = 136
        local contentX = pad + sidebarWidth + pad
        local contentWidth = width - contentX - pad
        local headerHeight = 34
        local colGap = 6
        local colWidth = math.floor((contentWidth - colGap) / 2)
        local colY = pad + headerHeight + 6
        local colHeight = height - colY - 30
        local rightX = contentX + colWidth + colGap

        local main = MakeFrame("Main", gui, UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(width, height), palette.Background)
        main.AnchorPoint = Vector2.new(0.5, 0.5)
        MakeCorner(main, 14)

        local mainStroke = Instance.new("UIStroke")
        mainStroke.Color = palette.Accent
        mainStroke.Thickness = 2
        mainStroke.Parent = main

        local strokeGradient = Instance.new("UIGradient")
        strokeGradient.Color = ColorSequence.new(palette.Accent, Shade(palette.Accent, 0.45))
        strokeGradient.Parent = mainStroke

        -- Sidebar: logo, tab list, profile card
        local sidebar = MakeFrame("Sidebar", main, UDim2.fromOffset(pad, pad), UDim2.fromOffset(sidebarWidth, height - pad * 2), palette.Panel)
        MakeCorner(sidebar, 10)

        local title = MakeLabel("Title", sidebar, "MARU", UDim2.fromOffset(12, 10), UDim2.fromOffset(60, 22), 17, Enum.Font.GothamBlack, palette.Text, Enum.TextXAlignment.Left)
        local titleAccent = MakeLabel("TitleAccent", sidebar, "HUB", UDim2.fromOffset(70, 10), UDim2.fromOffset(60, 22), 17, Enum.Font.GothamBlack, palette.Accent, Enum.TextXAlignment.Left)
        local subTitle = MakeLabel("SubTitle", sidebar, config.Game .. " v" .. config.Version, UDim2.fromOffset(12, 32), UDim2.new(1, -20, 0, 14), 10, Enum.Font.Gotham, palette.Muted, Enum.TextXAlignment.Left)

        local tabScroll = Instance.new("ScrollingFrame")
        tabScroll.Name = "TabScroll"
        tabScroll.Position = UDim2.fromOffset(5, 54)
        tabScroll.Size = UDim2.new(1, -10, 1, -120)
        tabScroll.BackgroundTransparency = 1
        tabScroll.BorderSizePixel = 0
        tabScroll.ScrollBarThickness = 3
        tabScroll.ScrollBarImageColor3 = palette.Accent
        tabScroll.CanvasSize = UDim2.new()
        tabScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
        tabScroll.Parent = sidebar

        local tabLayout = Instance.new("UIListLayout")
        tabLayout.Padding = UDim.new(0, 3)
        tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
        tabLayout.Parent = tabScroll

        local profile = MakeFrame("Profile", sidebar, UDim2.new(0, 6, 1, -58), UDim2.new(1, -12, 0, 50), palette.Item)
        MakeCorner(profile, 10)

        local avatar = Instance.new("ImageLabel")
        avatar.Name = "Avatar"
        avatar.Position = UDim2.fromOffset(7, 7)
        avatar.Size = UDim2.fromOffset(36, 36)
        avatar.BackgroundColor3 = palette.Background
        avatar.BorderSizePixel = 0
        avatar.Image = "rbxthumb://type=AvatarHeadShot&id=" .. Player.UserId .. "&w=150&h=150"
        avatar.Parent = profile
        Instance.new("UICorner", avatar).CornerRadius = UDim.new(1, 0)

        local profileName = MakeLabel("ProfileName", profile, Player.Name, UDim2.fromOffset(48, 9), UDim2.new(1, -54, 0, 16), 11, Enum.Font.GothamBold, palette.Text, Enum.TextXAlignment.Left)
        local profileGame = MakeLabel("ProfileGame", profile, config.Game, UDim2.fromOffset(48, 26), UDim2.new(1, -54, 0, 14), 9, Enum.Font.Gotham, palette.Muted, Enum.TextXAlignment.Left)

        -- Header: page title, search, close
        local header = MakeFrame("Header", main, UDim2.fromOffset(contentX, pad), UDim2.fromOffset(contentWidth, headerHeight), palette.Panel)
        MakeCorner(header, 10)

        local pageTitle = MakeLabel("PageTitle", header, "", UDim2.fromOffset(12, 0), UDim2.new(1, -160, 1, 0), 13, Enum.Font.GothamBold, palette.Text, Enum.TextXAlignment.Left)

        local search = Instance.new("TextBox")
        search.Name = "Search"
        search.Position = UDim2.new(1, -150, 0.5, -12)
        search.Size = UDim2.fromOffset(108, 24)
        search.BackgroundColor3 = palette.Item
        search.BorderSizePixel = 0
        search.PlaceholderText = "Search features..."
        search.PlaceholderColor3 = palette.Muted
        search.Text = ""
        search.TextColor3 = palette.Text
        search.TextSize = 11
        search.Font = Enum.Font.Gotham
        search.ClearTextOnFocus = false
        search.Parent = header
        MakeCorner(search, 7)

        local close = Instance.new("TextButton")
        close.Name = "Close"
        close.Position = UDim2.new(1, -34, 0.5, -12)
        close.Size = UDim2.fromOffset(28, 24)
        close.BackgroundColor3 = palette.Item
        close.BorderSizePixel = 0
        close.AutoButtonColor = false
        close.Text = "X"
        close.TextColor3 = palette.Accent
        close.TextSize = 12
        close.Font = Enum.Font.GothamBold
        close.Parent = header
        MakeCorner(close, 7)

        -- Two feature columns
        local function MakeColumn(name, x)
            local column = Instance.new("ScrollingFrame")
            column.Name = name
            column.Position = UDim2.fromOffset(x, colY)
            column.Size = UDim2.fromOffset(colWidth, colHeight)
            column.BackgroundColor3 = palette.Panel
            column.BorderSizePixel = 0
            column.ScrollBarThickness = 3
            column.ScrollBarImageColor3 = palette.Accent
            column.CanvasSize = UDim2.new()
            column.AutomaticCanvasSize = Enum.AutomaticSize.Y
            column.Parent = main
            MakeCorner(column, 10)

            local padding = Instance.new("UIPadding")
            padding.PaddingTop = UDim.new(0, 6)
            padding.PaddingBottom = UDim.new(0, 6)
            padding.PaddingLeft = UDim.new(0, 6)
            padding.PaddingRight = UDim.new(0, 6)
            padding.Parent = column

            local layout = Instance.new("UIListLayout")
            layout.Padding = UDim.new(0, 5)
            layout.SortOrder = Enum.SortOrder.LayoutOrder
            layout.Parent = column

            return column
        end

        local content = MakeColumn("Content", contentX)
        local contentRight = MakeColumn("ContentRight", rightX)

        local status = MakeLabel("Status", main, "MARU HUB READY", UDim2.fromOffset(contentX, height - 26), UDim2.fromOffset(contentWidth, 18), 10, Enum.Font.Gotham, palette.Accent, Enum.TextXAlignment.Left)

        -- Floating logo button: opens/closes the menu. It sits outside the window
        -- so it stays visible when the menu is closed. Shown after loading.
        local toggle = Instance.new("TextButton")
        toggle.Name = "MenuToggle"
        toggle.Position = UDim2.fromOffset(8, 8)
        toggle.Size = UDim2.fromOffset(42, 42)
        toggle.BackgroundColor3 = palette.Background
        toggle.BorderSizePixel = 0
        toggle.AutoButtonColor = false
        toggle.Text = ""
        toggle.Visible = false
        toggle.Parent = gui
        Instance.new("UICorner", toggle).CornerRadius = UDim.new(1, 0)

        local toggleImage = Instance.new("ImageLabel")
        toggleImage.Name = "Logo"
        toggleImage.Position = UDim2.fromOffset(3, 3)
        toggleImage.Size = UDim2.new(1, -6, 1, -6)
        toggleImage.BackgroundTransparency = 1
        toggleImage.Image = Config.Logo
        toggleImage.ScaleType = Enum.ScaleType.Fit
        toggleImage.Parent = toggle
        Instance.new("UICorner", toggleImage).CornerRadius = UDim.new(1, 0)

        local toggleStroke = Instance.new("UIStroke")
        toggleStroke.Color = palette.Accent
        toggleStroke.Thickness = 2
        toggleStroke.Parent = toggle

        return {
            Gui = gui,
            Main = main,
            MainStroke = mainStroke,
            StrokeGradient = strokeGradient,
            Sidebar = sidebar,
            Title = title,
            TitleAccent = titleAccent,
            SubTitle = subTitle,
            TabScroll = tabScroll,
            Profile = profile,
            Avatar = avatar,
            ProfileName = profileName,
            ProfileGame = profileGame,
            Header = header,
            PageTitle = pageTitle,
            Search = search,
            Close = close,
            Content = content,
            ContentRight = contentRight,
            Status = status,
            Toggle = toggle,
            ToggleStroke = toggleStroke,
            TabButtons = {},
            ActiveTab = nil,
            Rows = {}
        }
    end

    -- Loading card shown for a fixed time before the menu appears
    function Interface.CreateLoading(parent)
        local palette = Theme:Get(Theme.Current)

        local gui = Instance.new("ScreenGui")
        gui.Name = "MaruLoading"
        gui.ResetOnSpawn = false
        gui.IgnoreGuiInset = false
        gui.DisplayOrder = 300
        gui.Parent = parent

        local card = MakeFrame("Card", gui, UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(300, 110), palette.Background)
        card.AnchorPoint = Vector2.new(0.5, 0.5)
        MakeCorner(card, 14)

        local stroke = Instance.new("UIStroke")
        stroke.Color = palette.Accent
        stroke.Thickness = 2
        stroke.Parent = card

        local loadingLogo = Instance.new("ImageLabel")
        loadingLogo.Name = "Logo"
        loadingLogo.Position = UDim2.fromOffset(14, 10)
        loadingLogo.Size = UDim2.fromOffset(32, 32)
        loadingLogo.BackgroundTransparency = 1
        loadingLogo.Image = Config.Logo
        loadingLogo.ScaleType = Enum.ScaleType.Fit
        loadingLogo.Parent = card
        Instance.new("UICorner", loadingLogo).CornerRadius = UDim.new(1, 0)

        MakeLabel("Title", card, "halowin", UDim2.fromOffset(54, 12), UDim2.fromOffset(160, 26), 18, Enum.Font.GothamBlack, palette.Text, Enum.TextXAlignment.Left)
        local percent = MakeLabel("Percent", card, "0%", UDim2.new(1, -100, 0, 12), UDim2.fromOffset(84, 26), 16, Enum.Font.GothamBlack, palette.Accent, Enum.TextXAlignment.Right)

        local barBack = MakeFrame("BarBack", card, UDim2.fromOffset(16, 56), UDim2.new(1, -32, 0, 10), palette.Item)
        MakeCorner(barBack, 5)

        local fill = MakeFrame("Fill", barBack, UDim2.fromScale(0, 0), UDim2.fromScale(0, 1), palette.Accent)
        MakeCorner(fill, 5)

        MakeLabel("Hint", card, "Loading...", UDim2.fromOffset(16, 76), UDim2.new(1, -32, 0, 16), 10, Enum.Font.Gotham, palette.Muted, Enum.TextXAlignment.Left)

        return { Gui = gui, Fill = fill, Percent = percent }
    end

    return {
        Config = Config,
        Theme = Theme,
        Tabs = Tabs,
        SaveClient = SaveClient,
        Interface = Interface
    }
end)()
local Config = Core.Config
local Theme = Core.Theme
local Tabs = Core.Tabs
local SaveClient = Core.SaveClient
local Interface = Core.Interface

local Controls = (function()
    local TweenService = game:GetService("TweenService")

    local Controls = {}

    Controls.Palette = {
        Background = Color3.fromRGB(12, 10, 14),
        Item = Color3.fromRGB(38, 25, 25),
        Accent = Color3.fromRGB(255, 122, 26),
        Off = Color3.fromRGB(12, 10, 14),
        Text = Color3.fromRGB(255, 245, 235),
        Muted = Color3.fromRGB(196, 150, 118)
    }

    function Controls.PrettyName(name)
        local result = string.gsub(name, "_", " ")
        result = string.gsub(result, "(%l)(%u)", "%1 %2")
        return result
    end

    local function MakeRow(parent, name)
        local palette = Controls.Palette

        local row = Instance.new("Frame")
        row.Name = name
        row.Size = UDim2.new(1, -12, 0, 36)
        row.BackgroundColor3 = palette.Item
        row.BorderSizePixel = 0
        row.Parent = parent

        Instance.new("UICorner", row).CornerRadius = UDim.new(0, 10)

        local stroke = Instance.new("UIStroke")
        stroke.Color = palette.Accent
        stroke.Thickness = 1
        stroke.Transparency = 0.75
        stroke.Parent = row

        return row
    end

    local function MakeRowLabel(row, text, size)
        local palette = Controls.Palette

        local label = Instance.new("TextLabel")
        label.Name = "Label"
        label.Position = UDim2.fromOffset(12, 0)
        label.Size = size
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = palette.Text
        label.TextSize = 12
        label.Font = Enum.Font.GothamMedium
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextTruncate = Enum.TextTruncate.AtEnd
        label.Parent = row

        return label
    end

    function Controls.CreateToggle(parent, name, value, callback)
        local palette = Controls.Palette
        local row = MakeRow(parent, name)

        MakeRowLabel(row, Controls.PrettyName(name), UDim2.new(1, -70, 1, 0))

        local track = Instance.new("Frame")
        track.Name = "Track"
        track.AnchorPoint = Vector2.new(1, 0.5)
        track.Position = UDim2.new(1, -10, 0.5, 0)
        track.Size = UDim2.fromOffset(36, 20)
        track.BorderSizePixel = 0
        track.Parent = row
        Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

        local knob = Instance.new("Frame")
        knob.Name = "Knob"
        knob.AnchorPoint = Vector2.new(0, 0.5)
        knob.Size = UDim2.fromOffset(14, 14)
        knob.BackgroundColor3 = Color3.new(1, 1, 1)
        knob.BorderSizePixel = 0
        knob.Parent = track
        Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

        -- Transparent button over the whole row, so the whole row is clickable
        local button = Instance.new("TextButton")
        button.Name = "Toggle"
        button.Size = UDim2.fromScale(1, 1)
        button.BackgroundTransparency = 1
        button.AutoButtonColor = false
        button.Text = ""
        button.Parent = row

        local function Render(animate)
            local trackColor = value and palette.Accent or palette.Off
            local knobPosition = value and UDim2.new(0, 19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)

            if animate then
                local info = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                TweenService:Create(track, info, { BackgroundColor3 = trackColor }):Play()
                TweenService:Create(knob, info, { Position = knobPosition }):Play()
            else
                track.BackgroundColor3 = trackColor
                knob.Position = knobPosition
            end
        end

        Render(false)

        button.MouseButton1Click:Connect(function()
            value = not value
            Render(true)
            callback(value, button)
        end)

        return row, button
    end

    function Controls.CreateInput(parent, name, value, callback)
        local palette = Controls.Palette
        local row = MakeRow(parent, name)

        MakeRowLabel(row, Controls.PrettyName(name), UDim2.new(0.55, 0, 1, 0))

        local input = Instance.new("TextBox")
        input.Name = "Input"
        input.AnchorPoint = Vector2.new(1, 0.5)
        input.Position = UDim2.new(1, -10, 0.5, 0)
        input.Size = UDim2.new(0.4, 0, 0, 24)
        input.BackgroundColor3 = palette.Background
        input.BorderSizePixel = 0
        input.TextColor3 = palette.Text
        input.Text = tostring(value or "")
        input.TextSize = 11
        input.Font = Enum.Font.Gotham
        input.ClearTextOnFocus = false
        input.Parent = row

        Instance.new("UICorner", input).CornerRadius = UDim.new(0, 6)

        local inputStroke = Instance.new("UIStroke")
        inputStroke.Color = palette.Accent
        inputStroke.Thickness = 1
        inputStroke.Transparency = 0.4
        inputStroke.Parent = input

        input.FocusLost:Connect(function()
            local newValue = input.Text
            local number = tonumber(newValue)

            if typeof(value) == "number" then
                if not number then
                    input.Text = tostring(value)
                    return
                end

                newValue = number
            end

            callback(newValue, input)
        end)

        return row, input
    end

    return Controls
end)()

local Search = (function()
    local Search = {}

    function Search.Filter(list, query)
        local results = {}
        query = string.lower(query or "")

        for _, name in ipairs(list) do
            if query == "" or string.find(string.lower(name), query, 1, true) then
                table.insert(results, name)
            end
        end

        return results
    end

    return Search
end)()

local Logic = (function()
    local Players = game:GetService("Players")
    local Workspace = game:GetService("Workspace")
    local PathfindingService = game:GetService("PathfindingService")

    local Player = Players.LocalPlayer

    local Logic = {}

    Logic.Range = {}

    function Logic.Range.Distance(target)
        local character = Player.Character
        local hrp = character and character:FindFirstChild("HumanoidRootPart")
        local root = target and target:FindFirstChild("HumanoidRootPart")

        if not hrp or not root then
            return math.huge
        end

        return (hrp.Position - root.Position).Magnitude
    end

    function Logic.Range.Within(target, maximumDistance)
        return Logic.Range.Distance(target) <= maximumDistance
    end

    Logic.Team = {}

    function Logic.Team.IsAlly(otherPlayer)
        if not otherPlayer then
            return false
        end

        local ownTeam = Player.Team
        local otherTeam = otherPlayer.Team

        if ownTeam and otherTeam and ownTeam == otherTeam then
            return true
        end

        return false
    end

    Logic.Health = {}

    function Logic.Health.Get(target)
        if not target then
            return 0, 0
        end

        local humanoid = target:FindFirstChildOfClass("Humanoid")

        if humanoid then
            return humanoid.Health, humanoid.MaxHealth
        end

        return 0, 0
    end

    function Logic.Health.Alive(target)
        local health = Logic.Health.Get(target)
        return health > 0
    end

    Logic.State = {}

    function Logic.State.CanAct()
        local character = Player.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local hrp = character and character:FindFirstChild("HumanoidRootPart")

        return character ~= nil
            and humanoid ~= nil
            and hrp ~= nil
            and humanoid.Health > 0
    end

    Logic.Cooldown = {}

    local Cooldowns = {}

    function Logic.Cooldown.CanUse(key, duration)
        local now = os.clock()
        local readyAt = Cooldowns[key] or 0

        if now < readyAt then
            return false
        end

        Cooldowns[key] = now + duration
        return true
    end

    function Logic.Cooldown.Clear(key)
        Cooldowns[key] = nil
    end

    Logic.AntiLoop = {}

    local AntiLoopTimes = {}

    function Logic.AntiLoop.CanRun(key, interval)
        local now = os.clock()
        local last = AntiLoopTimes[key] or 0

        if now - last < interval then
            return false
        end

        AntiLoopTimes[key] = now
        return true
    end

    Logic.Visibility = {}

    function Logic.Visibility.IsVisible(target)
        if not target then
            return false
        end

        local camera = Workspace.CurrentCamera
        local character = Player.Character
        local hrp = character and character:FindFirstChild("HumanoidRootPart")
        local root = target:FindFirstChild("HumanoidRootPart")

        if not camera or not hrp or not root then
            return false
        end

        local direction = root.Position - camera.CFrame.Position
        local result = Workspace:Raycast(camera.CFrame.Position, direction, {
            IgnoreWater = true
        })

        if not result then
            return true
        end

        local instance = result.Instance

        if instance == target then
            return true
        end

        if instance and instance:IsDescendantOf(target) then
            return true
        end

        return false
    end

    Logic.SafeZone = {}

    local SafeZoneKeywords = {
        "safe zone",
        "safezone",
        "marine hq",
        "bounty hunter",
        "restaurant",
        "rainbow hotel",
        "home"
    }

    function Logic.SafeZone.IsSafe()
        local character = Player.Character
        local hrp = character and character:FindFirstChild("HumanoidRootPart")

        if not hrp then
            return false
        end

        for _, item in ipairs(Workspace:GetDescendants()) do
            if item:IsA("Model") then
                local safeAttribute = item:GetAttribute("SafeZone")
                local lower = string.lower(item.Name or "")

                if safeAttribute == true then
                    local root = item:FindFirstChild("HumanoidRootPart") or item:FindFirstChildOfClass("BasePart")

                    if root and (root.Position - hrp.Position).Magnitude < 120 then
                        return true
                    end
                end

                for _, keyword in ipairs(SafeZoneKeywords) do
                    if string.find(lower, keyword, 1, true) then
                        local root = item:FindFirstChild("HumanoidRootPart") or item:FindFirstChildOfClass("BasePart")

                        if root and (root.Position - hrp.Position).Magnitude < 80 then
                            return true
                        end
                    end
                end
            end
        end

        return false
    end

    Logic.Target = {}

    local BossKeywords = {
        "bones",
        "katakuri",
        "tyrant",
        "dough king",
        "darkbeard",
        "rip indra",
        "kaido",
        "dorry",
        "bm",
        "araa",
        "yoru",
        "magma",
        "sand",
        "lightning",
        "rubber",
        "bubble",
        "quake",
        "spike",
        "flame",
        "ice",
        "dragon",
        "serpent",
        "kitsune",
        "sovereign",
        "reaper",
        "elite hunter",
        "cake prince",
        "boss"
    }

    local MerchantKeywords = {
        "shop",
        "dealer",
        "merchant",
        "blacksmith"
    }

    function Logic.Target.IsBoss(model)
        local lower = string.lower(model and model.Name or "")

        for _, keyword in ipairs(BossKeywords) do
            if string.find(lower, keyword, 1, true) then
                return true
            end
        end

        return false
    end

    function Logic.Target.IsMerchant(model)
        local lower = string.lower(model and model.Name or "")

        for _, keyword in ipairs(MerchantKeywords) do
            if string.find(lower, keyword, 1, true) then
                return true
            end
        end

        return false
    end

    function Logic.Target.GetNPCs(includeMerchants)
        local result = {}

        for _, item in ipairs(Workspace:GetDescendants()) do
            if item:IsA("Model") and item ~= Player.Character then
                local humanoid = item:FindFirstChildOfClass("Humanoid")
                local root = item:FindFirstChild("HumanoidRootPart")

                if humanoid and root and humanoid.Health > 0 then
                    if includeMerchants or not Logic.Target.IsMerchant(item) then
                        result[#result + 1] = item
                    end
                end
            end
        end

        return result
    end

    function Logic.Target.GetLevel(model)
        local attribute = model:GetAttribute("Level")

        if type(attribute) == "number" then
            return attribute
        end

        local level = model:FindFirstChild("Level")

        if level then
            if level:IsA("NumberValue") or level:IsA("IntValue") or level:IsA("FloatValue") then
                return level.Value
            elseif level:IsA("StringValue") then
                return tonumber(string.match(level.Value, "%d+"))
            end
        end

        local humanoid = model:FindFirstChildOfClass("Humanoid")

        if humanoid then
            local inner = humanoid:FindFirstChild("Level")

            if inner and (inner:IsA("NumberValue") or inner:IsA("IntValue")) then
                return inner.Value
            end
        end

        return tonumber(string.match(model.Name or "", "%d+"))
    end

    function Logic.Target.GetPlayerLevel()
        local leaderstats = Player:FindFirstChild("leaderstats")

        if leaderstats then
            local level = leaderstats:FindFirstChild("Level")

            if level and level.Value then
                return level.Value
            end
        end

        return 0
    end

    Logic.Priority = {}

    function Logic.Priority.Sort(targets)
        table.sort(targets, function(a, b)
            local aBoss = Logic.Target.IsBoss(a) and 1 or 0
            local bBoss = Logic.Target.IsBoss(b) and 1 or 0

            if aBoss ~= bBoss then
                return aBoss > bBoss
            end

            return Logic.Range.Distance(a) < Logic.Range.Distance(b)
        end)

        return targets
    end

    function Logic.Target.FindBest(filter, maximumDistance)
        local targets = Logic.Target.GetNPCs(false)
        local valid = {}

        for _, target in ipairs(targets) do
            if not filter or filter(target) then
                local distance = Logic.Range.Distance(target)

                if not maximumDistance or distance <= maximumDistance then
                    table.insert(valid, target)
                end
            end
        end

        Logic.Priority.Sort(valid)

        return valid[1]
    end

    function Logic.Target.FindBoss()
        return Logic.Target.FindBest(function(model)
            return Logic.Target.IsBoss(model)
        end)
    end

    function Logic.Target.FindLevelMob()
        local maximumLevel = Logic.Target.GetPlayerLevel() + 5

        return Logic.Target.FindBest(function(model)
            local level = Logic.Target.GetLevel(model)

            if not level then
                return true
            end

            return level > 0 and level <= maximumLevel and not Logic.Target.IsBoss(model)
        end)
    end

    Logic.Path = {}

    function Logic.Path.Compute(target)
        if not target then
            return nil
        end

        local character = Player.Character
        local hrp = character and character:FindFirstChild("HumanoidRootPart")
        local root = target:FindFirstChild("HumanoidRootPart")

        if not hrp or not root then
            return nil
        end

        local path = PathfindingService:CreatePath({
            AgentRadius = 2,
            AgentHeight = 5,
            AgentCanJump = true,
            AgentCanClimb = false,
            WaypointSpacing = 6
        })

        local ok = pcall(function()
            path:ComputeAsync(hrp.Position, root.Position)
        end)

        if not ok or path.Status ~= Enum.PathStatus.Success then
            return nil
        end

        return path:GetWaypoints()
    end

    function Logic.Path.Move(target)
        local humanoid = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
        local hrp = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
        local root = target and target:FindFirstChild("HumanoidRootPart")

        if not humanoid or not hrp or not root then
            return false
        end

        local distance = (hrp.Position - root.Position).Magnitude

        if distance < 20 then
            humanoid:MoveTo(root.Position)
            return true
        end

        local waypoints = Logic.Path.Compute(target)

        if not waypoints then
            humanoid:MoveTo(root.Position)
            return false
        end

        for index, waypoint in ipairs(waypoints) do
            if waypoint.Action == Enum.PathWaypointAction.Jump then
                humanoid.Jump = true
            end

            humanoid:MoveTo(waypoint.Position)

            local reached = humanoid.MoveToFinished:Wait()
            humanoid.Jump = false

            if not reached then
                return false
            end
        end

        return true
    end

    Logic.Error = {}

    function Logic.Error.Run(context, callback)
        local ok, result = pcall(callback)

        if not ok then
            warn("[MaruHub][Error] " .. tostring(context) .. " :: " .. tostring(result))
        end

        return ok, result
    end

    return Logic
end)()

local Features = (function()
    local Players = game:GetService("Players")
    local Workspace = game:GetService("Workspace")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local Lighting = game:GetService("Lighting")
    local UserInputService = game:GetService("UserInputService")

    local Player = Players.LocalPlayer

    local Features = {}

    Features.Objects = {}
    Features.FlyEnabled = false
    Features.FlyDirection = Vector3.zero
    Features.LastTarget = nil
    Features.LastError = ""
    Features.StatusCallback = function() end

    local BossKeywords = {
        "cake prince",
        "darkbeard",
        "tyrant",
        "dough king",
        "rip indra",
        "kaido",
        "dorry",
        "elite hunter",
        "soul reaper",
        "bm",
        "araa",
        "yoru",
        "magma",
        "sand",
        "lightning",
        "rubber",
        "bubble",
        "quake",
        "spike",
        "flame",
        "ice",
        "dragon",
        "serpent",
        "kitsune",
        "sovereign"
    }

    local Destinations = {
        Home = "Home",
        ["Marine Island"] = "Marine Island",
        ["Bane Island"] = "Bane Island",
        ["Pirate Island"] = "Pirate Island",
        ["Shell Island"] = "Shell Island",
        ["Fountain Island"] = "Fountain Island",
        ["Thunder Island"] = "Thunder Island",
        ["Castle on the Sea"] = "Castle on the Sea",
        ["Reef Island"] = "Reef Island",
        Dressrosa = "Dressrosa",
        ["Fishman Village"] = "Fishman Village",
        ["Hatch Island"] = "Hatch Island",
        Amazon = "Amazon",
        Tundra = "Tundra",
        Iceberg = "Iceberg",
        ["Ground Island"] = "Ground Island",
        Fracture = "Fracture",
        ["Mirror World"] = "Mirror World"
    }

    local function FindRemote(names)
        local remotesFolder = ReplicatedStorage:FindFirstChild("RemotesFolder")

        for _, name in ipairs(names) do
            if remotesFolder then
                local remote = remotesFolder:FindFirstChild(name)

                if remote and (remote:IsA("RemoteEvent") or remote:IsA("RemoteFunction")) then
                    return remote
                end
            end

            local direct = ReplicatedStorage:FindFirstChild(name)

            if direct and (direct:IsA("RemoteEvent") or direct:IsA("RemoteFunction")) then
                return direct
            end
        end

        for _, item in ipairs(ReplicatedStorage:GetDescendants()) do
            if item:IsA("RemoteEvent") or item:IsA("RemoteFunction") then
                for _, name in ipairs(names) do
                    if string.lower(item.Name or "") == string.lower(name) then
                        return item
                    end
                end
            end
        end

        return nil
    end

    local function FireRemote(names, payload)
        local remote = FindRemote(names)

        if not remote then
            return false
        end

        local ok = false

        if remote:IsA("RemoteEvent") then
            ok = pcall(function()
                remote:FireServer(table.unpack(payload, 1, #payload))
            end)
        else
            ok = pcall(function()
                remote:InvokeServer(table.unpack(payload, 1, #payload))
            end)
        end

        return ok
    end

    local function GetButtons()
        local result = {}
        local gui = Player:FindFirstChild("PlayerGui")

        if not gui then
            return result
        end

        for _, item in ipairs(gui:GetDescendants()) do
            if item:IsA("TextButton") or item:IsA("ImageButton") then
                result[#result + 1] = item
            end
        end

        return result
    end

    local function ClickButton(text)
        local lower = string.lower(text or "")

        for _, button in ipairs(GetButtons()) do
            local buttonText = string.lower(button.Text or "")

            if buttonText ~= "" and string.find(buttonText, lower, 1, true) then
                pcall(function()
                    button:Activate()
                end)

                return true
            end
        end

        return false
    end

    local function GetRoot(model)
        if not model then
            return nil
        end

        return model:FindFirstChild("HumanoidRootPart")
            or model:FindFirstChild("Head")
            or model:FindFirstChildOfClass("BasePart")
    end

    function Features.IsBoss(model)
        local lower = string.lower(model and model.Name or "")

        for _, keyword in ipairs(BossKeywords) do
            if string.find(lower, keyword, 1, true) then
                return true
            end
        end

        return Logic.Target.IsBoss(model)
    end

    function Features.FindTarget(allowPlayers)
        local targets = {}

        for _, model in ipairs(Logic.Target.GetNPCs(false)) do
            if Logic.Health.Alive(model) then
                table.insert(targets, model)
            end
        end

        if allowPlayers then
            for _, otherPlayer in ipairs(Players:GetPlayers()) do
                if otherPlayer ~= Player and otherPlayer.Character then
                    if not Logic.Team.IsAlly(otherPlayer) then
                        table.insert(targets, otherPlayer.Character)
                    end
                end
            end
        end

        Logic.Priority.Sort(targets)

        return targets[1]
    end

    function Features.AimAt(target)
        local camera = Workspace.CurrentCamera
        local root = GetRoot(target)

        if not camera or not root then
            return nil
        end

        local head = target:FindFirstChild("Head")
        local position = head and head:IsA("BasePart") and head.Position or root.Position
        local screen, visible = camera:WorldToViewportPoint(position)

        if not visible then
            return nil
        end

        local fov = tonumber(Settings.AimbotFOV) or 120
        local center = camera.ViewportSize / 2
        local delta = screen - center

        if delta.Magnitude > fov / 2 then
            return nil
        end

        if not Logic.Visibility.IsVisible(target) then
            return nil
        end

        local direction = position - camera.CFrame.Position

        if direction.Magnitude < 0.1 then
            return nil
        end

        camera.CFrame = CFrame.lookAt(camera.CFrame.Position, position, direction.Unit)

        return screen
    end

    function Features.Click(screen)
        if not screen then
            return
        end

        pcall(function()
            VirtualInputManager:SendMouseButtonEvent(screen.X, screen.Y, 0, true, game, 0)
            task.wait(0.035)
            VirtualInputManager:SendMouseButtonEvent(screen.X, screen.Y, 0, false, game, 0)
        end)
    end

    function Features.UseSkills()
        if not Logic.Cooldown.CanUse("Skills", 1.1) then
            return
        end

        for _, key in ipairs({ "Z", "X", "C" }) do
            pcall(function()
                VirtualInputManager:SendKeyEvent(true, key, false, false)
                task.wait(0.035)
                VirtualInputManager:SendKeyEvent(false, key, false, false)
            end)
        end
    end

    function Features.UseTools()
        local character = Player.Character

        if not character then
            return
        end

        for _, tool in ipairs(character:GetChildren()) do
            if tool:IsA("Tool") then
                pcall(function()
                    tool:Activate()
                end)
            end
        end
    end

    function Features.Attack(target)
        if not target or not Logic.State.CanAct() then
            return false
        end

        if not Logic.Health.Alive(target) then
            return false
        end

        local attackRange = tonumber(Settings.AttackRange) or 35

        if Logic.Range.Distance(target) > attackRange then
            Logic.Path.Move(target)
        end

        local screen = Features.AimAt(target)

        if Settings.AimbotGun then
            Features.Click(screen)
        end

        if Settings.AimbotSkill or Settings.AttackM1Fruits or Settings.DoubleAttack then
            Features.UseSkills()
        end

        if Settings.AttackM1Fruits or Settings.DoubleAttack then
            Features.UseTools()
        end

        if Settings.UseAttackRemote then
            FireRemote({
                "Attack",
                "AttackNoAnim",
                "DirectAttack",
                "RemoteAttack"
            }, {
                target
            })
        end

        return true
    end

    function Features.BringMob(target)
        local character = Player.Character
        local hrp = character and character:FindFirstChild("HumanoidRootPart")
        local root = target and target:FindFirstChild("HumanoidRootPart")

        if not hrp or not root then
            return
        end

        root.CFrame = CFrame.new(hrp.Position + Vector3.new(6, 0, 0))

        local humanoid = target:FindFirstChildOfClass("Humanoid")

        if humanoid then
            humanoid:MoveTo(hrp.Position)
        end
    end

    function Features.FindFarmTarget()
        if Settings.AutoFarmBoss
            or Settings.AutoFarmCakePrince
            or Settings.AutoFarmDarkbeard
            or Settings.AutoFarmTyrant
            or Settings.AutoAwakenedBosses
            or Settings.AutoRipIndra
            or Settings.AutoFarmSoulReaper then
            return Logic.Target.FindBoss()
        end

        if Settings.AutoFarmLevel
            or Settings.AutoFarmMasteryFruit
            or Settings.AutoFarmMasteryGun then
            return Logic.Target.FindLevelMob()
        end

        return Logic.Target.FindBest(function(model)
            return not Features.IsBoss(model)
        end)
    end

    function Features.FindCollectable()
        local keywords = {
            "berry",
            "chest",
            "egg",
            "bone",
            "material",
            "cursed seed",
            "devil fruit"
        }

        for _, item in ipairs(Workspace:GetDescendants()) do
            if item:IsA("Model") then
                local lower = string.lower(item.Name or "")

                for _, keyword in ipairs(keywords) do
                    if string.find(lower, keyword, 1, true) then
                        return item
                    end
                end
            end
        end

        return nil
    end

    function Features.Collect(target)
        if not target then
            return false
        end

        local character = Player.Character
        local hrp = character and character:FindFirstChild("HumanoidRootPart")
        local root = target:FindFirstChild("HumanoidRootPart") or target:FindFirstChildOfClass("BasePart")

        if hrp and root then
            hrp.CFrame = CFrame.new(root.Position + Vector3.new(5, 2, 0))
        end

        for _, prompt in ipairs(target:GetDescendants()) do
            if prompt:IsA("ProximityPrompt") then
                pcall(function()
                    fireproximityprompt(prompt)
                end)

                return true
            end
        end

        return false
    end

    function Features.FindQuestGiver()
        local keywords = {
            "quest",
            "bartilo",
            "citizen",
            "dojo",
            "dressrosa",
            "zou",
            "elite hunter"
        }

        local best, bestDistance = nil, math.huge

        for _, model in ipairs(Workspace:GetDescendants()) do
            if model:IsA("Model") then
                local lower = string.lower(model.Name or "")

                for _, keyword in ipairs(keywords) do
                    if string.find(lower, keyword, 1, true) then
                        local root = model:FindFirstChild("HumanoidRootPart")

                        if root then
                            local distance = Logic.Range.Distance(model)

                            if distance < bestDistance then
                                bestDistance = distance
                                best = model
                            end
                        end
                    end
                end
            end
        end

        return best
    end

    function Features.DoQuest()
        local giver = Features.FindQuestGiver()

        if giver then
            local hrp = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
            local root = giver:FindFirstChild("HumanoidRootPart")

            if hrp and root then
                hrp.CFrame = CFrame.new(root.Position + Vector3.new(5, 2, 0))
            end

            for _, prompt in ipairs(giver:GetDescendants()) do
                if prompt:IsA("ProximityPrompt") then
                    pcall(function()
                        fireproximityprompt(prompt)
                    end)
                end
            end
        end

        task.wait(0.25)

        ClickButton("Accept")
        ClickButton("Nhận")
        ClickButton("Quest")
    end

    function Features.AllocateStats()
        local priority = {
            Settings.StatPriority,
            "Melee",
            "Defense",
            "Sword",
            "Gun",
            "Fruit"
        }

        for _, stat in ipairs(priority) do
            if stat and stat ~= "" then
                local remoteSent = FireRemote({
                    "AllocateStat",
                    "AddStat",
                    "StatPoint"
                }, {
                    stat,
                    1
                })

                if remoteSent then
                    return true
                end

                for _, button in ipairs(GetButtons()) do
                    local text = string.lower(button.Text or "")

                    if text == string.lower(stat) then
                        pcall(function()
                            button:Activate()
                        end)

                        task.wait(0.1)

                        for _, plusButton in ipairs(GetButtons()) do
                            local plusText = string.lower(plusButton.Text or "")

                            if plusText == "+" or plusText == "allocate" or plusText == "add" then
                                pcall(function()
                                    plusButton:Activate()
                                end)

                                return true
                            end
                        end
                    end
                end
            end
        end

        return false
    end

    function Features.Teleport(destinationName)
        local destination = Destinations[destinationName] or destinationName

        if not destination or destination == "" then
            return false
        end

        local remoteSent = FireRemote({
            "Teleport",
            "Travel",
            "HomeTeleport",
            "PortalTeleport",
            "TeleportDestination"
        }, {
            destination
        })

        if remoteSent then
            return true
        end

        if ClickButton(destination) then
            return true
        end

        for _, item in ipairs(Workspace:GetDescendants()) do
            if item:IsA("ProximityPrompt") then
                local text = string.lower((item.ActionText or "") .. " " .. (item.ObjectText or ""))

                if string.find(text, string.lower(destination), 1, true)
                    or string.find(text, "teleport", 1, true) then
                    pcall(function()
                        fireproximityprompt(item)
                    end)

                    return true
                end
            end
        end

        return false
    end

    function Features.SetFly(enabled)
        Features.FlyEnabled = enabled

        if not enabled then
            Features.FlyDirection = Vector3.zero
        end
    end

    function Features.UpdateFly()
        if not Features.FlyEnabled then
            return
        end

        local camera = Workspace.CurrentCamera
        local hrp = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")

        if not camera or not hrp then
            return
        end

        local direction = Vector3.zero

        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            direction = direction + camera.CFrame.LookVector
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            direction = direction - camera.CFrame.LookVector
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            direction = direction - camera.CFrame.RightVector
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            direction = direction + camera.CFrame.RightVector
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            direction = direction + Vector3.new(0, 1, 0)
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
            direction = direction - Vector3.new(0, 1, 0)
        end

        if direction.Magnitude > 0 then
            hrp.CFrame = hrp.CFrame + direction.Unit * (Settings.AutoTweenSpeed and 55 or 28) * game:GetService("RunService").DeltaTime
        end
    end

    function Features.FixGraphics()
        pcall(function()
            Lighting.Brightness = 2
            Lighting.Ambient = Color3.fromRGB(150, 150, 150)
            Lighting.OutdoorAmbient = Color3.fromRGB(150, 150, 150)
            Lighting.EnvironmentDiffuseScale = 0.5
            Lighting.GlobalShadows = false
            Workspace.GlobalShadows = false
        end)
    end

    function Features.ClearESP()
        for _, list in pairs(Features.Objects) do
            for _, object in ipairs(list) do
                if object and object.Parent then
                    object:Destroy()
                end
            end
        end

        Features.Objects = {}
    end

    local function MakeLabel(target, text, color)
        local root = GetRoot(target)

        if not root then
            return nil
        end

        local billboard = Instance.new("BillboardGui")
        billboard.Name = "MaruESP"
        billboard.Adornee = root
        billboard.Size = UDim2.fromOffset(170, 24)
        billboard.StudsOffset = Vector3.new(0, 3, 0)
        billboard.AlwaysOnTop = true
        billboard.MaxDistance = 2500
        billboard.Parent = target

        local label = Instance.new("TextLabel")
        label.Size = UDim2.fromScale(1, 1)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = color
        label.TextStrokeTransparency = 0.25
        label.TextSize = 12
        label.Font = Enum.Font.GothamBold
        label.Parent = billboard

        return billboard
    end

    local function AddObject(key, object)
        Features.Objects[key] = Features.Objects[key] or {}
        table.insert(Features.Objects[key], object)
    end

    function Features.UpdateESP()
        Features.ClearESP()

        local character = Player.Character
        local hrp = character and character:FindFirstChild("HumanoidRootPart")

        if not hrp then
            return
        end

        if Settings.ESP_Players then
            for _, otherPlayer in ipairs(Players:GetPlayers()) do
                if otherPlayer ~= Player and otherPlayer.Character then
                    local root = otherPlayer.Character:FindFirstChild("HumanoidRootPart")

                    if root then
                        local distance = math.floor((root.Position - hrp.Position).Magnitude)
                        local color = Logic.Team.IsAlly(otherPlayer)
                            and Color3.fromRGB(80, 240, 120)
                            or Color3.fromRGB(255, 80, 90)

                        local label = MakeLabel(otherPlayer.Character, otherPlayer.Name .. "  " .. distance .. "m", color)

                        if label then
                            AddObject("Players", label)
                        end
                    end
                end
            end
        end

        local categories = {
            ESP_Berry = "berry",
            ESP_CursedSeed = "cursed seed",
            ESP_DevilFruit = "devil fruit",
            ESP_Gear = "gear",
            ESP_Island = "island"
        }

        for setting, keyword in pairs(categories) do
            if Settings[setting] then
                for _, item in ipairs(Workspace:GetDescendants()) do
                    if item:IsA("Model") or item:IsA("BasePart") then
                        local lower = string.lower(item.Name or "")

                        if string.find(lower, keyword, 1, true) then
                            local root = item:IsA("BasePart") and item or GetRoot(item)

                            if root then
                                local distance = math.floor((root.Position - hrp.Position).Magnitude)
                                local label = MakeLabel(item, item.Name .. "  " .. distance .. "m", Color3.fromRGB(255, 210, 80))

                                if label then
                                    AddObject(setting, label)
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    function Features.AutoRepairBoat()
        for _, item in ipairs(Workspace:GetDescendants()) do
            if item:IsA("Model") and string.find(string.lower(item.Name or ""), "boat", 1, true) then
                for _, prompt in ipairs(item:GetDescendants()) do
                    if prompt:IsA("ProximityPrompt") then
                        local text = string.lower((prompt.ActionText or "") .. " " .. (prompt.ObjectText or ""))

                        if string.find(text, "repair", 1, true) then
                            pcall(function()
                                fireproximityprompt(prompt)
                            end)

                            return true
                        end
                    end
                end
            end
        end

        return false
    end

    function Features.RunSpecialized(settings)
        if Settings.AutoBartiloQuest
            or Settings.AutoCitizenQuest
            or Settings.AutoDojoQuest
            or Settings.AutoDressrosaQuest
            or Settings.AutoSaber
            or Settings.AutoZouQuest
            or Settings.AutoEliteHunter then
            Features.DoQuest()
        end

        if Settings.AutoRandomFruit or Settings.AutoFindFruit then
            FireRemote({
                "RandomFruit",
                "GetRandomFruit",
                "FindFruit",
                "BegForFruit"
            }, {})
        end

        if Settings.AutoStoreFruit then
            FireRemote({
                "StoreFruit",
                "SaveFruit"
            }, {})
        end

        if Settings.AutoUnstoreFruit then
            FireRemote({
                "UnstoreFruit",
                "LoadFruit"
            }, {})
        end

        if Settings.AutoResetCharacter then
            ClickButton("Reset Character")
        end

        if Settings.AutoSelectBuff then
            ClickButton("Buff")
        end

        if Settings.AutoTurnOnRaceV4 then
            ClickButton("Race")
        end

        if Settings.AutoChooseGear then
            ClickButton("Gear")
        end

        if Settings.AutoRepairBoat then
            Features.AutoRepairBoat()
        end

        if Settings.AutoFindMirageIsland then
            Features.Teleport("Mirage Island")
        end

        if Settings.AutoFindKitsuneIsland then
            Features.Teleport("Kitsune Island")
        end

        if Settings.AutoCastleRaid or Settings.AutoStartRaid then
            ClickButton("Raid")
        end

        if Settings.AutoJoinDungeon or Settings.AutoReconnectDungeon then
            ClickButton("Dungeon")
        end

        if Settings.AutoHalloweenGacha then
            ClickButton("Gacha")
        end

        if Settings.AutoRelicEvent then
            ClickButton("Relic")
        end

        if Settings.AutoCDK then
            ClickButton("Redeem")
        end
    end

    function Features.Update()
        if not Logic.State.CanAct() then
            return
        end

        Features.UpdateFly()

        if Settings.AimbotGun or Settings.AimbotSkill then
            if Logic.AntiLoop.CanRun("Aim", 0.06) then
                local target = Features.FindTarget(Settings.AllowAttackPlayers)
                Features.LastTarget = target

                if target and Settings.AimbotSkill then
                    Features.UseSkills()
                end
            end
        end

        local combatEnabled = Settings.AutoKillAura
            or Settings.AutoKillMonster
            or Settings.DamageAura
            or Settings.KillAura
            or Settings.MobAura

        if combatEnabled and Logic.AntiLoop.CanRun("CombatAura", 0.18) then
            local target = Features.FindTarget(false)

            if target then
                Features.LastTarget = target
                Features.Attack(target)
            end
        end

        local farmEnabled = Settings.AutoFarmLevel
            or Settings.AutoFarmBoss
            or Settings.AutoFarmCakePrince
            or Settings.AutoFarmChest
            or Settings.AutoFarmDarkbeard
            or Settings.AutoFarmDungeon
            or Settings.AutoFarmMaterials
            or Settings.AutoFarmMasteryFruit
            or Settings.AutoFarmMasteryGun
            or Settings.AutoFarmTyrant
            or Settings.AutoAwakenedBosses
            or Settings.AutoRipIndra
            or Settings.AutoFarmSoulReaper

        if farmEnabled and Logic.AntiLoop.CanRun("Farm", 0.22) then
            if Settings.AutoFarmChest
                or Settings.AutoFarmMaterials
                or Settings.AutoCollectBone
                or Settings.AutoCollectEgg
                or Settings.AutoFarmBerry then
                Features.Collect(Features.FindCollectable())
            else
                local target = Features.FindFarmTarget()

                if target then
                    Features.LastTarget = target

                    if Settings.BringMob then
                        Features.BringMob(target)
                    end

                    Features.Attack(target)
                end
            end
        end

        if Settings.AutoStats and Logic.AntiLoop.CanRun("Stats", 0.7) then
            Features.AllocateStats()
        end

        if Settings.AutoTweenSpeed then
            pcall(function()
                Workspace.Gravity = 196.2
            end)
        end

        if Settings.AllowFastTeleport then
            pcall(function()
                workspace.Gravity = 80
            end)
        end

        if Settings.TeleportDestination
            and Settings.TeleportDestination ~= ""
            and Logic.AntiLoop.CanRun("ConfiguredTeleport", 1.5) then
            if not Logic.SafeZone.IsSafe() then
                Features.Teleport(Settings.TeleportDestination)
            end
        end

        if Logic.AntiLoop.CanRun("Specialized", 0.8) then
            Features.RunSpecialized(settings)
        end

        local anyESP = Settings.ESP_Berry
            or Settings.ESP_CursedSeed
            or Settings.ESP_DevilFruit
            or Settings.ESP_Gear
            or Settings.ESP_Island
            or Settings.ESP_Players

        if anyESP and Logic.AntiLoop.CanRun("ESP", 0.55) then
            Features.UpdateESP()
        elseif not anyESP then
            Features.ClearESP()
        end
    end

    return Features
end)()

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local LOADING_TIME = 2

local Defaults = Tabs.Defaults

for name, value in pairs(Defaults) do
    Settings[name] = value
end

local Saved = SaveClient.Load()

if Saved.AutoLoad == true then
    for name, value in pairs(Saved) do
        if Settings[name] ~= nil and typeof(Settings[name]) == typeof(value) then
            Settings[name] = value
        end
    end
end

local PlayerGui = Player:WaitForChild("PlayerGui")

-- Loading card first, so the bar starts counting right away
local loading = Interface.CreateLoading(PlayerGui)
local loadingStartedAt = os.clock()

local UI = Interface.Create(Config, PlayerGui)
UI.Main.Visible = false

local CurrentTab = Tabs.Order[1]
local Connections = {}
local Threads = {}
local SaveDebounce = false
local Loaded = false

local function SaveNow()
    if SaveDebounce then
        return
    end

    SaveDebounce = true

    task.delay(0.3, function()
        SaveClient.Save(Settings)
        SaveDebounce = false
    end)
end

local function ClearContent()
    for _, column in ipairs({ UI.Content, UI.ContentRight }) do
        for _, item in ipairs(column:GetChildren()) do
            if item:IsA("Frame") or item:IsA("TextLabel") or item:IsA("TextButton") or item:IsA("TextBox") then
                item:Destroy()
            end
        end
    end
end

local function ApplyTheme(name)
    Theme.Apply(UI, name)

    local palette = Theme:Get(Theme.Current)
    Controls.Palette = {
        Background = palette.Background,
        Item = palette.Item,
        Accent = palette.Accent,
        Off = palette.Background,
        Text = palette.Text,
        Muted = palette.Muted
    }
end

local ShowTab

local function ApplySpecialSetting(name)
    if name == "InterfaceTheme" then
        ApplyTheme(Settings.InterfaceTheme)
        ShowTab(CurrentTab, UI.Search.Text)
    end
end

function ShowTab(tabName, query)
    CurrentTab = tabName
    UI.ActiveTab = tabName
    UI.PageTitle.Text = tabName

    Theme.RefreshNav(UI, Theme:Get(Theme.Current))
    ClearContent()

    local list = Search.Filter(Tabs.Data[tabName] or {}, query)

    for index, name in ipairs(list) do
        local value = Settings[name]

        if value == nil then
            value = Defaults[name] or false
            Settings[name] = value
        end

        local column = (index % 2 == 1) and UI.Content or UI.ContentRight

        local function OnChange(newValue)
            Settings[name] = newValue
            SaveNow()
            ApplySpecialSetting(name)
        end

        if typeof(value) == "boolean" then
            Controls.CreateToggle(column, name, value, OnChange)
        else
            Controls.CreateInput(column, name, value, OnChange)
        end
    end
end

for index, name in ipairs(Tabs.Order) do
    local button = Instance.new("TextButton")
    button.Name = name
    button.LayoutOrder = index
    button.Size = UDim2.new(1, 0, 0, 30)
    button.BackgroundTransparency = 1
    button.BorderSizePixel = 0
    button.AutoButtonColor = false
    button.Text = name
    button.TextXAlignment = Enum.TextXAlignment.Left
    button.TextSize = 12
    button.Font = Enum.Font.GothamBold
    button.Parent = UI.TabScroll

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    local padding = Instance.new("UIPadding")
    padding.PaddingLeft = UDim.new(0, 12)
    padding.Parent = button

    UI.TabButtons[name] = button

    button.MouseButton1Click:Connect(function()
        UI.Search.Text = ""
        ShowTab(name, "")
    end)
end

UI.Search:GetPropertyChangedSignal("Text"):Connect(function()
    ShowTab(CurrentTab, UI.Search.Text)
end)

UI.Close.MouseButton1Click:Connect(function()
    UI.Main.Visible = false
end)

UI.Toggle.MouseButton1Click:Connect(function()
    if Loaded then
        UI.Main.Visible = not UI.Main.Visible
    end
end)

ApplyTheme(Settings.InterfaceTheme)
ShowTab(CurrentTab, "")

-- Loading: the bar fills over LOADING_TIME seconds, then the menu appears at once
while true do
    local alpha = math.min((os.clock() - loadingStartedAt) / LOADING_TIME, 1)
    loading.Fill.Size = UDim2.fromScale(alpha, 1)
    loading.Percent.Text = math.floor(alpha * 100) .. "%"

    if alpha >= 1 then
        break
    end

    RunService.Heartbeat:Wait()
end

loading.Gui:Destroy()

local function GetMenuKey()
    local keyName = tostring(Settings.MenuKeybind or "LeftControl")
    local key = Config.MenuKey

    pcall(function()
        key = Enum.KeyCode[keyName] or key
    end)

    return key
end

Connections[#Connections + 1] = UserInputService.InputBegan:Connect(function(input, processed)
    if processed or not Loaded then
        return
    end

    if input.KeyCode == GetMenuKey() then
        UI.Main.Visible = not UI.Main.Visible
    end
end)

Connections[#Connections + 1] = RunService.Heartbeat:Connect(function()
    Logic.Error.Run("FeatureUpdate", function()
        Features.Update()
    end)
end)

Connections[#Connections + 1] = RunService.Heartbeat:Connect(function()
    if not UI.Main.Visible then
        return
    end

    local character = Player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local level = 0
    local beli = 0

    local leaderstats = Player:FindFirstChild("leaderstats")

    if leaderstats then
        local levelValue = leaderstats:FindFirstChild("Level")
        local beliValue = leaderstats:FindFirstChild("Beli") or leaderstats:FindFirstChild("Money")

        level = levelValue and levelValue.Value or 0
        beli = beliValue and beliValue.Value or 0
    end

    local health = humanoid and humanoid.Health or 0
    local maxHealth = humanoid and humanoid.MaxHealth or 0
    local target = Features.LastTarget and Features.LastTarget.Name or "None"

    UI.Status.Text = string.format(
        "Level %d   Health %d/%d   Beli %d   Target %s",
        level,
        math.floor(health),
        math.floor(maxHealth),
        math.floor(beli),
        target
    )
end)

Connections[#Connections + 1] = Player.CharacterAdded:Connect(function()
    task.wait(0.5)

    if Settings.FullBright or Settings.FPSBoost then
        Features.FixGraphics()
    end
end)

if Settings.FullBright or Settings.FPSBoost then
    Features.FixGraphics()
end

if Settings.AutoLoad then
    SaveClient.Save(Settings)
end

-- The menu appears in one go
Loaded = true
UI.Toggle.Visible = true
UI.Main.Visible = true

local function Cleanup()
    for _, connection in ipairs(Connections) do
        pcall(function()
            connection:Disconnect()
        end)
    end

    for _, thread in ipairs(Threads) do
        pcall(function()
            thread.cancel()
        end)
    end

    Features.ClearESP()
    Features.SetFly(false)

    for _, name in ipairs({ "MaruHub", "MaruLoading" }) do
        local gui = PlayerGui:FindFirstChild(name)

        if gui then
            gui:Destroy()
        end
    end
end

getgenv().MaruHub = {
    Cleanup = Cleanup,
    Config = Config,
    Theme = Theme,
    Tabs = Tabs,
    Settings = Settings,
    Logic = Logic,
    Features = Features,
    SaveClient = SaveClient,
    UI = UI
}

print("[MARU HUB] Loaded version " .. Config.Version)

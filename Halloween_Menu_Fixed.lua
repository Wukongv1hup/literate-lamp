-- HALLOWEEN HUB - MERGED SCRIPT
-- Gộp cấu hình + loading screen + menu vào một file.
-- Thứ tự chạy: cấu hình/loading trước, giao diện menu sau.

local ENV = (type(getgenv) == "function" and getgenv()) or _G
ENV.Halloween = {

	-- ========== GENERAL ==========
	General = {
		["Language"] = "Tiếng Việt", -- Options: "Tiếng Việt" | "English"
		["Auto Translate"] = true,
		["Auto Load Script"] = false,
		["Auto rejoin Disconnect"] = false,
		["Auto Reset Character"] = false,
		["Boost Fps"] = false,
		["White Screen"] = false,
		["Black Screen"] = false,
		["Clear Map"] = false,
		["Remove Notifications"] = false,
		["Noti Profile"] = false,
		["Full Bright"] = false,
		["Interface Theme"] = "Halloween",
		["Menu Keybind"] = "LeftControl",
	},

	-- ========== FARM ==========
	Farm = {
		["Start Farm"] = false,
		["Farm Material"] = false,
		["Kill Mob"] = false,
		["Bring Mob"] = true,
		["Bring Mob Count"] = 6,
		["Auto Factory"] = false,
		["Auto Collect Bone"] = false,
		["Ignore Collect Bone"] = false,
		["Auto Collect Berry"] = false,
		["Auto Farm Ectoplasm"] = false,
		["Auto Farm Ken"] = false,
		["Auto Farm Upgrade Materials"] = false,
		["Farm Quest Bone"] = false,
		["Farm Quest Cake"] = false,

		-- Farm Level
		["Auto Farm Level"] = false,
		["Auto Farm Nearest"] = false,
		["Auto Accept Quest Level"] = true,
		["Hop Server When No Mob"] = false,
		["Farm Level Quest Fly"] = true,
	},

	-- ========== MASTERY ==========
	Mastery = {
		["Farm Mastery"] = false,
		["Auto Farm Mastery 600 Melees"] = false,
		["Auto Farm Mastery 600 Sword In Inventory"] = false,
		["Auto Farm Mastery Fruit"] = false,
		["Auto Farm Mastery Gun"] = false,
		["Mastery Fly Up"] = true,
	},

	-- ========== SETTING FARM ==========
	["Setting Farm"] = {
		["Select Weapon"] = "Blox Fruit",
		["Auto Click"] = true,
		["Attack No Animation "] = true,
		["Double Damage (Blox Fruit)"] = true,
		["Use Skills + M1"] = false,
		["Use skill fast dont hold"] = false,
		["Auto Dodge Skill Mobs"] = false,
		["Auto Attack All Mob and Boss"] = false,
		["Kill Aura With DragonStorm"] = false,
		["Fast Kill Aura Dragon Storm (RISK)"] = false,
		["Kill Aura Only Raid And Volcano"] = false,
		["Distance Farm Aura"] = 300,
		["Time Delay Kill"] = 5,
		["Health %"] = 40,
		["Attack By DragonStorm"] = false,
		["Attack By Soul Guitar"] = false,
		["Attack M1 Fruits"] = true,
		["Double Attack"] = true,
		["Damage Aura"] = false,
		["Mob Aura"] = false,
		["Dodge No CD"] = false,
		["Distance X"] = -100,
		["Distance Y"] = 15,
		["Distance Z"] = 0,
		["Kill At"] = 25,
	},

	-- ========== PVP ==========
	PvP = {
		["Auto Aimbot"] = false,
		["Auto Aimbot Gun"] = false,
		["Aim Soru Body"] = false,
		["Use Skill when Kill Player"] = false,
		["Just Use Skill when Player Active Ken"] = false,
		["Kill players When complete Trial"] = false,
		["ESP Player"] = true,
		["% Health Player"] = 40,
		["Aimbot Skill"] = false,
		["Allow Attack Players"] = true,
		["Auto Kill Player V4"] = false,
		["Auto Turn On PvP"] = false,
	},

	-- ========== MELEE STYLE ==========
	Melee = {
		["Auto Death Step"] = false,
		["Auto Dragon Talon"] = false,
		["Auto Electric Claw"] = false,
		["Auto Godhuman"] = false,
		["Auto Superhuman"] = false,
		["Auto Sharkman Karate"] = false,
	},

	-- ========== ESCAPE ==========
	Escape = {
		["Escape Dungeon Skills"] = true,
		["Escape Rough Sea"] = true,
		["Escape Sea Beast"] = true,
		["Escape Terror Shark"] = false,
		["Escape Tyrant Skills"] = true,
	},

	-- ========== SKILLS ==========
	Skills = {
		["Select Skills Blox Fruit"] = {
			["X"] = true,
			["C"] = true,
			["Z"] = true,
			["V"] = false,
			["F"] = true
		},
		["Select Skills Melee"] = {
			["X"] = true,
			["C"] = true,
			["Z"] = true
		},
		["Select Skills Sword"] = {
			["Z"] = true,
			["X"] = true
		},
		["Select Skills Gun"] = {
			["Z"] = true,
			["X"] = true
		},
		["Hold Z"] = 0,
		["Hold X"] = 0,
		["Hold C"] = 0,
		["Hold V"] = 0,
		["Holding Skill"] = false,
	},

	-- ========== STATS ==========
	Stats = {
		["Auto Stats"] = true,
		["Select Stats"] = {
			["Defense"] = true
		},
	},

	-- ========== PLAYER ==========
	Player = {
		["Change WalkSpeed"] = false,
		["Input WalkSpeed"] = 200,
		["Change JumpPower"] = false,
		["Input JumpPower"] = 200,
		["Walk On Water "] = true,
		["Noclip"] = false,
		["Auto Turn On Buso"] = true,
		["Fly"] = false,
		["Inf Geppo"] = false,
		["Inf Soru"] = false,
		["Auto Use Ken"] = true,
	},

	-- ========== TELEPORT / MOVEMENT ==========
	Movement = {
		["Use Portal Teleport"] = true,
		["Use Home Teleport"] = true,
		["Use Method Teleport"] = false,
		["Teleport Player"] = false,
		["Teleport Y"] = false,
		["Distance Teleport Y"] = 800,
		["Teleport Acient Clock"] = false,
		["Teleport Frozen Dimension"] = false,
		["Tween Safe if have Items"] = true,
		["FastTween (risk)"] = false,
		["FastTween Speed"] = 350,
		["Protect Height"] = 200,
		["Protect Boat"] = false,
		["Allow Fast Teleport"] = true,
		["Auto Tween Speed"] = true,
	},

	-- ========== QUEST ==========
	Quest = {
		["Auto Quest [Katakuri/Bone/Tyrant]"] = true,
		["Auto Quest Dragon Hunter"] = false,
		["Auto Quest Dojo Trainer"] = false,
		["Auto Secret Quest"] = false,
		["Auto Secret Quest Boss"] = false,
		["Auto Secret Quest Side"] = false,
		["Auto Sharkman Master"] = false,
		["Auto Eat Fruit To Do Quest"] = false,
		["Auto Accept Boss Quest"] = false,
		["Auto Bartilo Quest"] = false,
		["Auto Citizen Quest"] = false,
		["Auto Dressrosa Quest"] = false,
		["Auto Ken V2 Quest"] = false,
		["Auto Zou Quest"] = false,
	},

	-- ========== WORLD ==========
	World = {
		["Auto New World"] = false,
		["Auto Third World"] = false,
	},

	-- ========== BOSS ==========
	Boss = {
		["Kill Boss"] = false,
		["Kill All Boss"] = false,
		["Auto Elite Hunter"] = false,
		["Summon Dough King"] = false,
		["Attack Dough King"] = false,
		["Summon Darkbeard"] = false,
		["Attack Darkbeard"] = false,
		["Summon Soul Reaper"] = false,
		["Attack Soul Reaper"] = false,
		["Auto Summon Rip Indra"] = false,
		["Attack Rip Indra"] = false,
		["Auto Summon Soul Ember"] = false,
		["Ignore Attack Katakuri"] = false,
		["Ignore Summon and Attack Tyrant of the sky"] = false,
		["Max Missing Tyrant Eyes"] = 0,
		["Auto Awakened Bosses"] = false,
		["Awakened Boss Hop"] = false,
		["Awakened Boss Mode"] = "Farm Repeatedly",
		["Auto Farm Cake Prince"] = false,
		["Auto Farm Law Boss"] = false,
		["Auto Farm Tyrant"] = true,
		["Farm Elite Indra"] = false,
	},

	-- ========== FRUIT ==========
	Fruit = {
		["Teleport To Fruit"] = false,
		["Teleport To Fruit Natural Only"] = false,
		["Teleport To Fruit [ Hop Server ]"] = false,
		["Instant Collect Fruit (RISK)"] = false,
		["Auto Store Fruit"] = false,
		["Drop Fruit When Inv Full"] = false,
		["Auto Awake Fruit"] = false,
		["Random Devil Fruit"] = false,
		["Buy Blox Fruit Sniper Shop"] = false,
		["Get Fruit In Inventory Low Beli"] = false,
		["Auto Find Fruit"] = false,
		["Auto Snipe Fruit"] = false,
		["Auto Unstore Fruit"] = false,
		["Fruit Price"] = "",
	},

	-- ========== SWORD ==========
	Sword = {
		["Auto Saber"] = false,
		["Auto Yama"] = false,
		["Auto Tushita"] = false,
		["Auto CDK"] = false,
		["Auto TTK"] = false,
		["Auto Soul Guitar"] = false,
		["Auto Dark Blade V3"] = false,
		["Auto Yoru Mini"] = false,
		["Auto Yoru Mini (Hop Server)"] = false,
		["Auto Buy Legendary Sword"] = false,
		["Auto Dark Blade V2"] = false,
		["Auto Midnight Blade"] = false,
		["Auto Rengoku"] = false,
		["Auto SGT"] = false,
	},

	-- ========== INVENTORY ==========
	Inventory = {
		["Auto Upgrade Sword Inventory"] = false,
		["Auto Upgrade Gun Inventory"] = false,
	},

	-- ========== HAKI ==========
	Haki = {
		["Auto Get Rainbow Haki"] = false,
		["Auto Touch Pad Haki"] = false,
		["Auto Buy Haki Color"] = false,
		["Start Craft Haki Skin"] = false,
		["Craft All Haki Skins"] = false,
	},

	-- ========== OBSERVATION ==========
	Observation = {
		["Auto Turn On Observation"] = false,
		["Auto UP Observation V2"] = false,
		["Farm Observation"] = false,
		["Farm Observation [ Hop Server ]"] = false,
		["Farm Observation Hop Delay"] = 3,
	},

	-- ========== RACE ==========
	Race = {
		["Auto Turn On V3"] = false,
		["Auto Turn On V3 Near Door"] = false,
		["Auto Turn On V4"] = true,
		["Select Gear V4"] = "Omega",
		["Auto Choose Gears"] = false,
		["Auto Buy Gear"] = false,
		["Auto Upgrade Race V2-V3"] = false,
		["Auto Pull Lever"] = false,
		["Auto Trial"] = false,
		["Multi Trial"] = false,
		["Stack Train With Trial Race"] = false,
		["Auto Finish Train Quest"] = false,
		["Auto Get Ghoul"] = false,
		["Auto Get Cyborg"] = false,
		["Auto Get Fully Cyborg"] = false,
		["Auto Get Cyborg Hop Collect Chest"] = false,
		["Auto Active Race With Host"] = false,
		["Auto Teleport To Door"] = false,
	},

	-- ========== DRACO ==========
	Draco = {
		["Auto Trial Draco"] = false,
		["Fully Trial Draco"] = false,
		["Auto Upgrade Race V2-V3 Draco"] = false,
		["Auto Buy Gear Draco"] = false,
		["Auto Finish Train Draco Quest"] = false,
		["Auto Choose Gear Draco"] = false,
		["Draco Train Mode"] = "",
		["Draco V3 Terror Skill"] = "C,X,Z",
		["Draco V3 Terror Weapon"] = "Melee",
	},

	-- ========== RAID ==========
	Raid = {
		["Auto Raid"] = false,
		["Auto Multi Raid"] = false,
		["Auto Pirate Raid"] = false,
		["Account Buy Chip"] = false,
		["Account Pick Slot Raid"] = false,
		["Auto Buy Chip and Attack Law"] = false,
		["InstantKill Island 4-5 Raid"] = false,
		["Ignore Ship Raid Sea 2"] = true,
		["Auto Castle Raid"] = false,
		["Auto Start Raid"] = false,
	},

	-- ========== DUNGEON ==========
	Dungeon = {
		["Auto Join Dungeon"] = false,
		["Auto Attack Dungeon"] = false,
		["Auto Pick Card Dungeon"] = false,
		["Account Start Dungeon"] = false,
		["Min Player Join Dungeon"] = 2,
		["Spam Join"] = false,
		["Instant Kill Boss Dungeon (RISK)"] = false,
		["Auto Reconnect Dungeon"] = false,
		["Auto TP Dungeon Hub"] = false,
		["Instant Teleport To Hub After Result"] = false,
		["Party Dungeon Enabled"] = false,
		["Party Dungeon Host"] = "",
		["Party Dungeon Members"] = "",
	},

	-- ========== BOAT ==========
	Boat = {
		["Auto Buy Boat Beast Hunter"] = false,
		["Use Your Boat Beast Hunter"] = false,
		["Reset Character Buy Boat"] = false,
		["Auto Repair Ur Ship"] = false,
		["Change Speed Boat"] = false,
		["Value Speed Boat"] = 200,
		["Speed Boat Auto Drive"] = 300,
		["Fly Boat"] = false,
		["Value Speed Fly Boat"] = 250,
		["Fly Height"] = 100,
		["FastTweenBoat (risk)"] = false,
		["FastTweenBoat Speed"] = 330,
		["Drive Boat To Hydra"] = false,
		["Drive Boat To Tiki"] = false,
		["Tween Boat To Frozen Dimension"] = false,
		["Teleport Boat Other CFrame if Rough Sea"] = false,
		["Will Back When over 10km"] = false,
		["Boat Repair Health"] = 50,
		["Boat Repair No Sea Event"] = true,
		["Dojo Continuous Sailing"] = true,
	},

	-- ========== SEA EVENT ==========
	SeaEvent = {
		["Auto Sea Event"] = false,
		["Auto Sea Event With Friend"] = false,
		["Select Sea Events"] = {
			["Only Farm Ship Brigade"] = true
		},
		["Tween Until Have Sea Event"] = false,
		["Use Dragonstorm For Sea Event"] = false,
		["Use Click M1 Fruit For Sea Event"] = false,
		["Use Click M1 Skull Guitar For Sea Event"] = false,
		["Auto Change Dragonstorm When Kill Boat"] = false,
		["Auto Change Dragonstorm With Skull Guitar"] = false,
		["Auto Dodge Skill Seabeast"] = false,
		["Auto Dodge Skill Terrorshark"] = false,
	},

	-- ========== LEVIATHAN ==========
	Leviathan = {
		["Auto Find Leviathan"] = false,
		["Multi Find Leviathan"] = false,
		["Auto Start Leviathan"] = false,
		["Auto Attack Leviathan"] = false,
		["Attack Multi Segments Leviathan"] = false,
		["Value Damage Multi Segments"] = 30000,
		["Auto Fire Shoot Heart Leviathan"] = false,
		["Use DragonStorm Leviathan"] = false,
		["Use Click M1 Fruit Leviathan"] = false,
		["Use Click M1 Skull Guitar Leviathan"] = false,
		["Auto Deliver Leviathan Heart"] = false,
		["Leviathan Heart Destination"] = "Tiki",
		["Auto Find Leviathan Gate"] = false,
		["Auto Open Leviathan Gate"] = false,
		["Levi Find Direction"] = "Left",
	},

	-- ========== MIRAGE ==========
	Mirage = {
		["Auto Find Mirage"] = false,
	},

	-- ========== KITSUNE ISLAND ==========
	Kitsune = {
		["Auto Spawn Kitsune Island"] = false,
		["Teleport To Kitsune Island"] = false,
		["Hop Server Kitsune Island"] = false,
		["Auto Find Kitsune Island"] = false,
		["Auto Kitsune Statue"] = false,
	},

	-- ========== PREHISTORIC ISLAND ==========
	Prehistoric = {
		["Auto Find Prehistoric Island"] = false,
		["Auto Event Prehistoric Island"] = false,
		["Fully Event Prehistoric Island"] = false,
		["Destroy Rocks"] = false,
		["Auto Crafting Volcanic Magnet"] = false,
		["Ignore Craft Volcanic Magnet"] = false,
		["Ignore Craft Volcanic Magnet Draco"] = false,
	},

	-- ========== FISHING ==========
	Fishing = {
		["Auto Fishing"] = false,
		["Auto Sell Fishing"] = false,
		["Auto Accept Quest Fishing"] = false,
		["Auto Tween To Event Fishing Spot"] = false,
		["Auto Craft Rod"] = false,
		["Select Fishing Rod to Craft"] = "Gold Rod",
		["No Fishing Animations"] = false,
		["Change Size Reel"] = false,
		["Auto Buy Bait"] = false,
		["Auto Complete Angler Quest"] = false,
		["Auto Fish Slap Minigame"] = false,
		["Auto Use Rod Skill"] = false,
	},

	-- ========== CHEST ==========
	Chest = {
		["Auto Chest"] = false,
		["Auto Open Chest"] = false,
		["Auto Chest Hop"] = false,
		["Value Collect Chest to Hop"] = 20,
		["Collect Chest When Server Spawn God's Chalice or Fist of Darkness"] = false,
		["Find Chest Farm Darkbeard"] = false,
	},

	-- ========== ITEMS / TRADE ==========
	Items = {
		["Auto Trade Bone"] = false,
		["Auto Trade Azure Ember"] = false,
		["Values Azure Ember"] = 10,
		["Auto Collect Soul Ember"] = false,
		["Auto Craft Item Shark Anchor"] = false,
		["Auto Collect Azure Ember"] = false,
		["Auto Craft Potions"] = false,
		["Auto Craft Rings"] = false,
		["Auto Random Bone"] = false,
		["Auto Random Rings"] = false,
		["Auto Trade Spy"] = false,
		["Auto Use Potions"] = false,
	},


	-- ========== HOP SERVER ==========
	Hop = {
		["Time Hop Server"] = 10,
		["Hop Server Region"] = "Any",
		["Random Hop No Web"] = false,
		["Hop Sever Raid"] = false,
		["Hop Server Elite Hunter"] = false,
		["Hop Server Find Boss"] = false,
		["Hop Server Get Ghoul"] = false,
		["Hop Server [Trial Or Pull Lever]"] = false,
		["Hop Server [ Haki color or Legendary Sword]"] = false,
		["Hop Find Katakuri"] = false,
		["Hop Find Darkbeard"] = false,
		["Hop Find Dough King"] = false,
		["Hop Find Berry"] = false,
		["Hop Find Less Eyes for Tyrant"] = false,
		["Hop Farm Elite Indra"] = false,
		["Hop Farm Soul Reaper"] = false,
		["Hop Find Fruit"] = false,
		["Job Id"] = "",
	},

	-- ========== ESP ==========
	ESP = {
		["ESP Fruit"] = true,
		["ESP Island"] = false,
		["ESP Berry"] = false,
		["ESP Cursed Seed"] = false,
		["ESP Gear"] = false,
	},

	-- ========== WEBHOOK ==========
	Webhook = {
		["Ping Discord"] = true,
		["Webhook Find Leviathan"] = false,
		["Webhook Find Mirage"] = false,
		["Webhook Find Prehistoric Island"] = false,
		["Webhook Fishing Catch"] = false,
		["Webhook Store Fruit"] = false,
		["Webhook Destroy IDK"] = false,
		["Webhook Find Fruit"] = false,
		["Webhook Random Fruit"] = false,
		["Fruit Webhook URL"] = "",
	},

	-- ========== MISC ==========
	Misc = {
		["Auto Slap Battle"] = false,
		["Auto Destroy IDK"] = false,
		["Auto Buy Spy"] = false,
		["Use Cannon to Break Vases"] = true,
		["No Frog"] = true,
		["Auto Ignite Hydra Torches"] = false,
		["Auto Relic Event"] = false,
		["Auto Select Buff"] = false,
		["Instant Kill Relic Golem"] = false,
	},
}

-- ========== LOAD SAVED CONFIG ==========
if type(readfile) == "function"
    and type(json) == "table"
    and type(json.decode) == "function"
then
    pcall(function()
        local saved = readfile("Halloween_Hub_Config.json")

        if not saved or saved == "" then
            return
        end

        local decoded = json.decode(saved)

        if type(decoded) ~= "table" then
            return
        end

        for sectionName, sectionData in pairs(decoded) do
            if type(sectionData) == "table"
                and type(ENV.Halloween[sectionName]) == "table"
            then
                for key, value in pairs(sectionData) do
                    if ENV.Halloween[sectionName][key] ~= nil then
                        ENV.Halloween[sectionName][key] = value
                    end
                end
            end
        end
    end)
end


-- ========== LOADING SCREEN ==========
task.spawn(function()
	local TweenService = game:GetService("TweenService")
	local Players = game:GetService("Players")
	local player = Players.LocalPlayer
	local gui = Instance.new("ScreenGui")
	gui.Name = "HalloweenLoader"
	gui.DisplayOrder = 10
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.Parent = player:WaitForChild("PlayerGui")

	local ORANGE = Color3.fromRGB(255, 140, 20)
	local function round(obj, r) local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, r) c.Parent = obj end
	local function stroke(obj, col, t) local s = Instance.new("UIStroke") s.Color = col s.Thickness = t s.Parent = obj end
	local function label(parent, text, size, pos, sz, col, bold)
		local l = Instance.new("TextLabel")
		l.BackgroundTransparency = 1
		l.Text = text
		l.TextSize = size
		l.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
		l.TextColor3 = col or Color3.new(1, 1, 1)
		l.TextXAlignment = Enum.TextXAlignment.Left
		l.Position = pos
		l.Size = sz
		l.Parent = parent
		return l
	end

	local main = Instance.new("Frame")
	main.AnchorPoint = Vector2.new(0.5, 0.5)
	main.Position = UDim2.fromScale(0.5, 0.5)
	main.Size = UDim2.fromOffset(520, 340)
	main.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
	main.Parent = gui
	round(main, 24)
	stroke(main, Color3.fromRGB(255, 110, 20), 2.5)

	local icon = Instance.new("ImageLabel")
	icon.Name = "HubLogo"
	icon.Position = UDim2.fromOffset(24, 22)
	icon.Size = UDim2.fromOffset(52, 52)
	icon.BackgroundColor3 = ORANGE
	icon.Image = "rbxassetid://105974078675706"
	icon.ScaleType = Enum.ScaleType.Fit
	icon.Parent = main
	round(icon, 12)
	stroke(icon, Color3.fromRGB(255, 190, 50), 1.5)

	label(main, "Halloween Scripts", 24, UDim2.fromOffset(90, 22), UDim2.fromOffset(240, 30), nil, true)
	label(main, "LOADING  /  V1.0", 13, UDim2.fromOffset(90, 54), UDim2.fromOffset(240, 20), Color3.fromRGB(160, 165, 180), true)

	local close = Instance.new("TextButton")
	close.Position = UDim2.new(1, -64, 0, 28)
	close.Size = UDim2.fromOffset(40, 40)
	close.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
	close.Text = "X"
	close.TextColor3 = Color3.new(1, 1, 1)
	close.Font = Enum.Font.GothamBold
	close.TextSize = 16
	close.Parent = main
	round(close, 20)
	close.MouseButton1Click:Connect(function() gui:Destroy() end)

	local badge = Instance.new("Frame")
	badge.Position = UDim2.new(1, -196, 0, 30)
	badge.Size = UDim2.fromOffset(120, 36)
	badge.BackgroundColor3 = Color3.fromRGB(10, 38, 34)
	badge.Parent = main
	round(badge, 18)
	stroke(badge, Color3.fromRGB(30, 110, 90), 1.5)
	local badgeText = label(badge, "READY", 13, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Color3.fromRGB(60, 220, 150), true)
	badgeText.TextXAlignment = Enum.TextXAlignment.Center

	local status = label(main, "Starting...", 17, UDim2.fromOffset(24, 100), UDim2.fromOffset(300, 24), nil, true)
	local percent = label(main, "0%", 17, UDim2.new(1, -84, 0, 100), UDim2.fromOffset(60, 24), Color3.fromRGB(255, 190, 60), true)
	percent.TextXAlignment = Enum.TextXAlignment.Right

	local barBg = Instance.new("Frame")
	barBg.Position = UDim2.fromOffset(24, 134)
	barBg.Size = UDim2.new(1, -48, 0, 14)
	barBg.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
	barBg.Parent = main
	round(barBg, 4)
	local fill = Instance.new("Frame")
	fill.Size = UDim2.fromScale(0, 1)
	fill.BackgroundColor3 = ORANGE
	fill.Parent = barBg
	round(fill, 4)
	local grad = Instance.new("UIGradient")
	grad.Color = ColorSequence.new(Color3.fromRGB(255, 110, 20), Color3.fromRGB(255, 200, 50))
	grad.Parent = fill

	local logBox = Instance.new("Frame")
	logBox.Position = UDim2.fromOffset(24, 160)
	logBox.Size = UDim2.new(1, -48, 0, 130)
	logBox.BackgroundColor3 = Color3.fromRGB(10, 10, 16)
	logBox.Parent = main
	round(logBox, 14)
	stroke(logBox, Color3.fromRGB(40, 40, 50), 1)
	label(logBox, "LIVE ACTIVITY", 11, UDim2.fromOffset(16, 10), UDim2.fromOffset(200, 16), Color3.fromRGB(160, 165, 180), true)

	local list = Instance.new("Frame")
	list.BackgroundTransparency = 1
	list.Position = UDim2.fromOffset(16, 34)
	list.Size = UDim2.new(1, -110, 1, -44)
	list.Parent = logBox

	local cornerIcon = Instance.new("Frame")
	cornerIcon.Position = UDim2.new(1, -76, 1, -76)
	cornerIcon.Size = UDim2.fromOffset(60, 60)
	cornerIcon.BackgroundColor3 = Color3.fromRGB(14, 18, 36)
	cornerIcon.Parent = logBox
	round(cornerIcon, 14)
	stroke(cornerIcon, ORANGE, 2)
	local cornerText = label(cornerIcon, "🎃", 30, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Color3.new(1, 1, 1), true)
	cornerText.TextXAlignment = Enum.TextXAlignment.Center
	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 4)
	layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
	layout.Parent = list

	local function addLog(text)
		local row = Instance.new("Frame")
		row.BackgroundTransparency = 1
		row.Size = UDim2.new(1, 0, 0, 18)
		row.Parent = list
		local dot = Instance.new("Frame")
		dot.Position = UDim2.fromOffset(0, 5)
		dot.Size = UDim2.fromOffset(8, 8)
		dot.BackgroundColor3 = Color3.fromRGB(255, 190, 60)
		dot.Parent = row
		round(dot, 4)
		label(row, text, 13, UDim2.fromOffset(18, 0), UDim2.new(1, -18, 1, 0), Color3.fromRGB(220, 225, 235))
	end

	label(main, "Ready to run", 13, UDim2.fromOffset(48, 302), UDim2.fromOffset(300, 22), Color3.fromRGB(160, 165, 180))
	local footDot = Instance.new("Frame")
	footDot.Position = UDim2.fromOffset(26, 309)
	footDot.Size = UDim2.fromOffset(10, 10)
	footDot.BackgroundColor3 = Color3.fromRGB(60, 220, 150)
	footDot.Parent = main
	round(footDot, 5)

	local steps = {
		{ 15, "Halloween starting..." },
		{ 45, "Loading config..." },
		{ 75, "Loading features..." },
		{ 100, "Done" },
	}
	for _, step in ipairs(steps) do
		status.Text = step[2]
		addLog(step[2])
		TweenService:Create(fill, TweenInfo.new(0.6), { Size = UDim2.fromScale(step[1] / 100, 1) }):Play()
		percent.Text = step[1] .. "%"
		task.wait(0.8)
	end
	task.wait(0.4)
	gui:Destroy()
end)

-- ========== HALLOWEEN MENU ==========
-- Halloween_Menu.lua
-- Giao diện menu Halloween (chỉ là UI). Các công tắc ghi giá trị vào getgenv().Halloween.
-- Chạy sau file Halloween.lua.

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local cfg = ENV.Halloween or {}
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local C = {
	bg = Color3.fromRGB(14, 9, 8),
	panel = Color3.fromRGB(26, 15, 10),
	card = Color3.fromRGB(34, 20, 12),
	orange = Color3.fromRGB(255, 140, 20),
	yellow = Color3.fromRGB(255, 200, 50),
	text = Color3.fromRGB(245, 235, 225),
	sub = Color3.fromRGB(170, 150, 135),
	off = Color3.fromRGB(80, 68, 64),
}

local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	o.Parent = parent
	return o
end
local function corner(o, r) new("UICorner", { CornerRadius = UDim.new(0, r) }, o) end
local function stroke(o, col, t) return new("UIStroke", { Color = col, Thickness = t }, o) end
local function fireStroke(o, t)
	local s = stroke(o, C.orange, t)
	new("UIGradient", {
		Color = ColorSequence.new(Color3.fromRGB(255, 210, 60), Color3.fromRGB(255, 70, 10)), Rotation = 90,
	}, s)
	return s
end
local function label(parent, text, size, pos, sz, col, bold)
	return new("TextLabel", {
		BackgroundTransparency = 1, Text = text, TextSize = size,
		Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham,
		TextColor3 = col or C.text, TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd, Position = pos, Size = sz,
	}, parent)
end

local old = playerGui:FindFirstChild("HalloweenMenu")
if old then old:Destroy() end

local gui = new("ScreenGui", { Name = "HalloweenMenu", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1 }, playerGui)

-- ===== Khung chính =====
local main = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(700, 440), BackgroundColor3 = C.bg,
}, gui)
corner(main, 16)
local menuScale = new("UIScale", { Scale = 1 }, main)
local function fitMenuToScreen()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local viewport = camera.ViewportSize
    menuScale.Scale = math.clamp(math.min((viewport.X - 16) / 700, (viewport.Y - 16) / 440), 0.45, 1)
end
fitMenuToScreen()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fitMenuToScreen)
end
fireStroke(main, 3)
new("UIGradient", {
	Color = ColorSequence.new(Color3.fromRGB(34, 12, 6), Color3.fromRGB(10, 6, 6)), Rotation = 90,
}, main)
local function pumpkin(pos, anchor)
	local l = new("TextLabel", {
		BackgroundTransparency = 1, Text = "🎃", TextSize = 46, ZIndex = 20,
		AnchorPoint = anchor, Position = pos, Size = UDim2.fromOffset(52, 52),
	}, main)
	return l
end
pumpkin(UDim2.new(0, 6, 0, 8), Vector2.new(0.5, 0.5))
pumpkin(UDim2.new(1, -6, 1, -8), Vector2.new(0.5, 0.5))
-- Bí ngô trang trí thêm ở viền trên/dưới menu
local function pumpkinDecoration(text, pos, size, rotation)
	local p = new("TextLabel", {
		BackgroundTransparency = 1, Text = text, TextSize = size,
		Rotation = rotation or 0, ZIndex = 5,
		AnchorPoint = Vector2.new(0.5, 0.5), Position = pos,
		Size = UDim2.fromOffset(size + 12, size + 12),
	}, main)
	return p
end
pumpkinDecoration("🎃", UDim2.new(0, 178, 0, 6), 28, -12)
pumpkinDecoration("🦇", UDim2.new(0.5, 0, 0, 5), 24, 0)
pumpkinDecoration("🎃", UDim2.new(1, -178, 1, -5), 30, 12)
pumpkinDecoration("🕸️", UDim2.new(0, 8, 1, -58), 26, 0)

-- ===== Sidebar =====
local side = new("Frame", {
	Position = UDim2.fromOffset(10, 10), Size = UDim2.fromOffset(174, 420), BackgroundColor3 = C.panel,
}, main)
corner(side, 12)
fireStroke(side, 2)

label(side, "🎃 Halloween", 20, UDim2.fromOffset(12, 8), UDim2.new(1, -24, 0, 26), C.orange, true)
label(side, "Blox Fruits  v1.0", 12, UDim2.fromOffset(14, 34), UDim2.new(1, -24, 0, 16), C.sub)

local tabList = new("ScrollingFrame", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(8, 62), Size = UDim2.new(1, -16, 1, -134),
	ScrollBarThickness = 3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, BorderSizePixel = 0,
}, side)
new("UIListLayout", { Padding = UDim.new(0, 4) }, tabList)

-- ===== Hồ sơ người chơi (dưới sidebar) =====
do
	local prof = new("Frame", {
		Position = UDim2.new(0, 8, 1, -58), Size = UDim2.new(1, -16, 0, 50), BackgroundColor3 = C.bg,
	}, side)
	corner(prof, 10)
	fireStroke(prof, 1.5)
	local av = new("ImageLabel", {
		Position = UDim2.fromOffset(8, 7), Size = UDim2.fromOffset(36, 36), BackgroundColor3 = C.card,
	}, prof)
	corner(av, 18)
	task.spawn(function()
		local ok, img = pcall(Players.GetUserThumbnailAsync, Players, player.UserId,
			Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
		if ok then av.Image = img end
	end)
	label(prof, player.DisplayName, 13, UDim2.fromOffset(52, 8), UDim2.new(1, -58, 0, 18), C.text, true)
	label(prof, "Blox Fruits", 11, UDim2.fromOffset(52, 27), UDim2.new(1, -58, 0, 14), C.sub)
end

-- ===== Nội dung =====
local content = new("Frame", {
	Position = UDim2.fromOffset(192, 10), Size = UDim2.fromOffset(498, 420), BackgroundTransparency = 1,
}, main)

local header = new("Frame", { Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = C.panel }, content)
corner(header, 12)
fireStroke(header, 2)
local title = label(header, "General", 17, UDim2.fromOffset(14, 0), UDim2.new(0, 150, 1, 0), C.text, true)
local headerLogo = new("ImageLabel", {
	Name = "HubLogo", BackgroundTransparency = 1,
	Position = UDim2.fromOffset(8, 6), Size = UDim2.fromOffset(30, 30),
	Image = "rbxassetid://105974078675706", ScaleType = Enum.ScaleType.Fit,
}, header)
title.Position = UDim2.fromOffset(44, 0)
title.Size = UDim2.new(0, 125, 1, 0)

local search = new("TextBox", {
	Position = UDim2.new(1, -250, 0.5, -15), Size = UDim2.fromOffset(150, 30), BackgroundColor3 = C.bg,
	PlaceholderText = "Search", PlaceholderColor3 = C.sub, Text = "", TextColor3 = C.text,
	Font = Enum.Font.Gotham, TextSize = 13, ClearTextOnFocus = false,
}, header)
corner(search, 8)
stroke(search, C.orange, 1)

local function headerButton(text, x)
	local b = new("TextButton", {
		Position = UDim2.new(1, x, 0.5, -15), Size = UDim2.fromOffset(34, 30), BackgroundColor3 = C.bg,
		Text = text, TextColor3 = C.orange, Font = Enum.Font.GothamBold, TextSize = 16,
	}, header)
	corner(b, 8)
	stroke(b, C.orange, 1)
	return b
end
local minBtn = headerButton("-", -84)
local closeBtn = headerButton("X", -44)
local toggleButton
-- Nút thu nhỏ và đóng đều ẩn menu, không hủy GUI.
local function hideMenu()
	main.Visible = false
	toggleButton.Visible = true
end
minBtn.MouseButton1Click:Connect(hideMenu)
closeBtn.MouseButton1Click:Connect(hideMenu)

-- Nút logo nổi để mở/đóng menu, dùng được cả chuột và cảm ứng.
toggleButton = new("ImageButton", {
	Name = "HalloweenToggleButton", Size = UDim2.fromOffset(54, 54),
	Position = UDim2.new(0, 18, 0.5, -27), BackgroundColor3 = C.panel,
	Image = "rbxassetid://105974078675706", ScaleType = Enum.ScaleType.Fit,
	AutoButtonColor = true, ZIndex = 50, Visible = false,
}, gui)
corner(toggleButton, 27)
fireStroke(toggleButton, 2)
toggleButton.MouseButton1Click:Connect(function()
	main.Visible = true
	toggleButton.Visible = false
end)

local pageHolder = new("Frame", {
	Position = UDim2.fromOffset(0, 52), Size = UDim2.new(1, 0, 1, -52), BackgroundTransparency = 1,
}, content)

-- ===== Kéo menu bằng header =====
do
	local dragging, startPos, startMouse
	header.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, startPos, startMouse = true, main.Position, i.Position
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - startMouse
			main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
end

-- ===== Dòng điều khiển =====
local function addRow(card, section, key, value, rows)
	local row = new("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1 }, card)
	label(row, key, 13, UDim2.fromOffset(0, 0), UDim2.new(1, -84, 1, 0))
	rows[#rows + 1] = { frame = row, name = key:lower() }

	if type(value) == "boolean" then
		local sw = new("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(40, 20),
			Text = "", AutoButtonColor = false, BackgroundColor3 = value and C.orange or C.off,
		}, row)
		corner(sw, 10)
		local knob = new("Frame", {
			Size = UDim2.fromOffset(14, 14), BackgroundColor3 = Color3.new(1, 1, 1),
			Position = value and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3),
		}, sw)
		corner(knob, 7)
		sw.MouseButton1Click:Connect(function()
			local v = not cfg[section][key]
			cfg[section][key] = v
			local info = TweenInfo.new(0.15)
			TweenService:Create(sw, info, { BackgroundColor3 = v and C.orange or C.off }):Play()
			TweenService:Create(knob, info, { Position = v and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3) }):Play()
		end)
	else
		local box = new("TextBox", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(76, 22),
			BackgroundColor3 = C.bg, Text = tostring(value), TextColor3 = C.yellow,
			Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false,
		}, row)
		corner(box, 6)
		stroke(box, C.orange, 1)
		box.FocusLost:Connect(function()
			local cur = cfg[section][key]
			if type(cur) == "number" then
				local n = tonumber(box.Text)
				if n then cfg[section][key] = n else box.Text = tostring(cur) end
			else
				cfg[section][key] = box.Text
			end
		end)
	end
end

local function makeColumn(parent, xScale, xOffset)
	local col = new("ScrollingFrame", {
		BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
		Position = UDim2.new(xScale, xOffset, 0, 0), Size = UDim2.new(0.5, -4, 1, 0),
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
	}, parent)
	new("UIListLayout", { Padding = UDim.new(0, 8) }, col)
	return col
end

local function makeCard(col, titleText)
	local card = new("Frame", {
		Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = C.card,
	}, col)
	corner(card, 12)
	fireStroke(card, 2)
	new("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8) }, card)
	new("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, card)
	local t = label(card, "🎃 " .. titleText, 14, UDim2.new(), UDim2.new(1, 0, 0, 26), C.orange, true)
	t.LayoutOrder = -1
	local chev = new("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(22, 22),
		BackgroundColor3 = C.bg, Text = "v", TextColor3 = C.orange, Font = Enum.Font.GothamBold, TextSize = 12,
	}, t)
	corner(chev, 11)
	stroke(chev, C.orange, 1)
	local open = true
	chev.MouseButton1Click:Connect(function()
		open = not open
		chev.Text = open and "v" or ">"
		for _, c in ipairs(card:GetChildren()) do
			if c:IsA("Frame") then c.Visible = open end
		end
	end)
	return card
end

-- ===== Trang =====
local pages, current = {}, nil

local function buildPage(section)
	local data = cfg[section]
	local page = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false }, pageHolder)
	local rows = {}
	local keys = {}
	for k, v in pairs(data) do
		local t = type(v)
		if t == "boolean" or t == "number" or t == "string" then keys[#keys + 1] = k end
	end
	table.sort(keys)
	local half = math.ceil(#keys / 2)
	local colL, colR = makeColumn(page, 0, 0), makeColumn(page, 0.5, 4)
	local cardL, cardR = makeCard(colL, section), makeCard(colR, section)
	for i, k in ipairs(keys) do
		addRow(i <= half and cardL or cardR, section, k, data[k], rows)
	end
	pages[section] = { frame = page, rows = rows }
end

local tabButtons = {}
local function selectTab(section)
	if current then pages[current].frame.Visible = false; tabButtons[current].BackgroundColor3 = C.panel end
	if not pages[section] then buildPage(section) end
	current = section
	pages[section].frame.Visible = true
	tabButtons[section].BackgroundColor3 = Color3.fromRGB(120, 60, 10)
	title.Text = section
	search.Text = ""
end

search:GetPropertyChangedSignal("Text"):Connect(function()
	if not current then return end
	local q = search.Text:lower()
	for _, r in ipairs(pages[current].rows) do
		r.frame.Visible = q == "" or r.name:find(q, 1, true) ~= nil
	end
end)

local order = {
	"General", "Farm", "Mastery", "Setting Farm", "PvP", "Melee", "Escape", "Skills",
	"Stats", "Player", "Movement", "Quest", "World", "Boss", "Fruit", "Sword",
	"Inventory", "Haki", "Observation", "Race", "Draco", "Raid", "Dungeon", "Boat",
	"SeaEvent", "Leviathan", "Mirage", "Kitsune", "Prehistoric", "Fishing", "Chest",
	"Items", "Hop", "ESP", "Webhook", "Misc",
}
local icons = {
	General = "🌐", Farm = "🌾", Mastery = "⭐", ["Setting Farm"] = "⚙", PvP = "⚔", Player = "👤",
	Movement = "📍", Quest = "📜", Boss = "💀", Fruit = "🍎", Sword = "🗡", Raid = "🔥",
	Fishing = "🎣", Chest = "📦", Items = "🎒", Hop = "🔄", ESP = "👁", Webhook = "🔔", Misc = "🎃",
	Escape = "🛡", Stats = "📊", Inventory = "🎒", Observation = "👁", Draco = "🐉",
	Leviathan = "🐋", Mirage = "🌫", Kitsune = "🦊", Prehistoric = "🌋",
}

for _, section in ipairs(order) do
	if type(cfg[section]) == "table" then
		local b = new("TextButton", {
			Size = UDim2.new(1, -4, 0, 32), BackgroundColor3 = C.panel, AutoButtonColor = true,
			Text = "  " .. (icons[section] or "🎃") .. "  " .. section, TextColor3 = C.text,
			Font = Enum.Font.Gotham, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
		}, tabList)
		corner(b, 8)
		tabButtons[section] = b
		b.MouseButton1Click:Connect(function() selectTab(section) end)
	end
end

selectTab("General")

-- ===== Phím tắt ẩn/hiện menu =====
local keyName = (cfg.General and cfg.General["Menu Keybind"]) or "LeftControl"
local ok, keyCode = pcall(function() return Enum.KeyCode[keyName] end)
if not ok or not keyCode then keyCode = Enum.KeyCode.LeftControl end
if keyCode then
	UIS.InputBegan:Connect(function(input, processed)
		if not processed and input.KeyCode == keyCode then
			main.Visible = not main.Visible
			toggleButton.Visible = not main.Visible
		end
	end)
end

-- Bản UI an toàn cho Roblox Studio: các công tắc lưu trạng thái trong ENV.Halloween.
-- Chưa gắn hành động tự động vào game; hãy triển khai logic hợp lệ trong experience của bạn.

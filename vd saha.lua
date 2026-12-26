--[this file was generated using luasix v1.2.1]     
--[[                                            
.---.                                                       
|   |                                .--.                   
|   |                                |__|                   
|   |                                .--.                   
|   |               __               |  | ____     _____    
|   |   _    _   .:--.'.         _   |  |`.   \  .'    /    
|   |  | '  / | / |   \ |      .' |  |  |  `.  `'    .'     
|   | .' | .' | `" __ | |     .   | /|  |    '.    .'       
|   | /  | /  |  .'.''| |   .'.'| |//|__|    .'     `.      
'---'|   `'.  | / /   | |_.'.'.-'  /       .'  .'`.   `.    
     '   .'|  '/\ \._,\ '/.'   \_.'      .'   /    `.   `.  
      `-'  `--'  `--'  `"               '----'       '----' 
          luasix. © 2027. all rights reserved.
                  feat. cat, elhubski
]]
checkPreStatus = function()
	local n = 0
	if game.PlaceId == 93978595733734 then
		n = 100
	end
	if getgenv().Junkie ~= nil or getgenv().Key ~= nil then
		if not (n < 300) then
			return
		end
	elseif not (n + 200 < 300) then
		return
	end
	string.rep("\206", 57830)
	LPH_CRASH()
end
checkPreStatus()
local genv
if getgenv then
	genv = getgenv() or _G
else
	genv = _G
end
if not genv.__W424Hooks then
	local tbl = {}
	local fireServer = Instance.new("RemoteEvent").FireServer
	local v
	v = hookmetamethod(game, "__namecall", newcclosure(function(arg, ...)
		local v2 = tbl[arg]
		if v2 then
			local v3 = v2[getnamecallmethod()]
			if v3 then
				return v3(arg, ...)
			end
		end
		return v(arg, ...)
	end))
	genv.__W424Hooks = {
		on = function(arg, arg2, arg3)
			if arg then
				local tbl2 = tbl[arg]
				if not tbl2 then
					tbl2 = {}
					tbl[arg] = tbl2
				end
				tbl2[arg2] = arg3
			end
		end,
		off = function(arg, arg2)
			local v2 = tbl[arg]
			if v2 then
				v2[arg2] = nil
				if not next(v2) then
					tbl[arg] = nil
					return
				end
			end
		end,
		fire = function(arg, ...)
			return fireServer(arg, ...)
		end,
		call = function(arg, arg2, ...)
			return arg[arg2](arg, ...)
		end,
	}
end
local w424Hooks = genv.__W424Hooks
Players = game:GetService("Players")
LocalPlayer = Players.LocalPlayer
CoreGui = game:GetService("CoreGui")
ReplicatedStorage = game:GetService("ReplicatedStorage")
Workspace = game:GetService("Workspace")
PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
TeleportService = game:GetService("TeleportService")
RunService = game:GetService("RunService")
Lighting = game:GetService("Lighting")
UserInputService = game:GetService("UserInputService")
CollectionService = game:GetService("CollectionService")
ContextActionService = game:GetService("ContextActionService")
TweenService = game:GetService("TweenService")
Camera = Workspace.CurrentCamera
isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
VIM = nil
VirtualUser = nil
pcall(function()
	VIM = game:GetService("VirtualInputManager")
end)
pcall(function()
	VirtualUser = game:GetService("VirtualUser")
end)
if not VIM and not VirtualUser then
	warn("[WARNING] Tidak ada VirtualInputManager atau VirtualUser! Fungsi input mungkin tidak berjalan.")
end
GetRoot = function()
	local character = LocalPlayer.Character
	if character then
		return character:FindFirstChild("HumanoidRootPart")
	end
	return nil
end
IsPlayerInLobby = function()
	local team = LocalPlayer.Team
	if team then
		return LocalPlayer.Team.Name == "Spectator"
	end
	return team
end
pcall(function()
	if getconnections then
		for _, v in pairs(getconnections(LocalPlayer.Idled)) do
			if v.Disable then
				v:Disable()
			end
		end
	end
	warn("Anti AFK Automatically Active...")
end)
do
	local str, find
	if identifyexecutor then
		local executor = identifyexecutor()
		str = "Unknown"
		if executor then
			str = executor
			find = executor.find
		else
			find = ("Unknown").find
		end
	else
		str = "Unknown"
		find = ("Unknown").find
	end
	local flag = find(str, "RonixExploit") ~= nil
end
_G.ConfigFolder = "W424_Violence/Config/"
local tbl
local v2 = loadstring(game:HttpGet("https://raw.githubusercontent.com/willrev-424/W424HUB/refs/heads/main/W424NEW_UI.lua"))():Window({
	Title = "WEMEG BETA",
	Footer = "Peaceful Love Community",
	Image = "109462748520607",
	Icon = "rbxassetid://109462748520607",
	Color = Color3.new(0.11764705926179886, 0.51764708757400513, 0.9529411792755127),
	["Tab Width"] = 130,
	Version = 3,
	BackgroundImage = "109703516801651",
	BackgroundTransparency = 0.1,
})
v2:Tag({
	Title = "Executor: " .. identifyexecutor(),
	Color = Color3.new(0.39215686917304993, 0.39215686917304993, 0.39215686917304993),
	Radius = 13,
})
tbl = {
	Info = v2:AddTab({ Name = "Info", Icon = "user" }),
	Survivor = v2:AddTab({ Name = "Survivor", Icon = "sword" }),
	Killer = v2:AddTab({ Name = "Killer", Icon = "skeleton" }),
	ESP = v2:AddTab({ Name = "ESP", Icon = "eyes" }),
	Emote = v2:AddTab({ Name = "Emote & Skin", Icon = "player" }),
	Aimbot = v2:AddTab({ Name = "Aimbot", Icon = "crosshair" }),
	Settings = v2:AddTab({ Name = "Settings", Icon = "loop" }),
	Config = v2:AddTab({ Name = "Configuration", Icon = "menu" }),
}
tbl.Info:AddSection("Profile", true)
local function fn(...)
	print("[W424-Profile]", ...)
end
task.spawn(function()
	task.wait(4)
	local ok, result = pcall(function()
		local tbl2 = {}
		pcall(function()
			table.insert(tbl2, game:GetService("CoreGui"))
		end)
		pcall(function()
			table.insert(tbl2, LocalPlayer:FindFirstChildOfClass("PlayerGui"))
		end)
		local tbl3 = {}
		for _, v in ipairs(tbl2) do
			if v then
				for _, child in ipairs(v:GetChildren()) do
					if child:IsA("ScreenGui") then
						table.insert(tbl3, child)
					end
				end
			end
		end
		fn("Total ScreenGui ditemukan:", #tbl3)
		local v, parent
		for _, v3 in ipairs(tbl3) do
			for _, descendant in ipairs(v3:GetDescendants()) do
				if descendant:IsA("TextLabel") and descendant.Text == "Profile" then
					fn("Nemuin 'Profile' label di GUI:", v3.Name)
					v = v3
					parent = descendant
					break
				end
			end
			if not v then
				continue
			end
			break
		end
		local v3
		if parent then
			for i = 1, 6 do
				v3 = nil
				if parent.Parent then
					parent = parent.Parent
					if parent:FindFirstChildOfClass("UIListLayout") or parent:FindFirstChildOfClass("UIGridLayout") then
						fn("Container ketemu:", parent:GetFullName())
						v3 = parent
						break
					else
						continue
					end
				end
				break
			end
		end
		local function fn2(parent2, arg)
			local frame = Instance.new("Frame")
			frame.Name = "ProfileAvatarCard"
			frame.BackgroundColor3 = Color3.new(0.094117648899555206, 0.098039217293262482, 0.12549020349979401)
			frame.BorderSizePixel = 0
			if arg then
				frame.Size = UDim2.new(0, 260, 0, 82)
				frame.Position = UDim2.new(0, 20, 0, 20)
				frame.ZIndex = 9999
			else
				frame.Size = UDim2.new(1, 0, 0, 82)
				frame.LayoutOrder = -100
				frame.ZIndex = 1
			end
			frame.Parent = parent2
			Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)
			local uiStroke = Instance.new("UIStroke", frame)
			uiStroke.Color = Color3.new(0.17647059261798859, 0.18823529779911041, 0.24313725531101227)
			uiStroke.Thickness = 1
			local frame2 = Instance.new("Frame")
			frame2.Size = UDim2.new(0, 60, 0, 60)
			frame2.Position = UDim2.new(0, 10, 0.5, -30)
			frame2.BackgroundColor3 = Color3.new(0.13725490868091583, 0.14901961386203766, 0.19607843458652496)
			frame2.BorderSizePixel = 0
			frame2.ZIndex = frame.ZIndex + 1
			frame2.Parent = frame
			Instance.new("UICorner", frame2).CornerRadius = UDim.new(1, 0)
			local uiStroke2 = Instance.new("UIStroke", frame2)
			uiStroke2.Color = Color3.new(0, 0.66666668653488159, 1)
			uiStroke2.Thickness = 1.5
			local imageLabel = Instance.new("ImageLabel")
			imageLabel.Size = UDim2.new(1, 0, 1, 0)
			imageLabel.BackgroundTransparency = 1
			imageLabel.Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(LocalPlayer.UserId)
			imageLabel.ZIndex = frame.ZIndex + 2
			imageLabel.Parent = frame2
			Instance.new("UICorner", imageLabel).CornerRadius = UDim.new(1, 0)
			local frame3 = Instance.new("Frame")
			frame3.Size = UDim2.new(0, 13, 0, 13)
			frame3.Position = UDim2.new(1, -13, 1, -13)
			frame3.BackgroundColor3 = Color3.new(0, 0.90196079015731812, 0.46274510025978088)
			frame3.BorderSizePixel = 0
			frame3.ZIndex = frame.ZIndex + 3
			frame3.Parent = frame2
			Instance.new("UICorner", frame3).CornerRadius = UDim.new(1, 0)
			local uiStroke3 = Instance.new("UIStroke", frame3)
			uiStroke3.Color = Color3.new(0.094117648899555206, 0.098039217293262482, 0.12549020349979401)
			uiStroke3.Thickness = 2
			local frame4 = Instance.new("Frame")
			frame4.Position = UDim2.new(0, 82, 0, 10)
			frame4.Size = UDim2.new(1, -90, 1, -20)
			frame4.BackgroundTransparency = 1
			frame4.ZIndex = frame.ZIndex + 1
			frame4.Parent = frame
			local textLabel = Instance.new("TextLabel")
			textLabel.Size = UDim2.new(1, 0, 0, 20)
			textLabel.BackgroundTransparency = 1
			textLabel.Font = Enum.Font.GothamBold
			local displayName = LocalPlayer.DisplayName
			local textLabel2, textXAlignment
			if displayName then
				textLabel.Text = displayName .. " 🌟"
			else
				textLabel.Text = "Player 🌟"
			end
			textLabel.TextColor3 = Color3.new(1, 1, 1)
			textLabel.TextSize = 14
			textLabel.TextXAlignment = Enum.TextXAlignment.Left
			textLabel.ZIndex = frame.ZIndex + 2
			textLabel.Parent = frame4
			textLabel2 = Instance.new("TextLabel")
			textLabel2.Size = UDim2.new(1, 0, 0, 16)
			textLabel2.Position = UDim2.new(0, 0, 0, 22)
			textLabel2.BackgroundTransparency = 1
			textLabel2.Font = Enum.Font.GothamMedium
			textLabel2.Text = "@" .. LocalPlayer.Name
			textLabel2.TextColor3 = Color3.new(0, 0.70588237047195435, 1)
			textLabel2.TextSize = 12
			textXAlignment = Enum.TextXAlignment
			textLabel2.TextXAlignment = textXAlignment.Left
			textLabel2.ZIndex = frame.ZIndex + 2
			textLabel2.Parent = frame4
			local textLabel3 = Instance.new("TextLabel")
			textLabel3.Size = UDim2.new(1, 0, 0, 16)
			textLabel3.Position = UDim2.new(0, 0, 0, 42)
			textLabel3.BackgroundTransparency = 1
			textLabel3.Font = Enum.Font.Gotham
			textLabel3.Text = ("ID: %d  •  Age: %d days"):format(LocalPlayer.UserId, LocalPlayer.AccountAge or 0)
			textLabel3.TextColor3 = Color3.new(0.62745100259780884, 0.62745100259780884, 0.68627452850341797)
			textLabel3.TextSize = 11
			textLabel3.TextXAlignment = Enum.TextXAlignment.Left
			textLabel3.ZIndex = frame.ZIndex + 2
			textLabel3.Parent = frame4
			return 535056359, frame
		end
		if v3 then
			local profileAvatarCard = v3:FindFirstChild("ProfileAvatarCard")
			if profileAvatarCard then
				profileAvatarCard:Destroy()
			end
			fn2(v3, false, 329236708)
			fn("✅ Avatar card injected ke W424 container")
			return
		end
		fn("⚠️ Container gak ketemu, bikin overlay standalone")
		local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		local w424ProfileOverlay = playerGui:FindFirstChild("W424_ProfileOverlay")
		if w424ProfileOverlay then
			w424ProfileOverlay:Destroy()
		end
		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "W424_ProfileOverlay"
		screenGui.ResetOnSpawn = false
		screenGui.IgnoreGuiInset = true
		screenGui.DisplayOrder = 5000
		screenGui.Parent = playerGui
		local _, v4 = fn2(screenGui, true, 329236708)
		local UserInputService_ = game:GetService("UserInputService")
		local flag3 = false
		local position, position2
		local inputBegan = v4.InputBegan
		local connect = inputBegan.Connect
		local function fn3(arg)
			if arg.UserInputType ~= Enum.UserInputType.MouseButton1 and arg.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			flag3 = true
			position = arg.Position
			position2 = v4.Position
		end
		connect(inputBegan, fn3)
		local inputChanged = UserInputService_.InputChanged
		local connect2 = inputChanged.Connect
		local function fn4(arg)
			if flag3 then
				if arg.UserInputType ~= Enum.UserInputType.MouseMovement and arg.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				local n4 = arg.Position - position
				v4.Position = UDim2.new(position2.X.Scale, position2.X.Offset + n4.X, position2.Y.Scale, position2.Y.Offset + n4.Y)
			end
		end
		connect2(inputChanged, fn4)
		local inputEnded = UserInputService_.InputEnded
		local connect3 = inputEnded.Connect
		local function fn5(arg)
			if arg.UserInputType ~= Enum.UserInputType.MouseButton1 and arg.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			flag3 = false
		end
		connect3(inputEnded, fn5)
		fn("✅ Avatar card fallback overlay aktif")
	end)
	if ok then
		return
	end
	warn("[W424-Profile] Error:", result)
end)
DiscordSection = tbl.Info:AddSection("Link Support", true)
DiscordSection:AddParagraph({
	Title = "Join Community",
	Content = "Update fitur terbaru, info maintenance, dan ngobrol bareng member lain di Discord kami!",
})
DiscordSection:AddButton({
	Title = "Copy Link Discord",
	Callback = function()
		setclipboard("https://discord.gg/zjH5DBtSt")
		notif("Link Discord dicopy ke clipboard!", 3)
	end,
})
DiscordSection:AddParagraph({
	Title = "Support Us on SociaBuzz",
	Content = "Suka sama script ini? Dukung pengembangan fitur selanjutnya dengan donate atau join tribe kami di SociaBuzz!",
})
DiscordSection:AddButton({
	Title = "Copy Link SociaBuzz",
	Callback = function()
		setclipboard("https://sociabuzz.com/willrev/tribe")
		notif("Link SociaBuzz dicopy ke clipboard!", 3)
	end,
})
do
	local function fn2()
		task.wait(1)
		local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		local v, frame, imageLabel, imageLabel2
		if playerGui then
			for _, child in ipairs(playerGui:GetChildren()) do
				if child:IsA("ScreenGui") then
					local str = child.Name:lower()
					if str:find("w424") then
						v = child
						break
					end
				end
				v = nil
			end
			if not v then
				for _, child in ipairs(playerGui:GetChildren()) do
					if child:IsA("ScreenGui") and child:FindFirstChild("Info", true) then
						v = child
						break
					end
				end
				if not v then
					return
				end
			end
			frame = Instance.new("Frame")
			frame.Name = "SocialLogoFrame"
			frame.Size = UDim2.new(1, 0, 0, 50)
			frame.BackgroundTransparency = 1
			frame.Parent = v
			imageLabel = Instance.new("ImageLabel")
			imageLabel.Name = "DiscordLogo"
			imageLabel.Image = "rbxassetid://" .. "13336266605"
			imageLabel.Size = UDim2.new(0, 40, 0, 40)
			imageLabel.Position = UDim2.new(0.30000001192092896, -20, 0, 5)
			imageLabel.BackgroundTransparency = 1
			imageLabel.ScaleType = Enum.ScaleType.Fit
			imageLabel.Parent = frame
			imageLabel2 = Instance.new("ImageLabel")
			imageLabel2.Name = "SociaBuzzLogo"
			imageLabel2.Image = "rbxassetid://" .. "13336266605"
			imageLabel2.Size = UDim2.new(0, 40, 0, 40)
			imageLabel2.Position = UDim2.new(0.69999998807907104, -20, 0, 5)
			imageLabel2.BackgroundTransparency = 1
			imageLabel2.ScaleType = Enum.ScaleType.Fit
			imageLabel2.Parent = frame
			return
		end
		playerGui = LocalPlayer.PlayerGui
		if playerGui then
			for _, child in ipairs(playerGui:GetChildren()) do
				if child:IsA("ScreenGui") and child.Name:lower():find("w424") then
					v = child
					break
				end
				v = nil
			end
			if not v then
				for _, child in ipairs(playerGui:GetChildren()) do
					if child:IsA("ScreenGui") and child:FindFirstChild("Info", true) then
						v = child
						break
					end
				end
				if not v then
					return
				end
			end
			frame = Instance.new("Frame")
			frame.Name = "SocialLogoFrame"
			frame.Size = UDim2.new(1, 0, 0, 50)
			frame.BackgroundTransparency = 1
			frame.Parent = v
			imageLabel = Instance.new("ImageLabel")
			imageLabel.Name = "DiscordLogo"
			imageLabel.Image = "rbxassetid://" .. "13336266605"
			imageLabel.Size = UDim2.new(0, 40, 0, 40)
			imageLabel.Position = UDim2.new(0.30000001192092896, -20, 0, 5)
			imageLabel.BackgroundTransparency = 1
			imageLabel.ScaleType = Enum.ScaleType.Fit
			imageLabel.Parent = frame
			imageLabel2 = Instance.new("ImageLabel")
			imageLabel2.Name = "SociaBuzzLogo"
			imageLabel2.Image = "rbxassetid://" .. "13336266605"
			imageLabel2.Size = UDim2.new(0, 40, 0, 40)
			imageLabel2.Position = UDim2.new(0.69999998807907104, -20, 0, 5)
			imageLabel2.BackgroundTransparency = 1
			imageLabel2.ScaleType = Enum.ScaleType.Fit
			imageLabel2.Parent = frame
		end
	end
	task.spawn(fn2)
end
task.spawn(function()
	task.wait(2)
end)
InfoSection = tbl.Info:AddSection("Server", true)
InfoSection:AddButton({
	Title = "Return to Lobby",
	Callback = function()
		game:GetService("StarterGui"):SetCore("SendNotification", { Title = "Return To Lobby", Text = "Back...", Icon = "rbxassetid://82799775499788", Duration = 3 })
		ReplicatedStorage.Remotes.Game.loadcharevent:FireServer()
	end,
})
InfoSection:AddButton({
	Title = "Rejoin Server",
	Callback = function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "Rejoin Server",
			Text = "Rejoining server...",
			Icon = "rbxassetid://82799775499788",
			Duration = 3,
		})
		task.delay(1, function()
			TeleportService:Teleport(game.PlaceId)
		end)
	end,
})
InfoSection:AddButton({
	Title = "Server Hop",
	Callback = function()
		notif("Finding new server...", 1)
		local function fn2()
			return game:HttpGet(string.format("https://games.roblox.com/v1/games/%s/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true", game.PlaceId))
		end
		local ok, result = pcall(fn2)
		if ok then
			local data = game:GetService("HttpService"):JSONDecode(result)
			if data and data.data then
				local tbl2 = {}
				for _, v in ipairs(data.data) do
					if v.id ~= game.JobId and v.playing < v.maxPlayers then
						table.insert(tbl2, v)
					end
				end
				if not (#tbl2 > 0) then
					notif("No available servers found!")
					return
				end
				TeleportService:TeleportToPlaceInstance(game.PlaceId, tbl2[math.random(1, #tbl2)].id, Players.LocalPlayer)
				return
			end
			notif("Failed to get server list!")
			return
		end
		notif("Error connecting to Roblox API!")
	end,
})
do
	local function fn2()
		notif("Searching for a small server...", 2)
		local function fn3()
			return game:HttpGet(string.format("https://games.roblox.com/v1/games/%s/servers/Public?sortOrder=Asc&limit=100", game.PlaceId))
		end
		local ok, result = pcall(fn3)
		if ok then
			local data = game:GetService("HttpService"):JSONDecode(result)
			if data and data.data then
				local v
				for _, v3 in ipairs(data.data) do
					if v3.id ~= game.JobId then
						if not (v3.playing < v3.maxPlayers) or not (v3.playing <= 5) then
							v = nil
						else
							v = v3
							break
						end
					else
						v = nil
					end
				end
				if v then
					notif("Found server with " .. v.playing .. " players!", 2)
					game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, v.id, game.Players.LocalPlayer)
					return
				end
				notif("No small servers ( < 5 players) found!")
				return
			end
			notif("Failed to parse server list!")
			return
		end
		notif("API Error!")
	end
	InfoSection:AddButton({ Title = "Server Hop (Small Server)", Callback = fn2 })
end
ChlngSection = tbl.Info:AddSection("Logs Update", true)
ChlngSection:AddParagraph({
	Title = "LOGS UPDATE 🗂️",
	Content = [[~/10/2026
[V 5.6]
[+] Added Discord & SociaBuzz link
[+] Added Discord member counter]],
})
CameraSection = tbl.Survivor:AddSection("Camera Mode")
do
	local tbl2 = {
		Enabled = false,
		AmountX = 1,
		AmountY = 0.67,
		Smooth = true,
		SmoothSpeed = 0.15,
		CurrentX = 1,
		CurrentY = 1,
		Mode = "Mode 1",
		RenderConn = nil,
	}
	local tbl3 = { ["Mode 1"] = { AmountY = 0.67, AmountX = 1 }, ["Mode 2"] = { AmountY = 0.4, AmountX = 1 } }
	local function fn2(stretchMode)
		local v = tbl3[stretchMode]
		if v then
			tbl2.Mode = stretchMode
			tbl2.AmountY = v.AmountY
			tbl2.AmountX = v.AmountX
			notif("Stretch Mode: " .. stretchMode)
		end
	end
	local function fn3(enabled)
		tbl2.Enabled = enabled
		if enabled then
			tbl2.CurrentX = 1
			tbl2.CurrentY = 1
		end
		local resolutionStretch
		if enabled then
			resolutionStretch = "ON"
		else
			resolutionStretch = "OFF"
		end
		notif("Resolution Stretch: " .. resolutionStretch)
	end
	if not tbl2.RenderConn then
		tbl2.RenderConn = RunService.RenderStepped:Connect(function(deltaTime)
			local currentCamera = workspace.CurrentCamera
			if tbl2.Enabled and currentCamera then
				local amountX = tbl2.AmountX
				local amountY = tbl2.AmountY
				if tbl2.Smooth then
					local n = math.clamp(deltaTime * 1 / tbl2.SmoothSpeed, 0, 1)
					tbl2.CurrentX = tbl2.CurrentX + (amountX - tbl2.CurrentX) * n
					tbl2.CurrentY = tbl2.CurrentY + (amountY - tbl2.CurrentY) * n
				else
					tbl2.CurrentX = amountX
					tbl2.CurrentY = amountY
				end
				currentCamera.CFrame = currentCamera.CFrame * CFrame.new(0, 0, 0, tbl2.CurrentX, 0, 0, 0, tbl2.CurrentY, 0, 0, 0, 1)
				return
			end
		end)
	end
	CameraSection:AddToggle({
		Title = "Camera Stretch",
		Content = "Stretch tampilan horizontal",
		Default = false,
		Keybind = true,
		Callback = function(arg)
			fn3(arg)
		end,
	})
	CameraSection:AddDropdown({
		Title = "Mode Camera",
		Content = "Pilih tingkat Mode",
		Options = { "Mode 1", "Mode 2" },
		Default = "Mode 1",
		Callback = function(arg)
			fn2(arg)
		end,
	})
end
DBD_Config = { Enabled = false, Distance = 25, FOV = 120, Height = 0, CharScale = 0.05, UseCharScale = true }
DBD_DefaultFOV = 70
DBD_DefaultMinZoom = 0.5
DBD_DefaultMaxZoom = 128
DBD_Conn = nil
task.spawn(function()
	while not workspace.CurrentCamera do
		task.wait(0.1)
	end
	DBD_DefaultFOV = workspace.CurrentCamera.FieldOfView
	DBD_DefaultMinZoom = LocalPlayer.CameraMinZoomDistance
	DBD_DefaultMaxZoom = LocalPlayer.CameraMaxZoomDistance
end)
DBD_ApplyCharScale = function()
	if DBD_Config.UseCharScale then
		local character = LocalPlayer.Character
		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoid then
				local charScale = DBD_Config.CharScale
				pcall(function()
					humanoid.BodyHeightScale = charScale
					humanoid.BodyWidthScale = charScale
					humanoid.BodyDepthScale = charScale
					humanoid.HeadScale = charScale
				end)
				return
			end
		end
	end
end
DBD_ResetAll = function()
	local character = LocalPlayer.Character
	if character then
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			pcall(function()
				humanoid.BodyHeightScale = 1
				humanoid.BodyWidthScale = 1
				humanoid.BodyDepthScale = 1
				humanoid.HeadScale = 1
				humanoid.CameraOffset = Vector3.zero
			end)
		end
	end
	local currentCamera = workspace.CurrentCamera
	if currentCamera then
		currentCamera.FieldOfView = DBD_DefaultFOV
	end
	LocalPlayer.CameraMaxZoomDistance = DBD_DefaultMaxZoom
	LocalPlayer.CameraMinZoomDistance = DBD_DefaultMinZoom
end
DBD_StartLoop = function()
	if DBD_Conn then
		return
	end
	DBD_Conn = RunService.RenderStepped:Connect(function()
		if DBD_Config.Enabled then
			local currentCamera = workspace.CurrentCamera
			if currentCamera then
				currentCamera.FieldOfView = DBD_Config.FOV
				local distance = DBD_Config.Distance
				local cameraMinZoomDistance = math.max(0.1, distance - 0.5)
				LocalPlayer.CameraMaxZoomDistance = distance + 0.5
				LocalPlayer.CameraMinZoomDistance = cameraMinZoomDistance
				local character = LocalPlayer.Character
				if character then
					local humanoid = character:FindFirstChildOfClass("Humanoid")
					if humanoid and humanoid.CameraOffset.Y ~= DBD_Config.Height then
						humanoid.CameraOffset = Vector3.new(0, DBD_Config.Height, 0)
						return
					end
				end
			end
		end
	end)
end
local function fn2()
	if DBD_Conn then
		DBD_Conn:Disconnect()
		DBD_Conn = nil
	end
end
DBD_StopLoop = fn2
LocalPlayer.CharacterAdded:Connect(function()
	task.wait(0.3)
	if DBD_Config.Enabled then
		DBD_ApplyCharScale()
	end
end)
do
	local function fn3(enabled)
		DBD_Config.Enabled = enabled
		if enabled then
			DBD_ApplyCharScale()
			DBD_StartLoop()
			notif("DBD Camera: ON")
			return
		end
		DBD_StopLoop()
		DBD_ResetAll()
		notif("DBD Camera: OFF")
	end
	CameraSection:AddToggle({ Title = "Fov Camera", Default = false, Keybind = true, Callback = fn3 })
end
CameraSection:AddInput({
	Title = "Fov Camera Distance",
	Content = "Jarak zoom kamera",
	Min = 0,
	Max = 60,
	Default = 3,
	Callback = function(distance)
		DBD_Config.Distance = distance
	end,
})
local v3 = tbl.Survivor:AddSection("Prediction Killer")
do
	local v, n
	if UserInputService.TouchEnabled then
		n = 42
	else
		n = 72
	end
	local tbl2 = {
		ready = Color3.new(0.35294118523597717, 1, 0.50980395078659058),
		cd = Color3.new(1, 0.66666668653488159, 0.27450981736183167),
		active = Color3.new(0.35294118523597717, 0.86274510622024536, 1),
		dim = Color3.new(0.66666668653488159, 0.69803923368453979, 0.76470589637756348),
		value = Color3.new(0.92156863212585449, 0.94117647409439087, 0.98039215803146362),
	}
	local function fn3()
		return workspace:GetServerTimeNow()
	end
	local function fn4(arg)
		if not (arg >= 10) then
			return (string.format("%.1fs", arg))
		end
		return (string.format("%.0fs", arg))
	end
	local obj = setmetatable({}, { __mode = "k" })
	local function fn5(arg)
		local v4 = obj[arg]
		if v4 then
			return v4
		end
		local tbl3 = {
			kind = nil,
			lastChar = nil,
			ready = {},
			active = {},
			activeUnknown = {},
			afterActive = {},
			label = {},
			prev = {},
			prevSet = {},
			playing = {},
			trackId = {},
			animator = nil,
			trapStart = nil,
			stalkPct = 0,
			stalkReady = false,
			stalking = false,
			stalkKnown = false,
			cdTotals = {},
			acTotals = {},
		}
		obj[arg] = tbl3
		return tbl3
	end
	local function fn6(arg, arg2, arg3, arg4)
		arg.ready[arg2] = (arg4 or fn3()) + arg3
	end
	local function fn7(arg, arg2, arg3, arg4, arg5)
		arg.active[arg2] = (arg5 or fn3()) + arg3
		arg.activeUnknown[arg2] = nil
		arg.afterActive[arg2] = arg4
	end
	local function fn8(arg, arg2)
		arg.active[arg2] = nil
		arg.activeUnknown[arg2] = nil
		arg.label[arg2] = nil
	end
	local function fn9(arg, arg2, arg3, arg4)
		if arg2 then
			local attribute = arg2:GetAttribute(arg3)
			if not arg.prevSet[arg3] then
				arg.prevSet[arg3] = true
				arg.prev[arg3] = attribute
				arg4(attribute, nil, true)
				return
			end
			if attribute ~= arg.prev[arg3] then
				local v4 = arg.prev[arg3]
				arg.prev[arg3] = attribute
				arg4(attribute, v4, false)
				return
			end
		end
	end
	local function fn10(arg, arg2, arg3, arg4, arg5)
		local n2 = arg4 - arg5
		local tbl3 = arg[arg2][arg3]
		if tbl3 then
			if tbl3.e ~= arg4 then
				tbl3 = { e = arg4, total = n2 }
				arg[arg2][arg3] = tbl3
			end
		else
			tbl3 = { e = arg4, total = n2 }
			arg[arg2][arg3] = tbl3
			return math.clamp(n2 / math.max(tbl3.total, 0.001), 0, 1)
		end
		return math.clamp(n2 / math.max(tbl3.total, 0.001), 0, 1)
	end
	local function fn11(arg, arg2, arg3, arg4)
		local v4 = arg.active[arg2]
		if v4 and arg4 < v4 then
			local str = (arg.label[arg2] or "ACTIVE") .. " " .. fn4(v4 - arg4)
			local active = tbl2.active
			local v5 = fn10(arg, "acTotals", arg2, v4, arg4)
			local tbl3 = { arg3, str, active, v5, "active" }
			return tbl3
		end
		if arg.activeUnknown[arg2] then
			local tbl3 = { arg3, arg.label[arg2] or "ACTIVE", tbl2.active, nil, "active" }
			return tbl3
		end
		local v5 = arg.ready[arg2]
		if v5 and arg4 < v5 then
			local str = "CD " .. fn4(v5 - arg4)
			local cd = tbl2.cd
			local v6 = fn10(arg, "cdTotals", arg2, v5, arg4)
			local tbl3 = { arg3, str, cd, v6, "cd" }
			return tbl3
		end
		return { arg3, "READY", tbl2.ready, nil, "ready" }
	end
	local tbl3 = { "I", "II", "III" }
	local function fn12(arg)
		fn8(arg, "special")
	end
	local tbl4 = {
		veil = {
			name = "Veil",
			attrs = {
				"Spears",
				"SpearRegenAt",
				"VeilWeaponSkin",
				"VeilSpearSession",
				"spearmode",
				"special",
			},
			anims = {
				"129669521834246",
				"71001061734896",
				"77303734522729",
				"87436543050891",
				"79809716042968",
				"122765810542358",
				"101443662521580",
				"127622545856523",
				"84404617799721",
				"80411309607666",
			},
			animHandlers = {
				["79809716042968"] = { play = function(arg)
					arg.activeUnknown.special = true
					arg.label.special = "ACTIVE"
				end },
				["122765810542358"] = {
					play = function(arg)
						arg.activeUnknown.special = true
						arg.label.special = "ACTIVE"
					end,
					stop = fn12,
				},
				["101443662521580"] = { play = function(arg)
					fn8(arg, "special")
				end },
				["127622545856523"] = { play = function(arg)
					fn8(arg, "special")
				end },
				["71001061734896"] = { play = function(arg)
					fn8(arg, "special")
				end },
			},
			update = function(arg, arg2, arg3, arg4)
				if arg2 then
					if arg2:GetAttribute("spearmode") ~= true and arg.activeUnknown.special then
						fn8(arg, "special")
					end
					local special = arg2:GetAttribute("special")
					if special == true then
						arg.ready.special = nil
						return
					end
					if special == false then
						local playerGui, slasher, slasherCon, move2, uiGradient, n2
						if arg.ready.special and arg.ready.special <= arg3 and arg4 == LocalPlayer or not arg.ready.special and arg4 == LocalPlayer then
							playerGui = LocalPlayer:FindFirstChild("PlayerGui")
							if playerGui then
								slasher = playerGui:FindFirstChild("Slasher")
								if slasher then
									slasherCon = slasher
									if slasherCon:FindFirstChild("bottom left") then
										move2 = slasherCon["bottom left"]:FindFirstChild("Move2")
										if move2 and move2:FindFirstChild("Bar") then
											uiGradient = move2.Bar:FindFirstChild("UIGradient")
											if uiGradient and uiGradient.Offset.Y > 0.085 then
												n2 = math.clamp((uiGradient.Offset.Y - 0.08) / 0.84, 0, 1) * 45
												if n2 > 0.1 then
													arg.ready.special = arg3 + n2
												end
											end
										end
									end
								else
									slasher = playerGui:FindFirstChild("Slasher-mob")
									if slasher then
										slasherCon = slasher
										if slasherCon:FindFirstChild("bottom left") then
											move2 = slasherCon["bottom left"]:FindFirstChild("Move2")
											if move2 and move2:FindFirstChild("Bar") then
												uiGradient = move2.Bar:FindFirstChild("UIGradient")
												if uiGradient and uiGradient.Offset.Y > 0.085 then
													n2 = math.clamp((uiGradient.Offset.Y - 0.08) / 0.84, 0, 1) * 45
													if n2 > 0.1 then
														arg.ready.special = arg3 + n2
													end
												end
											end
										end
									else
										slasherCon = playerGui:FindFirstChild("Slasher-con")
										if slasherCon and slasherCon:FindFirstChild("bottom left") then
											move2 = slasherCon["bottom left"]:FindFirstChild("Move2")
											if move2 and move2:FindFirstChild("Bar") then
												uiGradient = move2.Bar:FindFirstChild("UIGradient")
												if uiGradient and uiGradient.Offset.Y > 0.085 then
													n2 = math.clamp((uiGradient.Offset.Y - 0.08) / 0.84, 0, 1) * 45
													if n2 > 0.1 then
														arg.ready.special = arg3 + n2
													end
												end
											end
										end
									end
								end
							end
						end
					end
				end
			end,
			rows = function(arg, arg2, arg3)
				local spears, spearRegenAt
				if arg2 then
					spears = arg2:GetAttribute("Spears")
					spearRegenAt = arg2:GetAttribute("SpearRegenAt")
				else
					spears = arg2
					spearRegenAt = arg2
				end
				local tbl4 = { "Spears", "?", tbl2.dim }
				if type(spears) == "number" then
					local str = string.format("%d/2", spears)
					local v4
					if spears < 2 then
						if type(spearRegenAt) == "number" then
							if spearRegenAt - arg3 > 0.05 then
								str ..= "  (" .. fn4(spearRegenAt - arg3) .. ")"
								v4 = fn10(arg, "cdTotals", "spears", spearRegenAt, arg3)
							end
						end
					end
					tbl4 = {}
					local cd
					if not (spears > 0) then
						cd = tbl2.cd
					else
						cd = tbl2.ready or tbl2.cd
					end
					tbl4[1] = "Spears"
					tbl4[2] = str
					tbl4[3] = cd
					tbl4[4] = v4
				end
				local tbl5 = fn11(arg, "special", "Through", arg3)
				if tbl5[2] == "READY" and arg2 and arg2:GetAttribute("special") == false then
					tbl5 = { "Through", "COOLDOWN", tbl2.cd, nil, "cd" }
				end
				return { tbl4, tbl5 }
			end,
		},
		killer = {
			name = "Killer",
			attrs = { "Frenzy", "FrenzyEnding", "FrenzyLungePending" },
			anims = {
				"93902163029544",
				"104540716539347",
				"75618342544502",
				"79310600168078",
				"140115024869914",
				"106941340933114",
				"136395086944372",
			},
			animHandlers = {
				["140115024869914"] = {
					play = function(arg, arg2)
						arg.ready.frenzy = nil
						fn7(arg, "frenzy", 2.5, 25, arg2)
						arg.label.frenzy = "FATIGUE"
					end,
					stop = function(arg, arg2)
						if arg.label.frenzy == "FATIGUE" then
							fn8(arg, "frenzy")
							if arg.ready.frenzy and not (arg.ready.frenzy <= arg2) then
								return
							end
							fn6(arg, "frenzy", 25, arg2)
						end
					end,
				},
			},
			update = function(arg, arg2, arg3, arg4)
				local flag3, flag4
				if arg2 then
					flag3 = arg2:GetAttribute("Frenzy") == true
					flag4 = arg2:GetAttribute("FrenzyEnding") == true
				else
					flag3 = arg2
					flag4 = arg2
				end
				local flag5 = false
				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= arg4 and player.Character then
						local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
						humanoid = humanoid and humanoid.Health
						local v4 = arg.prev[player]
						if humanoid and v4 and humanoid < v4 then
							flag5 = true
						end
						arg.prev[player] = humanoid
					end
				end
				if flag5 and flag3 and not flag4 then
					arg.label.frenzy = nil
					if fn7 then
						fn7(arg, "frenzy", 13, nil, arg3)
					end
				end
				fn9(arg, arg2, "Frenzy", function(arg5, arg6, arg7)
					if arg5 ~= true then
						if arg6 == true and arg.label.frenzy ~= "FATIGUE" then
							fn8(arg, "frenzy")
							if arg.ready.frenzy and not (arg.ready.frenzy <= arg3) then
								return
							end
							fn6(arg, "frenzy", 25, arg3)
							return
						end
					else
						arg.ready.frenzy = nil
						arg.label.frenzy = nil
						if not arg7 and arg.active.frenzy and not (arg.active.frenzy < arg3) then
							return
						end
						fn7(arg, "frenzy", 13, nil, arg3)
						return
					end
				end)
			end,
			rows = function(arg, arg2, arg3)
				if arg2 and arg2:GetAttribute("Frenzy") == true and arg.label.frenzy ~= "FATIGUE" then
					local frenzy = arg.active.frenzy
					if frenzy and arg3 < frenzy then
						local str = "ACTIVE " .. fn4(frenzy - arg3)
						local active = tbl2.active
						local v4 = fn10(arg, "acTotals", "frenzy", frenzy, arg3)
						local tbl5 = { "Frenzy", str, active, v4, "active" }
						local tbl4 = { tbl5 }
						return tbl4
					end
					return { { "Frenzy", "ACTIVE", tbl2.active, nil, "active" } }
				end
				return { fn11(arg, "frenzy", "Frenzy", arg3) }
			end,
		},
		masked = {
			name = "Masked",
			attrs = { "Mask", "MaskExpired", "ChainsawRushActive" },
			anims = {
				"105374834496520",
				"111920872708571",
				"138720291317243",
				"115244153053858",
				"130593238885843",
				"117070354890871",
				"106871536134254",
				"109402730355822",
				"79935565590141",
				"117187218825161",
				"92362656727126",
			},
			update = function(arg, arg2, arg3)
				fn9(arg, arg2, "Mask", function(arg4, arg5, arg6)
					local flag3 = arg4 == "Richard"
					if arg6 then
						if arg4 ~= nil and not flag3 then
							arg.activeUnknown.mask = true
							return
						end
					elseif flag3 then
						if arg5 ~= nil and arg5 ~= "Richard" then
							fn8(arg, "mask")
							fn6(arg, "mask", 30, arg3)
							return
						end
					else
						if arg5 ~= "Richard" and arg5 ~= nil then
							return
						end
						fn7(arg, "mask", 67.8, nil, arg3)
						return
					end
				end)
			end,
			rows = function(arg, arg2, arg3)
				local mask
				if arg2 then
					mask = arg2:GetAttribute("Mask") or "?"
				else
					mask = "?"
				end
				local str = tostring(mask)
				local value = tbl2.value
				local tbl5 = { "Mask", str, value }
				local v5 = table.pack(fn11(arg, "mask", "Power", arg3))
				local tbl4 = { tbl5, table.unpack(v5, 1, v5.n) }
				if arg2 and arg2:GetAttribute("ChainsawRushActive") == true then
					tbl4[#tbl4 + 1] = { "Chainsaw", "RUSH", tbl2.active }
					return tbl4
				end
				return tbl4
			end,
		},
	}
	local function fn13(arg, arg2)
		fn6(arg, "leap", 25, arg2)
	end
	tbl4.hidden = {
		name = "Hidden",
		attrs = { "HiddenPalletLeapCooldownUntil", "nom1", "LeapRecovering", "ForensicsLaunch" },
		anims = {
			"113255068724446",
			"74968262036854",
			"82666958311998",
			"109928123357793",
			"98163597193511",
		},
		animHandlers = {
			["109928123357793"] = { play = fn13 },
			["98163597193511"] = { play = function(arg, arg2)
				fn6(arg, "m2", 17, arg2)
			end },
		},
		update = function(arg, arg2, arg3)
			arg2 = arg2 and arg2:GetAttribute("HiddenPalletLeapCooldownUntil")
			if type(arg2) == "number" and arg3 < arg2 then
				arg.ready.leap = math.max(arg.ready.leap or 0, arg2)
				return
			end
		end,
		rows = function(arg, arg2, arg3)
			return { fn11(arg, "leap", "Leap", arg3), fn11(arg, "m2", "Mark Dash", arg3) }
		end,
	}
	tbl4.slasher = {
		name = "Slasher",
		attrs = { "LakeMist", "Pursuit", "PursuitSmashAt", "UncloakLockUntil", "PursuitSmashLockUntil" },
		anims = { "129626174716003", "113691709436161", "125224839697689" },
		animHandlers = {
			["125224839697689"] = { play = function(arg, arg2)
				if arg.active.pursuit and not (arg.active.pursuit < arg2) then
					return
				end
				fn7(arg, "pursuit", 22, 60, arg2)
			end },
		},
		update = function(arg, arg2, arg3)
			fn9(arg, arg2, "LakeMist", function(arg4, arg5, arg6)
				if arg4 ~= true then
					if arg5 ~= true then
						return
					end
					fn8(arg, "cloak")
					fn6(arg, "cloak", 30, arg3)
					return
				end
				if arg6 then
					arg.activeUnknown.cloak = true
					return
				end
				fn7(arg, "cloak", 13, 30, arg3)
			end)
			fn9(arg, arg2, "Pursuit", function(arg4, arg5, arg6)
				if arg4 ~= true then
					if arg5 == true then
						fn8(arg, "pursuit")
						fn6(arg, "pursuit", 60, arg3)
						return
					end
				else
					if arg6 then
						arg.activeUnknown.pursuit = true
						return
					end
					if arg.active.pursuit and not (arg.active.pursuit < arg3) then
						return
					end
					fn7(arg, "pursuit", 22, 60, arg3)
					return
				end
			end)
		end,
		rows = function(arg, arg2, arg3)
			return { fn11(arg, "cloak", "Cloak", arg3), fn11(arg, "pursuit", "Pursuit", arg3) }
		end,
	}
	tbl4.stalker = {
		name = "Stalker",
		attrs = { "Stage", "StalkerStage2Remaining", "StalkerGrabArmVisible" },
		anims = {
			"117042998468241",
			"133963973694098",
			"129918027564423",
			"95934119190708",
			"84440437648153",
			"77477445889320",
		},
		update = function(arg, arg2, arg3)
			fn9(arg, arg2, "Stage", function(arg4, arg5, arg6)
				if arg4 ~= 2 then
					if arg5 ~= 2 then
						return
					end
					fn8(arg, "stage2")
					return
				end
				if arg6 then
					arg.activeUnknown.stage2 = true
					return
				end
				fn7(arg, "stage2", 70, nil, arg3)
			end)
			fn9(arg, arg2, "StalkerStage2Remaining", function(arg4)
				if type(arg4) == "number" and arg4 > 0 then
					arg.active.stage2 = arg3 + arg4
					arg.activeUnknown.stage2 = nil
					return
				end
			end)
		end,
		rows = function(arg, arg2, arg3)
			local flowJoin4 = false
			local flowJoin7 = false
			local flowJoin8 = false
			local flowJoin9 = false
			local str, v7, tbl5, tbl6, tbl7, cd
			if arg2 then
				local flowJoin5 = false
				local flowJoin6 = false
				local stage = arg2:GetAttribute("Stage")
				if stage then
					if type(stage) ~= "number" then
						str = "?"
					else
						str = tbl3[stage] or tostring(stage)
					end
					local flowJoin1 = false
					local flowJoin3 = false
					local stage2 = arg.active.stage2
					if stage ~= 2 then
						flowJoin1 = true
					else
						if stage2 then
							if not (arg3 < stage2) then
								flowJoin1 = true
							else
								str ..= "  (" .. fn4(stage2 - arg3) .. ")"
								v7 = fn10(arg, "acTotals", "stage2", stage2, arg3)
								flowJoin3 = true
							end
						else
							flowJoin1 = true
						end
					end
					if flowJoin1 then
						if type(stage) ~= "number" or not (stage >= 3) then
							if stage ~= 2 then
								flowJoin5 = true
							else
								flowJoin3 = true
							end
						else
							tbl5 = { "Grab", "LOCKED", tbl2.dim }
							flowJoin6 = true
						end
					end
					if flowJoin3 then
						tbl5 = { "Grab", "COOLDOWN", tbl2.cd }
						flowJoin4 = true
					end
				else
					stage = 1
					if type(1) ~= "number" then
						str = "?"
					else
						str = tbl3[1] or tostring(1)
					end
					flowJoin5 = true
				end
				if flowJoin5 then
					tbl5 = { "Grab", "READY / STALK", tbl2.active }
					flowJoin6 = true
				end
				if flowJoin6 then
					tbl6 = {}
					tbl7 = {}
					if stage ~= 3 then
						flowJoin7 = true
					else
						cd = tbl2.cd
						if cd then
							if v7 then
								flowJoin9 = true
							else
								flowJoin8 = true
							end
						else
							flowJoin7 = true
						end
					end
				end
			else
				if type(1) ~= "number" then
					str = "?"
				else
					str = tbl3[1] or tostring(1)
				end
				tbl5 = { "Grab", "READY / STALK", tbl2.active }
				flowJoin4 = true
			end
			if flowJoin4 then
				tbl6 = {}
				tbl7 = {}
				flowJoin7 = true
			end
			if flowJoin7 then
				cd = tbl2.value
				if v7 then
					flowJoin9 = true
				else
					flowJoin8 = true
				end
			end
			local str2
			if flowJoin8 then
				str2 = "ready"
			end
			if flowJoin9 then
				str2 = "active"
			end
			tbl7[1] = "Stage"
			tbl7[2] = str
			tbl7[3] = cd
			tbl7[4] = v7
			tbl7[5] = str2
			tbl6[1] = tbl7
			tbl6[2] = tbl5
			return tbl6
		end,
	}
	tbl4.abysswalker = {
		name = "Abysswalker",
		attrs = {
			"SlashPalletBreakAt",
			"SlashPalletBreakPoint",
			"AbysswalkerVMHandoff",
			"AbysswalkerSlashViewmodelLevel",
		},
		anims = {
			"125430111937587",
			"101636125032002",
			"77081789642514",
			"100014992013740",
			"75613723058031",
			"111092602501258",
		},
		animHandlers = {
			["100014992013740"] = { play = function(arg, arg2)
				fn6(arg, "slash", 28.6, arg2)
			end },
			["75613723058031"] = {
				play = function(arg)
					arg.activeUnknown.corrupt = true
					arg.label.corrupt = "CASTING"
				end,
				stop = function(arg, arg2)
					fn8(arg, "corrupt")
					fn6(arg, "corrupt", 25, arg2)
				end,
			},
		},
		rows = function(arg, arg2, arg3)
			return { fn11(arg, "slash", "Slash", arg3), fn11(arg, "corrupt", "Corrupt", arg3) }
		end,
	}
	local butcher = {
		name = "Butcher",
		attrs = {
			"Butcher",
			"Beartraps",
			"ChainLatched",
			"ChainMove1CD",
			"ChainInUse",
			"ChainBusy",
			"ChainThrows",
			"TrapPlacementEndsAt",
		},
		anims = {
			"127417297154354",
			"83333467665074",
			"132475036202731",
			"134450878841800",
			"110719912556676",
			"93916891177609",
			"121332705762895",
		},
		animHandlers = {
			["132475036202731"] = {
				play = function(arg, arg2)
					fn7(arg, "placing", 2.5, nil, arg2)
					arg.label.placing = "PLACING"
				end,
				stop = function(arg)
					fn8(arg, "placing")
				end,
			},
		},
		update = function(arg, beartraps, trapStart)
			fn9(arg, beartraps, "ChainMove1CD", function(arg2)
				if type(arg2) ~= "number" then
					arg.ready.chain = nil
					return
				end
				if not (arg2 > 0) then
					arg.ready.chain = nil
					return
				end
				arg.ready.chain = trapStart + arg2
			end)
			fn9(arg, beartraps, "TrapPlacementEndsAt", function(arg2)
				if type(arg2) == "number" then
					local n2 = arg2 - os.clock()
					if n2 > 0 and n2 <= 3 then
						fn7(arg, "placing", n2, nil, trapStart)
						arg.label.placing = "PLACING"
						return
					end
				end
				fn8(arg, "placing")
			end)
			beartraps = beartraps and beartraps:GetAttribute("Beartraps")
			if type(beartraps) ~= "number" then
				return
			end
			local beartraps2 = arg.prev.Beartraps
			local v4
			if beartraps2 ~= nil then
				if not (beartraps < beartraps2) or arg.trapStart then
					if beartraps2 ~= nil and beartraps2 < beartraps then
						if not (beartraps < 2) then
						elseif trapStart then
							v4 = trapStart
						else
							arg.trapStart = v4
							arg.prev.Beartraps = beartraps
							return
						end
						arg.trapStart = v4
					end
				else
					arg.trapStart = trapStart
				end
			elseif beartraps2 ~= nil and beartraps2 < beartraps then
				if not (beartraps < 2) then
				elseif trapStart then
					v4 = trapStart
				else
					arg.trapStart = v4
					arg.prev.Beartraps = beartraps
					return
				end
				arg.trapStart = v4
			end
			arg.prev.Beartraps = beartraps
		end,
		rows = function(arg, arg2, arg3)
			local tbl5 = {}
			local placing, str, n2, n3, str2, tbl6, cd, tbl7, str3, active, v4
			if arg2 and arg2:GetAttribute("ChainLatched") then
				tbl5[1] = { "Chain", "LATCHED", tbl2.active, nil, "active" }
				placing = arg.active.placing
				if not placing then
					arg2 = arg2:GetAttribute("Beartraps")
					if type(arg2) ~= "number" then
						return tbl5
					end
					str = string.format("%d/2", arg2)
					if arg2 < 2 then
						if arg.trapStart then
							n3 = 45 - arg3 - arg.trapStart
							if not (n3 > 0) then
								str2 = "  (...)"
							else
								str2 = "  (" .. fn4(n3) .. ")"
							end
							str ..= str2
							if n3 > 0 then
								n2 = math.clamp(n3 / 45, 0, 1)
							end
						end
					end
					tbl6 = {}
					if not (arg2 > 0) then
						cd = tbl2.cd
					else
						cd = tbl2.ready
						if not cd then
							cd = tbl2.cd
							tbl6[1] = "Traps"
							tbl6[2] = str
							tbl6[3] = cd
							tbl6[4] = n2
							tbl5[2] = tbl6
							return tbl5
						end
					end
					tbl6[1] = "Traps"
					tbl6[2] = str
					tbl6[3] = cd
					tbl6[4] = n2
					tbl5[2] = tbl6
					return tbl5
				end
				if not (arg3 < placing) then
					arg2 = arg2:GetAttribute("Beartraps")
					if type(arg2) ~= "number" then
						return tbl5
					end
					str = string.format("%d/2", arg2)
					if arg2 < 2 then
						if arg.trapStart then
							n3 = 45 - arg3 - arg.trapStart
							if not (n3 > 0) then
								str2 = "  (...)"
							else
								str2 = "  (" .. fn4(n3) .. ")"
							end
							str ..= str2
							if n3 > 0 then
								n2 = math.clamp(n3 / 45, 0, 1)
							end
						end
					end
					tbl6 = {}
					if not (arg2 > 0) then
						cd = tbl2.cd
					else
						cd = tbl2.ready
						if not cd then
							cd = tbl2.cd
							tbl6[1] = "Traps"
							tbl6[2] = str
							tbl6[3] = cd
							tbl6[4] = n2
							tbl5[2] = tbl6
							return tbl5
						end
					end
					tbl6[1] = "Traps"
					tbl6[2] = str
					tbl6[3] = cd
					tbl6[4] = n2
					tbl5[2] = tbl6
					return tbl5
				end
			else
				tbl5[1] = fn11(arg, "chain", "Chain", arg3)
				placing = arg.active.placing
				if placing and arg3 < placing then
					tbl7 = {}
					str3 = "PLACING " .. fn4(placing - arg3)
					active = tbl2.active
					v4 = fn10(arg, "acTotals", "placing", placing, arg3)
					tbl7[1] = "Traps"
					tbl7[2] = str3
					tbl7[3] = active
					tbl7[4] = v4
					tbl7[5] = "active"
					tbl5[2] = tbl7
					return tbl5
				end
				if arg2 then
					arg2 = arg2:GetAttribute("Beartraps")
				end
				if type(arg2) ~= "number" then
					return tbl5
				end
				str = string.format("%d/2", arg2)
				if arg2 < 2 then
					if arg.trapStart then
						n3 = 45 - arg3 - arg.trapStart
						if not (n3 > 0) then
							str2 = "  (...)"
						else
							str2 = "  (" .. fn4(n3) .. ")"
						end
						str ..= str2
						if n3 > 0 then
							n2 = math.clamp(n3 / 45, 0, 1)
						end
					end
				end
				tbl6 = {}
				if not (arg2 > 0) then
					cd = tbl2.cd
				else
					cd = tbl2.ready
					if not cd then
						cd = tbl2.cd
						tbl6[1] = "Traps"
						tbl6[2] = str
						tbl6[3] = cd
						tbl6[4] = n2
						tbl5[2] = tbl6
						return tbl5
					end
				end
				tbl6[1] = "Traps"
				tbl6[2] = str
				tbl6[3] = cd
				tbl6[4] = n2
				tbl5[2] = tbl6
				return tbl5
			end
			tbl7 = {}
			str3 = "PLACING " .. fn4(placing - arg3)
			active = tbl2.active
			v4 = fn10(arg, "acTotals", "placing", placing, arg3)
			tbl7[1] = "Traps"
			tbl7[2] = str3
			tbl7[3] = active
			tbl7[4] = v4
			tbl7[5] = "active"
			tbl5[2] = tbl7
			return tbl5
		end,
	}
	tbl4.butcher = butcher
	tbl4.cure = {
		name = "Cure",
		attrs = { "corpsecharge", "Corpses", "Zombies" },
		anims = {
			"135002183282873",
			"121216847022485",
			"121108316060822",
			"79390410596403",
			"99210996402874",
		},
		animHandlers = {
			["121108316060822"] = {
				play = function(arg)
					arg.activeUnknown.flask = true
					arg.label.flask = "HOLDING"
				end,
				stop = function(arg)
					if arg.throwing then
						return
					end
					fn8(arg, "flask")
				end,
			},
			["79390410596403"] = {
				play = function(arg)
					arg.activeUnknown.flask = true
					arg.label.flask = "HOLDING"
				end,
				stop = function(arg)
					if arg.throwing then
						return
					end
					fn8(arg, "flask")
				end,
			},
			["99210996402874"] = {
				play = function(arg)
					arg.throwing = true
					arg.activeUnknown.flask = true
					arg.label.flask = "THROWING"
				end,
				stop = function(arg, arg2)
					arg.throwing = false
					fn8(arg, "flask")
					fn6(arg, "flask", 15, arg2)
				end,
			},
		},
		rows = function(arg, arg2, arg3)
			local v4 = fn11(arg, "flask", "Flask", arg3)
			local n2 = 0
			if arg2 then
				n2 = arg2:GetAttribute("corpsecharge") or arg2:GetAttribute("Corpses") or arg2:GetAttribute("Zombies") or 0
			end
			local str = tostring(n2)
			local ready = tbl2.ready
			local tbl5 = { "Corpses", str, ready }
			return { tbl5, v4 }
		end,
	}
	local tbl5 = {}
	for k, v4 in pairs(tbl4) do
		for _, anim in ipairs(v4.anims) do
			tbl5[anim] = k
		end
	end
	local function fn14(arg)
		if arg then
			if not arg:HasTag("Killer") and not arg:FindFirstChild("Flask") then
				for _, v4 in pairs(tbl4) do
					for _, attr in ipairs(v4.attrs) do
						if arg:GetAttribute(attr) ~= nil then
							return true
						end
					end
				end
				return false
			end
			return true
		end
		return false
	end
	local function fn15(arg, arg2)
		local str
		if v then
			str = (nil):lower()
			if str == "jeff" then
				str = "killer"
			end
			if not tbl4[str] then
				if arg then
					for k, v4 in pairs(tbl4) do
						str = k
						for _, attr in ipairs(v4.attrs) do
							if arg:GetAttribute(attr) ~= nil then
								return k
							end
						end
					end
					if not arg:FindFirstChild("Flask") and arg:GetAttribute("corpsecharge") == nil then
						for _, v4 in ipairs({ arg, arg2 }) do
							if v4 then
								for _, v5 in pairs(v4:GetAttributes()) do
									if type(v5) ~= "string" then
										continue
									end
									str = v5:lower()
									if str ~= "jason" then
										if str ~= "jeff" and str ~= "killer" then
											if tbl4[str] then
												return str
											end
											continue
										end
										return "killer"
									end
									return "slasher"
								end
							end
						end
						return nil
					end
					return "cure"
				end
				for _, v4 in ipairs({ arg, arg2 }) do
					if v4 then
						for _, v5 in pairs(v4:GetAttributes()) do
							if type(v5) ~= "string" then
								continue
							end
							str = v5:lower()
							if str ~= "jason" then
								if str ~= "jeff" and str ~= "killer" then
									if tbl4[str] then
										return str
									end
									continue
								end
								return "killer"
							end
							return "slasher"
						end
					end
				end
				return nil
			end
		elseif arg then
			for k, v4 in pairs(tbl4) do
				str = k
				for _, attr in ipairs(v4.attrs) do
					if arg:GetAttribute(attr) ~= nil then
						return k
					end
				end
			end
			if not arg:FindFirstChild("Flask") and arg:GetAttribute("corpsecharge") == nil then
				for _, v4 in ipairs({ arg, arg2 }) do
					if v4 then
						for _, v5 in pairs(v4:GetAttributes()) do
							if type(v5) ~= "string" then
								continue
							end
							str = v5:lower()
							if str ~= "jason" then
								if str ~= "jeff" and str ~= "killer" then
									if tbl4[str] then
										return str
									end
									continue
								end
								return "killer"
							end
							return "slasher"
						end
					end
				end
				return nil
			end
			return "cure"
		else
			for _, v4 in ipairs({ arg, arg2 }) do
				if v4 then
					for _, v5 in pairs(v4:GetAttributes()) do
						if type(v5) ~= "string" then
							continue
						end
						str = v5:lower()
						if str ~= "jason" then
							if str ~= "jeff" and str ~= "killer" then
								if tbl4[str] then
									return str
								end
								continue
							end
							return "killer"
						end
						return "slasher"
					end
				end
			end
			return nil
		end
		return str
	end
	pcall(function()
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		if remotes then
			local killers = remotes:FindFirstChild("Killers")
			if killers then
				if killers:FindFirstChild("Veil") then
					local spearState = killers.Veil:FindFirstChild("SpearState")
					if spearState then
						spearState.OnClientEvent:Connect(function(arg, arg2)
							if typeof(arg2) == "table" and typeof(arg2.Source) == "Instance" then
								local playerFromCharacter, v4, ready, launchTime
								if arg ~= "launch" then
									if arg == "cooldown" then
										playerFromCharacter = Players:GetPlayerFromCharacter(arg2.Source)
										if playerFromCharacter then
											v4 = fn5(playerFromCharacter)
											local kind = v4.kind or "veil"
											v4.kind = kind
											fn8(v4, "special")
											if type(arg2.SpecialReadyAt) ~= "number" then
												if arg == "launch" and arg2.Piercing == true then
													ready = v4.ready
													if type(arg2.LaunchTime) ~= "number" then
														launchTime = fn3()
													else
														launchTime = arg2.LaunchTime
														if not launchTime then
															launchTime = fn3()
															ready.special = launchTime + 45
															return
														end
													end
													ready.special = launchTime + 45
												end
											elseif arg2.SpecialReadyAt > fn3() then
												v4.ready.special = arg2.SpecialReadyAt
											elseif arg == "launch" and arg2.Piercing == true then
												ready = v4.ready
												if type(arg2.LaunchTime) ~= "number" then
													launchTime = fn3()
												else
													launchTime = arg2.LaunchTime
													if not launchTime then
														launchTime = fn3()
														ready.special = launchTime + 45
														return
													end
												end
												ready.special = launchTime + 45
											end
										end
									end
								else
									playerFromCharacter = Players:GetPlayerFromCharacter(arg2.Source)
									if playerFromCharacter then
										v4 = fn5(playerFromCharacter)
										v4.kind = v4.kind or "veil"
										fn8(v4, "special")
										if type(arg2.SpecialReadyAt) ~= "number" then
											if arg == "launch" and arg2.Piercing == true then
												ready = v4.ready
												if type(arg2.LaunchTime) ~= "number" then
													launchTime = fn3()
												else
													launchTime = arg2.LaunchTime
													if not launchTime then
														launchTime = fn3()
														ready.special = launchTime + 45
														return
													end
												end
												ready.special = launchTime + 45
											end
										elseif arg2.SpecialReadyAt > fn3() then
											v4.ready.special = arg2.SpecialReadyAt
										elseif arg == "launch" and arg2.Piercing == true then
											ready = v4.ready
											if type(arg2.LaunchTime) ~= "number" then
												launchTime = fn3()
											else
												launchTime = arg2.LaunchTime
												if not launchTime then
													launchTime = fn3()
													ready.special = launchTime + 45
													return
												end
											end
											ready.special = launchTime + 45
										end
									end
								end
							end
						end)
					end
				end
				local killer = killers:FindFirstChild("Killer")
				if killer then
					local cooldownEvent = killer:FindFirstChild("CooldownEvent")
					if cooldownEvent then
						cooldownEvent.OnClientEvent:Connect(function(arg)
							if type(arg) == "number" and arg > 0 then
								local v4 = fn5(LocalPlayer)
								v4.kind = v4.kind or "killer"
								fn8(v4, "frenzy")
								fn6(v4, "frenzy", arg, fn3())
								return
							end
						end)
					end
					local frenzyHitEvent = killer:FindFirstChild("FrenzyHitEvent")
					if frenzyHitEvent then
						frenzyHitEvent.OnClientEvent:Connect(function()
							local v4 = fn5(LocalPlayer)
							if LocalPlayer.Character and LocalPlayer.Character:GetAttribute("Frenzy") == true then
								v4.label.frenzy = nil
								fn7(v4, "frenzy", 13, nil, fn3())
								return
							end
						end)
						return
					end
				end
			end
		end
	end)
	local tbl6 = {
		veil = "Veil",
		killer = "Killer",
		masked = "Masked",
		hidden = "Hidden",
		slasher = "Slasher",
		stalker = "Stalker",
		abysswalker = "Abysswalker",
		butcher = "Butcher",
		cure = "Cure",
	}
	local tbl7 = { masked = { 2 }, veil = { 2, 1 }, abysswalker = { 2, 1 }, cure = { 1, 2 } }
	local tbl8 = { veil = { 2, 1 }, abysswalker = { 2, 1 }, cure = { 1, 2 } }
	local tbl9 = {
		veil = { "rbxassetid://110881025348309", "rbxassetid://107207953517546" },
		killer = { "rbxassetid://136973921948245" },
		masked = { "rbxassetid://116667641951505" },
		hidden = { "rbxassetid://129570234771869", "rbxassetid://108114231850675" },
		slasher = { "rbxassetid://134862031194933", "rbxassetid://110441838520158" },
		stalker = { "rbxassetid://130915693370609" },
		abysswalker = { "rbxassetid://86213737463907", "rbxassetid://100395868673407" },
		butcher = { "rbxassetid://103063690210494", "rbxassetid://107722474928231" },
		cure = { "rbxassetid://92115952589709", "rbxassetid://119792658841268" },
	}
	local function fn16(arg)
		local killers = ReplicatedStorage:FindFirstChild("Killers")
		local tbl10 = { tbl6[arg or ""] or "", "Frame", "Container", "Banner" }
		for _, v5 in ipairs(tbl10) do
			killers = killers and killers:FindFirstChild(v5)
		end
		local tbl11 = {}
		if killers then
			local n2 = 0
			for _, child in ipairs(killers:GetChildren()) do
				if child.Name:match("^Move%d*$") then
					n2 += 1
					tbl11[#tbl11 + 1] = { f = child, idx = n2, hasStage = child:FindFirstChild("Stage", true) ~= nil }
				end
			end
			table.sort(tbl11, function(arg2, arg3)
				if arg2.f.Name ~= arg3.f.Name then
					return arg2.f.Name < arg3.f.Name
				end
				if arg2.hasStage ~= arg3.hasStage then
					return arg2.hasStage
				end
				return arg2.idx < arg3.idx
			end)
			for i, v5 in ipairs(tbl11) do
				tbl11[i] = v5.f
			end
		end
		return tbl11
	end
	local screenGui, connection, v4
	local function fn17()
		if SkillCDEnabled then
			if not screenGui then
				local fn18 = gethui
				if not fn18 then
					fn18 = function()
						return nil
					end
				end
				local v6, playerGui = pcall(fn18)
				if v6 then
					if typeof(playerGui) ~= "Instance" then
						playerGui = LocalPlayer:WaitForChild("PlayerGui")
					else
						playerGui = playerGui or LocalPlayer:WaitForChild("PlayerGui")
					end
				else
					playerGui = LocalPlayer:WaitForChild("PlayerGui")
				end
				if playerGui:FindFirstChild("KillerSkillCooldown") then
					playerGui.KillerSkillCooldown:Destroy()
				end
				screenGui = Instance.new("ScreenGui")
				screenGui.Name = "KillerSkillCooldown"
				screenGui.ResetOnSpawn = false
				screenGui.IgnoreGuiInset = true
				screenGui.DisplayOrder = 50
				screenGui.Parent = playerGui
				local frame = Instance.new("Frame", screenGui)
				frame.Name = "Holder"
				frame.AnchorPoint = Vector2.new(1, 0.5)
				frame.Position = UDim2.new(1, -12, 0.5, 0)
				frame.Size = UDim2.new(0, 100, 0, 100)
				frame.BackgroundTransparency = 1
				frame.Active = false
				frame.Visible = false
				local uiListLayout = Instance.new("UIListLayout", frame)
				uiListLayout.FillDirection = Enum.FillDirection.Vertical
				uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
				uiListLayout.Padding = UDim.new(0, 4)
				local function fn19(arg, arg2, thickness)
					local uiStroke = Instance.new("UIStroke", arg)
					uiStroke.Thickness = thickness or 1
					uiStroke.Color = Color3.new(0, 0, 0)
					return 511662027
				end
				local textLabel = Instance.new("TextLabel", frame)
				textLabel.Name = "TitleLabel"
				textLabel.BackgroundTransparency = 1
				textLabel.Size = UDim2.new(1, 0, 0, 18)
				textLabel.Font = Enum.Font.Code
				textLabel.TextSize = 14
				textLabel.TextColor3 = tbl2.value
				textLabel.TextXAlignment = Enum.TextXAlignment.Center
				textLabel.LayoutOrder = 1
				fn19(textLabel, 269691641)
				local frame2 = Instance.new("Frame", frame)
				frame2.Name = "ContentFrame"
				frame2.BackgroundTransparency = 1
				frame2.Size = UDim2.new(1, 0, 0, 0)
				frame2.AutomaticSize = Enum.AutomaticSize.XY
				frame2.LayoutOrder = 2
				local uiListLayout2 = Instance.new("UIListLayout", frame2)
				uiListLayout2.FillDirection = Enum.FillDirection.Vertical
				uiListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
				uiListLayout2.Padding = UDim.new(0, 6)
				uiListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
				local frame3 = Instance.new("Frame", frame2)
				frame3.Name = "SlotsFrame"
				frame3.BackgroundTransparency = 1
				frame3.Size = UDim2.fromOffset(n, 0)
				frame3.AutomaticSize = Enum.AutomaticSize.Y
				frame3.LayoutOrder = 1
				local uiListLayout3 = Instance.new("UIListLayout", frame3)
				uiListLayout3.Padding = UDim.new(0, 6)
				uiListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Center
				uiListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
				local textLabel2 = Instance.new("TextLabel", frame)
				textLabel2.Name = "FooterLabel"
				textLabel2.BackgroundTransparency = 1
				textLabel2.Size = UDim2.new(1, 0, 0, 18)
				textLabel2.Font = Enum.Font.Code
				textLabel2.TextSize = 14
				textLabel2.TextColor3 = tbl2.value
				textLabel2.Visible = false
				textLabel2.LayoutOrder = 3
				fn19(textLabel2, 269691641)
			end
			if connection then
				return
			end
			local tbl10 = {}
			local str
			local flag3 = false
			local n2 = 57719441
			local function fn18(arg)
				local flowJoin11 = false
				local flowJoin12 = false
				local flowJoin13 = false
				local flowJoin14 = false
				local flowJoin15 = false
				local n3 = 87498177
				str = arg or "none"
				local holder = screenGui:FindFirstChild("Holder")
				local slotsFrame, v6, v7, isUIListLayout, n4, flowExit1, v8, n5
				if holder then
					local contentFrame = holder:FindFirstChild("ContentFrame")
					if contentFrame then
						slotsFrame = contentFrame:FindFirstChild("SlotsFrame")
						if slotsFrame then
							local v9, v10, v11 = ipairs(slotsFrame:GetChildren())
							v6 = (function(arg2, arg3, arg4) return coroutine.wrap(function() for k, v12 in arg2, arg3, arg4 do coroutine.yield(true, k, v12) end end) end)(v9, v10, v11)
							local v12 = table.pack(v6())
							if v12[1] then
								v7 = v12[3]
								isUIListLayout = v7:IsA("UIListLayout")
								n4 = 87498177 + n2
								flowExit1 = 1
							else
								for k in pairs(tbl10) do
									tbl10[k] = nil
								end
								v8 = fn16(arg)
								if #v8 ~= 0 or flag3 then
									flowExit1 = 2
								else
									flag3 = true
									warn("[KillerSkillCooldown] banner killer '" .. tostring(arg) .. "' tidak ketemu di ReplicatedStorage.Killers, pakai UI generik")
									if not (#v8 > 0) then
										n5 = 2
										flowExit1 = 4
									else
										flowExit1 = 3
									end
								end
							end
						else
							flowExit1 = 0
						end
					else
						flowExit1 = 0
					end
				else
					flowExit1 = 0
				end
				if flowExit1 ~= 0 then
					if flowExit1 == 1 then
						while true do
							local n6 = n4 % 4294967296 - n4 % 4294967296 % 1
							if not isUIListLayout then
								v7:Destroy()
							end
							n3 = n6 - 278236428
							local v9 = table.pack(v6())
							if v9[1] then
								v7 = v9[3]
								isUIListLayout = v7:IsA("UIListLayout")
								n4 = n3 + n2
							else
								for k in pairs(tbl10) do
									tbl10[k] = nil
								end
								v8 = fn16(arg)
								if #v8 ~= 0 or flag3 then
									flowJoin11 = true
									break
								else
									flag3 = true
									warn("[KillerSkillCooldown] banner killer '" .. tostring(arg) .. "' tidak ketemu di ReplicatedStorage.Killers, pakai UI generik")
									if not (#v8 > 0) then
										flowJoin14 = true
										break
									end
									flowJoin12 = true
									break
								end
							end
						end
					elseif flowExit1 == 2 then
						flowJoin11 = true
					elseif flowExit1 == 3 then
						flowJoin12 = true
					else
						flowJoin13 = true
					end
				end
				if flowJoin11 then
					if not (#v8 > 0) then
						flowJoin14 = true
					else
						flowJoin12 = true
					end
				end
				if flowJoin12 then
					n5 = #v8
					flowJoin13 = true
				end
				local n6, n7, n8
				if flowJoin13 then
					n6 = 1
					n7 = n5 + 0
					n8 = 1 - n6
					flowJoin15 = true
				end
				if flowJoin14 then
					n6 = 1
					n7 = 2
					n8 = 1 - n6
					flowJoin15 = true
				end
				if flowJoin15 then
					local v9, uiGradient, v10, v11, tbl11, v12, str2, v13
					while true do
						n8 += n6
						if n6 <= 0 then
							if not (n8 >= n7) then
								break
							end
						elseif n8 <= n7 then
						else
							break
						end
						local v14 = n8
						local clone
						if v8[v14] then
							clone = v8[v14]:Clone()
							for _, descendant in ipairs(clone:GetDescendants()) do
								if descendant:IsA("LuaSourceContainer") then
									descendant:Destroy()
								end
							end
							for _, v15 in ipairs({ "Mouse", "Q", "key", "Gencount", "text", "Stage", "Iconm1" }) do
								local v16 = clone:FindFirstChild(v15, true)
								if v16 and v16:IsA("GuiObject") then
									v16.Visible = false
								end
							end
						else
							clone = Instance.new("Frame")
							clone.BackgroundColor3 = Color3.new(0.098039217293262482, 0.27450981736183167, 0.43137255311012268)
							clone.BorderSizePixel = 0
							Instance.new("UICorner", clone).CornerRadius = UDim.new(0, 6)
						end
						clone.Name = "Slot" .. v14
						clone.Size = UDim2.fromOffset(n, n)
						local v16
						if arg then
							v16 = tbl8[arg]
						else
							v16 = tbl8[""]
						end
						if v16 then
							v9 = tbl8[arg][v14]
							if not v9 then
								v9 = v14
							end
						else
							v9 = v14
						end
						clone.LayoutOrder = v9
						clone.Visible = false
						clone.Parent = slotsFrame
						local bar = clone:FindFirstChild("Bar", true)
						if bar then
							uiGradient = bar:FindFirstChildOfClass("UIGradient")
							if not uiGradient then
								uiGradient = clone:FindFirstChildWhichIsA("UIGradient", true)
							end
						else
							uiGradient = clone:FindFirstChildWhichIsA("UIGradient", true)
						end
						local icon = clone:FindFirstChild("Icon", true)
						if tbl9[arg or ""] then
							local v17 = tbl9[arg]
							local v19
							if arg then
								v19 = tbl7[arg]
							else
								v19 = tbl7[""]
							end
							if v19 then
								v10 = tbl7[arg][v14]
								if not v10 then
									v10 = v14
								end
							else
								v10 = v14
							end
							local v20 = v17[v10]
							if v20 then
								if not icon then
									icon = Instance.new("ImageLabel", clone)
									icon.Name = "Icon"
									icon.BackgroundTransparency = 1
									icon.Size = UDim2.new(0.80000001192092896, 0, 0.80000001192092896, 0)
									icon.AnchorPoint = Vector2.new(0.5, 0.5)
									icon.Position = UDim2.new(0.5, 0, 0.5, 0)
									icon.ZIndex = 2
								end
								if icon.Image == "" then
									icon.Image = v20
								end
							end
						end
						local flowJoin7 = false
						local flowJoin8 = false
						local flowJoin9 = false
						local frame
						if uiGradient then
							flowJoin7 = true
						else
							frame = Instance.new("Frame", clone)
							frame.BackgroundColor3 = Color3.new(0, 0, 0)
							frame.BackgroundTransparency = 0.7
							local n9 = n3 + n2
							if n9 % 4294967296 ~= n9 % 4294967296 then
								frame.BorderSizePixel = 0
								frame.Size = UDim2.new(1, 0, 0, 0)
								frame.ZIndex = 10
								n3 = -278236428
								local function fn19(arg2, arg3, thickness)
									local uiStroke = Instance.new("UIStroke", arg3)
									uiStroke.Thickness = thickness or 1
									uiStroke.Color = Color3.new(0, 0, 0)
									return (bit32.bxor(arg2, 277070816))
								end
								local textLabel = Instance.new("TextLabel", clone)
								textLabel.BackgroundTransparency = 1
								textLabel.AnchorPoint = Vector2.new(0.5, 0.5)
								textLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
								textLabel.Size = UDim2.new(0.89999997615814209, 0, 0.37999999523162842, 0)
								textLabel.TextScaled = true
								textLabel.Font = Enum.Font.Code
								textLabel.TextColor3 = Color3.new(1, 1, 1)
								textLabel.ZIndex = 50
								fn19(4266507100, textLabel, 1.5)
								local textLabel2 = Instance.new("TextLabel", clone)
								textLabel2.BackgroundTransparency = 1
								textLabel2.AnchorPoint = Vector2.new(1, 1)
								textLabel2.Position = UDim2.new(1, -4, 1, -2)
								textLabel2.Size = UDim2.new(0.34999999403953552, 0, 0.2800000011920929, 0)
								textLabel2.TextScaled = true
								textLabel2.Font = Enum.Font.Code
								textLabel2.TextXAlignment = Enum.TextXAlignment.Right
								textLabel2.TextColor3 = Color3.new(1, 1, 1)
								textLabel2.ZIndex = 50
								fn19(336647273, textLabel2)
								local textLabel3 = Instance.new("TextLabel", clone)
								textLabel3.BackgroundTransparency = 1
								textLabel3.Position = UDim2.new(0, 4, 0, 2)
								textLabel3.Size = UDim2.new(0.85000002384185791, 0, 0.20000000298023224, 0)
								textLabel3.TextScaled = true
								textLabel3.Font = Enum.Font.Code
								textLabel3.TextXAlignment = Enum.TextXAlignment.Left
								textLabel3.TextColor3 = tbl2.dim
								textLabel3.ZIndex = 50
								fn19(336647273, textLabel3)
								v11 = tbl10
								tbl11 = {
									frame = clone,
									grad = uiGradient,
									icon = icon,
									timer = textLabel,
									count = textLabel2,
									name = textLabel3,
									overlay = frame,
								}
								v12 = tbl7
								if arg then
									flowJoin9 = true
								else
									flowJoin8 = true
								end
							else
								frame.BorderSizePixel = 0
								frame.Size = UDim2.new(1, 0, 0, 0)
								frame.ZIndex = 10
								n3 = n9 % 4294967296 - n9 % 4294967296 % 1 - 278236428
								flowJoin7 = true
							end
						end
						if flowJoin7 then
							local function fn19(arg2, arg3, thickness)
								local uiStroke = Instance.new("UIStroke", arg3)
								uiStroke.Thickness = thickness or 1
								uiStroke.Color = Color3.new(0, 0, 0)
								return (bit32.bxor(arg2, 277070816))
							end
							local textLabel = Instance.new("TextLabel", clone)
							textLabel.BackgroundTransparency = 1
							textLabel.AnchorPoint = Vector2.new(0.5, 0.5)
							textLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
							textLabel.Size = UDim2.new(0.89999997615814209, 0, 0.37999999523162842, 0)
							textLabel.TextScaled = true
							textLabel.Font = Enum.Font.Code
							textLabel.TextColor3 = Color3.new(1, 1, 1)
							textLabel.ZIndex = 50
							fn19(336647273, textLabel, 1.5)
							local textLabel2 = Instance.new("TextLabel", clone)
							textLabel2.BackgroundTransparency = 1
							textLabel2.AnchorPoint = Vector2.new(1, 1)
							textLabel2.Position = UDim2.new(1, -4, 1, -2)
							textLabel2.Size = UDim2.new(0.34999999403953552, 0, 0.2800000011920929, 0)
							textLabel2.TextScaled = true
							textLabel2.Font = Enum.Font.Code
							textLabel2.TextXAlignment = Enum.TextXAlignment.Right
							textLabel2.TextColor3 = Color3.new(1, 1, 1)
							textLabel2.ZIndex = 50
							fn19(336647273, textLabel2)
							local textLabel3 = Instance.new("TextLabel", clone)
							textLabel3.BackgroundTransparency = 1
							textLabel3.Position = UDim2.new(0, 4, 0, 2)
							textLabel3.Size = UDim2.new(0.85000002384185791, 0, 0.20000000298023224, 0)
							textLabel3.TextScaled = true
							textLabel3.Font = Enum.Font.Code
							textLabel3.TextXAlignment = Enum.TextXAlignment.Left
							textLabel3.TextColor3 = tbl2.dim
							textLabel3.ZIndex = 50
							fn19(336647273, textLabel3)
							v11 = tbl10
							tbl11 = {
								frame = clone,
								grad = uiGradient,
								icon = icon,
								timer = textLabel,
								count = textLabel2,
								name = textLabel3,
								overlay = frame,
							}
							v12 = tbl7
							if arg then
								flowJoin9 = true
							else
								flowJoin8 = true
							end
						end
						if flowJoin8 then
							str2 = ""
						end
						if flowJoin9 then
							str2 = arg
						end
						if v12[str2] then
							v13 = tbl7[arg][v14]
							if not v13 then
								v13 = v14
							end
						else
							v13 = v14
						end
						tbl11.row = v13
						v11[v14] = tbl11
					end
				end
			end
			local n3 = 0
			n2 = 278236428
			local function fn19(deltaTime)
				local state = 1
				local v5, flowExit3, v6, holder, character, v7, v8, v9, prevSet, flowExit8, v10, kind, flowExit10, contentFrame, titleLabel, footerLabel, match, n8, tbl11, v11, flowExit16, flowExit73, v12, v13, str2, flag4, flowExit24, match2, match3, v14, text, flowExit37, flowExit48, flowExit50, flowExit55, match4, text2, n9, max, n10, text3, n11, n12, text4, n13, max2, n14, flowExit29, timer, flowExit40, text5, n15
				while true do
					if state == 1 then
						local flowJoin57 = false
						local flowJoin58 = false
						local flowJoin59 = false
						local flowJoin60 = false
						local flowJoin61 = false
						local flowJoin62 = false
						local flowJoin72 = false
						if SkillCDEnabled then
							local v16
							for _, player in ipairs(Players:GetPlayers()) do
								v5 = player
								if player.Character and player.Character:HasTag("Killer") then
									flowExit3 = 0
								else
									v16 = nil
									flowExit3 = 1
								end
								if flowExit3 == 0 then
									v16 = v5
									break
								end
							end
							if not v16 and not v4 then
								for _, player in ipairs(Players:GetPlayers()) do
									v6 = player
									if fn14(player.Character) then
										v16 = v6
										break
									end
								end
							end
							if v16 then
								v4 = v16
							elseif v4 then
								local v17 = fn5(v4)
								local character2 = v4.Character
								if v4.Parent ~= Players or character2 and character2 ~= v17.lastChar and not fn14(character2) then
									v4 = nil
								end
							end
							holder = screenGui and screenGui:FindFirstChild("Holder")
							if v4 then
								if holder then
									character = v4.Character
									v7 = fn5(v4)
									if character and character ~= v7.lastChar then
										v7.lastChar = character
										v7.kind = nil
										local v17, v18, v19 = pairs(v7.prevSet)
										v8 = (function(arg, arg2, arg3) return coroutine.wrap(function() for k, v20 in arg, arg2, arg3 do coroutine.yield(true, k, v20) end end) end)(v17, v18, v19)
										local v20 = table.pack(v8())
										if v20[1] then
											v9 = v20[2]
											prevSet = v7.prevSet
											flowExit8 = 1
										else
											for k in pairs(v7.playing) do
												v7.playing[k] = nil
											end
											for k in pairs(v7.trackId) do
												v7.trackId[k] = nil
											end
											v7.animator = nil
											v7.stalkPct = 0
											v7.stalkReady = false
											v7.stalking = false
											v7.stalkKnown = false
											v10 = fn3()
											flowExit8 = 4
										end
									else
										v10 = fn3()
										v7.kind = fn15(character, v4) or v7.kind
										if character then
											flowExit8 = 2
										else
											flowExit8 = 3
										end
									end
								else
									flowExit8 = 0
								end
							elseif holder then
								holder.Visible = false
								return
							else
								flowExit8 = 0
							end
						else
							if screenGui then
								screenGui:Destroy()
								screenGui = nil
							end
							if connection then
								connection:Disconnect()
								connection = nil
								return
							end
							flowExit8 = 0
						end
						if flowExit8 == 0 then
							flowJoin72 = true
						elseif flowExit8 == 1 then
							while true do
								prevSet[v9] = nil
								local v16 = table.pack(v8())
								if v16[1] then
									v9 = v16[2]
									prevSet = v7.prevSet
								else
									for k in pairs(v7.playing) do
										v7.playing[k] = nil
									end
									for k in pairs(v7.trackId) do
										v7.trackId[k] = nil
									end
									v7.animator = nil
									v7.stalkPct = 0
									v7.stalkReady = false
									v7.stalking = false
									v7.stalkKnown = false
									v10 = fn3()
									break
								end
							end
							v7.kind = fn15(character, v4) or v7.kind
							flowJoin57 = true
						elseif flowExit8 == 2 then
							flowJoin57 = true
						elseif flowExit8 == 3 then
							flowJoin58 = true
						else
							v7.kind = fn15(character, v4) or v7.kind
							flowJoin57 = true
						end
						if flowJoin57 then
							local animator = v7.animator
							if animator then
								if not animator.Parent then
									animator = character:FindFirstChildWhichIsA("Animator", true)
									v7.animator = animator
									if not animator then
										kind = v7.kind
										if kind then
											flowExit10 = 1
										else
											for k, v16 in pairs(v7.active) do
												if v16 <= v10 then
													v7.active[k] = nil
													v7.label[k] = nil
													if v7.afterActive[k] then
														v7.ready[k] = v16 + v7.afterActive[k]
													end
												end
											end
											n3 += deltaTime
											if not (n3 < 0.1) then
												n3 = 0
												contentFrame = holder:FindFirstChild("ContentFrame")
												if contentFrame then
													contentFrame = contentFrame:FindFirstChild("SlotsFrame")
												end
												titleLabel = holder:FindFirstChild("TitleLabel")
												footerLabel = holder:FindFirstChild("FooterLabel")
												flowExit10 = 3
											else
												flowExit10 = 2
											end
										end
									end
								end
							else
								animator = character:FindFirstChildWhichIsA("Animator", true)
								v7.animator = animator
								if not animator then
									flowExit10 = 0
								end
							end
							if animator then
								local tbl12 = {}
								for _, v16 in ipairs(animator:GetPlayingAnimationTracks()) do
									if v16.WeightTarget > 0.001 or v16.WeightCurrent > 0.001 then
										tbl12[v16] = true
										if not v7.playing[v16] then
											v7.playing[v16] = true
											local animation = v16.Animation
											if animation then
												match = tostring(animation.AnimationId):match("%d+")
												if not match then
													match = nil
												end
											else
												match = nil
											end
											v7.trackId[v16] = match
											if match then
												v7.kind = v7.kind or tbl5[match]
												if v7.kind and tbl4[v7.kind].animHandlers then
													local v17 = tbl4[v7.kind].animHandlers[match]
													if v17 and v17.play then
														v17.play(v7, v10)
													end
												end
											end
										end
									end
								end
								for k in pairs(v7.playing) do
									if not tbl12[k] then
										v7.playing[k] = nil
										local v16 = v7.trackId[k]
										v7.trackId[k] = nil
										if v16 and v7.kind and tbl4[v7.kind].animHandlers then
											local v17 = tbl4[v7.kind].animHandlers[v16]
											if v17 and v17.stop then
												v17.stop(v7, v10)
											end
										end
									end
								end
								flowExit10 = 0
							end
							if flowExit10 == 0 then
								flowJoin58 = true
							elseif flowExit10 == 1 then
								flowJoin59 = true
							elseif flowExit10 == 2 then
								flowJoin72 = true
							else
								flowJoin61 = true
							end
						end
						if flowJoin58 then
							kind = v7.kind
							if kind then
								flowJoin59 = true
							else
								flowJoin60 = true
							end
						end
						if flowJoin59 then
							kind = tbl4[v7.kind]
							if kind and kind.update then
								kind.update(v7, character, v10, v4)
							end
							flowJoin60 = true
						end
						if flowJoin60 then
							for k, v16 in pairs(v7.active) do
								if v16 <= v10 then
									v7.active[k] = nil
									v7.label[k] = nil
									if v7.afterActive[k] then
										v7.ready[k] = v16 + v7.afterActive[k]
									end
								end
							end
							n3 += deltaTime
							if not (n3 < 0.1) then
								n3 = 0
								contentFrame = holder:FindFirstChild("ContentFrame")
								if contentFrame then
									contentFrame = contentFrame:FindFirstChild("SlotsFrame")
								end
								titleLabel = holder:FindFirstChild("TitleLabel")
								footerLabel = holder:FindFirstChild("FooterLabel")
								if kind then
									local name = kind.name
									if name then
										if titleLabel then
											titleLabel.Text = name
										end
										flowJoin62 = true
									else
										flowJoin61 = true
									end
								else
									flowJoin61 = true
								end
							else
								flowJoin72 = true
							end
						end
						if flowJoin61 then
							if titleLabel then
								titleLabel.Text = "Killer"
							end
							flowJoin62 = true
						end
						if flowJoin62 then
							local flowJoin70 = false
							local flowJoin71 = false
							n8 = 0
							if contentFrame then
								local flowJoin13 = false
								local flowJoin14 = false
								local flowJoin15 = false
								local v16 = str
								local kind2 = v7.kind
								if kind2 then
									if v16 ~= kind2 then
										fn18(v7.kind)
										if kind then
											flowJoin13 = true
										else
											flowJoin14 = true
										end
									elseif kind then
										flowJoin13 = true
									else
										flowJoin14 = true
									end
								elseif v16 ~= "none" then
									fn18(v7.kind)
									if kind then
										flowJoin13 = true
									else
										flowJoin14 = true
									end
								elseif kind then
									tbl11 = kind.rows(v7, character, v10)
									if tbl11 then
										local v17, v18, v19 = ipairs(tbl10)
										v11 = (function(arg, arg2, arg3) return coroutine.wrap(function() for k, v20 in arg, arg2, arg3 do coroutine.yield(true, k, v20) end end) end)(v17, v18, v19)
										flowExit16 = 1
									else
										flowJoin14 = true
									end
								else
									flowJoin14 = true
								end
								if flowJoin13 then
									tbl11 = kind.rows(v7, character, v10)
									if tbl11 then
										flowJoin15 = true
									else
										flowJoin14 = true
									end
								end
								if flowJoin14 then
									tbl11 = { { "Status", "?", tbl2.dim } }
									flowJoin15 = true
								end
								if flowJoin15 then
									local v17, v18, v19 = ipairs(tbl10)
									v11 = (function(arg, arg2, arg3) return coroutine.wrap(function() for k, v20 in arg, arg2, arg3 do coroutine.yield(true, k, v20) end end) end)(v17, v18, v19)
									flowExit16 = 2
								end
							else
								flowExit16 = 0
							end
							if flowExit16 == 0 then
								flowJoin70 = true
							elseif flowExit16 == 1 then
								flowExit73 = 0
							else
								local flowJoin67 = false
								local flowJoin68 = false
								local flowJoin69 = false
								while true do
									local v16 = table.pack(v11())
									if v16[1] then
										v12 = v16[3]
										v13 = tbl11[v12.row]
										v12.frame.Visible = v13 ~= nil
										if v13 then
											n8 = 1
											str2 = tostring(v13[2])
											flag4 = v13[5]
											if not flag4 then
												flag4 = v13[3] == tbl2.cd
												if flag4 then
													flowExit24 = 0
													break
												end
											end
											if flag4 then
												flag4 = flag4 or "ready"
											else
												flag4 = v13[3] == tbl2.active
												if flag4 then
													flag4 = "active"
												else
													flag4 = flag4 or "ready"
												end
											end
											match2 = str2:match("(%d+%.?%d*)s")
											match3 = str2:match("^(%d+)/%d")
											local match5 = str2:match("^%S+")
											if match5 then
												local timer2 = v12.timer
												if not match2 then
													local flag5 = not match3
													if match3 then
														if flag5 then
															match2 = match5
														else
															match2 = ""
														end
													elseif match5 ~= "READY" then
														match2 = match5
													else
														match2 = ""
													end
												end
												timer2.Text = match2
												local count = v12.count
												match3 = match3 or ""
												count.Text = match3
												v12.name.Text = v13[1]
												v14 = v13[4]
												local n16
												if v14 then
													if flag4 == "active" then
														n16 = 1 - v14
													else
														n16 = 0.08 + 0.84 * v14
													end
												elseif flag4 ~= "cd" then
													if flag4 ~= "active" then
														n16 = 0.08
													else
														n16 = 0.5
													end
												else
													n16 = 0.92
												end
												if v12.grad then
													v12.grad.Offset = Vector2.new(0, n16)
													if v12.overlay then
														local n17 = 0
														if flag4 == "cd" then
															n17 = v14 or 1
														end
														v12.overlay.Size = UDim2.fromScale(1, n17)
														if v12.icon then
															local icon = v12.icon
															local color
															if flag4 == "cd" then
																color = Color3.new(0.72549021244049072, 0.72549021244049072, 0.72549021244049072)
															else
																color = Color3.new(1, 1, 1)
															end
															icon.ImageColor3 = color
															local v17 = table.pack(v11())
															if v17[1] then
																v12 = v17[3]
																flowExit24 = 7
																break
															end
															flowExit24 = 6
															break
														end
														flowExit24 = 5
														break
													end
													flowExit24 = 4
													break
												end
												flowExit24 = 3
												break
											end
											flowExit24 = 2
											break
										end
									else
										local flowJoin18 = false
										local flowJoin19 = false
										if v7.kind ~= "masked" then
											flowJoin18 = true
										elseif tbl11[1] then
											text = tostring(tbl11[1][2])
											flowJoin19 = true
										else
											flowJoin18 = true
										end
										if flowJoin18 then
											text = nil
											if text then
												flowJoin19 = true
											elseif footerLabel then
												footerLabel.Visible = false
												flowExit24 = 1
												break
											else
												flowExit24 = 1
												break
											end
										end
										if flowJoin19 then
											if footerLabel then
												footerLabel.Text = text
												footerLabel.Visible = true
											end
											flowExit24 = 1
											break
										end
									end
								end
								if flowExit24 == 0 then
									flowJoin69 = true
								elseif flowExit24 == 1 then
									flowJoin70 = true
								elseif flowExit24 == 2 then
									flowJoin68 = true
								elseif flowExit24 == 3 then
									flowExit73 = 1
								elseif flowExit24 == 4 then
									flowExit73 = 2
								elseif flowExit24 == 5 then
									flowExit73 = 0
								elseif flowExit24 == 6 then
									flowJoin67 = true
								else
									local flowJoin65 = false
									local flowJoin66 = false
									while true do
										v13 = tbl11[v12.row]
										v12.frame.Visible = v13 ~= nil
										if v13 then
											n8 = 2
											str2 = tostring(v13[2])
											flag4 = v13[5]
											if not flag4 then
												flag4 = v13[3] == tbl2.cd
												if flag4 then
													flowExit37 = 1
													break
												end
											end
											if flag4 then
												flag4 = flag4 or "ready"
											else
												flag4 = v13[3] == tbl2.active
												if flag4 then
													flag4 = "active"
												else
													flag4 = flag4 or "ready"
												end
											end
											match2 = str2:match("(%d+%.?%d*)s")
											match3 = str2:match("^(%d+)/%d")
											local match5 = str2:match("^%S+")
											if match5 then
												local timer2 = v12.timer
												if not match2 then
													local flag5 = not match3
													if match3 then
														if flag5 then
															match2 = match5
														else
															match2 = ""
														end
													elseif match5 ~= "READY" then
														match2 = match5
													else
														match2 = ""
													end
												end
												timer2.Text = match2
												local count = v12.count
												match3 = match3 or ""
												count.Text = match3
												v12.name.Text = v13[1]
												v14 = v13[4]
												local n16
												if v14 then
													if flag4 == "active" then
														n16 = 1 - v14
													else
														n16 = 0.08 + 0.84 * v14
													end
												elseif flag4 ~= "cd" then
													if flag4 ~= "active" then
														n16 = 0.08
													else
														n16 = 0.5
													end
												else
													n16 = 0.92
												end
												if v12.grad then
													v12.grad.Offset = Vector2.new(0, n16)
													if v12.overlay then
														local n17 = 0
														if flag4 == "cd" then
															n17 = v14 or 1
														end
														v12.overlay.Size = UDim2.fromScale(1, n17)
													end
													if v12.icon then
														local icon = v12.icon
														local color
														if flag4 == "cd" then
															color = Color3.new(0.72549021244049072, 0.72549021244049072, 0.72549021244049072)
														else
															color = Color3.new(1, 1, 1)
														end
														icon.ImageColor3 = color
														local v16 = table.pack(v11())
														if v16[1] then
															v12 = v16[3]
															flowExit37 = 6
															break
														end
														flowExit37 = 5
														break
													end
													flowExit37 = 4
													break
												end
												flowExit37 = 3
												break
											end
											flowExit37 = 2
											break
										else
											local v16 = table.pack(v11())
											if v16[1] then
												v12 = v16[3]
											else
												flowExit37 = 0
												break
											end
										end
									end
									if flowExit37 == 0 then
										flowJoin67 = true
									elseif flowExit37 == 1 then
										flowJoin69 = true
									elseif flowExit37 == 2 then
										flowJoin68 = true
									elseif flowExit37 == 3 then
										flowExit73 = 1
									elseif flowExit37 == 4 then
										flowExit73 = 0
									elseif flowExit37 == 5 then
										flowJoin65 = true
									else
										local flowJoin63 = false
										local flowJoin64 = false
										while true do
											v13 = tbl11[v12.row]
											v12.frame.Visible = v13 ~= nil
											if v13 then
												n8 = 3
												str2 = tostring(v13[2])
												flag4 = v13[5]
												if not flag4 then
													flag4 = v13[3] == tbl2.cd
													if flag4 then
														flowExit48 = 1
														break
													end
												end
												if flag4 then
													flag4 = flag4 or "ready"
												else
													flag4 = v13[3] == tbl2.active
													if flag4 then
														flag4 = "active"
													else
														flag4 = flag4 or "ready"
													end
												end
												match2 = str2:match("(%d+%.?%d*)s")
												match3 = str2:match("^(%d+)/%d")
												local match5 = str2:match("^%S+")
												if match5 then
													local timer2 = v12.timer
													if not match2 then
														local flag5 = not match3
														if match3 then
															if flag5 then
																match2 = match5
															else
																match2 = ""
															end
														elseif match5 ~= "READY" then
															match2 = match5
														else
															match2 = ""
														end
													end
													timer2.Text = match2
													local count = v12.count
													match3 = match3 or ""
													count.Text = match3
													v12.name.Text = v13[1]
													v14 = v13[4]
													local n16
													if v14 then
														if flag4 == "active" then
															n16 = 1 - v14
														else
															n16 = 0.08 + 0.84 * v14
														end
													elseif flag4 ~= "cd" then
														if flag4 ~= "active" then
															n16 = 0.08
														else
															n16 = 0.5
														end
													else
														n16 = 0.92
													end
													if v12.grad then
														v12.grad.Offset = Vector2.new(0, n16)
														if v12.overlay then
															local n17 = 0
															if flag4 == "cd" then
																n17 = v14 or 1
															end
															v12.overlay.Size = UDim2.fromScale(1, n17)
															if not v12.icon then
																flowExit48 = 5
																break
															end
														elseif v12.icon then
														else
															flowExit48 = 4
															break
														end
														local icon = v12.icon
														local color
														if flag4 == "cd" then
															color = Color3.new(0.72549021244049072, 0.72549021244049072, 0.72549021244049072)
														else
															color = Color3.new(1, 1, 1)
														end
														icon.ImageColor3 = color
														local v16 = table.pack(v11())
														if v16[1] then
															v12 = v16[3]
															v13 = tbl11[v12.row]
															v12.frame.Visible = v13 ~= nil
															if v13 then
																flowExit48 = 7
																break
															end
															flowExit48 = 4
															break
														end
														flowExit48 = 6
														break
													else
														flowExit48 = 3
														break
													end
												else
													flowExit48 = 2
													break
												end
											else
												local v16 = table.pack(v11())
												if v16[1] then
													v12 = v16[3]
												else
													flowExit48 = 0
													break
												end
											end
										end
										if flowExit48 == 0 then
											flowJoin65 = true
										elseif flowExit48 == 1 then
											flowJoin69 = true
										elseif flowExit48 == 2 then
											flowJoin68 = true
										elseif flowExit48 == 3 then
											flowExit73 = 1
										elseif flowExit48 == 4 then
											flowExit73 = 0
										elseif flowExit48 == 5 then
											while true do
												local v16 = table.pack(v11())
												if v16[1] then
													v12 = v16[3]
													v13 = tbl11[v12.row]
													v12.frame.Visible = v13 ~= nil
													if v13 then
														flowExit50 = 1
														break
													end
												else
													flowExit50 = 0
													break
												end
											end
											if flowExit50 == 0 then
												flowJoin64 = true
											else
												flowJoin63 = true
											end
										elseif flowExit48 == 6 then
											flowJoin64 = true
										else
											flowJoin63 = true
										end
										if flowJoin63 then
											local flowJoin53 = false
											n8 = 4
											str2 = tostring(v13[2])
											flag4 = v13[5]
											if flag4 then
												flowJoin53 = true
											else
												flag4 = v13[3] == tbl2.cd
												if flag4 then
													flowExit55 = 0
												else
													flowJoin53 = true
												end
											end
											if flowJoin53 then
												if flag4 then
													flag4 = flag4 or "ready"
												else
													flag4 = v13[3] == tbl2.active
													if flag4 then
														flag4 = "active"
													else
														flag4 = flag4 or "ready"
													end
												end
												match2 = str2:match("(%d+%.?%d*)s")
												match3 = str2:match("^(%d+)/%d")
												match4 = str2:match("^%S+")
												if match4 then
													flowExit55 = 1
												else
													flowExit55 = 2
												end
											end
											if flowExit55 == 0 then
												flowJoin69 = true
											elseif flowExit55 == 1 then
												flowExit73 = 4
											else
												flowJoin68 = true
											end
										end
										if flowJoin64 then
											if v7.kind ~= "masked" then
												text2 = nil
												if text2 then
													if footerLabel then
														footerLabel.Text = text2
														footerLabel.Visible = true
													end
												elseif footerLabel then
													footerLabel.Visible = false
												end
											elseif tbl11[1] then
												text2 = tostring(tbl11[1][2])
												if footerLabel then
													footerLabel.Text = text2
													footerLabel.Visible = true
												end
											else
												text2 = nil
												if text2 then
													if footerLabel then
														footerLabel.Text = text2
														footerLabel.Visible = true
													end
												elseif footerLabel then
													footerLabel.Visible = false
												end
											end
											n9 = 1
											max = math.max
											n10 = 3
											flowJoin66 = true
										end
									end
									if flowJoin65 then
										if v7.kind ~= "masked" then
											text3 = nil
											if text3 then
												if footerLabel then
													footerLabel.Text = text3
													footerLabel.Visible = true
												end
											elseif footerLabel then
												footerLabel.Visible = false
											end
										elseif tbl11[1] then
											text3 = tostring(tbl11[1][2])
											if footerLabel then
												footerLabel.Text = text3
												footerLabel.Visible = true
											end
										else
											text3 = nil
											if text3 then
												if footerLabel then
													footerLabel.Text = text3
													footerLabel.Visible = true
												end
											elseif footerLabel then
												footerLabel.Visible = false
											end
										end
										n9 = 1
										max = math.max
										n10 = 2
										flowJoin66 = true
									end
									if flowJoin66 then
										local n16 = n + 6
										n11 = max(n10, n9) * n16 - 6
										if not (n11 < 0) then
											flowExit73 = 3
										else
											n12 = 22
											flowExit73 = 5
										end
									end
								end
								if flowJoin67 then
									if v7.kind ~= "masked" then
										text4 = nil
										if text4 then
											if footerLabel then
												footerLabel.Text = text4
												footerLabel.Visible = true
											end
										elseif footerLabel then
											footerLabel.Visible = false
										end
									elseif tbl11[1] then
										text4 = tostring(tbl11[1][2])
										if footerLabel then
											footerLabel.Text = text4
											footerLabel.Visible = true
										end
									else
										text4 = nil
										if text4 then
											if footerLabel then
												footerLabel.Text = text4
												footerLabel.Visible = true
											end
										elseif footerLabel then
											footerLabel.Visible = false
										end
									end
									n13 = 1
									max2 = math.max
									n14 = 1
									flowJoin71 = true
								end
								if flowJoin68 then
									match4 = ""
									flowExit73 = 4
								end
								if flowJoin69 then
									flag4 = "cd"
									flowExit73 = 6
								end
							end
							if flowJoin70 then
								n13 = 1
								max2 = math.max
								n14 = 0
								flowJoin71 = true
							end
							if flowJoin71 then
								local n16 = n + 6
								n11 = max2(n14, n13) * n16 - 6
								if n11 < 0 then
									n11 = 0
								end
								flowExit73 = 3
							end
						end
						if flowJoin72 then
							return
						end
						if flowExit73 == 0 then
							state = 2
						elseif flowExit73 == 1 then
							state = 9
						elseif flowExit73 == 2 then
							state = 10
						elseif flowExit73 == 3 then
							state = 12
						elseif flowExit73 == 4 then
							state = 6
						elseif flowExit73 == 5 then
							state = 13
						else
							state = 4
						end
					elseif state == 2 then
						local v15 = table.pack(v11())
						if v15[1] then
							v12 = v15[3]
							state = 3
						else
							state = 11
						end
					elseif state == 3 then
						v13 = tbl11[v12.row]
						v12.frame.Visible = v13 ~= nil
						if v13 then
							local flowJoin28 = false
							n8 += 1
							str2 = tostring(v13[2])
							flag4 = v13[5]
							if flag4 then
								flowJoin28 = true
							else
								flag4 = v13[3] == tbl2.cd
								if flag4 then
									flag4 = "cd"
									flowExit29 = 1
								else
									flowJoin28 = true
								end
							end
							if flowJoin28 then
								if flag4 then
									flowExit29 = 2
								else
									flag4 = v13[3] == tbl2.active
									if flag4 then
										flag4 = "active"
										flowExit29 = 1
									else
										flowExit29 = 2
									end
								end
							end
						else
							flowExit29 = 0
						end
						if flowExit29 == 0 then
							state = 2
						elseif flowExit29 == 1 then
							state = 5
						else
							state = 4
						end
					elseif state == 4 then
						flag4 = flag4 or "ready"
						state = 5
					elseif state == 5 then
						match2 = str2:match("(%d+%.?%d*)s")
						match3 = str2:match("^(%d+)/%d")
						match4 = str2:match("^%S+")
						if match4 then
							state = 6
						else
							timer = v12.timer
							if match2 then
								state = 8
							else
								state = 7
							end
						end
					elseif state == 6 then
						timer = v12.timer
						if match2 then
							flowExit40 = 0
						else
							local flag5 = not match3
							if match3 then
								if flag5 then
									match2 = match4
									flowExit40 = 0
								else
									flowExit40 = 1
								end
							elseif match4 ~= "READY" then
								match2 = match4
								flowExit40 = 0
							else
								flowExit40 = 1
							end
						end
						if flowExit40 == 0 then
							state = 8
						else
							state = 7
						end
					elseif state == 7 then
						match2 = ""
						state = 8
					elseif state == 8 then
						timer.Text = match2
						local count = v12.count
						match3 = match3 or ""
						count.Text = match3
						v12.name.Text = v13[1]
						v14 = v13[4]
						local n16
						if v14 then
							if flag4 == "active" then
								n16 = 1 - v14
							else
								n16 = 0.08 + 0.84 * v14
							end
						elseif flag4 ~= "cd" then
							if flag4 ~= "active" then
								n16 = 0.08
							else
								n16 = 0.5
							end
						else
							n16 = 0.92
						end
						if v12.grad then
							v12.grad.Offset = Vector2.new(0, n16)
						end
						state = 9
					elseif state == 9 then
						if v12.overlay then
							local n16 = 0
							if flag4 == "cd" then
								n16 = v14 or 1
							end
							v12.overlay.Size = UDim2.fromScale(1, n16)
						end
						state = 10
					elseif state == 10 then
						if v12.icon then
							local icon = v12.icon
							local color
							if flag4 == "cd" then
								color = Color3.new(0.72549021244049072, 0.72549021244049072, 0.72549021244049072)
							else
								color = Color3.new(1, 1, 1)
							end
							icon.ImageColor3 = color
							local v15 = table.pack(v11())
							if v15[1] then
								v12 = v15[3]
								state = 3
							else
								state = 11
							end
						else
							state = 2
						end
					elseif state == 11 then
						if v7.kind ~= "masked" then
							text5 = nil
							if text5 then
								if footerLabel then
									footerLabel.Text = text5
									footerLabel.Visible = true
								end
							elseif footerLabel then
								footerLabel.Visible = false
							end
						elseif tbl11[1] then
							text5 = tostring(tbl11[1][2])
							if footerLabel then
								footerLabel.Text = text5
								footerLabel.Visible = true
							end
						else
							text5 = nil
							if text5 then
								if footerLabel then
									footerLabel.Text = text5
									footerLabel.Visible = true
								end
							elseif footerLabel then
								footerLabel.Visible = false
							end
						end
						local n16 = n + 6
						n11 = math.max(n8, 1) * n16 - 6
						if not (n11 < 0) then
							state = 12
						else
							n12 = 22
							n15 = n + 12
							if footerLabel and footerLabel.Visible then
								n12 = 44
							end
							state = 14
						end
					elseif state == 12 then
						n12 = 22 + n11
						state = 13
					elseif state == 13 then
						n15 = n + 12
						if footerLabel and footerLabel.Visible then
							n12 += 22
						end
						state = 14
					elseif state == 14 then
						holder.Size = UDim2.fromOffset(n15, n12)
						holder.Visible = true
						return
					end
				end
			end
			connection = RunService.Heartbeat:Connect(fn19)
			return
		end
		if connection then
			connection:Disconnect()
			connection = nil
		end
		if screenGui then
			screenGui:Destroy()
			screenGui = nil
		end
		v4 = nil
	end
	v3:AddToggle({
		Title = "Killer Skill Cooldown",
		Default = false,
		Callback = function(arg)
			SkillCDEnabled = arg
			fn17()
		end,
	})
end
do
	local tbl2 = {
		LineColor = Color3.new(1, 1, 1),
		HitColor = Color3.new(1, 0.23529411852359772, 0.23529411852359772),
		PierceGhostAlpha = 0.6,
		PierceDashed = true,
		RingRadius = 2.1,
		OuterRingScale = 1.45,
		BaseThickness = 0.03,
		DistThickness = 0.0004,
		MaxThickness = 0.12,
		StepTime = 0.05,
		MaxSimTime = nil,
		UpdateInterval = 0.033,
		HitRadius = 2.5,
		MaxDistance = 450,
		SmoothSpeed = 35,
		ShowTelemetry = true,
		ShowSelf = true,
	}
	local function fn3(arg, ...)
		for _, v in ipairs({ ... }) do
			arg = arg and arg:FindFirstChild(v)
		end
		return arg
	end
	local function fn4(arg, arg2)
		if arg2 then
			local ok, result = pcall(require, arg2)
			if ok and result then
				return 223097779, result
			end
			return 223097779, nil
		end
		return bit32.bxor(arg, 139404882), nil
	end
	local modules = fn3(ReplicatedStorage, "Modules", "Killers", "Veil")
	local _, v = fn4(84088289, modules and modules:FindFirstChild("SpearMath"))
	local _, v4 = fn4(84088289, modules and modules:FindFirstChild("SpearWorld"))
	local n, gravity, vector, spawnOffset, n2, minimumChargeTime, n3, maxLife, n4, fn5
	if v then
		local speed = v.Speed
		if speed then
			n = speed
			gravity = v.Gravity
			if gravity then
				vector = gravity
				spawnOffset = v.SpawnOffset
				if spawnOffset then
					n2 = spawnOffset
					minimumChargeTime = v.MinimumChargeTime
					n3 = minimumChargeTime or 0.4
					maxLife = v.MaxLife
					n4 = maxLife or 4
					fn5 = function(arg)
						local n5 = math.max(n3, arg or n3)
						if v and v.power then
							local ok, result = pcall(v.power, n5)
							if ok and type(result) == "number" then
								return result
							end
						end
						return math.clamp(n5 * n, 1, n)
					end
				else
					n2 = 3
					if v then
						minimumChargeTime = v.MinimumChargeTime
						n3 = minimumChargeTime or 0.4
						maxLife = v.MaxLife
						n4 = maxLife or 4
						fn5 = function(arg)
							local n5 = math.max(n3, arg or n3)
							if v and v.power then
								local ok, result = pcall(v.power, n5)
								if ok and type(result) == "number" then
									return result
								end
							end
							return math.clamp(n5 * n, 1, n)
						end
					else
						n3 = 0.4
						n4 = 4
						fn5 = function(arg)
							local n5 = math.max(0.4, arg or 0.4)
							if v and v.power then
								local ok, result = pcall(v.power, n5)
								if ok and type(result) == "number" then
									return result
								end
							end
							return math.clamp(n5 * n, 1, n)
						end
					end
				end
			else
				vector = Vector3.new(0, -98.1, 0)
				if v then
					spawnOffset = v.SpawnOffset
					if spawnOffset then
						n2 = spawnOffset
						minimumChargeTime = v.MinimumChargeTime
						n3 = minimumChargeTime or 0.4
						maxLife = v.MaxLife
						n4 = maxLife or 4
						fn5 = function(arg)
							local n5 = math.max(n3, arg or n3)
							if v and v.power then
								local ok, result = pcall(v.power, n5)
								if ok and type(result) == "number" then
									return result
								end
							end
							return math.clamp(n5 * n, 1, n)
						end
					else
						n2 = 3
						if v then
							minimumChargeTime = v.MinimumChargeTime
							n3 = minimumChargeTime or 0.4
							maxLife = v.MaxLife
							n4 = maxLife or 4
							fn5 = function(arg)
								local n5 = math.max(n3, arg or n3)
								if v and v.power then
									local ok, result = pcall(v.power, n5)
									if ok and type(result) == "number" then
										return result
									end
								end
								return math.clamp(n5 * n, 1, n)
							end
						else
							n3 = 0.4
							n4 = 4
							fn5 = function(arg)
								local n5 = math.max(0.4, arg or 0.4)
								if v and v.power then
									local ok, result = pcall(v.power, n5)
									if ok and type(result) == "number" then
										return result
									end
								end
								return math.clamp(n5 * n, 1, n)
							end
						end
					end
				else
					n2 = 3
					if v then
						minimumChargeTime = v.MinimumChargeTime
						n3 = minimumChargeTime or 0.4
						maxLife = v.MaxLife
						n4 = maxLife or 4
						fn5 = function(arg)
							local n5 = math.max(n3, arg or n3)
							if v and v.power then
								local ok, result = pcall(v.power, n5)
								if ok and type(result) == "number" then
									return result
								end
							end
							return math.clamp(n5 * n, 1, n)
						end
					else
						n3 = 0.4
						n4 = 4
						fn5 = function(arg)
							local n5 = math.max(0.4, arg or 0.4)
							if v and v.power then
								local ok, result = pcall(v.power, n5)
								if ok and type(result) == "number" then
									return result
								end
							end
							return math.clamp(n5 * n, 1, n)
						end
					end
				end
			end
		else
			n = 165
			if v then
				gravity = v.Gravity
				if gravity then
					vector = gravity
					spawnOffset = v.SpawnOffset
					if spawnOffset then
						n2 = spawnOffset
						minimumChargeTime = v.MinimumChargeTime
						n3 = minimumChargeTime or 0.4
						maxLife = v.MaxLife
						n4 = maxLife or 4
						fn5 = function(arg)
							local n5 = math.max(n3, arg or n3)
							if v and v.power then
								local ok, result = pcall(v.power, n5)
								if ok and type(result) == "number" then
									return result
								end
							end
							return math.clamp(n5 * n, 1, n)
						end
					else
						n2 = 3
						if v then
							minimumChargeTime = v.MinimumChargeTime
							n3 = minimumChargeTime or 0.4
							maxLife = v.MaxLife
							n4 = maxLife or 4
							fn5 = function(arg)
								local n5 = math.max(n3, arg or n3)
								if v and v.power then
									local ok, result = pcall(v.power, n5)
									if ok and type(result) == "number" then
										return result
									end
								end
								return math.clamp(n5 * n, 1, n)
							end
						else
							n3 = 0.4
							n4 = 4
							fn5 = function(arg)
								local n5 = math.max(0.4, arg or 0.4)
								if v and v.power then
									local ok, result = pcall(v.power, n5)
									if ok and type(result) == "number" then
										return result
									end
								end
								return math.clamp(n5 * n, 1, n)
							end
						end
					end
				else
					vector = Vector3.new(0, -98.1, 0)
					if v then
						spawnOffset = v.SpawnOffset
						if spawnOffset then
							n2 = spawnOffset
							minimumChargeTime = v.MinimumChargeTime
							n3 = minimumChargeTime or 0.4
							maxLife = v.MaxLife
							n4 = maxLife or 4
							fn5 = function(arg)
								local n5 = math.max(n3, arg or n3)
								if v and v.power then
									local ok, result = pcall(v.power, n5)
									if ok and type(result) == "number" then
										return result
									end
								end
								return math.clamp(n5 * n, 1, n)
							end
						else
							n2 = 3
							if v then
								minimumChargeTime = v.MinimumChargeTime
								n3 = minimumChargeTime or 0.4
								maxLife = v.MaxLife
								n4 = maxLife or 4
								fn5 = function(arg)
									local n5 = math.max(n3, arg or n3)
									if v and v.power then
										local ok, result = pcall(v.power, n5)
										if ok and type(result) == "number" then
											return result
										end
									end
									return math.clamp(n5 * n, 1, n)
								end
							else
								n3 = 0.4
								n4 = 4
								fn5 = function(arg)
									local n5 = math.max(0.4, arg or 0.4)
									if v and v.power then
										local ok, result = pcall(v.power, n5)
										if ok and type(result) == "number" then
											return result
										end
									end
									return math.clamp(n5 * n, 1, n)
								end
							end
						end
					else
						n2 = 3
						if v then
							minimumChargeTime = v.MinimumChargeTime
							n3 = minimumChargeTime or 0.4
							maxLife = v.MaxLife
							n4 = maxLife or 4
							fn5 = function(arg)
								local n5 = math.max(n3, arg or n3)
								if v and v.power then
									local ok, result = pcall(v.power, n5)
									if ok and type(result) == "number" then
										return result
									end
								end
								return math.clamp(n5 * n, 1, n)
							end
						else
							n3 = 0.4
							n4 = 4
							fn5 = function(arg)
								local n5 = math.max(0.4, arg or 0.4)
								if v and v.power then
									local ok, result = pcall(v.power, n5)
									if ok and type(result) == "number" then
										return result
									end
								end
								return math.clamp(n5 * n, 1, n)
							end
						end
					end
				end
			else
				vector = Vector3.new(0, -98.1, 0)
				if v then
					spawnOffset = v.SpawnOffset
					if spawnOffset then
						n2 = spawnOffset
						minimumChargeTime = v.MinimumChargeTime
						n3 = minimumChargeTime or 0.4
						maxLife = v.MaxLife
						n4 = maxLife or 4
						fn5 = function(arg)
							local n5 = math.max(n3, arg or n3)
							if v and v.power then
								local ok, result = pcall(v.power, n5)
								if ok and type(result) == "number" then
									return result
								end
							end
							return math.clamp(n5 * n, 1, n)
						end
					else
						n2 = 3
						if v then
							minimumChargeTime = v.MinimumChargeTime
							n3 = minimumChargeTime or 0.4
							maxLife = v.MaxLife
							n4 = maxLife or 4
							fn5 = function(arg)
								local n5 = math.max(n3, arg or n3)
								if v and v.power then
									local ok, result = pcall(v.power, n5)
									if ok and type(result) == "number" then
										return result
									end
								end
								return math.clamp(n5 * n, 1, n)
							end
						else
							n3 = 0.4
							n4 = 4
							fn5 = function(arg)
								local n5 = math.max(0.4, arg or 0.4)
								if v and v.power then
									local ok, result = pcall(v.power, n5)
									if ok and type(result) == "number" then
										return result
									end
								end
								return math.clamp(n5 * n, 1, n)
							end
						end
					end
				else
					n2 = 3
					if v then
						minimumChargeTime = v.MinimumChargeTime
						n3 = minimumChargeTime or 0.4
						maxLife = v.MaxLife
						n4 = maxLife or 4
						fn5 = function(arg)
							local n5 = math.max(n3, arg or n3)
							if v and v.power then
								local ok, result = pcall(v.power, n5)
								if ok and type(result) == "number" then
									return result
								end
							end
							return math.clamp(n5 * n, 1, n)
						end
					else
						n3 = 0.4
						n4 = 4
						fn5 = function(arg)
							local n5 = math.max(0.4, arg or 0.4)
							if v and v.power then
								local ok, result = pcall(v.power, n5)
								if ok and type(result) == "number" then
									return result
								end
							end
							return math.clamp(n5 * n, 1, n)
						end
					end
				end
			end
		end
	else
		n = 165
		if v then
			gravity = v.Gravity
			if gravity then
				vector = gravity
				spawnOffset = v.SpawnOffset
				if spawnOffset then
					n2 = spawnOffset
					minimumChargeTime = v.MinimumChargeTime
					n3 = minimumChargeTime or 0.4
					maxLife = v.MaxLife
					n4 = maxLife or 4
					fn5 = function(arg)
						local n5 = math.max(n3, arg or n3)
						if v and v.power then
							local ok, result = pcall(v.power, n5)
							if ok and type(result) == "number" then
								return result
							end
						end
						return math.clamp(n5 * n, 1, n)
					end
				else
					n2 = 3
					if v then
						minimumChargeTime = v.MinimumChargeTime
						n3 = minimumChargeTime or 0.4
						maxLife = v.MaxLife
						n4 = maxLife or 4
						fn5 = function(arg)
							local n5 = math.max(n3, arg or n3)
							if v and v.power then
								local ok, result = pcall(v.power, n5)
								if ok and type(result) == "number" then
									return result
								end
							end
							return math.clamp(n5 * n, 1, n)
						end
					else
						n3 = 0.4
						n4 = 4
						fn5 = function(arg)
							local n5 = math.max(0.4, arg or 0.4)
							if v and v.power then
								local ok, result = pcall(v.power, n5)
								if ok and type(result) == "number" then
									return result
								end
							end
							return math.clamp(n5 * n, 1, n)
						end
					end
				end
			else
				vector = Vector3.new(0, -98.1, 0)
				if v then
					spawnOffset = v.SpawnOffset
					if spawnOffset then
						n2 = spawnOffset
						minimumChargeTime = v.MinimumChargeTime
						n3 = minimumChargeTime or 0.4
						maxLife = v.MaxLife
						n4 = maxLife or 4
						fn5 = function(arg)
							local n5 = math.max(n3, arg or n3)
							if v and v.power then
								local ok, result = pcall(v.power, n5)
								if ok and type(result) == "number" then
									return result
								end
							end
							return math.clamp(n5 * n, 1, n)
						end
					else
						n2 = 3
						if v then
							minimumChargeTime = v.MinimumChargeTime
							n3 = minimumChargeTime or 0.4
							maxLife = v.MaxLife
							n4 = maxLife or 4
							fn5 = function(arg)
								local n5 = math.max(n3, arg or n3)
								if v and v.power then
									local ok, result = pcall(v.power, n5)
									if ok and type(result) == "number" then
										return result
									end
								end
								return math.clamp(n5 * n, 1, n)
							end
						else
							n3 = 0.4
							n4 = 4
							fn5 = function(arg)
								local n5 = math.max(0.4, arg or 0.4)
								if v and v.power then
									local ok, result = pcall(v.power, n5)
									if ok and type(result) == "number" then
										return result
									end
								end
								return math.clamp(n5 * n, 1, n)
							end
						end
					end
				else
					n2 = 3
					if v then
						minimumChargeTime = v.MinimumChargeTime
						n3 = minimumChargeTime or 0.4
						maxLife = v.MaxLife
						n4 = maxLife or 4
						fn5 = function(arg)
							local n5 = math.max(n3, arg or n3)
							if v and v.power then
								local ok, result = pcall(v.power, n5)
								if ok and type(result) == "number" then
									return result
								end
							end
							return math.clamp(n5 * n, 1, n)
						end
					else
						n3 = 0.4
						n4 = 4
						fn5 = function(arg)
							local n5 = math.max(0.4, arg or 0.4)
							if v and v.power then
								local ok, result = pcall(v.power, n5)
								if ok and type(result) == "number" then
									return result
								end
							end
							return math.clamp(n5 * n, 1, n)
						end
					end
				end
			end
		else
			vector = Vector3.new(0, -98.1, 0)
			if v then
				spawnOffset = v.SpawnOffset
				if spawnOffset then
					n2 = spawnOffset
					minimumChargeTime = v.MinimumChargeTime
					n3 = minimumChargeTime or 0.4
					maxLife = v.MaxLife
					n4 = maxLife or 4
					fn5 = function(arg)
						local n5 = math.max(n3, arg or n3)
						if v and v.power then
							local ok, result = pcall(v.power, n5)
							if ok and type(result) == "number" then
								return result
							end
						end
						return math.clamp(n5 * n, 1, n)
					end
				else
					n2 = 3
					if v then
						minimumChargeTime = v.MinimumChargeTime
						n3 = minimumChargeTime or 0.4
						maxLife = v.MaxLife
						n4 = maxLife or 4
						fn5 = function(arg)
							local n5 = math.max(n3, arg or n3)
							if v and v.power then
								local ok, result = pcall(v.power, n5)
								if ok and type(result) == "number" then
									return result
								end
							end
							return math.clamp(n5 * n, 1, n)
						end
					else
						n3 = 0.4
						n4 = 4
						fn5 = function(arg)
							local n5 = math.max(0.4, arg or 0.4)
							if v and v.power then
								local ok, result = pcall(v.power, n5)
								if ok and type(result) == "number" then
									return result
								end
							end
							return math.clamp(n5 * n, 1, n)
						end
					end
				end
			else
				n2 = 3
				if v then
					n3 = v.MinimumChargeTime or 0.4
					n4 = v.MaxLife or 4
					fn5 = function(arg)
						local n5 = math.max(n3, arg or n3)
						if v and v.power then
							local ok, result = pcall(v.power, n5)
							if ok and type(result) == "number" then
								return result
							end
						end
						return math.clamp(n5 * n, 1, n)
					end
				else
					n3 = 0.4
					n4 = 4
					fn5 = function(arg)
						local n5 = math.max(0.4, arg or 0.4)
						if v and v.power then
							local ok, result = pcall(v.power, n5)
							if ok and type(result) == "number" then
								return result
							end
						end
						return math.clamp(n5 * n, 1, n)
					end
				end
			end
		end
	end
	local tbl3 = {
		["77303734522729"] = true,
		["87436543050891"] = true,
		["79809716042968"] = true,
		["122765810542358"] = true,
	}
	local tbl4 = { ["79809716042968"] = true, ["122765810542358"] = true }
	local tbl5 = { ["101443662521580"] = true, ["127622545856523"] = true }
	local tbl6 = { ["84404617799721"] = true, ["129669521834246"] = true }
	local function fn6(arg, arg2, arg3)
		local state = 1
		local v5, v6, torso, v7, v8, flowExit2, flowExit3, unit, unit2, rightShoulder, cFrame
		while true do
			if state == 1 then
				v5 = arg2
				v6 = arg3
				torso = arg:FindFirstChild("Torso")
				local flowExit1
				if torso then
					local v10, v11, v12 = ipairs({ arg, v5, v6, torso })
					v7 = (function(arg4, arg5, arg6) return coroutine.wrap(function() for k, v13 in arg4, arg5, arg6 do coroutine.yield(true, k, v13) end end) end)(v10, v11, v12)
					flowExit1 = 0
				else
					torso = arg:FindFirstChild("UpperTorso")
					local v10, v11, v12 = ipairs({ arg, v5, v6, torso })
					v7 = (function(arg4, arg5, arg6) return coroutine.wrap(function() for k, v13 in arg4, arg5, arg6 do coroutine.yield(true, k, v13) end end) end)(v10, v11, v12)
					flowExit1 = 1
				end
				if flowExit1 == 0 then
					while true do
						local v10 = table.pack(v7())
						if v10[1] then
							v8 = v10[3]
							if v8 then
								flowExit2 = 1
								break
							end
						else
							flowExit2 = 0
							break
						end
					end
					if flowExit2 == 0 then
						state = 4
					else
						state = 3
					end
				else
					state = 2
				end
			elseif state == 2 then
				while true do
					local v9 = table.pack(v7())
					if v9[1] then
						v8 = v9[3]
						if v8 then
							flowExit3 = 1
							break
						end
					else
						flowExit3 = 0
						break
					end
				end
				if flowExit3 == 0 then
					state = 4
				else
					state = 3
				end
			elseif state == 3 then
				local v9, v10, v11 = pairs(v8:GetAttributes())
				local v12 = (function(arg4, arg5, arg6) return coroutine.wrap(function() for k, v12 in arg4, arg5, arg6 do coroutine.yield(true, k, v12) end end) end)(v9, v10, v11)
				while true do
					local v13 = table.pack(v12())
					if v13[1] then
						local v14 = v13[3]
						local str = (v13[2]):lower()
						local kind = typeof(v14)
						if kind == "Vector3" and v14.Magnitude > 0.01 then
							if str:find("look") or str:find("aim") or str:find("dir") or str:find("cam") then
								return v14.Unit
							end
						end
						if kind == "CFrame" then
							if str:find("look") or str:find("aim") or str:find("cam") then
								return v14.LookVector.Unit
							end
						end
						if kind == "number" then
							if not str:find("pitch") and not str:find("angle") and not str:find("tilt") then
								continue
							end
							if math.abs(v14) > 3.1415926535897931 then
								v14 = math.rad(v14)
							end
							local vector2 = Vector3.new(v5.CFrame.LookVector.X, 0, v5.CFrame.LookVector.Z)
							if not (vector2.Magnitude > 0.0001) then
								unit = Vector3.new(0, 0, -1)
							else
								unit = vector2.Unit
								if not unit then
									unit = Vector3.new(0, 0, -1)
								end
							end
							return (unit * math.cos(v14) + Vector3.new(0, math.sin(v14), 0)).Unit
						end
					else
						break
					end
				end
				state = 2
			elseif state == 4 then
				local lookVector = v5.CFrame.LookVector
				local vector2 = Vector3.new(lookVector.X, 0, lookVector.Z)
				if not (vector2.Magnitude > 0.0001) then
					unit2 = Vector3.new(0, 0, -1)
				else
					unit2 = vector2.Unit
					if not unit2 then
						unit2 = Vector3.new(0, 0, -1)
					end
				end
				local n5
				if torso then
					local flowJoin5 = false
					local flowJoin6 = false
					local flowJoin7 = false
					local flowJoin8 = false
					local neck = torso:FindFirstChild("Neck")
					if neck then
						if neck:IsA("Motor6D") then
							local v9 = torso.CFrame:VectorToObjectSpace((torso.CFrame * neck.C0 * neck.C1:Inverse()).LookVector)
							if not (math.abs(v9.Y) > 0.01) then
								if not n5 then
									rightShoulder = torso:FindFirstChild("Right Shoulder")
									if rightShoulder and rightShoulder:IsA("Motor6D") then
										flowJoin6 = true
									else
										flowJoin8 = true
									end
								end
							else
								n5 = math.clamp(v9.Y, -0.985, 0.985)
							end
						else
							flowJoin5 = true
						end
					else
						flowJoin5 = true
					end
					if flowJoin5 then
						if n5 then
							flowJoin7 = true
						else
							rightShoulder = torso:FindFirstChild("Right Shoulder")
							if rightShoulder and rightShoulder:IsA("Motor6D") then
								flowJoin6 = true
							else
								flowJoin7 = true
							end
						end
					end
					if flowJoin6 then
						local v9 = torso.CFrame:VectorToObjectSpace((torso.CFrame * rightShoulder.C0 * rightShoulder.C1:Inverse()).LookVector)
						if not (math.abs(v9.Y) > 0.01) then
							flowJoin7 = true
						else
							n5 = math.clamp(v9.Y, -0.985, 0.985)
						end
					end
					if flowJoin7 and not n5 then
						flowJoin8 = true
					end
					if flowJoin8 then
						if v6 then
							cFrame = torso.CFrame
							if not cFrame then
								cFrame = v5.CFrame
							end
							n5 = math.clamp(cFrame:VectorToObjectSpace(v6.CFrame.LookVector).Y, -0.985, 0.985)
						else
							n5 = 0
						end
					end
				elseif not n5 then
					if v6 then
						cFrame = v5.CFrame
						n5 = math.clamp(cFrame:VectorToObjectSpace(v6.CFrame.LookVector).Y, -0.985, 0.985)
					else
						n5 = 0
					end
				end
				return (unit2 * math.sqrt(math.max(0, 1 - n5 * n5)) + Vector3.new(0, n5, 0)).Unit
			end
		end
	end
	local folder, part
	local tbl7 = {}
	local n5 = 0
	local part2, billboardGui, frame, uiStroke, textLabel, textLabel2, textLabel3, v5, v6, v7
	local function fn7()
		if folder then
			pcall(function()
				folder:Destroy()
			end)
		end
		folder = nil
		part = nil
		table.clear(tbl7)
		n5 = 0
		part2 = nil
		billboardGui = nil
		frame = nil
		uiStroke = nil
		textLabel = nil
		textLabel2 = nil
		textLabel3 = nil
		v5 = nil
		v6 = nil
		v7 = nil
	end
	local function fn8()
		Camera = workspace.CurrentCamera
		if Camera then
			if folder and (folder.Parent == nil or not part or part.Parent ~= folder) then
				fn7()
			end
			if not folder then
				folder = Instance.new("Folder")
				folder.Name = "VeilPrediction"
				part = Instance.new("Part")
				part.Name = "Anchor"
				part.Anchored = true
				part.CanCollide = false
				part.CanQuery = false
				part.CanTouch = false
				part.Transparency = 1
				part.Size = Vector3.new(0.05, 0.05, 0.05)
				part.CFrame = CFrame.new(0, 0, 0)
				part.Parent = folder
			end
			if folder.Parent ~= Camera then
				local function fn9()
					folder.Parent = Camera
				end
				if pcall(fn9) then
					return true
				end
				fn7()
				return false
			end
			return true
		end
		return false
	end
	local function createBoxHandleAdornment(zIndex)
		local boxHandleAdornment = Instance.new("BoxHandleAdornment")
		boxHandleAdornment.Adornee = part
		boxHandleAdornment.AlwaysOnTop = true
		boxHandleAdornment.ZIndex = zIndex or 2
		boxHandleAdornment.Visible = false
		boxHandleAdornment.Parent = folder
		return boxHandleAdornment
	end
	local function createCylinderHandleAdornment(zIndex)
		local cylinderHandleAdornment = Instance.new("CylinderHandleAdornment")
		cylinderHandleAdornment.Adornee = part
		cylinderHandleAdornment.AlwaysOnTop = true
		cylinderHandleAdornment.ZIndex = zIndex or 3
		cylinderHandleAdornment.Visible = false
		cylinderHandleAdornment.Parent = folder
		return cylinderHandleAdornment
	end
	local function fn9()
		if billboardGui then
			return
		end
		v5 = createCylinderHandleAdornment(4)
		v6 = createCylinderHandleAdornment(3)
		v7 = createCylinderHandleAdornment(5)
		part2 = Instance.new("Part")
		part2.Name = "Label"
		part2.Anchored = true
		part2.CanCollide = false
		part2.CanQuery = false
		part2.CanTouch = false
		part2.Transparency = 1
		part2.Size = Vector3.new(0.2, 0.2, 0.2)
		part2.Parent = folder
		billboardGui = Instance.new("BillboardGui")
		billboardGui.Adornee = part2
		billboardGui.AlwaysOnTop = true
		billboardGui.Size = UDim2.new(0, 90, 0, 90)
		billboardGui.StudsOffset = Vector3.zero
		billboardGui.Enabled = false
		billboardGui.Parent = part2
		frame = Instance.new("Frame")
		frame.AnchorPoint = Vector2.new(0.5, 0.5)
		frame.Position = UDim2.new(0.5, 0, 0.5, -8)
		frame.Size = UDim2.new(0, 46, 0, 46)
		frame.BackgroundColor3 = Color3.new(0.058823529630899429, 0.058823529630899429, 0.058823529630899429)
		frame.BackgroundTransparency = 0.35
		frame.BorderSizePixel = 0
		frame.Parent = billboardGui
		local uiCorner = Instance.new("UICorner")
		uiCorner.CornerRadius = UDim.new(1, 0)
		uiCorner.Parent = frame
		uiStroke = Instance.new("UIStroke")
		uiStroke.Thickness = 1.5
		uiStroke.Color = tbl2.LineColor
		uiStroke.Parent = frame
		textLabel = Instance.new("TextLabel")
		textLabel.BackgroundTransparency = 1
		textLabel.Position = UDim2.new(0, 0, 0.039999999105930328, 0)
		textLabel.Size = UDim2.new(1, 0, 0.55000001192092896, 0)
		textLabel.Font = Enum.Font.GothamBold
		textLabel.TextSize = 20
		textLabel.Text = "!"
		textLabel.TextColor3 = tbl2.LineColor
		textLabel.Parent = frame
		textLabel2 = Instance.new("TextLabel")
		textLabel2.BackgroundTransparency = 1
		textLabel2.Position = UDim2.new(0, 0, 0.57999998331069946, 0)
		textLabel2.Size = UDim2.new(1, 0, 0.30000001192092896, 0)
		textLabel2.Font = Enum.Font.GothamBold
		textLabel2.TextSize = 9
		textLabel2.Text = "READY"
		textLabel2.TextColor3 = tbl2.LineColor
		textLabel2.Parent = frame
		textLabel3 = Instance.new("TextLabel")
		textLabel3.BackgroundTransparency = 1
		textLabel3.AnchorPoint = Vector2.new(0.5, 0)
		textLabel3.Position = UDim2.new(0.5, 0, 0.5, 20)
		textLabel3.Size = UDim2.new(0, 90, 0, 16)
		textLabel3.Font = Enum.Font.GothamBold
		textLabel3.TextSize = 12
		textLabel3.TextStrokeTransparency = 0.4
		textLabel3.Text = ""
		textLabel3.TextColor3 = tbl2.HitColor
		textLabel3.Parent = billboardGui
	end
	local function fn10()
		n5 += 1
		local v8 = tbl7[n5]
		if v8 then
			return v8
		end
		local v9 = createBoxHandleAdornment(2)
		tbl7[n5] = v9
		return v9
	end
	local function fn11()
		if billboardGui then
			billboardGui.Enabled = false
			v5.Visible = false
			v6.Visible = false
			v7.Visible = false
		end
	end
	local function fn12()
		for i = 1, #tbl7 do
			tbl7[i].Visible = false
		end
		fn11()
	end
	local function fn13(arg)
		if arg.hitMe then
			local hitColor = tbl2.HitColor
			if hitColor then
				return hitColor
			end
		end
		return tbl2.LineColor
	end
	local function fn14(arg, arg2)
		local pts = arg.pts
		local times = arg.times
		local n7 = #pts - 1
		if not (n7 < 1) then
			local v8 = fn13(arg)
			local position = Camera.CFrame.Position
			local pierceDashed = arg.piercing and tbl2.PierceDashed
			for i = 1, n7 do
				if arg2 < times[i + 1] then
					if pierceDashed and i % 2 == 0 then
						continue
					end
					local v9 = pts[i]
					local v10 = pts[i + 1]
					if times[i] < arg2 then
						v9 = v9:Lerp(v10, (arg2 - times[i]) / math.max(times[i + 1] - times[i], 1e-06))
					end
					local magnitude = (v10 - v9).Magnitude
					if magnitude > 0.001 then
						local n8 = (v9 + v10) * 0.5
						local n9 = math.clamp(tbl2.BaseThickness + (n8 - position).Magnitude * tbl2.DistThickness, tbl2.BaseThickness, tbl2.MaxThickness)
						local transparency = 0
						if arg.piercing and arg.pierceIdx and arg.pierceIdx <= i then
							transparency = tbl2.PierceGhostAlpha
						end
						local v11 = fn10()
						v11.Size = Vector3.new(n9, n9, magnitude + 0.02)
						v11.CFrame = CFrame.lookAt(n8, v10)
						v11.Color3 = v8
						v11.Transparency = transparency
						v11.Visible = true
					end
				end
			end
		end
	end
	local function fn15(arg, arg2, text)
		fn9()
		local v8 = fn13(arg)
		local markerPos = arg.markerPos or arg.pts[#arg.pts]
		local unit
		if arg.markerNormal and arg.markerNormal.Magnitude > 0.1 then
			unit = arg.markerNormal.Unit or Vector3.new(0, 1, 0)
		else
			unit = Vector3.new(0, 1, 0)
		end
		part2.CFrame = CFrame.new(markerPos + unit * 0.1)
		uiStroke.Color = v8
		textLabel.TextColor3 = v8
		textLabel2.TextColor3 = v8
		textLabel2.Text = text or "READY"
		if arg.hitMe then
			local n7 = markerPos + unit * 0.06
			local cframe = CFrame.lookAt(n7, n7 + unit)
			local n8 = os.clock() * 1.4 % 1
			local radius = tbl2.RingRadius * (0.75 + n8 * (tbl2.OuterRingScale - 0.75))
			v5.CFrame = cframe
			v5.Height = 0.12
			v5.Radius = tbl2.RingRadius
			v5.InnerRadius = tbl2.RingRadius * 0.95
			v5.Color3 = tbl2.HitColor
			v5.Transparency = 0.1
			v5.Visible = true
			v6.CFrame = cframe
			v6.Height = 0.1
			v6.Radius = radius
			v6.InnerRadius = radius * 0.96
			v6.Color3 = tbl2.HitColor
			v6.Transparency = 1 - (1 - n8) * 0.75
			v6.Visible = true
			v7.CFrame = cframe
			v7.Height = 0.15
			v7.Radius = 0.35
			v7.InnerRadius = 0
			v7.Color3 = Color3.new(1, 1, 1)
			v7.Transparency = 0
			v7.Visible = true
			frame.Visible = false
			textLabel3.Position = UDim2.new(0.5, 0, 0.5, -30)
		else
			v5.Visible = false
			v6.Visible = false
			v7.Visible = false
			frame.Visible = true
			textLabel3.Position = UDim2.new(0.5, 0, 0.5, 20)
		end
		if tbl2.ShowTelemetry then
			local max = math.max
			local markerTime = arg.markerTime
			if not markerTime then
				markerTime = arg.dur
				if not markerTime then
					markerTime = 0
				end
			end
			arg2 = arg2 or 0
			local n7 = max(0, markerTime - arg2)
			local str = string.format("%.2fs", n7)
			if arg.hitMe then
				textLabel3.Text = "ON HIT  " .. str
				textLabel3.TextColor3 = tbl2.HitColor
			elseif arg.hitSurv then
				textLabel3.Text = "TARGET HIT"
				textLabel3.TextColor3 = tbl2.LineColor
			else
				textLabel3.Text = ""
			end
		else
			textLabel3.Text = ""
			billboardGui.Enabled = true
			return
		end
		billboardGui.Enabled = true
	end
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	local function fn16(arg, arg2, arg3)
		local n7 = arg3 - arg2
		local v8 = n7:Dot(n7)
		if not (v8 < 1e-06) then
			local n8 = math.clamp((arg - arg2):Dot(n7) / v8, 0, 1)
			return (arg - arg2 + n7 * n8).Magnitude, n8
		end
		return (arg - arg2).Magnitude, 0
	end
	local function fn17(arg)
		local tbl8 = {}
		local tbl9 = {}
		for _, player in ipairs(Players:GetPlayers()) do
			local character = player.Character
			if character then
				tbl9[#tbl9 + 1] = character
				if not character:HasTag("Killer") and not character:GetAttribute("Knocked") and not character:GetAttribute("IsHooked") then
					local humanoid = character:FindFirstChildOfClass("Humanoid")
					local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
					if humanoid and humanoid.Health > 0 and humanoidRootPart then
						tbl8[#tbl8 + 1] = { char = character, pos = humanoidRootPart.Position, isMe = character == arg }
					end
				end
			end
		end
		if folder then
			tbl9[#tbl9 + 1] = folder
		end
		return { survivors = tbl8, filter = tbl9, myChar = arg }
	end
	local function fn18(arg, arg2, filterDescendantsInstances)
		local n7 = arg2 - arg
		if not (n7.Magnitude < 1e-05) then
			raycastParams.FilterDescendantsInstances = filterDescendantsInstances
			for i = 1, 6 do
				local hit = workspace:Raycast(arg, n7, raycastParams)
				if hit then
					if v4 and v4.ignore then
						local ok, result = pcall(v4.ignore, hit.Instance)
						if ok and result then
							filterDescendantsInstances[#filterDescendantsInstances + 1] = hit.Instance
							raycastParams.FilterDescendantsInstances = filterDescendantsInstances
							continue
						end
					end
					return hit
				end
				return nil
			end
		end
		return nil
	end
	local function fn19(arg, arg2, arg3, arg4, arg5, arg6)
		local flowJoin2 = false
		local flowJoin3 = false
		local v12 = arg5
		if v12 then
			if arg6 then
				flowJoin3 = true
			else
				flowJoin2 = true
			end
		else
			v12 = fn17(LocalPlayer.Character)
			if arg6 then
				flowJoin3 = true
			else
				flowJoin2 = true
			end
		end
		local flag3
		if flowJoin2 then
			flag3 = false
		end
		if flowJoin3 then
			flag3 = true
		end
		local v14 = table.clone(v12.filter)
		local n7 = arg2 * arg3
		local tbl8 = { arg }
		local tbl9 = { 0 }
		local tbl10 = { pts = tbl8, times = tbl9, piercing = flag3, hitSurv = false, hitMe = false }
		local maxSimTime = tbl2.MaxSimTime or n4
		local fallenPartsDestroyHeight = workspace.FallenPartsDestroyHeight
		local n8 = 0
		local v15 = arg
		local flowExit4
		if not (n8 < maxSimTime) then
			flowExit4 = 0
		else
			flowExit4 = 1
		end
		if flowExit4 ~= 0 then
			local flowExit10, n9, n10, flowExit9
			repeat
				local n11 = n8 + tbl2.StepTime
				if v and v.position then
					n9 = v.position(arg, n7, n11)
					if not n9 then
						n9 = arg + n7 * n11 + vector * 0.5 * n11 * n11
					end
				else
					n9 = arg + n7 * n11 + vector * 0.5 * n11 * n11
				end
				local magnitude = (n9 - v15).Magnitude
				local v16, v17
				for _, survivor in ipairs(v12.survivors) do
					if survivor.char ~= arg4 then
						local v18, v19 = fn16(survivor.pos, v15, n9)
						if v18 <= tbl2.HitRadius and (not v16 or v19 < v16) then
							v16 = v19
							v17 = survivor
						end
					end
				end
				local flowJoin7 = false
				local v18 = fn18(v15, n9, v14)
				local n12
				if v18 then
					n12 = v18.Distance / math.max(magnitude, 1e-06)
					if not v17 then
						flowJoin7 = true
					end
				else
					if not v17 then
						flowJoin7 = true
					end
				end
				if v17 then
					local flowJoin8 = false
					if flag3 then
						flowJoin8 = true
					elseif n12 then
						if v16 <= n12 then
							flowJoin8 = true
						else
							flowJoin7 = true
						end
					else
						flowJoin8 = true
					end
					if flowJoin8 then
						local markerPos = v15 + (n9 - v15) * v16
						tbl8[#tbl8 + 1] = markerPos
						tbl9[#tbl9 + 1] = n8 + tbl2.StepTime * v16
						tbl10.dur = tbl9[#tbl9]
						tbl10.hitSurv = true
						tbl10.hitMe = v17.isMe
						tbl10.markerPos = markerPos
						tbl10.markerNormal = Vector3.new(0, 1, 0)
						return tbl10
					end
				end
				if flowJoin7 then
					if v18 then
						if flag3 then
							n10 = 0
							flowExit9 = 1
						else
							tbl8[#tbl8 + 1] = v18.Position
							tbl9[#tbl9 + 1] = n8 + tbl2.StepTime * n12
							tbl10.dur = tbl9[#tbl9]
							tbl10.markerPos = v18.Position
							tbl10.markerNormal = v18.Normal
							return tbl10
						end
					else
						flowExit9 = 0
					end
				end
				if flowExit9 ~= 0 then
					while n10 < 8 do
						n10 += 1
						tbl8[#tbl8 + 1] = v18.Position
						tbl9[#tbl9 + 1] = n8 + tbl2.StepTime * math.min((v18.Position - v15).Magnitude / math.max(magnitude, 1e-06), 1)
						if not tbl10.pierceIdx then
							tbl10.pierceIdx = #tbl8
						end
						tbl10.markerPos = v18.Position
						tbl10.markerNormal = v18.Normal
						tbl10.markerTime = tbl9[#tbl9]
						v14[#v14 + 1] = v18.Instance
						v18 = fn18(v18.Position, n9, v14)
						if not v18 then
							break
						end
					end
				end
				tbl8[#tbl8 + 1] = n9
				tbl9[#tbl9 + 1] = n11
				if not (n9.Y < fallenPartsDestroyHeight) then
					n8 = n11
					v15 = n9
					if not (n8 < maxSimTime) then
						flowExit10 = 0
					else
						flowExit10 = 1
					end
				else
					flowExit10 = 0
				end
			until flowExit10 == 0
		end
		tbl10.dur = tbl9[#tbl9]
		if tbl10.markerPos then
			return tbl10
		end
		tbl10.markerPos = tbl8[#tbl8]
		tbl10.markerNormal = Vector3.new(0, 1, 0)
		return tbl10
	end
	local obj = setmetatable({}, { __mode = "k" })
	local function fn20(arg)
		local v8 = obj[arg]
		if v8 then
			return v8
		end
		local tbl8 = {
			smoothedDir = nil,
			heldSince = nil,
			wasThrowing = false,
			air = nil,
			lastSpawn = nil,
			lastDir = nil,
			lastSpeed = fn5(n3),
			lastPierce = false,
			nextSim = 0,
			cache = nil,
		}
		obj[arg] = tbl8
		return tbl8
	end
	pcall(function()
		local remotes = fn3(ReplicatedStorage, "Remotes", "Killers", "Veil", "SpearState")
		if remotes then
			remotes.OnClientEvent:Connect(function(arg, arg2)
				if typeof(arg2) == "table" and typeof(arg2.Source) == "Instance" then
					local v8 = fn20(arg2.Source)
					if arg == "launch" and typeof(arg2.Origin) == "Vector3" and typeof(arg2.Direction) == "Vector3" then
						local unit = arg2.Direction.Unit
						local lastSpeed
						if typeof(arg2.Speed) ~= "number" then
							lastSpeed = v8.lastSpeed
						else
							lastSpeed = arg2.Speed or v8.lastSpeed
						end
						local air = { res = fn19(arg2.Origin, unit, lastSpeed, arg2.Source, nil, arg2.Piercing == true) }
						local serverTimeNow
						if typeof(arg2.LaunchTime) ~= "number" then
							serverTimeNow = workspace:GetServerTimeNow()
						else
							serverTimeNow = arg2.LaunchTime
							if not serverTimeNow then
								serverTimeNow = workspace:GetServerTimeNow()
								air.launchTime = serverTimeNow
								v8.air = air
								v8.heldSince = nil
								return
							end
						end
						air.launchTime = serverTimeNow
						v8.air = air
						v8.heldSince = nil
						return
					end
					if arg == "stop" then
						v8.air = nil
						v8.heldSince = nil
						return
					end
					if arg == "reject" then
						v8.air = nil
						v8.heldSince = nil
						return
					end
				end
			end)
		end
	end)
	local function fn21(arg, arg2)
		local animator = arg2.animator
		if not animator or not animator.Parent then
			animator = arg:FindFirstChildWhichIsA("Animator", true)
			arg2.animator = animator
			if not animator then
				return false, false, false, false
			end
		end
		local flag3 = false
		local flag4 = false
		local flag5 = false
		local flag6 = false
		for _, v8 in ipairs(animator:GetPlayingAnimationTracks()) do
			local animationId
			if v8.Animation then
				animationId = v8.Animation.AnimationId or ""
			else
				animationId = ""
			end
			local match = tostring(animationId):match("%d+")
			if match then
				if tbl3[match] then
					flag3 = true
				end
				if tbl4[match] then
					flag4 = true
				end
				if tbl5[match] then
					flag5 = true
				end
				if tbl6[match] then
					flag6 = true
				end
			end
		end
		return flag3, flag5, flag6, flag4
	end
	local connection
	local flag3 = false
	local function fn22(deltaTime)
		n5 = 0
		local character, humanoidRootPart, now, serverTimeNow, v9, flag4, v10, flowExit2, v11
		if flag3 and fn8() then
			character = LocalPlayer.Character
			if character then
				humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
				if humanoidRootPart then
					now = os.clock()
					serverTimeNow = workspace:GetServerTimeNow()
					local v12, v13, v14 = ipairs(Players:GetPlayers())
					flag4 = false
					v10 = (function(arg, arg2, arg3) return coroutine.wrap(function() for k, v15 in arg, arg2, arg3 do coroutine.yield(true, k, v15) end end) end)(v12, v13, v14)
					local v15 = table.pack(v10())
					flowExit2 = 2
					if v15[1] then
						v11 = v15[3]
					else
						flowExit2 = 1
					end
				else
					fn12()
					return
				end
			else
				fn12()
				return
			end
		else
			flowExit2 = 0
		end
		if flowExit2 ~= 0 then
			if flowExit2 == 1 then
				for i = n5 + 1, #tbl7 do
					tbl7[i].Visible = false
				end
				if not flag4 then
					fn11()
					return
				end
			else
				while true do
					local character2 = v11.Character
					local flag5 = character2 ~= nil and character2 == character
					local flowJoin3 = false
					local flowJoin4 = false
					local flowJoin8 = false
					local flag6 = character2 ~= nil
					if flag6 then
						flag6 = not flag5
						if flag5 then
							flag6 = tbl2.ShowSelf
							if flag6 then
								if character:GetAttribute("Spears") ~= nil then
									flowJoin4 = true
								else
									flowJoin8 = true
								end
							else
								flowJoin3 = true
							end
						else
							flowJoin3 = true
						end
					else
						flowJoin3 = true
					end
					if flowJoin3 then
						if flag6 then
							flowJoin4 = true
						else
							flowJoin8 = true
						end
					end
					if flowJoin4 then
						local humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")
						local head = character2:FindFirstChild("Head")
						local humanoid = character2:FindFirstChildOfClass("Humanoid")
						if humanoidRootPart2 and humanoid then
							if not (humanoid.Health > 0) or not ((humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude <= tbl2.MaxDistance) then
								flowJoin8 = true
							else
								local flowJoin5 = false
								local v12 = fn20(character2)
								local v13, v14, v15, v16 = fn21(character2, v12)
								local flag7 = character2:GetAttribute("spearmode") == true
								if flag7 then
									flowJoin5 = true
								else
									flag7 = v15
									if flag7 then
										flowJoin5 = true
									else
										flag7 = v13
										if flag7 or v14 or v12.air then
											flowJoin5 = true
										else
											flowJoin8 = true
										end
									end
								end
								if flowJoin5 then
									local n7
									if v13 then
										v12.heldSince = v12.heldSince or now
										n7 = math.max(n3, now - v12.heldSince)
									else
										v12.heldSince = nil
										n7 = n3
									end
									local v17 = fn5(n7)
									local position
									if flag5 then
										position = Camera.CFrame.Position
										v12.smoothedDir = Camera.CFrame.LookVector
									else
										position = humanoidRootPart2.Position + Vector3.new(0, 1.5, 0)
										local v18 = fn6(character2, humanoidRootPart2, head)
										if v12.smoothedDir then
											v12.smoothedDir = v12.smoothedDir:Lerp(v18, 1 - math.exp(-(deltaTime or 0.016) * tbl2.SmoothSpeed)).Unit
										else
											v12.smoothedDir = v18
										end
									end
									local smoothedDir = v12.smoothedDir
									local lastSpawn = position + smoothedDir * n2
									if v14 and not v12.wasThrowing and not v12.air then
										v9 = v9 or fn17(character)
										v12.air = {
											res = fn19(v12.lastSpawn or lastSpawn, v12.lastDir or smoothedDir, v12.lastSpeed or v17, character2, v9, v12.lastPierce),
											launchTime = serverTimeNow,
										}
									end
									v12.wasThrowing = v14
									if v12.air and v12.air.res.dur < serverTimeNow - v12.air.launchTime then
										v12.air = nil
									end
									if v12.air then
										local n8 = math.max(0, serverTimeNow - v12.air.launchTime)
										fn14(v12.air.res, n8)
										fn15(v12.air.res, n8, "AIR")
										flag4 = true
										local v18 = table.pack(v10())
										if v18[1] then
											v11 = v18[3]
											continue
										end
										break
									elseif flag7 then
										local flowJoin7 = false
										local cache = v12.cache
										local flag8 = not cache
										if cache then
											if now >= v12.nextSim then
												flowJoin7 = true
											else
												if v12.cache.piercing ~= v16 then
													flowJoin7 = true
												end
											end
										elseif flag8 then
											flowJoin7 = true
										else
											if v12.cache.piercing ~= v16 then
												flowJoin7 = true
											end
										end
										if flowJoin7 then
											v9 = v9 or fn17(character)
											v12.cache = fn19(lastSpawn, smoothedDir, v17, character2, v9, v16)
											v12.nextSim = now + tbl2.UpdateInterval
										end
										v12.lastSpawn = lastSpawn
										v12.lastDir = smoothedDir
										v12.lastSpeed = v17
										v12.lastPierce = v16
										fn14(v12.cache, 0)
										local str
										if v13 then
											str = string.format("%.1fs", n7)
										else
											str = "READY"
										end
										fn15(v12.cache, 0, str)
										flag4 = true
										local v18 = table.pack(v10())
										if v18[1] then
											v11 = v18[3]
											continue
										end
										break
									else
										v12.smoothedDir = nil
										v12.cache = nil
										local v18 = table.pack(v10())
										if v18[1] then
											v11 = v18[3]
											continue
										end
										break
									end
								end
							end
						else
							flowJoin8 = true
						end
					end
					if flowJoin8 then
						local v12 = table.pack(v10())
						if v12[1] then
							v11 = v12[3]
						else
							break
						end
					end
				end
				for i = n5 + 1, #tbl7 do
					tbl7[i].Visible = false
				end
				if not flag4 then
					fn11()
					return
				end
			end
		end
	end
	local function fn23(arg)
		local flag4
		if arg then
			flag4 = true
		else
			flag4 = false
		end
		flag3 = flag4
		if flag3 then
			fn8()
			if connection then
				return
			end
			connection = RunService.RenderStepped:Connect(fn22)
			return
		end
		if connection then
			connection:Disconnect()
			connection = nil
		end
		fn7()
		n5 = 0
	end
	v3:AddToggle({
		Title = "Spear Veil Prediction",
		Default = false,
		Callback = function(arg)
			fn23(arg)
		end,
	})
end
MovementSection = tbl.Survivor:AddSection("Movement")
do
	local flag3 = false
	local connection, v, walkSpeed
	local function fn3()
		if connection then
			connection:Disconnect()
			connection = nil
		end
		local character = LocalPlayer.Character
		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoid then
				humanoid.AutoRotate = true
				if walkSpeed then
					humanoid.WalkSpeed = walkSpeed
					walkSpeed = nil
					return
				end
			end
		end
	end
	local function fn4()
		fn3()
		local character = LocalPlayer.Character
		if character then
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoidRootPart and humanoid then
				humanoid.AutoRotate = false
				if not walkSpeed then
					walkSpeed = humanoid.WalkSpeed
				end
				humanoid.WalkSpeed = 16
				connection = RunService.RenderStepped:Connect(function()
					if flag3 then
						local character2 = LocalPlayer.Character
						if character2 then
							local humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")
							local humanoid2 = character2:FindFirstChildOfClass("Humanoid")
							if humanoidRootPart2 and humanoid2 and not (humanoid2.Health <= 0) then
								humanoid2.WalkSpeed = 16
								local currentCamera = workspace.CurrentCamera
								if currentCamera then
									local lookVector = humanoidRootPart2.CFrame.LookVector
									local lookVector2 = currentCamera.CFrame.LookVector
									local vector = Vector3.new(lookVector.X, 0, lookVector.Z)
									local vector2 = Vector3.new(lookVector2.X, 0, lookVector2.Z)
									if not (vector.Magnitude < 0.001) and not (vector2.Magnitude < 0.001) then
										local unit = vector.Unit
										local unit2 = vector2.Unit
										local v4 = math.rad(7 * math.sin(tick() * 80))
										if not (unit:Dot(unit2) > 0) then
											humanoidRootPart2.CFrame = CFrame.lookAt(humanoidRootPart2.Position, humanoidRootPart2.Position - unit2) * CFrame.Angles(0, v4, 0)
											humanoid2:Move(unit2, false)
											return
										end
										humanoidRootPart2.CFrame = CFrame.lookAt(humanoidRootPart2.Position, humanoidRootPart2.Position + unit2) * CFrame.Angles(0, v4, 0)
										humanoid2:Move(-unit2, false)
										return
									end
								end
							end
						end
					end
				end)
				return
			end
		end
	end
	local function fn5()
		if v then
			local moonButton = v:FindFirstChild("MoonButton")
			if moonButton then
				local uiStroke = moonButton:FindFirstChildOfClass("UIStroke")
				if flag3 then
					moonButton.Text = "MOONWALK"
					moonButton.TextColor3 = Color3.new(0.31372550129890442, 0.66666668653488159, 1)
					moonButton.BackgroundColor3 = Color3.new(0.098039217293262482, 0.098039217293262482, 0.098039217293262482)
					if uiStroke then
						uiStroke.Color = Color3.new(0.19607843458652496, 0.58823531866073608, 1)
						uiStroke.Thickness = 1.8
						return
					end
				else
					moonButton.Text = "MOONWALK"
					moonButton.TextColor3 = Color3.new(0.90196079015731812, 0.90196079015731812, 0.90196079015731812)
					moonButton.BackgroundColor3 = Color3.new(0.098039217293262482, 0.098039217293262482, 0.098039217293262482)
					if uiStroke then
						uiStroke.Color = Color3.new(0.50980395078659058, 0.50980395078659058, 0.50980395078659058)
						uiStroke.Thickness = 1.5
						return
					end
				end
			end
		end
	end
	setMoonwalkV2 = function(arg)
		flag3 = arg
		if arg then
			fn4()
		else
			fn3()
		end
		pcall(fn5)
	end
	local function fn6()
		setMoonwalkV2(not flag3)
	end
	local function fn7()
		local moonwalkCircleGuiV2 = CoreGui:FindFirstChild("MoonwalkCircleGuiV2")
		if moonwalkCircleGuiV2 then
			moonwalkCircleGuiV2:Destroy()
		end
		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "MoonwalkCircleGuiV2"
		screenGui.ResetOnSpawn = false
		screenGui.IgnoreGuiInset = true
		screenGui.Parent = CoreGui
		local textButton = Instance.new("TextButton")
		textButton.Name = "MoonButton"
		textButton.Size = UDim2.new(0, 120, 0, 40)
		textButton.Position = UDim2.new(0.89999997615814209, 0, 0.44999998807907104, 0)
		textButton.AnchorPoint = Vector2.new(0.5, 0.5)
		textButton.BackgroundColor3 = Color3.new(0.098039217293262482, 0.098039217293262482, 0.098039217293262482)
		textButton.BorderSizePixel = 0
		textButton.Text = "MOONWALK"
		textButton.TextColor3 = Color3.new(0.90196079015731812, 0.90196079015731812, 0.90196079015731812)
		textButton.Font = Enum.Font.GothamBold
		textButton.TextSize = 13
		textButton.AutoButtonColor = false
		textButton.Parent = screenGui
		Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 10)
		local uiStroke = Instance.new("UIStroke", textButton)
		uiStroke.Color = Color3.new(0.50980395078659058, 0.50980395078659058, 0.50980395078659058)
		uiStroke.Thickness = 1.5
		uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		local v4, position, position2
		local flag4 = false
		local inputBegan = textButton.InputBegan
		local connect = inputBegan.Connect
		local function fn8(arg)
			if arg.UserInputType ~= Enum.UserInputType.Touch and arg.UserInputType == Enum.UserInputType.MouseButton1 and not v4 or arg.UserInputType == Enum.UserInputType.Touch and not v4 then
				v4 = arg
				position = arg.Position
				position2 = textButton.Position
				flag4 = false
				return
			end
		end
		connect(inputBegan, fn8)
		local inputChanged = textButton.InputChanged
		local connect2 = inputChanged.Connect
		local function fn9(arg)
			if arg == v4 then
				local n3
				if arg.UserInputType == Enum.UserInputType.Touch or arg.UserInputType == Enum.UserInputType.MouseMovement then
					n3 = arg.Position - position
					if n3.Magnitude >= 8 then
						flag4 = true
					end
					if flag4 then
						textButton.Position = UDim2.new(position2.X.Scale, position2.X.Offset + n3.X, position2.Y.Scale, position2.Y.Offset + n3.Y)
						return
					end
				end
			end
		end
		connect2(inputChanged, fn9)
		local inputEnded = textButton.InputEnded
		local connect3 = inputEnded.Connect
		local function fn10(arg)
			if arg == v4 then
				if arg.UserInputType ~= Enum.UserInputType.Touch and arg.UserInputType ~= Enum.UserInputType.MouseButton1 then
					return
				end
				if not flag4 then
					fn6()
				end
				v4 = nil
				position = nil
				position2 = nil
				flag4 = false
			end
		end
		connect3(inputEnded, fn10)
		v = screenGui
		fn5()
	end
	local function fn8()
		if v then
			v:Destroy()
			v = nil
		end
	end
	LocalPlayer.CharacterAdded:Connect(function()
		walkSpeed = nil
		task.wait(2)
		if flag3 then
			fn4()
		end
		if isMobile and flag3 then
			fn7()
			return
		end
	end)
	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if not gameProcessed and input.KeyCode == Enum.KeyCode.F9 then
			fn6()
			return
		end
	end)
	if isMobile and flag3 then
		task.wait(0.5)
		fn7()
	end
	MovementSection:AddToggle({
		Title = "Moonwalk",
		Content = "Hadap kamera, gerak lebih mulus",
		Default = false,
		Keybind = true,
		Callback = function(arg)
			setMoonwalkV2(arg, false)
		end,
	})
	MovementSection:AddToggle({
		Title = "Show Moonwalk Button",
		Content = "Tampilkan floating button",
		Default = false,
		Keybind = true,
		Callback = function(arg)
			if arg then
				fn7()
				notif("Moonwalk Button: ON")
				return
			end
			fn8()
			notif("Moonwalk Button: OFF")
		end,
	})
end
do
	local flag3 = false
	local thread
	local function fn3()
		local character = LocalPlayer.Character
		if character then
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			if humanoidRootPart then
				local v4
				for _, player in ipairs(Players:GetPlayers()) do
					if player.Team and player.Team.Name == "Killer" and player.Character then
						local humanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")
						if humanoidRootPart2 and not ((humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude > 25) then
							local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
							if humanoid then
								local animator = humanoid:FindFirstChildOfClass("Animator")
								if animator then
									local exitTo
									for _, v5 in ipairs(animator:GetPlayingAnimationTracks()) do
										v4 = v5
										if v5.Animation and v5.Animation.AnimationId == "rbxassetid://100014992013740" then
											exitTo = 1
											break
										end
									end
									if exitTo == 1 then
										if not (v4.Length - v4.TimePosition <= 1.5) then
											return true
										end
										return false
									end
								end
							end
						end
					end
				end
				return false
			end
		end
		return false
	end
	local function fn4()
		local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
		for match in string.gmatch("Survivor-mob.Controls.crouch.icon", "[^%.]+") do
			playerGui = playerGui and playerGui:FindFirstChild(match)
		end
		if playerGui and playerGui:IsA("GuiObject") and playerGui.Visible and playerGui.Parent and playerGui.Parent:IsA("GuiButton") then
			return playerGui.Parent
		end
		return nil
	end
	local function fn5(arg)
		if isMobile then
			local v4 = fn4()
			if v4 then
				pcall(function()
					firesignal(v4.MouseButton1Click)
				end)
			end
			return
		end
		if arg then
			VIM:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
			return
		end
		VIM:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
	end
	local function fn6()
		if thread then
			return
		end
		thread = task.spawn(function()
			local flag4 = false
			while flag3 do
				local v4 = fn3()
				if v4 then
					if not flag4 then
						fn5(true)
						flag4 = true
					elseif not v4 and flag4 then
						fn5(false)
						flag4 = false
					end
				elseif not v4 and flag4 then
					fn5(false)
					flag4 = false
				end
				task.wait(0.05)
			end
			if flag4 then
				fn5(false)
			end
		end)
	end
	local function fn7()
		if thread then
			task.cancel(thread)
			thread = nil
		end
	end
	MovementSection:AddToggle({
		Title = "Auto Dodge Crouch",
		Default = false,
		Callback = function(arg)
			flag3 = arg
			if arg then
				fn6()
				return
			end
			fn7()
		end,
	})
end
getgenv().AutoRunMobileEnabled = false
do
	local thread
	local n = 0
	local function fn3()
		local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
		if playerGui then
			local survivorMob = playerGui:FindFirstChild("Survivor-mob")
			if survivorMob then
				local controls = survivorMob:FindFirstChild("Controls")
				if controls then
					local sprint = controls:FindFirstChild("sprint")
					if sprint then
						if sprint:IsA("GuiButton") then
							return sprint
						end
						local icon = sprint:FindFirstChild("icon")
						if icon then
							if icon:IsA("GuiButton") then
								return icon
							end
							if icon.Parent and icon.Parent:IsA("GuiButton") then
								return icon.Parent
							end
						end
						if sprint.Parent and sprint.Parent:IsA("GuiButton") then
							return sprint.Parent
						end
						return (sprint:FindFirstChildWhichIsA("GuiButton", true))
					end
					return nil
				end
			end
		end
		return nil
	end
	local function fn4()
		if not (tick() - n < 0.15) then
			local v = fn3()
			if v then
				n = tick()
				pcall(function()
					if type(firesignal) == "function" then
						firesignal(v.MouseButton1Click)
						firesignal(v.MouseButton1Down)
						task.wait(0.03)
						firesignal(v.MouseButton1Up)
						return
					end
					local absolutePosition = v.AbsolutePosition
					local absoluteSize = v.AbsoluteSize
					local guiInset = GuiService:GetGuiInset()
					local n2 = absolutePosition.X + absoluteSize.X / 2 + guiInset.X
					local n3 = absolutePosition.Y + absoluteSize.Y / 2 + guiInset.Y
					VIM:SendTouchEvent(9901, 0, n2, n3)
					task.wait(0.03)
					VIM:SendTouchEvent(9901, 2, n2, n3)
				end)
				return true
			end
		end
		return false
	end
	local function fn5()
		local character = LocalPlayer.Character
		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoid then
				if not (humanoid.MoveDirection.Magnitude > 0.12) then
					local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
					if humanoidRootPart then
						local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity
						if Vector3.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z).Magnitude > 1.5 then
							return true
						end
					end
					return false
				end
				return true
			end
		end
		return false
	end
	local function fn6()
		local character = LocalPlayer.Character
		if character then
			local flag3 = character:GetAttribute("Crouching") == true
			if not flag3 then
				flag3 = character:GetAttribute("Crouchingserver") == true
				if not flag3 then
					return character:GetAttribute("IsCrouching") == true
				end
			end
			return flag3
		end
		return false
	end
	local function fn7()
		local character = LocalPlayer.Character
		if character then
			local flag3 = character:GetAttribute("Sprinting") == true
			if flag3 then
				return flag3
			end
			return character:GetAttribute("IsRunning") == true
		end
		return false
	end
	local function fn8()
		local character = LocalPlayer.Character
		if character then
			local stamina = character:GetAttribute("Stamina")
			if stamina then
				if stamina ~= nil then
					return tonumber(stamina) > 5
				end
			else
				stamina = character:GetAttribute("StaminaValue")
				if stamina then
					if stamina ~= nil then
						return tonumber(stamina) > 5
					end
				else
					stamina = character:GetAttribute("stamina")
					if stamina ~= nil then
						return tonumber(stamina) > 5
					end
				end
			end
		end
		return true
	end
	local function fn9()
		if thread then
			return
		end
		thread = task.spawn(function()
			while getgenv().AutoRunMobileEnabled do
				local v = fn5()
				local v4 = fn6()
				local v5 = fn7()
				local v6 = fn8()
				if v4 then
					if v5 then
						fn4()
					end
				elseif v and (not v5 and (v6 or v and not v6 and v5 or not v and v5) or v5 and (v and not v6 and v5 or not v and v5)) or not v and (v and not v6 and v5 or not v and v5) then
					fn4()
					task.wait(0.12)
					continue
				end
				task.wait(0.12)
			end
			if fn7() then
				fn4()
			end
			thread = nil
		end)
	end
	local function fn10()
		getgenv().AutoRunMobileEnabled = false
	end
	MovementSection:AddToggle({
		Title = "Auto Run [Mobile]",
		Default = false,
		Keybind = true,
		Callback = function(autoRunMobileEnabled)
			getgenv().AutoRunMobileEnabled = autoRunMobileEnabled
			if autoRunMobileEnabled then
				fn9()
				notif("Auto Run Mobile: ON")
				return
			end
			fn10()
			notif("Auto Run Mobile: OFF")
		end,
	})
	LocalPlayer.CharacterAdded:Connect(function()
		task.wait(1)
		if getgenv().AutoRunMobileEnabled then
			thread = nil
			fn9()
		end
	end)
	LocalPlayer.CharacterAdded:Connect(function()
		task.wait(1)
		if getgenv().AutoRunMobileEnabled then
			thread = nil
			fn9()
		end
	end)
end
MovementSection:AddToggle({
	Title = "Auto Run [PC]",
	Default = false,
	Callback = function(autoRunEnabled)
		getgenv().AutoRunEnabled = autoRunEnabled
		if autoRunEnabled then
			task.spawn(function()
				while getgenv().AutoRunEnabled do
					VIM:SendKeyEvent(true, Enum.KeyCode.LeftShift, false, LocalPlayer:GetMouse())
					task.wait(0.1)
				end
			end)
			return
		end
		VIM:SendKeyEvent(false, Enum.KeyCode.LeftShift, false, LocalPlayer:GetMouse())
	end,
})
do
	local color = Color3.new(0.20392157137393951, 0.88627451658248901, 0.47843137383461)
	local color2 = Color3.new(0.54117649793624878, 0.54117649793624878, 0.58823531866073608)
	local color3 = Color3.new(0.94117647409439087, 0.94117647409439087, 0.96078431606292725)
	local flag3 = false
	local v
	local w424KingScourge = { Active = false, Since = 0, SawCheck = false }
	getgenv().W424_KingScourge = w424KingScourge
	local v4
	local function fn3(active)
		if w424KingScourge.Active ~= active then
			w424KingScourge.Active = active
			local now
			if active then
				now = os.clock()
			else
				now = 0
			end
			w424KingScourge.Since = now
			w424KingScourge.SawCheck = false
			if v4 then
				pcall(v4, active)
				return
			end
		end
	end
	task.spawn(function()
		local remotes = ReplicatedStorage:WaitForChild("Remotes", 10)
		if remotes then
			local killerPerks = remotes:WaitForChild("KillerPerks", 10)
			if killerPerks then
				local kingscourge = killerPerks:WaitForChild("kingscourge", 10)
				if kingscourge then
					local function fn4(child)
						if child:IsA("RemoteEvent") then
							local str = child.Name:lower()
							print("[KingScourge] hook remote:", child.Name)
							child.OnClientEvent:Connect(function()
								if not str:find("start") and not str:find("begin") and not str:find("activate") then
									if not str:find("end") and not str:find("stop") and not str:find("finish") and not str:find("over") and not str:find("cancel") then
										return
									end
									fn3(false)
									return
								end
								fn3(true)
							end)
						end
					end
					for _, child in ipairs(kingscourge:GetChildren()) do
						fn4(child)
					end
					kingscourge.ChildAdded:Connect(fn4)
					return
				end
			end
		end
		warn("[KingScourge] folder Remotes.KillerPerks.kingscourge tidak ketemu")
	end)
	task.spawn(function()
		while true do
			task.wait(0.1)
			if w424KingScourge.Active then
				local since = w424KingScourge.Since
				if not (os.clock() - since > 15) then
					local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
					if playerGui then
						local skillCheckPromptGui = playerGui:FindFirstChild("SkillCheckPromptGui")
						if skillCheckPromptGui then
							local check = skillCheckPromptGui:FindFirstChild("Check")
							if check and check.Visible then
								w424KingScourge.SawCheck = true
								continue
							end
						end
					end
					if not w424KingScourge.SawCheck then
						continue
					end
				end
				fn3(false)
			end
		end
	end)
	LocalPlayer.CharacterAdded:Connect(function()
		fn3(false)
	end)
	local function fn4()
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Team then
				if player.Team.Name ~= "Killer" then
					continue
				end
				return player
			end
		end
		return nil
	end
	local function fn5(arg)
		if arg then
			local tbl2 = {}
			local tbl3 = {}
			for _, descendant in ipairs(arg:GetDescendants()) do
				local match, v5 = tostring(descendant.Name):match("^(.+)%s+(%d+)$")
				if match then
					local str = match:gsub("^%s+", ""):gsub("%s+$", "")
					if str ~= "" and not tbl3[str] then
						tbl3[str] = true
						table.insert(tbl2, { Name = str, Level = v5 })
					end
				end
			end
			table.sort(tbl2, function(arg2, arg3)
				return arg2.Name < arg3.Name
			end)
			return tbl2
		end
		return {}
	end
	local function fn6()
		if v then
			v:Destroy()
			v = nil
		end
		v4 = nil
		if flag3 then
			local screenGui = Instance.new("ScreenGui")
			screenGui.Name = "KillerPerksUI"
			screenGui.ResetOnSpawn = false
			screenGui.IgnoreGuiInset = true
			screenGui.Parent = CoreGui
			local frame = Instance.new("Frame")
			frame.Name = "MainBox"
			frame.AnchorPoint = Vector2.new(0.5, 0)
			frame.Position = UDim2.new(0.18000000715255737, 0, 0.30000001192092896, 0)
			frame.Size = UDim2.new(0, 190, 0, 0)
			frame.AutomaticSize = Enum.AutomaticSize.Y
			frame.BackgroundColor3 = Color3.new(0.047058824449777603, 0.047058824449777603, 0.062745101749897)
			frame.BackgroundTransparency = 0.05
			frame.BorderSizePixel = 0
			frame.Active = true
			frame.Parent = screenGui
			Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)
			local uiStroke = Instance.new("UIStroke", frame)
			uiStroke.Color = Color3.new(0.23529411852359772, 0.23529411852359772, 0.27450981736183167)
			uiStroke.Thickness = 1
			uiStroke.Transparency = 0.1
			uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			local uiPadding = Instance.new("UIPadding", frame)
			uiPadding.PaddingTop = UDim.new(0, 10)
			uiPadding.PaddingBottom = UDim.new(0, 10)
			uiPadding.PaddingLeft = UDim.new(0, 12)
			uiPadding.PaddingRight = UDim.new(0, 12)
			local uiListLayout = Instance.new("UIListLayout", frame)
			uiListLayout.Padding = UDim.new(0, 4)
			uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			local function fn7(text, textSize, textColor3, arg, layoutOrder, arg2)
				local textLabel = Instance.new("TextLabel")
				textLabel.Size = UDim2.new(1, 0, 0, arg2 or 14)
				textLabel.BackgroundTransparency = 1
				textLabel.Font = Enum.Font.GothamBold
				textLabel.Text = text
				textLabel.TextColor3 = textColor3
				textLabel.TextSize = textSize
				textLabel.TextXAlignment = Enum.TextXAlignment.Left
				textLabel.LayoutOrder = layoutOrder
				textLabel.Parent = frame
				return 346643141, textLabel
			end
			local frame2 = Instance.new("Frame")
			frame2.Size = UDim2.new(1, 0, 0, 14)
			frame2.BackgroundTransparency = 1
			frame2.Active = true
			frame2.LayoutOrder = 1
			frame2.Parent = frame
			local textLabel = Instance.new("TextLabel", frame2)
			textLabel.Size = UDim2.new(1, -16, 1, 0)
			textLabel.BackgroundTransparency = 1
			textLabel.Font = Enum.Font.GothamBold
			textLabel.Text = "KING SCOURGE"
			textLabel.TextColor3 = color2
			textLabel.TextSize = 10
			textLabel.TextXAlignment = Enum.TextXAlignment.Left
			local textButton = Instance.new("TextButton", frame2)
			textButton.Size = UDim2.new(0, 14, 0, 14)
			textButton.Position = UDim2.new(1, -14, 0, 0)
			textButton.BackgroundTransparency = 1
			textButton.Text = "−"
			textButton.TextColor3 = color2
			textButton.Font = Enum.Font.GothamBold
			textButton.TextSize = 13
			textButton.AutoButtonColor = false
			local _, v5 = fn7("Not Active", 11, Color3.new(1, 0.23137255012989044, 0.23137255012989044), 46269797, 2, 14)
			local frame3 = Instance.new("Frame")
			frame3.Size = UDim2.new(1, 0, 0, 1)
			frame3.BackgroundColor3 = Color3.new(0.23529411852359772, 0.23529411852359772, 0.27450981736183167)
			frame3.BackgroundTransparency = 0
			frame3.BorderSizePixel = 0
			frame3.LayoutOrder = 3
			frame3.Parent = frame
			local _, v6 = fn7("KILLER PERKS", 10, Color3.new(0.54117649793624878, 0.54117649793624878, 0.58823531866073608), 46269797, 4, 16)
			local frame4 = Instance.new("Frame")
			frame4.Size = UDim2.new(1, 0, 0, 0)
			frame4.AutomaticSize = Enum.AutomaticSize.Y
			frame4.BackgroundTransparency = 1
			frame4.LayoutOrder = 5
			frame4.Parent = frame
			local uiListLayout2 = Instance.new("UIListLayout", frame4)
			uiListLayout2.Padding = UDim.new(0, 3)
			uiListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
			local function fn8(arg)
				local text
				if arg then
					text = "Active"
				else
					text = "Not Active"
				end
				v5.Text = text
				local color4
				if arg then
					color4 = Color3.new(0.20392157137393951, 0.88627451658248901, 0.47843137383461)
					if not color then
						color4 = Color3.new(1, 0.23137255012989044, 0.23137255012989044)
					end
				else
					color4 = Color3.new(1, 0.23137255012989044, 0.23137255012989044)
					v5.TextColor3 = color4
					return
				end
				v5.TextColor3 = color4
			end
			fn8(w424KingScourge.Active)
			v4 = fn8
			local flag4 = false
			local mouseButton1Click = textButton.MouseButton1Click
			local connect = mouseButton1Click.Connect
			local function fn9()
				flag4 = not flag4
				local visible = not flag4
				local visible2 = not flag4
				frame3.Visible = not flag4
				v6.Visible = visible
				frame4.Visible = visible2
				local text
				if flag4 then
					text = "+"
				else
					text = "−"
				end
				textButton.Text = text
			end
			connect(mouseButton1Click, fn9)
			local flag5 = false
			local v8, v9
			frame2.InputBegan:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				local position = input.Position
				local position2 = frame.Position
				flag5 = true
				v8 = position
				v9 = position2
			end)
			local inputChanged = UserInputService.InputChanged
			local connect2 = inputChanged.Connect
			local function fn10(arg)
				if flag5 then
					if arg.UserInputType ~= Enum.UserInputType.MouseMovement and arg.UserInputType ~= Enum.UserInputType.Touch then
						return
					end
					local n4 = arg.Position - v8
					frame.Position = UDim2.new(v9.X.Scale, v9.X.Offset + n4.X, v9.Y.Scale, v9.Y.Offset + n4.Y)
				end
			end
			connect2(inputChanged, fn10)
			UserInputService.InputEnded:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				flag5 = false
			end)
			v = screenGui
			local v11
			local function fn11(arg)
				local tbl2 = {}
				for _, v12 in ipairs(arg) do
					tbl2[#tbl2 + 1] = v12.Name .. (v12.Level or "")
				end
				local str = table.concat(tbl2, "|")
				if str ~= v11 then
					v11 = str
					for _, child in ipairs(frame4:GetChildren()) do
						if child:IsA("Frame") then
							child:Destroy()
						end
					end
					if #arg == 0 then
						local frame5 = Instance.new("Frame")
						frame5.Size = UDim2.new(1, 0, 0, 16)
						frame5.BackgroundTransparency = 1
						frame5.Parent = frame4
						local textLabel2 = Instance.new("TextLabel", frame5)
						textLabel2.Size = UDim2.new(1, 0, 1, 0)
						textLabel2.BackgroundTransparency = 1
						textLabel2.Font = Enum.Font.GothamMedium
						textLabel2.Text = "Waiting for perks..."
						textLabel2.TextColor3 = color2
						textLabel2.TextSize = 12
						textLabel2.TextXAlignment = Enum.TextXAlignment.Left
						return
					end
					for i, v12 in ipairs(arg) do
						local frame5 = Instance.new("Frame")
						frame5.Size = UDim2.new(1, 0, 0, 18)
						frame5.BackgroundTransparency = 1
						frame5.LayoutOrder = i
						frame5.Parent = frame4
						local frame6 = Instance.new("Frame", frame5)
						frame6.Size = UDim2.new(0, 5, 0, 5)
						frame6.Position = UDim2.new(0, 0, 0.5, -2)
						frame6.BackgroundColor3 = color2
						frame6.BorderSizePixel = 0
						Instance.new("UICorner", frame6).CornerRadius = UDim.new(1, 0)
						local textLabel2 = Instance.new("TextLabel", frame5)
						textLabel2.Size = UDim2.new(1, -40, 1, 0)
						textLabel2.Position = UDim2.new(0, 12, 0, 0)
						textLabel2.BackgroundTransparency = 1
						textLabel2.Font = Enum.Font.GothamBold
						textLabel2.Text = v12.Name
						textLabel2.TextColor3 = color3
						textLabel2.TextSize = 12
						textLabel2.TextXAlignment = Enum.TextXAlignment.Left
						textLabel2.TextTruncate = Enum.TextTruncate.AtEnd
						if v12.Level then
							local textLabel3 = Instance.new("TextLabel", frame5)
							textLabel3.Size = UDim2.new(0, 24, 1, 0)
							textLabel3.Position = UDim2.new(1, -24, 0, 0)
							textLabel3.BackgroundTransparency = 1
							textLabel3.Font = Enum.Font.GothamMedium
							textLabel3.Text = v12.Level
							textLabel3.TextColor3 = color2
							textLabel3.TextSize = 11
							textLabel3.TextXAlignment = Enum.TextXAlignment.Right
						end
					end
				end
			end
			local function fn12()
				fn11({})
				while flag3 do
					if v == screenGui then
						local v12 = fn4()
						local tbl2
						if v12 and v12.Character then
							tbl2 = fn5(v12.Character) or {}
						else
							tbl2 = {}
							fn11(tbl2)
							task.wait(1)
							continue
						end
						fn11(tbl2)
						task.wait(1)
						continue
					end
					break
				end
			end
			task.spawn(fn12)
		end
	end
	MovementSection:AddToggle({
		Title = "Killer Perks Display",
		Default = false,
		Callback = function(arg)
			flag3 = arg
			if arg then
				fn6()
				return
			end
			v4 = nil
			if v then
				v:Destroy()
				v = nil
			end
		end,
	})
end
do
	local flag3 = false
	local v, thread
	MakeDraggable = MakeDraggable or function(arg, arg2)
		local flag5, position, position2
		arg2.InputBegan:Connect(function(input)
			if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			flag5 = true
			position = input.Position
			position2 = arg.Position
		end)
		UserInputService.InputChanged:Connect(function(input)
			if flag5 then
				if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				local n = input.Position - position
				arg.Position = UDim2.new(position2.X.Scale, position2.X.Offset + n.X, position2.Y.Scale, position2.Y.Offset + n.Y)
			end
		end)
		UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			flag5 = false
		end)
	end
	local function fn3()
		if v then
			local mainFrame = v:FindFirstChild("MainFrame")
			local minimizedFrame = v:FindFirstChild("MinimizedFrame")
			if mainFrame and minimizedFrame then
				local listFrame = mainFrame:FindFirstChild("ListFrame")
				if listFrame then
					for _, child in ipairs(listFrame:GetChildren()) do
						child:Destroy()
					end
					local Players_ = game:GetService("Players")
					local tbl2 = {}
					for _, player in ipairs(Players_:GetPlayers()) do
						if player ~= Players_.LocalPlayer then
							if player.Team then
								local str = player.Team.Name:lower()
								if not str:find("spectator") and not str:find("spec") and player.Character then
									continue
								end
							elseif player.Character then
								continue
							end
							table.insert(tbl2, player)
						end
					end
					local countLabel = minimizedFrame:FindFirstChild("CountLabel")
					if countLabel then
						countLabel.Text = tostring(#tbl2)
					end
					local n
					if #tbl2 ~= 0 then
						n = #tbl2 * 20 + 4
					else
						n = 22
					end
					listFrame.Size = UDim2.new(1, 0, 0, n)
					mainFrame.Size = UDim2.new(0, 150, 0, 32 + n)
					if #tbl2 == 0 then
						local textLabel = Instance.new("TextLabel", listFrame)
						textLabel.Size = UDim2.new(1, -12, 0, 22)
						textLabel.Position = UDim2.new(0, 6, 0, 0)
						textLabel.BackgroundTransparency = 1
						textLabel.Text = "No spectators"
						textLabel.TextColor3 = Color3.new(0.54901963472366333, 0.54901963472366333, 0.58823531866073608)
						textLabel.Font = Enum.Font.Code
						textLabel.TextSize = 11
						textLabel.TextXAlignment = Enum.TextXAlignment.Left
						return
					end
					for i, v4 in ipairs(tbl2) do
						local frame = Instance.new("Frame", listFrame)
						frame.Size = UDim2.new(1, -10, 0, 20)
						frame.Position = UDim2.new(0, 5, 0, (i - 1) * 20 + 2)
						frame.BackgroundTransparency = 1
						frame.BorderSizePixel = 0
						local imageLabel = Instance.new("ImageLabel", frame)
						imageLabel.Size = UDim2.new(0, 16, 0, 16)
						imageLabel.Position = UDim2.new(0, 4, 0.5, -8)
						imageLabel.BackgroundTransparency = 1
						imageLabel.BorderSizePixel = 0
						imageLabel.Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. v4.UserId .. "&width=48&height=48&format=png"
						Instance.new("UICorner", imageLabel).CornerRadius = UDim.new(1, 0)
						local textLabel = Instance.new("TextLabel", frame)
						textLabel.Size = UDim2.new(1, -26, 1, 0)
						textLabel.Position = UDim2.new(0, 24, 0, 0)
						textLabel.BackgroundTransparency = 1
						textLabel.Text = v4.Name
						textLabel.TextColor3 = Color3.new(0.92156863212585449, 0.92156863212585449, 0.92156863212585449)
						textLabel.Font = Enum.Font.Code
						textLabel.TextSize = 12
						textLabel.TextXAlignment = Enum.TextXAlignment.Left
					end
				end
			end
		end
	end
	local function fn4()
		if v then
			return
		end
		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "SpectatorGui"
		screenGui.ResetOnSpawn = false
		screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		screenGui.Parent = game:GetService("CoreGui")
		local frame = Instance.new("Frame")
		frame.Name = "MainFrame"
		frame.Size = UDim2.new(0, 150, 0, 60)
		frame.Position = UDim2.new(0.5, -75, 0, 0)
		frame.BackgroundColor3 = Color3.new(0, 0, 0)
		frame.BackgroundTransparency = 0
		frame.BorderSizePixel = 0
		frame.Parent = screenGui
		Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)
		local uiStroke = Instance.new("UIStroke", frame)
		uiStroke.Color = Color3.new(0.18823529779911041, 0.18823529779911041, 0.20392157137393951)
		uiStroke.Thickness = 1.2
		local frame2 = Instance.new("Frame", frame)
		frame2.Size = UDim2.new(1, 0, 0, 2)
		frame2.Position = UDim2.new(0, 0, 0, 0)
		frame2.BorderSizePixel = 0
		frame2.BackgroundColor3 = Color3.new(0, 0.47058823704719543, 1)
		local uiGradient = Instance.new("UIGradient", frame2)
		local new = ColorSequenceKeypoint.new
		uiGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.new(0.47058823704719543, 0.86274510622024536, 1)),
			new(1, Color3.new(0, 0.47058823704719543, 1)),
		})
		local textLabel = Instance.new("TextLabel", frame)
		textLabel.Size = UDim2.new(1, -32, 0, 24)
		textLabel.Position = UDim2.new(0, 0, 0, 2)
		textLabel.BackgroundTransparency = 1
		textLabel.Text = "     Spectators"
		textLabel.TextColor3 = Color3.new(0.96078431606292725, 0.96078431606292725, 0.96078431606292725)
		textLabel.Font = Enum.Font.Code
		textLabel.TextSize = 12
		textLabel.TextXAlignment = Enum.TextXAlignment.Center
		local textButton = Instance.new("TextButton", frame)
		textButton.Size = UDim2.new(0, 20, 0, 20)
		textButton.Position = UDim2.new(1, -24, 0, 4)
		textButton.BackgroundTransparency = 1
		textButton.Text = "-"
		textButton.TextColor3 = Color3.new(0.78431373834609985, 0.78431373834609985, 0.78431373834609985)
		textButton.Font = Enum.Font.Code
		textButton.TextSize = 16
		local frame3 = Instance.new("Frame", frame)
		frame3.Size = UDim2.new(1, -12, 0, 1)
		frame3.Position = UDim2.new(0, 6, 0, 27)
		frame3.BackgroundColor3 = Color3.new(0.19607843458652496, 0.19607843458652496, 0.21568627655506134)
		frame3.BorderSizePixel = 0
		local frame4 = Instance.new("Frame", frame)
		frame4.Name = "ListFrame"
		frame4.Size = UDim2.new(1, 0, 0, 28)
		frame4.Position = UDim2.new(0, 0, 0, 29)
		frame4.BackgroundTransparency = 1
		frame4.BorderSizePixel = 0
		local frame5 = Instance.new("Frame")
		frame5.Name = "MinimizedFrame"
		frame5.Size = UDim2.new(0, 55, 0, 26)
		frame5.Position = frame.Position
		frame5.BackgroundColor3 = Color3.new(0, 0, 0)
		frame5.BackgroundTransparency = 0
		frame5.BorderSizePixel = 0
		frame5.Visible = false
		frame5.Parent = screenGui
		Instance.new("UICorner", frame5).CornerRadius = UDim.new(0, 6)
		local uiStroke2 = Instance.new("UIStroke", frame5)
		uiStroke2.Color = Color3.new(0.18823529779911041, 0.18823529779911041, 0.20392157137393951)
		uiStroke2.Thickness = 1.2
		local frame6 = Instance.new("Frame", frame5)
		frame6.Size = UDim2.new(1, 0, 0, 2)
		frame6.Position = UDim2.new(0, 0, 0, 0)
		frame6.BorderSizePixel = 0
		frame6.BackgroundColor3 = Color3.new(0, 0.47058823704719543, 1)
		local color = uiGradient.Color
		Instance.new("UIGradient", frame6).Color = color
		local imageButton = Instance.new("ImageButton", frame5)
		imageButton.Size = UDim2.new(0, 14, 0, 14)
		imageButton.Position = UDim2.new(0, 5, 0.5, -7)
		imageButton.BackgroundTransparency = 1
		imageButton.Image = "rbxthumb://type=Asset&id=90360040995764&w=150&h=150"
		local textLabel2 = Instance.new("TextLabel", frame5)
		textLabel2.Name = "CountLabel"
		textLabel2.Size = UDim2.new(0, 24, 1, 0)
		textLabel2.Position = UDim2.new(0, 22, 0, 0)
		textLabel2.BackgroundTransparency = 1
		textLabel2.Text = "0"
		textLabel2.TextColor3 = Color3.new(0.92156863212585449, 0.92156863212585449, 0.92156863212585449)
		textLabel2.Font = Enum.Font.Code
		textLabel2.TextSize = 12
		textLabel2.TextXAlignment = Enum.TextXAlignment.Center
		MakeDraggable(frame, textLabel)
		MakeDraggable(frame5, frame5)
		local mouseButton1Click = textButton.MouseButton1Click
		local connect = mouseButton1Click.Connect
		local function fn5()
			frame5.Position = frame.Position
			frame.Visible = false
			frame5.Visible = true
		end
		connect(mouseButton1Click, fn5)
		local mouseButton1Click2 = imageButton.MouseButton1Click
		local connect2 = mouseButton1Click2.Connect
		local function fn6()
			frame.Position = frame5.Position
			frame5.Visible = false
			frame.Visible = true
		end
		connect2(mouseButton1Click2, fn6)
		v = screenGui
		fn3()
		thread = task.spawn(function()
			while flag3 do
				if v then
					task.wait(1)
					fn3()
					continue
				end
				break
			end
		end)
	end
	local function fn5()
		if v then
			v:Destroy()
			v = nil
		end
		if thread then
			task.cancel(thread)
			thread = nil
		end
	end
	local function fn6(arg)
		flag3 = arg
		if arg then
			fn4()
			return
		end
		fn5()
	end
	MovementSection:AddToggle({
		Title = "Spectator Counter",
		Default = false,
		Keybind = true,
		Callback = function(arg)
			fn6(arg)
		end,
	})
end
if not IsDowned then
	IsDowned = function(arg)
		if arg then
			if arg:GetAttribute("Knocked") ~= true and arg:GetAttribute("Downed") ~= true and arg:GetAttribute("IsDown") ~= true and arg:GetAttribute("IsHooked") ~= true and arg:GetAttribute("Carried") ~= true and arg:GetAttribute("IsCarried") ~= true then
				local humanoid = arg:FindFirstChildOfClass("Humanoid")
				if humanoid and humanoid.Health <= 0 then
					return true
				end
				return false
			end
			return true
		end
		return false
	end
end
if not IsKiller then
	local function fn3(arg)
		if arg then
			if arg.Team then
				local str = tostring(arg.Team.Name):lower()
				if not str:find("kill") and not str:find("assassin") and not str:find("hunter") and not str:find("murder") and not str:find("monster") then
					if arg.Character then
						local character = arg.Character
						if character:GetAttribute("IsKiller") ~= true then
							local character2 = arg.Character
							if character2:GetAttribute("Killer") ~= true then
								return false
							end
						end
						return true
					end
					return false
				end
				return true
			elseif arg.Character then
				if arg.Character:GetAttribute("IsKiller") == true then
					return true
				end
				if arg.Character:GetAttribute("Killer") == true then
					return true
				end
			end
		end
		return false
	end
	IsKiller = fn3
end
if not TriggerCrouch then
	TriggerCrouch = function()
		local character = LocalPlayer.Character
		if character and character:GetAttribute("Crouching") ~= true then
			pcall(function()
				local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
				if playerGui then
					if playerGui:FindFirstChild("Survivor-mob") then
						if playerGui["Survivor-mob"]:FindFirstChild("Controls") then
							local crouch = playerGui["Survivor-mob"].Controls:FindFirstChild("crouch")
							if crouch then
								if crouch:IsA("GuiButton") then
									if firesignal then
										firesignal(crouch.MouseButton1Click)
										return
									end
								elseif VIM and not UserInputService.TouchEnabled then
									VIM:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
									task.wait(0.1)
									VIM:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
									return
								end
							elseif VIM and not UserInputService.TouchEnabled then
								VIM:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
								task.wait(0.1)
								VIM:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
								return
							end
						elseif VIM and not UserInputService.TouchEnabled then
							VIM:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
							task.wait(0.1)
							VIM:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
							return
						end
					elseif VIM and not UserInputService.TouchEnabled then
						VIM:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
						task.wait(0.1)
						VIM:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
						return
					end
				elseif VIM and not UserInputService.TouchEnabled then
					VIM:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
					task.wait(0.1)
					VIM:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
					return
				end
			end)
			return
		end
	end
end
Config = Config or {}
State = State or {}
local v4 = Config
v4.Surv_AutoParry = Config.Surv_AutoParry or false
Config.Surv_ParrySafety = Config.Surv_ParrySafety or true
Config.Surv_ParryAggressive = Config.Surv_ParryAggressive or true
Config.Surv_ParryCircle = Config.Surv_ParryCircle or true
Config.Surv_ParryRadius = tonumber(Config.Surv_ParryRadius) or 15
Config.Surv_ParryFace = tonumber(Config.Surv_ParryFace) or 0.7
Config.Surv_AutoCrouch = Config.Surv_AutoCrouch or false
Config.Ignored_Skills_List = Config.Ignored_Skills_List or {}
State.ParryCooldown = State.ParryCooldown or false
State.ParryCooldownThread = State.ParryCooldownThread
State.AutoParryAdornment = State.AutoParryAdornment
DynamicRadius = DynamicRadius or { Current = Config.Surv_ParryRadius }
do
	local tbl2 = {
		["122812055447896"] = "Veil lunge",
		["133963973694098"] = "Mayers Basic",
		["117042998468241"] = "Mayers lunge",
		["135002183282873"] = "cure lunge",
		["121216847022485"] = "cure Basic",
		["132817836308238"] = "Jeff Basic",
		["129784271201071"] = "Jeff lunge",
		["82666958311998"] = "Jeff Frenzy",
		["78432063483146"] = "Abyssal Basic",
		["118907603246885"] = "Abyssal lunge",
		["139369275981139"] = "Jason Basic",
		["110355011987939"] = "Jason lunge",
		["111920872708571"] = "Masked Basic",
		["105374834496520"] = "Masked lunge",
		["138720291317243"] = "Masked Tony",
		["106871536134254"] = "Masked Alex",
		["130593238885843"] = "Masked Cobra",
		["115244153053858"] = "Masked Cobra lunge",
		["74968262036854"] = "Hidden Basic",
		["113255068724446"] = "Hidden lunge",
		["98163597193511"] = "Hidden S1",
		["80411309607666"] = "Abyssal S1",
		["127417297154354"] = "lungehold new",
		["83333467665074"] = "attack new",
		["129626174716003"] = "lunge",
		["84926129581106"] = "lungehold",
		["101636125032002"] = "attack",
		["125430111937587"] = "lunge",
		["93902163029544"] = "lunge",
		["75618342544502"] = "attack",
		["104540716539347"] = "frenzy lunge hold",
		["79310600168078"] = "attack frenzy",
	}
	IsSafeToParry = function(arg)
		if Config.Surv_ParrySafety then
			if arg then
				local checkInterractable = arg:FindFirstChild("CheckInterractable")
				if checkInterractable then
					if checkInterractable:GetAttribute("isVaulting") ~= true and checkInterractable:GetAttribute("isRepairing") ~= true and checkInterractable:GetAttribute("isUnhooking") ~= true and checkInterractable:GetAttribute("isHealing") ~= true and checkInterractable:GetAttribute("isSliding") ~= true then
						return true
					end
					return false
				end
				return true
			end
			return false
		end
		return true
	end
	tapMobileParryButton = function()
		local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
		if playerGui then
			local survivorMob = playerGui:FindFirstChild("Survivor-mob")
			if survivorMob and survivorMob:FindFirstChild("Controls") then
				local guiMob = survivorMob.Controls:FindFirstChild("Gui-mob")
				if guiMob and guiMob.Visible then
					pcall(function()
						if firesignal and guiMob.MouseButton1Down then
							firesignal(guiMob.MouseButton1Down)
							task.wait(0.01)
							firesignal(guiMob.MouseButton1Up)
							return
						end
					end)
					return
				end
			end
			pcall(function()
				if mouse2click then
					mouse2click()
					return
				end
				if mouse2press and mouse2release then
					mouse2press()
					task.wait(0.01)
					mouse2release()
					return
				end
				if MouseButton2Click then
					MouseButton2Click()
					return
				end
				VirtualInputManager:SendMouseButtonEvent(0, 0, 1, true, game, 0)
				task.wait(0.01)
				VirtualInputManager:SendMouseButtonEvent(0, 0, 1, false, game, 0)
			end)
		end
	end
	ExecuteParry = function()
		if State.ParryCooldown then
			return
		end
		pcall(function()
			local parry = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes"):FindFirstChild("Items"):FindFirstChild("Parrying Dagger"):FindFirstChild("parry")
			if parry then
				for i = 1, 10 do
					parry:FireServer()
				end
			end
			task.spawn(tapMobileParryButton)
		end)
	end
	ListenToParryResult = function()
		task.spawn(function()
			local remotes = game:GetService("ReplicatedStorage"):WaitForChild("Remotes", 5)
			if remotes then
				local parryingDagger = remotes:WaitForChild("Items", 5):WaitForChild("Parrying Dagger", 5)
				if parryingDagger then
					local parryResult = parryingDagger:WaitForChild("parryResult", 5)
					if parryResult then
						parryResult.OnClientEvent:Connect(function(arg, arg2)
							local num = tonumber(arg2)
							if not num then
								if arg ~= true then
									num = 60
								else
									num = 90
								end
							end
							State.ParryCooldown = true
							if State.ParryCooldownThread then
								task.cancel(State.ParryCooldownThread)
							end
							State.ParryCooldownThread = task.delay(num, function()
								State.ParryCooldown = false
							end)
						end)
						return
					end
				end
			end
		end)
	end
	ListenToParryResult()
	local tbl3 = {}
	AttachParrySensor = function(arg)
		if arg and not tbl3[arg] then
			tbl3[arg] = true
			local humanoid = arg:FindFirstChild("Humanoid")
			local animator
			if humanoid then
				animator = humanoid:FindFirstChildOfClass("Animator")
				if not animator then
					animator = humanoid:WaitForChild("Animator", 5)
					if not animator then
						return
					end
				end
				humanoid.ChildAdded:Connect(function(child)
					if child:IsA("Animator") then
						tbl3[arg] = nil
						AttachParrySensor(arg)
					end
				end)
				arg.AncestryChanged:Connect(function(child, parent)
					if parent then
						return
					end
					tbl3[arg] = nil
				end)
				animator.AnimationPlayed:Connect(function(arg2)
					local match
					if arg2.Animation then
						local animationId = arg2.Animation.AnimationId
						if animationId then
							match = animationId:match("%d+")
						else
							match = (""):match("%d+")
						end
					else
						match = (""):match("%d+")
					end
					local v = tbl2[match]
					if v then
						local character, humanoidRootPart, humanoidRootPart2, magnitude, n, connection, now, fn3, n3, unit
						if match == "80411309607666" then
							if Config.Surv_AutoCrouch then
								local character2 = LocalPlayer.Character
								if not IsDowned(character2) then
									character2 = character2 and character2:FindFirstChild("HumanoidRootPart")
									local humanoidRootPart3 = arg:FindFirstChild("HumanoidRootPart")
									if character2 and humanoidRootPart3 and (character2.Position - humanoidRootPart3.Position).Magnitude <= 40 then
										TriggerCrouch()
										return
									end
								end
							elseif Config.Surv_AutoParry and not State.ParryCooldown and (not Config.Ignored_Skills_List or not Config.Ignored_Skills_List[v]) then
								character = LocalPlayer.Character
								if not IsDowned(character) and IsSafeToParry(character) then
									humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
									humanoidRootPart2 = arg:FindFirstChild("HumanoidRootPart")
									if humanoidRootPart and humanoidRootPart2 then
										magnitude = (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude
										if Config.Surv_ParryAggressive then
											n = 12
											if not (Config.Surv_ParryRadius + 5 < magnitude) then
												if not (magnitude <= n) then
													now = os.clock()
													fn3 = function()
														if not (os.clock() - now >= 1.5) then
															if State.ParryCooldown then
																if connection then
																	connection:Disconnect()
																	return
																end
															elseif humanoidRootPart then
																if humanoidRootPart2 then
																	if IsDowned(character) then
																		if connection then
																			connection:Disconnect()
																			return
																		end
																	elseif (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude <= 12 then
																		ExecuteParry()
																		if connection then
																			connection:Disconnect()
																			return
																		end
																	end
																elseif connection then
																	connection:Disconnect()
																	return
																end
															elseif connection then
																connection:Disconnect()
																return
															end
														elseif connection then
															connection:Disconnect()
															return
														end
													end
													connection = RunService.Heartbeat:Connect(fn3)
												else
													ExecuteParry()
												end
											end
										elseif not (Config.Surv_ParryRadius < magnitude) then
											n3 = Vector3.new(humanoidRootPart.Position.X, 0, humanoidRootPart.Position.Z) - Vector3.new(humanoidRootPart2.Position.X, 0, humanoidRootPart2.Position.Z)
											if n3.Magnitude > 0 then
												unit = n3.Unit
												if Vector3.new(humanoidRootPart2.CFrame.LookVector.X, 0, humanoidRootPart2.CFrame.LookVector.Z).Unit:Dot(unit) < Config.Surv_ParryFace then
													return
												end
											end
											ExecuteParry()
											return
										end
									end
								end
							end
						elseif Config.Surv_AutoParry and not State.ParryCooldown and (not Config.Ignored_Skills_List or not Config.Ignored_Skills_List[v]) then
							character = LocalPlayer.Character
							if not IsDowned(character) and IsSafeToParry(character) then
								humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
								humanoidRootPart2 = arg:FindFirstChild("HumanoidRootPart")
								if humanoidRootPart and humanoidRootPart2 then
									magnitude = (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude
									if Config.Surv_ParryAggressive then
										n = 12
										if not (Config.Surv_ParryRadius + 5 < magnitude) then
											if not (magnitude <= n) then
												now = os.clock()
												fn3 = function()
													if not (os.clock() - now >= 1.5) then
														if State.ParryCooldown then
															if connection then
																connection:Disconnect()
																return
															end
														elseif humanoidRootPart then
															if humanoidRootPart2 then
																if IsDowned(character) then
																	if connection then
																		connection:Disconnect()
																		return
																	end
																elseif (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude <= 12 then
																	ExecuteParry()
																	if connection then
																		connection:Disconnect()
																		return
																	end
																end
															elseif connection then
																connection:Disconnect()
																return
															end
														elseif connection then
															connection:Disconnect()
															return
														end
													elseif connection then
														connection:Disconnect()
														return
													end
												end
												connection = RunService.Heartbeat:Connect(fn3)
											else
												ExecuteParry()
											end
										end
									elseif not (Config.Surv_ParryRadius < magnitude) then
										n3 = Vector3.new(humanoidRootPart.Position.X, 0, humanoidRootPart.Position.Z) - Vector3.new(humanoidRootPart2.Position.X, 0, humanoidRootPart2.Position.Z)
										if n3.Magnitude > 0 then
											unit = n3.Unit
											if Vector3.new(humanoidRootPart2.CFrame.LookVector.X, 0, humanoidRootPart2.CFrame.LookVector.Z).Unit:Dot(unit) < Config.Surv_ParryFace then
												return
											end
										end
										ExecuteParry()
										return
									end
								end
							end
						end
					end
				end)
				return
			end
			humanoid = arg:WaitForChild("Humanoid", 5)
			if humanoid then
				animator = humanoid:FindFirstChildOfClass("Animator")
				if not animator then
					animator = humanoid:WaitForChild("Animator", 5)
					if not animator then
						return
					end
				end
				humanoid.ChildAdded:Connect(function(child)
					if child:IsA("Animator") then
						tbl3[arg] = nil
						AttachParrySensor(arg)
					end
				end)
				arg.AncestryChanged:Connect(function(child, parent)
					if parent then
						return
					end
					tbl3[arg] = nil
				end)
				animator.AnimationPlayed:Connect(function(arg2)
					local match
					if arg2.Animation then
						local animationId = arg2.Animation.AnimationId
						if animationId then
							match = animationId:match("%d+")
						else
							match = (""):match("%d+")
						end
					else
						match = (""):match("%d+")
					end
					local v = tbl2[match]
					if v then
						local character, humanoidRootPart, humanoidRootPart2, magnitude, n, connection, now, fn3, n3, unit
						if match == "80411309607666" then
							if Config.Surv_AutoCrouch then
								local character2 = LocalPlayer.Character
								if not IsDowned(character2) then
									character2 = character2 and character2:FindFirstChild("HumanoidRootPart")
									local humanoidRootPart3 = arg:FindFirstChild("HumanoidRootPart")
									if character2 and humanoidRootPart3 and (character2.Position - humanoidRootPart3.Position).Magnitude <= 40 then
										TriggerCrouch()
										return
									end
								end
							elseif Config.Surv_AutoParry and not State.ParryCooldown and (not Config.Ignored_Skills_List or not Config.Ignored_Skills_List[v]) then
								character = LocalPlayer.Character
								if not IsDowned(character) and IsSafeToParry(character) then
									humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
									humanoidRootPart2 = arg:FindFirstChild("HumanoidRootPart")
									if humanoidRootPart and humanoidRootPart2 then
										magnitude = (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude
										if Config.Surv_ParryAggressive then
											n = 12
											if not (Config.Surv_ParryRadius + 5 < magnitude) then
												if not (magnitude <= n) then
													now = os.clock()
													fn3 = function()
														if not (os.clock() - now >= 1.5) then
															if State.ParryCooldown then
																if connection then
																	connection:Disconnect()
																	return
																end
															elseif humanoidRootPart then
																if humanoidRootPart2 then
																	if IsDowned(character) then
																		if connection then
																			connection:Disconnect()
																			return
																		end
																	elseif (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude <= 12 then
																		ExecuteParry()
																		if connection then
																			connection:Disconnect()
																			return
																		end
																	end
																elseif connection then
																	connection:Disconnect()
																	return
																end
															elseif connection then
																connection:Disconnect()
																return
															end
														elseif connection then
															connection:Disconnect()
															return
														end
													end
													connection = RunService.Heartbeat:Connect(fn3)
												else
													ExecuteParry()
												end
											end
										elseif not (Config.Surv_ParryRadius < magnitude) then
											n3 = Vector3.new(humanoidRootPart.Position.X, 0, humanoidRootPart.Position.Z) - Vector3.new(humanoidRootPart2.Position.X, 0, humanoidRootPart2.Position.Z)
											if n3.Magnitude > 0 then
												unit = n3.Unit
												if Vector3.new(humanoidRootPart2.CFrame.LookVector.X, 0, humanoidRootPart2.CFrame.LookVector.Z).Unit:Dot(unit) < Config.Surv_ParryFace then
													return
												end
											end
											ExecuteParry()
											return
										end
									end
								end
							end
						elseif Config.Surv_AutoParry and not State.ParryCooldown and (not Config.Ignored_Skills_List or not Config.Ignored_Skills_List[v]) then
							character = LocalPlayer.Character
							if not IsDowned(character) and IsSafeToParry(character) then
								humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
								humanoidRootPart2 = arg:FindFirstChild("HumanoidRootPart")
								if humanoidRootPart and humanoidRootPart2 then
									magnitude = (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude
									if Config.Surv_ParryAggressive then
										n = 12
										if not (Config.Surv_ParryRadius + 5 < magnitude) then
											if not (magnitude <= n) then
												now = os.clock()
												fn3 = function()
													if not (os.clock() - now >= 1.5) then
														if State.ParryCooldown then
															if connection then
																connection:Disconnect()
																return
															end
														elseif humanoidRootPart then
															if humanoidRootPart2 then
																if IsDowned(character) then
																	if connection then
																		connection:Disconnect()
																		return
																	end
																elseif (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude <= 12 then
																	ExecuteParry()
																	if connection then
																		connection:Disconnect()
																		return
																	end
																end
															elseif connection then
																connection:Disconnect()
																return
															end
														elseif connection then
															connection:Disconnect()
															return
														end
													elseif connection then
														connection:Disconnect()
														return
													end
												end
												connection = RunService.Heartbeat:Connect(fn3)
											else
												ExecuteParry()
											end
										end
									elseif not (Config.Surv_ParryRadius < magnitude) then
										n3 = Vector3.new(humanoidRootPart.Position.X, 0, humanoidRootPart.Position.Z) - Vector3.new(humanoidRootPart2.Position.X, 0, humanoidRootPart2.Position.Z)
										if n3.Magnitude > 0 then
											unit = n3.Unit
											if Vector3.new(humanoidRootPart2.CFrame.LookVector.X, 0, humanoidRootPart2.CFrame.LookVector.Z).Unit:Dot(unit) < Config.Surv_ParryFace then
												return
											end
										end
										ExecuteParry()
										return
									end
								end
							end
						end
					end
				end)
				return
			end
		end
	end
end
TryAttach = function(arg)
	if arg ~= LocalPlayer and IsKiller(arg) and arg.Character then
		AttachParrySensor(arg.Character)
		return
	end
end
do
	local function fn3(arg)
		if arg ~= LocalPlayer then
			arg.CharacterAdded:Connect(function()
				TryAttach(arg)
			end)
			arg:GetPropertyChangedSignal("Team"):Connect(function()
				TryAttach(arg)
			end)
			if arg.Character then
				TryAttach(arg)
				return
			end
		end
	end
	SetupPlayer = fn3
end
for _, player in pairs(Players:GetPlayers()) do
	SetupPlayer(player)
end
Players.PlayerAdded:Connect(SetupPlayer)
task.spawn(function()
	while true do
		task.wait(5)
		for _, player in pairs(Players:GetPlayers()) do
			TryAttach(player)
		end
	end
end)
RunService.Heartbeat:Connect(function()
	local character = LocalPlayer.Character
	character = character and character:FindFirstChild("HumanoidRootPart")
	if Config.Surv_ParryCircle then
		if Config.Surv_AutoParry then
			if character then
				if not State.AutoParryAdornment or State.AutoParryAdornment.Parent ~= character then
					if State.AutoParryAdornment then
						State.AutoParryAdornment:Destroy()
					end
					State.AutoParryAdornment = Instance.new("CylinderHandleAdornment")
					State.AutoParryAdornment.Name = "AutoParryCircleESP"
					State.AutoParryAdornment.Height = 0.05
					State.AutoParryAdornment.Transparency = 0.3
					State.AutoParryAdornment.Adornee = character
					State.AutoParryAdornment.Parent = character
					State.AutoParryAdornment.AlwaysOnTop = false
				end
				local survParryRadius = Config.Surv_ParryRadius
				State.AutoParryAdornment.Radius = survParryRadius
				State.AutoParryAdornment.InnerRadius = math.max(0.1, survParryRadius - 0.15)
				State.AutoParryAdornment.CFrame = CFrame.new(0, -3, 0) * CFrame.Angles(1.5707963267948966, 0, 0)
				if State.ParryCooldown then
					State.AutoParryAdornment.Color3 = Color3.new(1, 0.50196081399917603, 0)
				elseif Config.Surv_ParryAggressive then
					State.AutoParryAdornment.Color3 = Color3.new(1, 0, 0)
				else
					State.AutoParryAdornment.Color3 = Color3.new(0, 1, 1)
				end
			elseif State.AutoParryAdornment then
				State.AutoParryAdornment:Destroy()
				State.AutoParryAdornment = nil
				return
			end
		elseif State.AutoParryAdornment then
			State.AutoParryAdornment:Destroy()
			State.AutoParryAdornment = nil
			return
		end
	elseif State.AutoParryAdornment then
		State.AutoParryAdornment:Destroy()
		State.AutoParryAdornment = nil
		return
	end
end)
local v5 = tbl.Survivor:AddSection("Auto Parry")
v5:AddToggle({
	Title = "Auto Parry",
	Content = "Parry saat killer menyerang",
	Default = false,
	Keybind = true,
	Callback = function(survAutoParry)
		Config.Surv_AutoParry = survAutoParry
	end,
})
v5:AddToggle({
	Title = "Radius Parry",
	Content = "Visual radius parry",
	Default = false,
	Callback = function(survParryCircle)
		Config.Surv_ParryCircle = survParryCircle
	end,
})
v5:AddSlider({
	Title = "Radius Parry (studs)",
	Default = "6",
	Placeholder = "Write ur input here...",
	Callback = function(arg)
		local survParryRadius = tonumber(arg)
		if survParryRadius then
			Config.Surv_ParryRadius = survParryRadius
			DynamicRadius.Current = survParryRadius
		end
	end,
})
v5:AddSlider({
	Title = "Sensivitas Arah Hadap Killer",
	Default = "10",
	Placeholder = "Write ur input here...",
	Callback = function(arg)
		local num = tonumber(arg)
		if num then
			Config.Surv_ParryFace = num / 10
		end
	end,
})
SurvUtilitySection = tbl.Survivor:AddSection("Survivor Utility")
do
	local flag3 = false
	local connection
	local function fn3()
		if not connection then
			local character = LocalPlayer.Character
			if character then
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				if humanoid then
					local animator = humanoid:FindFirstChildOfClass("Animator")
					if animator then
						connection = animator.AnimationPlayed:Connect(function(arg)
							if arg.Animation and arg.Animation.AnimationId:find("95836365038528") then
								arg:Stop(0)
								return
							end
						end)
						return
					end
				end
			end
		end
	end
	local function fn4()
		if connection then
			pcall(function()
				connection:Disconnect()
			end)
			connection = nil
		end
	end
	task.spawn(function()
		while true do
			task.wait(3)
			if flag3 and LocalPlayer.Team.Name ~= "Killer" then
				local character = LocalPlayer.Character
				if character then
					local checkInterractable = character:FindFirstChild("CheckInterractable")
					local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
					local humanoid = character:FindFirstChildOfClass("Humanoid")
					if checkInterractable then
						if checkInterractable:GetAttribute("isVaulting") then
							continue
						end
						if checkInterractable:GetAttribute("isRepairing") then
							continue
						end
						if checkInterractable:GetAttribute("isUnhooking") then
							continue
						end
						if checkInterractable:GetAttribute("isHealing") then
							continue
						end
						if checkInterractable:GetAttribute("isSliding") then
							continue
						end
					end
					if humanoidRootPart and humanoid then
						if not (humanoid.Health < humanoid.MaxHealth) then
							continue
						end
						pcall(function()
							local remotes = ReplicatedStorage:FindFirstChild("Remotes")
							if remotes and remotes:FindFirstChild("Healing") then
								remotes.Healing.HealEvent:FireServer(humanoidRootPart, true)
								return
							end
						end)
					end
				end
			end
		end
	end)
	LocalPlayer.CharacterRemoving:Connect(function()
		fn4()
	end)
	LocalPlayer.CharacterAdded:Connect(function()
		task.wait(5)
		if flag3 then
			fn3()
		end
	end)
	local function toggleHealthSystem()
		SelfHealToggle:Set(not SelfHealToggle.Value)
	end
	_G.toggleHealthSystem = toggleHealthSystem
	SelfHealToggle = SurvUtilitySection:AddToggle({
		Title = "Self Heal",
		Default = false,
		Keybind = true,
		Callback = function(arg)
			if IsKiller() then
				SendNotif("you must be a survivors!")
				return
			end
			flag3 = arg
			if arg then
				fn3()
			else
				fn4()
			end
			local selfHeal
			if arg then
				selfHeal = "enabled"
			else
				selfHeal = "disabled"
			end
			SendNotif("self heal: " .. selfHeal)
		end,
	})
end
do
	local flag3 = false
	local n = 0
	SurvUtilitySection:AddToggle({
		Title = "Auto Vault",
		Default = false,
		Callback = function(arg)
			flag3 = arg
		end,
	})
	task.spawn(function()
		while true do
			if flag3 and not UserInputService.TouchEnabled and tick() - n >= 1.5 then
				local pcprompts = PlayerGui:FindFirstChild("pcprompts")
				if pcprompts and pcprompts.Frame then
					local frame = pcprompts.Frame
					local visible
					if frame:FindFirstChild("VaultPromptGui") then
						visible = frame.VaultPromptGui.Visible
						if visible then
							if visible then
								VIM:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
								task.wait(0.01)
								VIM:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
								n = tick()
							end
							task.wait(0.1)
							continue
						end
						visible = frame:FindFirstChild("PalletSlidePromptGui")
						if visible and not frame.PalletSlidePromptGui.Visible or not visible and not visible then
							task.wait(0.1)
							continue
						end
					else
						visible = frame:FindFirstChild("PalletSlidePromptGui")
						if visible and not frame.PalletSlidePromptGui.Visible or not visible and not visible then
							task.wait(0.1)
							continue
						end
					end
					VIM:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
					task.wait(0.01)
					VIM:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
					n = tick()
					task.wait(0.1)
					continue
				end
			end
			task.wait(0.1)
		end
	end)
	local function fn3()
		if UserInputService.TouchEnabled then
			local survivorMob = PlayerGui:WaitForChild("Survivor-mob", 10)
			local action
			if survivorMob then
				survivorMob = survivorMob:WaitForChild("Controls", 5)
				action = survivorMob and survivorMob:WaitForChild("action", 5)
			else
				action = survivorMob
			end
			if action then
				local tbl2 = { vault = true, palletvault = true }
				local function fn4(arg)
					if arg:IsA("ImageLabel") and tbl2[arg.Name:lower()] then
						arg:GetPropertyChangedSignal("Visible"):Connect(function()
							if arg.Visible and flag3 and UserInputService.TouchEnabled and not (tick() - n < 1.5) then
								pcall(function()
									firesignal(action.MouseButton1Down)
									task.wait(0.01)
									firesignal(action.MouseButton1Up)
								end)
								n = tick()
								return
							end
						end)
						return
					end
				end
				for _, child in pairs(action:GetChildren()) do
					fn4(child)
				end
				action.ChildAdded:Connect(function(child)
					task.wait()
					fn4(child)
				end)
				return
			end
		end
	end
	task.spawn(fn3)
	LocalPlayer.CharacterAdded:Connect(function()
		task.wait(3)
		fn3()
	end)
	local childAdded = PlayerGui.ChildAdded
	local connect = childAdded.Connect
	local function fn4(arg)
		if arg.Name ~= "Survivor-mob" then
			return
		end
		task.wait(1)
		fn3()
	end
	connect(childAdded, fn4)
end
local w424FastVault
w424FastVault = {
	Hooked = false,
	OrigEvaluate = nil,
	OrigController = nil,
	OrigStateValidate = nil,
	StateObject = nil,
	LastStateSearch = 0,
	FAST_CONST = 5,
	FindStateObject = function()
		if w424FastVault.StateObject and w424FastVault.StateObject._onVaultAnimation and w424FastVault.StateObject._onPalletSlide then
			return w424FastVault.StateObject
		end
		w424FastVault.StateObject = nil
		local character = LocalPlayer.Character
		if character and character:FindFirstChild("HumanoidRootPart") then
			local team = LocalPlayer.Team
			if team and team.Name == "Killer" then
				return nil
			end
			pcall(function()
				local tbl2
				if typeof(filtergc) ~= "function" then
					if typeof(getgc) == "function" then
						tbl2 = {}
						for _, v in ipairs(getgc()) do
							local flag3 = type(v) == "function"
							if flag3 then
								flag3 = not islclosure
								if islclosure and not islclosure(v) or not islclosure and not flag3 then
									continue
								end
							elseif not flag3 then
								continue
							end
							if getconstants then
								local constants = getconstants(v)
								if constants then
									for _, constant in ipairs(constants) do
										if constant == "_onVaultAnimation" then
											table.insert(tbl2, v)
											break
										end
									end
								end
							end
						end
					end
				else
					tbl2 = filtergc("function", { Constants = { "_onVaultAnimation" } })
				end
				tbl2 = tbl2 or {}
				for _, v6 in ipairs(tbl2) do
					local upvalues = getupvalues and getupvalues(v6) or {}
					for _, upvalue in pairs(upvalues) do
						if type(upvalue) == "table" and upvalue._onVaultAnimation and upvalue._cancelVaultTraversal then
							w424FastVault.StateObject = upvalue
							break
						end
					end
					if not w424FastVault.StateObject then
						continue
					end
					break
				end
			end)
			return w424FastVault.StateObject
		end
		return nil
	end,
	HookModules = function()
		if w424FastVault.Hooked then
			return true
		end
		local hooked = false
		pcall(function()
			local SurvivorVault = require(ReplicatedStorage.Modules.Survivors.SurvivorVault)
			if SurvivorVault and not SurvivorVault._hookedFastVaultVD then
				w424FastVault.OrigEvaluate = SurvivorVault.evaluate
				SurvivorVault.evaluate = function(...)
					if Config and Config.Surv_PerfectVault then
						return true, "ready", w424FastVault.FAST_CONST
					end
					return w424FastVault.OrigEvaluate(...)
				end
				SurvivorVault._hookedFastVaultVD = true
				hooked = true
				return
			end
		end)
		pcall(function()
			local SurvivorAnimationsController = require(ReplicatedStorage.Modules.Survivors.SurvivorAnimationsController)
			if SurvivorAnimationsController and not SurvivorAnimationsController._hookedFastVaultVD then
				w424FastVault.OrigController = SurvivorAnimationsController._validateFastVault
				SurvivorAnimationsController._validateFastVault = function(...)
					if Config and Config.Surv_PerfectVault then
						return true, "ready", w424FastVault.FAST_CONST
					end
					return w424FastVault.OrigController(...)
				end
				SurvivorAnimationsController._hookedFastVaultVD = true
				hooked = true
				return
			end
		end)
		w424FastVault.Hooked = hooked
		return hooked
	end,
	HookState = function()
		local v = w424FastVault.FindStateObject()
		if v and not v._hookedFastVaultVD then
			w424FastVault.OrigStateValidate = v._validateFastVault
			v._validateFastVault = function(...)
				if Config and not Config.Surv_PerfectVault and w424FastVault.OrigStateValidate or not Config and w424FastVault.OrigStateValidate then
					return w424FastVault.OrigStateValidate(...)
				end
				return true, "ready", w424FastVault.FAST_CONST
			end
			v._hookedFastVaultVD = true
			return
		end
	end,
}
task.spawn(function()
	while true do
		task.wait(3)
		if Config and Config.Surv_PerfectVault then
			pcall(w424FastVault.HookModules)
			pcall(w424FastVault.HookState)
		end
	end
end)
task.spawn(function()
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	local n = 0
	while true do
		if w424FastVault.Hooked then
			return
		end
		n += 1
		if w424FastVault.HookModules() then
			break
		end
		task.wait(1)
		if not (n < 15) then
			return
		end
	end
	print("[FastVault] Hooked on attempt " .. n)
end)
getgenv().W424_FastVault = w424FastVault
SurvUtilitySection:AddToggle({
	Title = "Fast Vault",
	Content = "Hook SurvivorVault + AnimationsController → vault instant",
	Default = false,
	Keybind = true,
	Callback = function(survPerfectVault)
		Config.Surv_PerfectVault = survPerfectVault
		if survPerfectVault then
			pcall(w424FastVault.HookModules)
			pcall(w424FastVault.HookState)
			notif("Perfect Vault: ON")
			return
		end
		notif("Perfect Vault: OFF")
	end,
})
do
	local v = tbl.Survivor:AddSection("Auto Fram Pumpkin")
	local tbl2 = {
		AutoPumpkin = false,
		AutoRunMobile = false,
		PumpkinCooldowns = {},
		PumpkinThread = nil,
		AutoRunThread = nil,
		Active = false,
		Gui = nil,
		ToggleRef = nil,
		StatusLabel = nil,
		PumpkinRow = nil,
		AutoRunRow = nil,
	}
	local PathfindingService = game:GetService("PathfindingService")
	local GuiService_ = game:GetService("GuiService")
	local function fn3()
		if LocalPlayer.Team then
			local name = LocalPlayer.Team.Name
			if name ~= "Survivors" and name == "Killer" and workspace:FindFirstChild("Map") or name == "Survivors" and workspace:FindFirstChild("Map") then
				return false
			end
		end
		return true
	end
	local function fn4(arg)
		if arg then
			if arg:IsA("BasePart") then
				return arg
			end
			if arg:IsA("Model") then
				local hb = arg:FindFirstChild("HB")
				if hb then
					if hb:IsA("BasePart") then
						return hb
					end
				else
					hb = arg:FindFirstChild("Hitbox")
					if hb then
						if hb:IsA("BasePart") then
							return hb
						end
					else
						hb = arg:FindFirstChild("HitBox")
						if hb and hb:IsA("BasePart") then
							return hb
						end
					end
				end
				local primaryPart = arg.PrimaryPart
				if primaryPart then
					return primaryPart
				end
				return (arg:FindFirstChildWhichIsA("BasePart"))
			end
		end
		return nil
	end
	local function fn5()
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		if remotes then
			local events = remotes:FindFirstChild("Events")
			if events then
				local halloween = events:FindFirstChild("Halloween")
				if halloween then
					local crush = halloween:FindFirstChild("Crush")
					if crush then
						return crush
					end
				end
			end
			for _, descendant in ipairs(remotes:GetDescendants()) do
				if not descendant:IsA("RemoteEvent") and not descendant:IsA("RemoteFunction") then
					continue
				end
				if descendant.Name ~= "Crush" then
					continue
				end
				return descendant
			end
		end
		return nil
	end
	local function fn6(arg)
		if not arg then
			return
		end
		pcall(function()
			if fireproximityprompt then
				fireproximityprompt(arg)
				return
			end
			if arg:IsA("ProximityPrompt") then
				arg:InputHoldBegin()
				task.wait(arg.HoldDuration or 0.1)
				arg:InputHoldEnd()
			end
		end)
	end
	local tbl3 = {
		{
			AgentRadius = 3.5,
			AgentHeight = 5,
			AgentCanJump = true,
			AgentJumpHeight = 15,
			AgentMaxSlope = 60,
			WaypointSpacing = 5,
		},
		{
			AgentRadius = 2,
			AgentHeight = 5,
			AgentCanJump = true,
			AgentJumpHeight = 15,
			AgentMaxSlope = 89,
			WaypointSpacing = 4,
		},
		{
			AgentRadius = 1,
			AgentHeight = 4,
			AgentCanJump = true,
			AgentJumpHeight = 20,
			AgentMaxSlope = 89,
			WaypointSpacing = 3,
		},
	}
	local function fn7(arg, arg2)
		local raycastParams = RaycastParams.new()
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		local filterDescendantsInstances = {}
		if LocalPlayer.Character then
			table.insert(filterDescendantsInstances, LocalPlayer.Character)
			if arg2 then
				table.insert(filterDescendantsInstances, arg2)
			end
		elseif arg2 then
			table.insert(filterDescendantsInstances, arg2)
		end
		raycastParams.FilterDescendantsInstances = filterDescendantsInstances
		local hit = workspace:Raycast(arg + Vector3.new(0, 6, 0), Vector3.new(0, -80, 0), raycastParams)
		if hit then
			return hit.Position + Vector3.new(0, 2.5, 0)
		end
		return arg
	end
	local function fn8(arg, arg2, arg3, arg4, arg5)
		local waypoints = arg:GetWaypoints()
		for i = 2, #waypoints do
			local v6 = waypoints[i]
			if tbl2.AutoPumpkin and not ((arg2 - arg5.Position).Magnitude <= arg3) then
				if arg4.WalkSpeed < 16 then
					arg4.WalkSpeed = 16
				end
				arg4:MoveTo(v6.Position)
				if v6.Action == Enum.PathWaypointAction.Jump then
					arg4.Jump = true
				end
				local position = arg5.Position
				local n = 0
				local n2 = 0
				while true do
					task.wait(0.05)
					n += 0.05
					n2 += 1
					if tbl2.AutoPumpkin then
						if not ((v6.Position - arg5.Position).Magnitude < 3.5) then
							if n2 % 10 ~= 0 then
								if not (n < 2.5) then
									break
								end
								continue
							end
							if (arg5.Position - position).Magnitude < 0.6 then
								arg4.Jump = true
							end
							position = arg5.Position
							if not (n < 2.5) then
								break
							end
							continue
						end
						break
					end
					arg4:MoveTo(arg5.Position)
					return
				end
				continue
			end
			break
		end
	end
	local function fn9(arg, arg2, arg3)
		local character = LocalPlayer.Character
		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			if humanoid and humanoidRootPart then
				local position = humanoidRootPart.Position
				local n = 0
				local n2 = 0
				if n < arg3 then
					while tbl2.AutoPumpkin do
						if not (humanoid.Health <= 0) then
							local magnitude = Vector3.new(arg.X - humanoidRootPart.Position.X, 0, arg.Z - humanoidRootPart.Position.Z).Magnitude
							if not ((arg - humanoidRootPart.Position).Magnitude <= arg2) and not (magnitude <= 3) then
								if humanoid.WalkSpeed < 16 then
									humanoid.WalkSpeed = 16
								end
								humanoid:MoveTo(arg)
								task.wait(0.1)
								n += 0.1
								n2 += 1
								if n2 % 5 ~= 0 then
									if n < arg3 then
										continue
									end
								else
									if (humanoidRootPart.Position - position).Magnitude < 0.6 then
										humanoid.Jump = true
									end
									position = humanoidRootPart.Position
									if n < arg3 then
										continue
									end
								end
							end
						end
						break
					end
				end
			end
		end
	end
	local function fn10(arg, arg2, arg3)
		local character = LocalPlayer.Character
		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			if humanoid and humanoidRootPart and not (humanoid.Health <= 0) then
				if not (typeof(arg) ~= "CFrame") then
					local position = arg.Position
					if position then
						arg = position
					end
				end
				arg2 = arg2 or 4.5
				if not ((arg - humanoidRootPart.Position).Magnitude <= arg2) then
					local v6 = fn7(arg, arg3)
					for _, v7 in ipairs(tbl3) do
						if tbl2.AutoPumpkin then
							local v8 = PathfindingService:CreatePath(v7)
							local function fn11()
								v8:ComputeAsync(humanoidRootPart.Position, v6)
							end
							if pcall(fn11) and v8.Status == Enum.PathStatus.Success then
								fn8(v8, arg, arg2, humanoid, humanoidRootPart)
								break
							end
							continue
						end
						return false
					end
					if tbl2.AutoPumpkin then
						if (arg - humanoidRootPart.Position).Magnitude > 7 then
							fn9(arg, arg2, 8)
						end
						humanoid:MoveTo(humanoidRootPart.Position)
						return (arg - humanoidRootPart.Position).Magnitude <= 7
					end
					humanoid:MoveTo(humanoidRootPart.Position)
					return false
				end
				return true
			end
		end
		return false
	end
	local function fn11(text, textColor3)
		if tbl2.StatusLabel and tbl2.StatusLabel.Parent then
			tbl2.StatusLabel.Text = text
			if textColor3 then
				tbl2.StatusLabel.TextColor3 = textColor3
				return
			end
		end
	end
	local function fn12()
		if tbl2.PumpkinThread then
			pcall(task.cancel, tbl2.PumpkinThread)
			tbl2.PumpkinThread = nil
		end
		tbl2.PumpkinThread = task.spawn(function()
			while tbl2.AutoPumpkin do
				task.wait(0.1)
				if tbl2.AutoPumpkin then
					if fn3() then
						fn11("Status: WAITING (Lobby)", Color3.new(0.21960784494876862, 0.54509806632995605, 0.99215686321258545))
					else
						local character = LocalPlayer.Character
						if character then
							local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
							local humanoid = character:FindFirstChildOfClass("Humanoid")
							if humanoidRootPart and humanoid and not (humanoid.Health <= 0) then
								local map = workspace:FindFirstChild("Map")
								if map then
									local pumpkins = map:FindFirstChild("Pumpkins")
									if pumpkins then
										local v6
										local now = tick()
										local n = 0
										local huge = math.huge
										for _, child in ipairs(pumpkins:GetChildren()) do
											if not child:IsA("Model") and not child:IsA("BasePart") then
												continue
											end
											local proximityPrompt = child:FindFirstChildWhichIsA("ProximityPrompt", true)
											proximityPrompt = proximityPrompt and proximityPrompt.Enabled == false
											local flag3 = not proximityPrompt
											if proximityPrompt then
												if not flag3 then
													continue
												end
											else
												local v7 = tbl2.PumpkinCooldowns[child]
												flag3 = not v7
												if v7 and not (now > tbl2.PumpkinCooldowns[child]) or not v7 and not flag3 then
													continue
												end
											end
											n += 1
											local v7 = fn4(child)
											if v7 then
												local magnitude = (v7.Position - humanoidRootPart.Position).Magnitude
												if magnitude < huge then
													v6 = child
													huge = magnitude
												end
											end
										end
										if v6 then
											local v7 = fn4(v6)
											if not v7 then
												continue
											end
											fn11(string.format("Status: PUMPKIN (%d LEFT) [%dm]", n, math.floor(huge)), Color3.new(0.82352942228317261, 0.65882354974746704, 0.23529411852359772))
											local v8, fn13, fn14, fn15
											if not (huge > 4.5) then
												if v6.Parent and (v7.Position - humanoidRootPart.Position).Magnitude <= 7 then
													v8 = fn5()
													if v8 then
														fn13 = function()
															v8:FireServer(v7)
														end
														pcall(fn13)
													end
													fn14 = function()
														local proximityPrompt = v6:FindFirstChildWhichIsA("ProximityPrompt", true)
														fn6(proximityPrompt)
														local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
														if playerGui then
															local pcprompts = playerGui:FindFirstChild("pcprompts")
															if pcprompts then
																local frame = pcprompts:FindFirstChild("Frame")
																if frame then
																	local pumpkinstomp = frame:FindFirstChild("pumpkinstomp")
																	if pumpkinstomp and pumpkinstomp.Visible and pumpkinstomp:IsA("GuiButton") then
																		local function fn16()
																			pumpkinstomp:Activate()
																		end
																		pcall(fn16)
																	end
																end
															end
														end
														if not isMobile and VIM then
															VIM:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
															task.wait(0.05)
															VIM:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
															return
														end
													end
													pcall(fn14)
													task.wait(0.2)
													fn15 = function()
														for _, v9 in ipairs(humanoid:GetPlayingAnimationTracks()) do
															local str = v9.Name:lower()
															if not str:find("stomp") and not str:find("break") and not str:find("kick") and not str:find("crush") and not str:find("attack") then
																continue
															end
															v9:Stop(0)
														end
														humanoid:ChangeState(Enum.HumanoidStateType.Running)
													end
													pcall(fn15)
													tbl2.PumpkinCooldowns[v6] = tick() + 8
												end
											else
												if fn10(v7.Position, 4.5, v6) then
													if v6.Parent and (v7.Position - humanoidRootPart.Position).Magnitude <= 7 then
														v8 = fn5()
														if v8 then
															fn13 = function()
																v8:FireServer(v7)
															end
															pcall(fn13)
														end
														fn14 = function()
															local proximityPrompt = v6:FindFirstChildWhichIsA("ProximityPrompt", true)
															fn6(proximityPrompt)
															local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
															if playerGui then
																local pcprompts = playerGui:FindFirstChild("pcprompts")
																if pcprompts then
																	local frame = pcprompts:FindFirstChild("Frame")
																	if frame then
																		local pumpkinstomp = frame:FindFirstChild("pumpkinstomp")
																		if pumpkinstomp and pumpkinstomp.Visible and pumpkinstomp:IsA("GuiButton") then
																			local function fn16()
																				pumpkinstomp:Activate()
																			end
																			pcall(fn16)
																		end
																	end
																end
															end
															if not isMobile and VIM then
																VIM:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
																task.wait(0.05)
																VIM:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
																return
															end
														end
														pcall(fn14)
														task.wait(0.2)
														fn15 = function()
															for _, v9 in ipairs(humanoid:GetPlayingAnimationTracks()) do
																local str = v9.Name:lower()
																if not str:find("stomp") and not str:find("break") and not str:find("kick") and not str:find("crush") and not str:find("attack") then
																	continue
																end
																v9:Stop(0)
															end
															humanoid:ChangeState(Enum.HumanoidStateType.Running)
														end
														pcall(fn15)
														tbl2.PumpkinCooldowns[v6] = tick() + 8
													end
												else
													tbl2.PumpkinCooldowns[v6] = tick() + 5
												end
												continue
											end
										else
											fn11("Status: ALL PUMPKINS 0", Color3.new(0.97254902124404907, 0.31764706969261169, 0.28627452254295349))
											task.wait(1)
										end
										continue
									end
								end
							end
						end
					end
					continue
				end
				break
			end
			tbl2.PumpkinThread = nil
		end)
	end
	local function fn13()
		tbl2.AutoPumpkin = false
		if tbl2.PumpkinThread then
			pcall(task.cancel, tbl2.PumpkinThread)
			tbl2.PumpkinThread = nil
		end
		tbl2.PumpkinCooldowns = {}
		fn11("Status: Idle", Color3.new(0.54509806632995605, 0.58039218187332153, 0.61960786581039429))
	end
	local function fn14()
		local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
		if playerGui then
			local survivorMob = playerGui:FindFirstChild("Survivor-mob")
			if survivorMob then
				local controls = survivorMob:FindFirstChild("Controls")
				if controls then
					local sprint = controls:FindFirstChild("sprint")
					if sprint then
						if not sprint:IsA("GuiButton") then
							local icon = sprint:FindFirstChild("icon")
							if icon then
								if icon:IsA("GuiButton") then
									return icon
								end
								if icon.Parent and icon.Parent:IsA("GuiButton") then
									return icon.Parent
								end
							end
							if sprint.Parent and sprint.Parent:IsA("GuiButton") then
								return sprint.Parent
							end
						end
						return sprint
					end
				end
			end
		end
		return nil
	end
	local function fn15()
		local v6 = fn14()
		if not v6 then
			return false
		end
		pcall(function()
			if type(firesignal) ~= "function" then
				if VIM then
					local absolutePosition = v6.AbsolutePosition
					local absoluteSize = v6.AbsoluteSize
					local guiInset = GuiService_:GetGuiInset()
					local n = absolutePosition.X + absoluteSize.X / 2 + guiInset.X
					local n2 = absolutePosition.Y + absoluteSize.Y / 2 + guiInset.Y
					VIM:SendTouchEvent(9911, 0, n, n2)
					task.wait(0.04)
					VIM:SendTouchEvent(9911, 2, n, n2)
				end
				return
			end
			firesignal(v6.MouseButton1Click)
			firesignal(v6.MouseButton1Down)
			task.wait(0.04)
			firesignal(v6.MouseButton1Up)
		end)
		return true
	end
	local function fn16()
		local character = LocalPlayer.Character
		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoid then
				if not (humanoid.MoveDirection.Magnitude > 0.12) then
					local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
					if humanoidRootPart then
						local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity
						if Vector3.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z).Magnitude > 1.5 then
							return true
						end
					end
					return false
				end
				return true
			end
		end
		return false
	end
	local function fn17()
		local character = LocalPlayer.Character
		if character then
			local flag3 = character:GetAttribute("Crouching") == true
			if flag3 then
				return flag3
			end
			return character:GetAttribute("Crouchingserver") == true
		end
		return false
	end
	local function fn18()
		local character = LocalPlayer.Character
		if character then
			local flag3 = character:GetAttribute("Sprinting") == true
			if flag3 then
				return flag3
			end
			return character:GetAttribute("IsRunning") == true
		end
		return false
	end
	local function fn19()
		if tbl2.AutoRunThread then
			return
		end
		tbl2.AutoRunThread = task.spawn(function()
			while tbl2.AutoRunMobile do
				local v6 = fn16()
				local v7 = fn17()
				local v8 = fn18()
				if v7 then
					if v8 then
						fn15()
					end
				elseif v6 and not v8 or not v6 and v8 then
					fn15()
					task.wait(0.12)
					continue
				end
				task.wait(0.12)
			end
			if fn18() then
				fn15()
			end
			tbl2.AutoRunThread = nil
		end)
	end
	local function fn20()
		tbl2.AutoRunMobile = false
		if tbl2.AutoRunThread then
			pcall(task.cancel, tbl2.AutoRunThread)
			tbl2.AutoRunThread = nil
		end
	end
	local function fn21()
		tbl2.Active = false
		if tbl2.Gui then
			tbl2.Gui:Destroy()
			tbl2.Gui = nil
		end
		if tbl2.ToggleRef then
			pcall(function()
				tbl2.ToggleRef:Set(false)
			end)
		end
	end
	local function fn22()
		if not tbl2.Active then
			tbl2.Active = true
			local ok, parent = pcall(function()
				return game:GetService("CoreGui")
			end)
			if not ok or not parent then
				parent = LocalPlayer:FindFirstChildOfClass("PlayerGui")
				if not parent then
					return
				end
			end
			if parent:FindFirstChild("W424_PumpkinPanel") then
				parent.W424_PumpkinPanel:Destroy()
			end
			local TweenService_ = game:GetService("TweenService")
			local v6 = UserInputService
			local color = Color3.new(0.13725490868091583, 0.52549022436141968, 0.21176470816135406)
			local screenGui = Instance.new("ScreenGui")
			screenGui.Name = "W424_PumpkinPanel"
			screenGui.ResetOnSpawn = false
			screenGui.IgnoreGuiInset = true
			screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			screenGui.Parent = parent
			tbl2.Gui = screenGui
			local frame = Instance.new("Frame", screenGui)
			frame.Name = "MainBox"
			frame.AnchorPoint = Vector2.new(0.5, 0)
			frame.Position = UDim2.new(0.5, 0, 0.5, -110)
			frame.Size = UDim2.new(0, 210, 0, 180)
			frame.BackgroundColor3 = Color3.new(0.070588238537311554, 0.070588238537311554, 0.086274512112140656)
			frame.BackgroundTransparency = 0.1
			frame.BorderSizePixel = 0
			frame.Active = true
			frame.ClipsDescendants = true
			Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)
			local uiStroke = Instance.new("UIStroke", frame)
			uiStroke.Color = Color3.new(0.17647059261798859, 0.17647059261798859, 0.21568627655506134)
			uiStroke.Thickness = 1
			local frame2 = Instance.new("Frame", frame)
			frame2.Size = UDim2.new(1, 0, 0, 4)
			frame2.BackgroundColor3 = Color3.new(0.11764705926179886, 0.35294118523597717, 0.70588237047195435)
			frame2.BorderSizePixel = 0
			Instance.new("UICorner", frame2).CornerRadius = UDim.new(0, 6)
			local frame3 = Instance.new("Frame", frame2)
			frame3.Size = UDim2.new(1, 0, 0.5, 0)
			frame3.Position = UDim2.new(0, 0, 0.5, 0)
			frame3.BackgroundColor3 = Color3.new(0.11764705926179886, 0.35294118523597717, 0.70588237047195435)
			frame3.BorderSizePixel = 0
			local frame4 = Instance.new("Frame", frame)
			frame4.Size = UDim2.new(1, 0, 0, 20)
			frame4.Position = UDim2.new(0, 0, 0, 4)
			frame4.BackgroundTransparency = 1
			frame4.Active = true
			local textLabel = Instance.new("TextLabel", frame4)
			textLabel.Size = UDim2.new(1, -24, 1, 0)
			textLabel.BackgroundTransparency = 1
			textLabel.Font = Enum.Font.GothamBold
			textLabel.Text = "W424 HUB"
			textLabel.TextColor3 = Color3.new(0.90196079015731812, 0.90196079015731812, 0.90196079015731812)
			textLabel.TextSize = 10
			textLabel.TextXAlignment = Enum.TextXAlignment.Center
			local textButton = Instance.new("TextButton", frame4)
			textButton.Size = UDim2.new(0, 18, 0, 18)
			textButton.Position = UDim2.new(1, -20, 0, 1)
			textButton.BackgroundTransparency = 1
			textButton.Text = "-"
			textButton.TextColor3 = Color3.new(0.70588237047195435, 0.70588237047195435, 0.70588237047195435)
			textButton.Font = Enum.Font.GothamBold
			textButton.TextSize = 13
			textButton.AutoButtonColor = false
			local frame5 = Instance.new("Frame", frame)
			frame5.Name = "Body"
			frame5.Position = UDim2.new(0, 0, 0, 24)
			frame5.Size = UDim2.new(1, 0, 1, -24)
			frame5.BackgroundTransparency = 1
			frame5.ClipsDescendants = true
			local frame6 = Instance.new("Frame", frame5)
			frame6.Size = UDim2.new(1, -12, 0, 1)
			frame6.Position = UDim2.new(0, 6, 0, 1)
			frame6.BackgroundColor3 = Color3.new(0.23529411852359772, 0.23529411852359772, 0.27450981736183167)
			frame6.BorderSizePixel = 0
			local frame7 = Instance.new("Frame", frame5)
			frame7.Size = UDim2.new(1, -12, 1, -32)
			frame7.Position = UDim2.new(0, 6, 0, 6)
			frame7.BackgroundTransparency = 1
			local uiListLayout = Instance.new("UIListLayout", frame7)
			uiListLayout.Padding = UDim.new(0, 5)
			uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			local textLabel2 = Instance.new("TextLabel", frame7)
			textLabel2.Size = UDim2.new(1, 0, 0, 20)
			textLabel2.BackgroundColor3 = Color3.new(0.098039217293262482, 0.098039217293262482, 0.11764705926179886)
			textLabel2.BorderSizePixel = 0
			textLabel2.Font = Enum.Font.GothamMedium
			textLabel2.TextSize = 9
			textLabel2.TextColor3 = Color3.new(0.54509806632995605, 0.58039218187332153, 0.61960786581039429)
			textLabel2.TextXAlignment = Enum.TextXAlignment.Left
			textLabel2.Text = "Status: Idle"
			textLabel2.LayoutOrder = 1
			Instance.new("UICorner", textLabel2).CornerRadius = UDim.new(0, 3)
			Instance.new("UIPadding", textLabel2).PaddingLeft = UDim.new(0, 8)
			tbl2.StatusLabel = textLabel2
			local function fn23(layoutOrder, text, arg, arg2)
				local textButton2 = Instance.new("TextButton")
				textButton2.Size = UDim2.new(1, 0, 0, 26)
				textButton2.BackgroundColor3 = Color3.new(0.10980392247438431, 0.10980392247438431, 0.12941177189350128)
				textButton2.BorderSizePixel = 0
				textButton2.Text = ""
				textButton2.AutoButtonColor = false
				textButton2.LayoutOrder = layoutOrder
				textButton2.Parent = frame7
				Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 4)
				local textLabel3 = Instance.new("TextLabel", textButton2)
				textLabel3.Size = UDim2.new(1, -40, 1, 0)
				textLabel3.Position = UDim2.new(0, 8, 0, 0)
				textLabel3.BackgroundTransparency = 1
				textLabel3.Font = Enum.Font.GothamBold
				textLabel3.TextSize = 10
				textLabel3.TextColor3 = Color3.new(0.78823530673980713, 0.81960785388946533, 0.85098040103912354)
				textLabel3.TextXAlignment = Enum.TextXAlignment.Left
				textLabel3.Text = text
				local frame8 = Instance.new("Frame", textButton2)
				frame8.Size = UDim2.new(0, 16, 0, 16)
				frame8.Position = UDim2.new(1, -24, 0.5, -8)
				frame8.BackgroundColor3 = Color3.new(0.070588238537311554, 0.070588238537311554, 0.086274512112140656)
				frame8.BorderSizePixel = 0
				Instance.new("UICorner", frame8).CornerRadius = UDim.new(0, 3)
				local uiStroke2 = Instance.new("UIStroke", frame8)
				uiStroke2.Color = Color3.new(0.31372550129890442, 0.31372550129890442, 0.35294118523597717)
				uiStroke2.Thickness = 1.5
				local textLabel4 = Instance.new("TextLabel", frame8)
				textLabel4.Size = UDim2.new(1, 0, 1, 0)
				textLabel4.BackgroundTransparency = 1
				textLabel4.Font = Enum.Font.GothamBold
				textLabel4.Text = "✓"
				textLabel4.TextColor3 = Color3.new(1, 1, 1)
				textLabel4.TextSize = 11
				textLabel4.Visible = false
				arg = arg or false
				local function fn24()
					if arg then
						frame8.BackgroundColor3 = color
						uiStroke2.Color = color
						textLabel4.Visible = true
						return
					end
					frame8.BackgroundColor3 = Color3.new(0.070588238537311554, 0.070588238537311554, 0.086274512112140656)
					uiStroke2.Color = Color3.new(0.31372550129890442, 0.31372550129890442, 0.35294118523597717)
					textLabel4.Visible = false
				end
				fn24()
				local mouseEnter = textButton2.MouseEnter
				local connect = mouseEnter.Connect
				local function fn25()
					if arg then
						return
					end
					textButton2.BackgroundColor3 = Color3.new(0.13725490868091583, 0.13725490868091583, 0.15686275064945221)
				end
				connect(mouseEnter, fn25)
				local mouseLeave = textButton2.MouseLeave
				local connect2 = mouseLeave.Connect
				local function fn26()
					if arg then
						return
					end
					textButton2.BackgroundColor3 = Color3.new(0.10980392247438431, 0.10980392247438431, 0.12941177189350128)
				end
				connect2(mouseLeave, fn26)
				local mouseButton1Click = textButton2.MouseButton1Click
				local connect3 = mouseButton1Click.Connect
				local function fn27()
					arg = not arg
					fn24()
					if arg2 then
						arg2(arg)
					end
				end
				connect3(mouseButton1Click, fn27)
				return 292064018, textButton2
			end
			local function fn24(autoPumpkin)
				tbl2.AutoPumpkin = autoPumpkin
				if autoPumpkin then
					fn12()
					notif("Auto Pumpkin: ON")
					return
				end
				fn13()
				notif("Auto Pumpkin: OFF")
			end
			tbl2.PumpkinRow = select(2, fn23(2, "Auto Pumpkin", tbl2.AutoPumpkin, fn24, 157767935))
			local function fn25(autoRunMobile)
				tbl2.AutoRunMobile = autoRunMobile
				if autoRunMobile then
					fn19()
					notif("Auto Run: ON")
					return
				end
				fn20()
				notif("Auto Run: OFF")
			end
			tbl2.AutoRunRow = select(2, fn23(3, "Auto Run (Mobile)", tbl2.AutoRunMobile, fn25, 157767935))
			local frame8 = Instance.new("Frame", frame5)
			frame8.Size = UDim2.new(1, -12, 0, 20)
			frame8.Position = UDim2.new(0, 6, 1, -24)
			frame8.BackgroundTransparency = 1
			local textButton2 = Instance.new("TextButton", frame8)
			textButton2.Size = UDim2.new(1, 0, 1, 0)
			textButton2.BackgroundColor3 = Color3.new(0.47058823704719543, 0.17647059261798859, 0.17647059261798859)
			textButton2.BorderSizePixel = 0
			textButton2.Text = "X  CLOSE"
			textButton2.TextColor3 = Color3.new(1, 0.78431373834609985, 0.78431373834609985)
			textButton2.Font = Enum.Font.GothamBold
			textButton2.TextSize = 9
			textButton2.AutoButtonColor = false
			Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 3)
			textButton2.MouseButton1Click:Connect(fn21)
			local flag3 = false
			local mouseButton1Click = textButton.MouseButton1Click
			local connect = mouseButton1Click.Connect
			local function fn26()
				flag3 = not flag3
				local n4
				if flag3 then
					n4 = 24
				else
					n4 = 180
				end
				TweenService_:Create(frame, TweenInfo.new(0.25, Enum.EasingStyle.Quad), { Size = UDim2.new(0, 210, 0, n4) }):Play()
				frame5.Visible = not flag3
				local text
				if flag3 then
					text = "+"
				else
					text = "−"
				end
				textButton.Text = text
			end
			connect(mouseButton1Click, fn26)
			local flag4, position, position2
			frame4.InputBegan:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				flag4 = true
				position = input.Position
				position2 = frame.Position
			end)
			local inputChanged = v6.InputChanged
			local connect2 = inputChanged.Connect
			local function fn27(arg)
				if flag4 then
					if arg.UserInputType ~= Enum.UserInputType.MouseMovement and arg.UserInputType ~= Enum.UserInputType.Touch then
						return
					end
					local n5 = arg.Position - position
					frame.Position = UDim2.new(position2.X.Scale, position2.X.Offset + n5.X, position2.Y.Scale, position2.Y.Offset + n5.Y)
				end
			end
			connect2(inputChanged, fn27)
			v6.InputEnded:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				flag4 = false
			end)
			notif("Pumpkin Panel dibuka")
		end
	end
	tbl2.ToggleRef = v:AddToggle({
		Title = "Auto Pumpkin & Run",
		Content = "Buka panel floating (auto pumpkin + auto sprint)",
		Default = false,
		Keybind = true,
		Callback = function(arg)
			if arg then
				fn22()
				return
			end
			fn21()
		end,
	})
	LocalPlayer.CharacterAdded:Connect(function()
		task.wait(1)
		if tbl2.AutoPumpkin and not tbl2.PumpkinThread then
			fn12()
		end
		if tbl2.AutoRunMobile and not tbl2.AutoRunThread then
			fn19()
			return
		end
	end)
end
do
	local tbl2 = { SkillCheck = false, SkillCheckMode = "Legit" }
	local tbl3 = { Surv_SkillFrequency = 10, Surv_SkillSpeed = 1 }
	local tbl4 = State or {}
	tbl4.busy = false
	tbl4.RandomMode_IsNormal = false
	local tbl5 = Connections or {}
	tbl5.SkillHeartbeat = nil
	local tbl6 = { shownAt = nil, handled = false, delay = 0.4 }
	task.spawn(function()
		local remotes = ReplicatedStorage:WaitForChild("Remotes", 10)
		if remotes then
			local killerPerks = remotes:WaitForChild("KillerPerks", 5)
			if killerPerks then
				local kingscourge = killerPerks:WaitForChild("kingscourge", 5)
				if kingscourge then
					local kingScourgeStart = kingscourge:WaitForChild("KingScourgeStart", 5)
					if kingScourgeStart then
						kingScourgeStart.OnClientEvent:Connect(function()
							if tbl2.SkillCheckMode ~= "Random" then
								return
							end
							tbl4.RandomMode_IsNormal = true
						end)
						return
					end
				end
			end
		end
	end)
	local function fn3()
		local v = PlayerGui
		local action
		if v then
			local survivorMob = v:FindFirstChild("Survivor-mob")
			if survivorMob then
				local controls = survivorMob:FindFirstChild("Controls")
				if controls then
					action = controls:FindFirstChild("action")
					if action then
						return action
					end
					return (controls:FindFirstChild("check"))
				end
			end
			return nil
		end
		return action
	end
	local function fn4()
		local v = fn3()
		if v then
			if v:IsA("GuiObject") and v.Visible and type(firesignal) == "function" then
				pcall(function()
					firesignal(v.MouseButton1Down)
					task.wait(0.005)
					firesignal(v.MouseButton1Up)
				end)
				return true
			end
			if v:IsA("GuiObject") and v.Visible then
				pcall(function()
					local absolutePosition = v.AbsolutePosition
					local absoluteSize = v.AbsoluteSize
					local guiInset = GuiService:GetGuiInset()
					local n = 8822 + math.random(1, 9999)
					VIM:SendTouchEvent(n, 0, absolutePosition.X + absoluteSize.X / 2 + guiInset.X, absolutePosition.Y + absoluteSize.Y / 2 + guiInset.Y)
					task.wait(0.005)
					VIM:SendTouchEvent(n, 2, absolutePosition.X + absoluteSize.X / 2 + guiInset.X, absolutePosition.Y + absoluteSize.Y / 2 + guiInset.Y)
				end)
				return true
			end
		end
		pcall(function()
			VIM:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
			task.wait(0.005)
			VIM:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
		end)
		return true
	end
	local function fn5()
		if tbl5.SkillHeartbeat then
			tbl5.SkillHeartbeat:Disconnect()
		end
		tbl5.SkillHeartbeat = RunService.Heartbeat:Connect(function()
			if tbl2.SkillCheck and not tbl4.busy then
				local skillCheckPromptGui = PlayerGui:FindFirstChild("SkillCheckPromptGui")
				if skillCheckPromptGui then
					local check = skillCheckPromptGui:FindFirstChild("Check")
					if check and check.Visible then
						local line = check:FindFirstChild("Line")
						local goal = check:FindFirstChild("Goal")
						if line and goal then
							local shownAt, fn6
							if tbl2.SkillCheckMode ~= "Instant" then
								local randomModeIsNormal, n2, n3, n4, n5, fn7
								if tbl2.SkillCheckMode ~= "Random" then
									randomModeIsNormal = tbl2.SkillCheckMode == "Normal" or tbl2.SkillCheckMode == "Random" and tbl4.RandomMode_IsNormal
									n2 = line.Rotation % 360
									n3 = goal.Rotation % 360
									if randomModeIsNormal then
										n4 = (n3 + 116) % 360
										n5 = (n3 + 140) % 360
										if not (n5 < n4) then
											if n4 <= n2 and n2 <= n5 then
												tbl4.busy = true
												fn7 = function()
													fn4()
													task.wait(0.05)
													tbl4.busy = false
												end
												task.spawn(fn7)
											end
										elseif not (n4 <= n2) then
											if n2 <= n5 then
												tbl4.busy = true
												fn7 = function()
													fn4()
													task.wait(0.05)
													tbl4.busy = false
												end
												task.spawn(fn7)
												return
											end
										else
											tbl4.busy = true
											fn7 = function()
												fn4()
												task.wait(0.05)
												tbl4.busy = false
											end
											task.spawn(fn7)
											return
										end
									else
										n4 = (n3 + 102) % 360
										n5 = (n3 + 116) % 360
										if not (n5 < n4) then
											if n4 <= n2 and n2 <= n5 then
												tbl4.busy = true
												fn7 = function()
													fn4()
													task.wait(0.05)
													tbl4.busy = false
												end
												task.spawn(fn7)
												return
											end
										elseif not (n4 <= n2) then
											if n2 <= n5 then
												tbl4.busy = true
												fn7 = function()
													fn4()
													task.wait(0.05)
													tbl4.busy = false
												end
												task.spawn(fn7)
												return
											end
										else
											tbl4.busy = true
											fn7 = function()
												fn4()
												task.wait(0.05)
												tbl4.busy = false
											end
											task.spawn(fn7)
											return
										end
									end
									return
								end
								if tbl4.RandomMode_IsNormal then
									randomModeIsNormal = tbl2.SkillCheckMode == "Normal" or tbl2.SkillCheckMode == "Random" and tbl4.RandomMode_IsNormal
									n2 = line.Rotation % 360
									n3 = goal.Rotation % 360
									if randomModeIsNormal then
										n4 = (n3 + 116) % 360
										n5 = (n3 + 140) % 360
										if not (n5 < n4) then
											if n4 <= n2 and n2 <= n5 then
												tbl4.busy = true
												fn7 = function()
													fn4()
													task.wait(0.05)
													tbl4.busy = false
												end
												task.spawn(fn7)
												return
											end
										elseif not (n4 <= n2) then
											if n2 <= n5 then
												tbl4.busy = true
												fn7 = function()
													fn4()
													task.wait(0.05)
													tbl4.busy = false
												end
												task.spawn(fn7)
												return
											end
										else
											tbl4.busy = true
											fn7 = function()
												fn4()
												task.wait(0.05)
												tbl4.busy = false
											end
											task.spawn(fn7)
											return
										end
									else
										n4 = (n3 + 102) % 360
										n5 = (n3 + 116) % 360
										if not (n5 < n4) then
											if n4 <= n2 and n2 <= n5 then
												tbl4.busy = true
												fn7 = function()
													fn4()
													task.wait(0.05)
													tbl4.busy = false
												end
												task.spawn(fn7)
												return
											end
										elseif not (n4 <= n2) then
											if n2 <= n5 then
												tbl4.busy = true
												fn7 = function()
													fn4()
													task.wait(0.05)
													tbl4.busy = false
												end
												task.spawn(fn7)
											end
										else
											tbl4.busy = true
											fn7 = function()
												fn4()
												task.wait(0.05)
												tbl4.busy = false
											end
											task.spawn(fn7)
											return
										end
									end
									return
								end
								if not tbl6.shownAt then
									tbl6.shownAt = tick()
									tbl6.delay = math.random(10, 25) / 100
								end
								if tbl6.handled then
									return
								end
								shownAt = tbl6.shownAt
								if not (tick() - shownAt < tbl6.delay) then
									tbl6.handled = true
									tbl4.busy = true
									tbl4.busyTime = tick()
									fn6 = function()
										local rotation = goal.Rotation + 109
										line.Rotation = rotation
										RunService.RenderStepped:Wait()
										line.Rotation = rotation
										fn4()
										task.wait(0.05)
										tbl4.busy = false
									end
									task.spawn(fn6)
								end
								return
							end
							if not tbl6.shownAt then
								tbl6.shownAt = tick()
								tbl6.delay = math.random(10, 25) / 100
							end
							if not tbl6.handled then
								shownAt = tbl6.shownAt
								if not (tick() - shownAt < tbl6.delay) then
									tbl6.handled = true
									tbl4.busy = true
									tbl4.busyTime = tick()
									fn6 = function()
										local rotation = goal.Rotation + 109
										line.Rotation = rotation
										RunService.RenderStepped:Wait()
										line.Rotation = rotation
										fn4()
										task.wait(0.05)
										tbl4.busy = false
									end
									task.spawn(fn6)
									return
								end
							end
						end
						return
					end
					tbl4.RandomMode_IsNormal = false
					tbl6.shownAt = nil
					tbl6.handled = false
					return
				end
			end
		end)
	end
	AutoPerfect = tbl.Survivor:AddSection("Auto Skillcheck Perfect")
	AutoPerfect:AddDropdown({
		Title = "Skill Check Mode",
		Options = { "Legit", "Instant", "Normal" },
		Default = "Legit",
		Callback = function(mode)
			tbl2.SkillCheckMode = mode
			tbl4.RandomMode_IsNormal = false
			tbl6.shownAt = nil
			tbl6.handled = false
			notif("Mode: " .. mode)
		end,
	})
	AutoPerfect:AddSlider({
		Title = "Skill Frequency",
		Min = 1,
		Max = 20,
		Default = tbl3.Surv_SkillFrequency,
		Callback = function(survSkillFrequency)
			tbl3.Surv_SkillFrequency = survSkillFrequency
		end,
	})
	AutoPerfect:AddSlider({
		Title = "Skill Speed",
		Min = 1,
		Max = 10,
		Default = tbl3.Surv_SkillSpeed,
		Callback = function(survSkillSpeed)
			tbl3.Surv_SkillSpeed = survSkillSpeed
		end,
	})
	AutoPerfect:AddToggle({
		Title = "Auto Skill Check",
		Content = "Otomatis hit skill check",
		Default = false,
		Keybind = true,
		Callback = function(skillCheck)
			tbl2.SkillCheck = skillCheck
			if skillCheck then
				fn5()
				notif("Auto Skill Check: ON")
				return
			end
			if tbl5.SkillHeartbeat then
				tbl5.SkillHeartbeat:Disconnect()
				tbl5.SkillHeartbeat = nil
			end
			tbl4.busy = false
			tbl4.RandomMode_IsNormal = false
			tbl6.shownAt = nil
			tbl6.handled = false
			notif("Auto Skill Check: OFF")
		end,
	})
	LocalPlayer.CharacterAdded:Connect(function()
		task.wait(1)
		if tbl2.SkillCheck then
			fn5()
		end
	end)
	PlayerGui.ChildAdded:Connect(function(child)
		if child.Name == "SkillCheckPromptGui" and tbl2.SkillCheck then
			task.wait(0.05)
			fn5()
			return
		end
	end)
end
do
	local w424TrapAuto = {
		Enabled = false,
		Mode = "Normal",
		Check = nil,
		Line = nil,
		TrapGoal = nil,
		TrapPerfect = nil,
		Action = nil,
		LastRefresh = 0,
		LastPress = 0,
		PrevDiff = nil,
		Alive = true,
		Connections = {},
	}
	local tbl2 = {
		GUI_NAMES = { "SkillCheckPromptGui", "SkillCheckPromptGui-con" },
		PERFECT_MIN = 102,
		PERFECT_MAX = 116,
		SNAP_ANGLE = 109,
		INSTANT_GAP = 0.15,
		NORMAL_GAP = 0.05,
	}
	local function fn3(arg, arg2)
		table.insert(w424TrapAuto.Connections, arg2)
		return bit32.bxor(arg, 77868636), arg2
	end
	local function fn4()
		w424TrapAuto.LastRefresh = os.clock()
		pcall(function()
			local v, v6, v7 = ipairs(tbl2.GUI_NAMES)
			local v8
			local v9 = (function(arg, arg2, arg3) return coroutine.wrap(function() for k, v9 in arg, arg2, arg3 do coroutine.yield(true, k, v9) end end) end)(v, v6, v7)
			local exitTo3, check
			while true do
				local v10 = table.pack(v9())
				if v10[1] then
					local v11 = PlayerGui:FindFirstChild(v10[3])
					if v11 then
						local exitTo
						while true do
							check = v11:FindFirstChild("Check")
							if check then
								if check:FindFirstChild("TrapGoal") then
									exitTo = 1
									break
								else
									local exitTo2, v12
									if v8 then
										while true do
											local v13 = table.pack(v9())
											if v13[1] then
												v12 = v13[3]
												v11 = PlayerGui:FindFirstChild(v12)
												if not v11 then
													continue
												end
												break
											end
											exitTo2 = 1
											break
										end
										if exitTo2 == 1 then
											exitTo = 2
											break
										end
									else
										v8 = check
										local v13 = table.pack(v9())
										if v13[1] then
											v12 = v13[3]
											v11 = PlayerGui:FindFirstChild(v12)
											if not v11 then
												while true do
													local v14 = table.pack(v9())
													if v14[1] then
														v12 = v14[3]
														v11 = PlayerGui:FindFirstChild(v12)
														if not v11 then
															continue
														end
														break
													end
													exitTo2 = 1
													break
												end
												if exitTo2 == 1 then
													exitTo = 2
													break
												end
											end
										else
											exitTo = 2
											break
										end
									end
								end
							else
								break
							end
						end
						if exitTo == 1 then
							exitTo3 = 1
							break
						elseif exitTo == 2 then
							exitTo3 = 2
							break
						end
					end
				else
					break
				end
			end
			if exitTo3 == 1 then
				v8 = check
				w424TrapAuto.Check = v8
				w424TrapAuto.Line = v8:FindFirstChild("Line")
				w424TrapAuto.TrapGoal = v8:FindFirstChild("TrapGoal")
				w424TrapAuto.TrapPerfect = v8:FindFirstChild("TrapPerfect")
			elseif exitTo3 == 2 then
				w424TrapAuto.Check = v8
				w424TrapAuto.Line = v8:FindFirstChild("Line")
				w424TrapAuto.TrapGoal = v8:FindFirstChild("TrapGoal")
				w424TrapAuto.TrapPerfect = v8:FindFirstChild("TrapPerfect")
			else
				w424TrapAuto.Check = v8
				if v8 then
					w424TrapAuto.Line = v8:FindFirstChild("Line")
					w424TrapAuto.TrapGoal = v8:FindFirstChild("TrapGoal")
					w424TrapAuto.TrapPerfect = v8:FindFirstChild("TrapPerfect")
				else
					w424TrapAuto.Line = nil
					w424TrapAuto.TrapGoal = nil
					w424TrapAuto.TrapPerfect = nil
				end
			end
			local survivorMob = PlayerGui:FindFirstChild("Survivor-mob")
			survivorMob = survivorMob and survivorMob:FindFirstChild("Controls")
			local action
			if survivorMob then
				action = survivorMob:FindFirstChild("action") or nil
			else
				w424TrapAuto.Action = action
				return
			end
			w424TrapAuto.Action = action
		end)
	end
	local function fn5()
		local flag3 = false
		pcall(function()
			local character = LocalPlayer.Character
			flag3 = character ~= nil and character:GetAttribute("Trapped") == true
		end)
		return flag3
	end
	local function fn6()
		local result
		if w424TrapAuto.Check then
			if w424TrapAuto.Check.Parent and w424TrapAuto.Line then
				if w424TrapAuto.Line.Parent then
					local ok
					ok, result = pcall(function()
						if w424TrapAuto.Check.Visible == true then
							local screenGui = w424TrapAuto.Check:FindFirstAncestorOfClass("ScreenGui")
							if screenGui and screenGui.Enabled == false then
								return nil
							end
							if w424TrapAuto.TrapPerfect and w424TrapAuto.TrapPerfect.Visible == true then
								return w424TrapAuto.TrapPerfect.Rotation
							end
							if w424TrapAuto.TrapGoal and w424TrapAuto.TrapGoal.Visible == true then
								return w424TrapAuto.TrapGoal.Rotation
							end
						end
						return nil
					end)
					if ok and type(result) == "number" then
						return result
					end
				end
				return nil
			end
			return nil
		end
		return result
	end
	local function fn7()
		local lastRefresh
		if not w424TrapAuto.Action or not w424TrapAuto.Action.Parent then
			lastRefresh = w424TrapAuto.LastRefresh
			if os.clock() - lastRefresh > 0.25 then
				fn4()
			end
		end
		if w424TrapAuto.Action then
			local flag3 = false
			if typeof(firesignal) == "function" then
				flag3 = pcall(function()
					firesignal(w424TrapAuto.Action.MouseButton1Down)
				end)
			end
			if not flag3 and typeof(getconnections) == "function" then
				pcall(function()
					for _, v in ipairs(getconnections(w424TrapAuto.Action.MouseButton1Down)) do
						pcall(function()
							v:Fire()
						end)
						flag3 = true
					end
				end)
				return flag3
			end
			return flag3
		end
		return false
	end
	local function fn8(arg, arg2, lastPress)
		if arg2 and w424TrapAuto.Line and w424TrapAuto.Line.Parent then
			pcall(function()
				w424TrapAuto.Line.Rotation = arg + tbl2.SNAP_ANGLE
			end)
		end
		if fn7() then
			w424TrapAuto.LastPress = lastPress
		end
	end
	local function fn9()
		local now = os.clock()
		if w424TrapAuto.Check and (w424TrapAuto.Check.Parent and (w424TrapAuto.Line and not w424TrapAuto.Line.Parent and now - w424TrapAuto.LastRefresh > 0.25 or not w424TrapAuto.Line and now - w424TrapAuto.LastRefresh > 0.25) or not w424TrapAuto.Check.Parent and now - w424TrapAuto.LastRefresh > 0.25) or not w424TrapAuto.Check and now - w424TrapAuto.LastRefresh > 0.25 then
			fn4()
		end
		local v
		if fn5() then
			v = fn6()
		end
		if w424TrapAuto.Enabled and v then
			local num
			local function fn10()
				num = tonumber(w424TrapAuto.Line.Rotation)
			end
			pcall(fn10)
			if num then
				local prevDiff = num - v
				if w424TrapAuto.Mode ~= "INSTANT" then
					local flag3
					if w424TrapAuto.PrevDiff then
						local n2
						if not (w424TrapAuto.PrevDiff <= prevDiff) then
							w424TrapAuto.PrevDiff = prevDiff
							if tbl2.PERFECT_MIN - 0 <= prevDiff and prevDiff <= tbl2.PERFECT_MAX and tbl2.NORMAL_GAP <= now - w424TrapAuto.LastPress then
								flag3 = prevDiff < tbl2.PERFECT_MIN + 2
								if not flag3 then
									n2 = prevDiff + 0
									flag3 = n2 > tbl2.PERFECT_MAX - 2
								end
								fn8(v, flag3, now)
							end
						else
							local n3 = math.min(prevDiff - w424TrapAuto.PrevDiff, 30)
							w424TrapAuto.PrevDiff = prevDiff
							if tbl2.PERFECT_MIN - n3 <= prevDiff and prevDiff <= tbl2.PERFECT_MAX and tbl2.NORMAL_GAP <= now - w424TrapAuto.LastPress then
								flag3 = prevDiff < tbl2.PERFECT_MIN + 2
								if not flag3 then
									n2 = prevDiff + n3
									flag3 = n2 > tbl2.PERFECT_MAX - 2
								end
								fn8(v, flag3, now)
								return
							end
						end
					else
						w424TrapAuto.PrevDiff = prevDiff
						if tbl2.PERFECT_MIN - 0 <= prevDiff and prevDiff <= tbl2.PERFECT_MAX and tbl2.NORMAL_GAP <= now - w424TrapAuto.LastPress then
							flag3 = prevDiff < tbl2.PERFECT_MIN + 2
							if not flag3 then
								flag3 = prevDiff + 0 > tbl2.PERFECT_MAX - 2
							end
							fn8(v, flag3, now)
							return
						end
					end
				else
					w424TrapAuto.PrevDiff = prevDiff
					if tbl2.INSTANT_GAP <= now - w424TrapAuto.LastPress then
						fn8(v, true, now)
						return
					end
				end
			end
			return
		end
		w424TrapAuto.PrevDiff = nil
	end
	fn4()
	task.spawn(function()
		while w424TrapAuto.Alive do
			fn4()
			task.wait(0.5)
		end
	end)
	local renderStepped = RunService.RenderStepped
	local connect = renderStepped.Connect
	local function fn10()
		if w424TrapAuto.Alive then
			pcall(fn9)
		end
	end
	fn3(415509669, connect(renderStepped, fn10))
	fn3(415509669, LocalPlayer.CharacterAdded:Connect(function()
		w424TrapAuto.PrevDiff = nil
		task.wait(1)
		fn4()
	end))
	getgenv().W424_TrapAuto = w424TrapAuto
	TrapSkillcheckSection = tbl.Survivor:AddSection("Skillcheck Trap")
	TrapSkillcheckSection:AddDropdown({
		Title = "Mode",
		Options = { "Instan", "Normal" },
		Default = "Instan",
		Callback = function(trapMode)
			w424TrapAuto.Mode = trapMode
			w424TrapAuto.PrevDiff = nil
			notif("Trap Mode: " .. trapMode)
		end,
	})
	TrapSkillcheckSection:AddToggle({
		Title = "Auto Skill Check Trap",
		Content = "Auto perfect untuk trap skillcheck",
		Default = false,
		Keybind = true,
		Callback = function(enabled)
			w424TrapAuto.Enabled = enabled
			if enabled then
				fn4()
				notif("Trap Skillcheck: ON")
				return
			end
			notif("Trap Skillcheck: OFF")
		end,
	})
	LocalPlayer.CharacterAdded:Connect(function()
		task.wait(1)
		if w424TrapAuto.Enabled then
			fn4()
		end
	end)
end
AutoAttackSection = tbl.Killer:AddSection("Auto Attack & Auto Lock")
do
	local tbl2 = {
		Enabled = false,
		Holding = false,
		MaxDistance = 100,
		LockSpeed = 0.3,
		YOffset = 2.5,
		ShowFOV = false,
		FOVColor = Color3.new(1, 0.19607843458652496, 0.19607843458652496),
	}
	local thread, v, cylinderHandleAdornment
	local tbl3 = {}
	local function fn3()
		local character = LocalPlayer.Character
		if character then
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			if humanoidRootPart then
				local huge = math.huge
				local v7
				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= LocalPlayer and player.Character and player.Team and player.Team.Name == "Survivors" then
						local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
						local humanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")
						if humanoid and humanoid.Health > 0 and humanoidRootPart2 and player.Character:GetAttribute("Knocked") ~= true and player.Character:GetAttribute("IsHooked") ~= true then
							local magnitude = (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude
							if magnitude <= tbl2.MaxDistance and magnitude < huge then
								huge = magnitude
								v7 = humanoidRootPart2
							end
						end
					end
				end
				return v7
			end
		end
		return nil
	end
	local function fn4()
		local character = LocalPlayer.Character
		character = character and character:FindFirstChild("HumanoidRootPart")
		if tbl2.Enabled and tbl2.ShowFOV and character then
			if not cylinderHandleAdornment or cylinderHandleAdornment.Parent ~= character then
				if cylinderHandleAdornment then
					cylinderHandleAdornment:Destroy()
				end
				cylinderHandleAdornment = Instance.new("CylinderHandleAdornment")
				cylinderHandleAdornment.Name = "AimLockFOV"
				cylinderHandleAdornment.Height = 0.05
				cylinderHandleAdornment.Transparency = 0.4
				cylinderHandleAdornment.Adornee = character
				cylinderHandleAdornment.Parent = character
				cylinderHandleAdornment.ZIndex = 0
				cylinderHandleAdornment.AlwaysOnTop = false
			end
			cylinderHandleAdornment.Radius = tbl2.MaxDistance
			cylinderHandleAdornment.InnerRadius = math.max(0.1, tbl2.MaxDistance - 0.2)
			cylinderHandleAdornment.Color3 = tbl2.FOVColor
			cylinderHandleAdornment.CFrame = CFrame.new(0, -3, 0) * CFrame.Angles(1.5707963267948966, 0, 0)
			return
		end
		if cylinderHandleAdornment then
			cylinderHandleAdornment:Destroy()
			cylinderHandleAdornment = nil
		end
	end
	local function fn5()
		if thread then
			task.cancel(thread)
		end
		thread = task.spawn(function()
			while tbl2.Enabled do
				fn4()
				if tbl2.Holding then
					local v7 = fn3()
					if v7 then
						local currentCamera = workspace.CurrentCamera
						if currentCamera then
							local position = v7.Position
							local cFrame = currentCamera.CFrame
							local lerp = cFrame.Lerp
							local lockSpeed = tbl2.LockSpeed
							currentCamera.CFrame = lerp(cFrame, CFrame.lookAt(currentCamera.CFrame.Position, position + Vector3.new(0, tbl2.YOffset, 0)), lockSpeed)
						end
					end
				end
				task.wait()
			end
			if cylinderHandleAdornment then
				cylinderHandleAdornment:Destroy()
				cylinderHandleAdornment = nil
			end
		end)
	end
	local function fn6()
		tbl2.Holding = false
		if thread then
			task.cancel(thread)
			thread = nil
		end
		if cylinderHandleAdornment then
			cylinderHandleAdornment:Destroy()
			cylinderHandleAdornment = nil
		end
	end
	local function fn7()
		if v then
			local aimLockBtn = v:FindFirstChild("AimLockBtn")
			if aimLockBtn then
				local uiStroke = aimLockBtn:FindFirstChildOfClass("UIStroke")
				if tbl2.Enabled then
					aimLockBtn.TextColor3 = Color3.new(0.31372550129890442, 0.66666668653488159, 1)
					if uiStroke then
						uiStroke.Color = Color3.new(0.19607843458652496, 0.58823531866073608, 1)
						uiStroke.Thickness = 1.8
						return
					end
				else
					aimLockBtn.TextColor3 = Color3.new(0.90196079015731812, 0.90196079015731812, 0.90196079015731812)
					if uiStroke then
						uiStroke.Color = Color3.new(0.50980395078659058, 0.50980395078659058, 0.50980395078659058)
						uiStroke.Thickness = 1.5
						return
					end
				end
			end
		end
	end
	CreateAimLockButton = function()
		local aimLockGui = CoreGui:FindFirstChild("AimLockGui")
		if aimLockGui then
			aimLockGui:Destroy()
		end
		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "AimLockGui"
		screenGui.ResetOnSpawn = false
		screenGui.IgnoreGuiInset = true
		screenGui.Parent = CoreGui
		local textButton = Instance.new("TextButton")
		textButton.Name = "AimLockBtn"
		textButton.Size = UDim2.new(0, 120, 0, 40)
		textButton.Position = UDim2.new(0.89999997615814209, 0, 0.36000001430511475, 0)
		textButton.AnchorPoint = Vector2.new(0.5, 0.5)
		textButton.BackgroundColor3 = Color3.new(0.098039217293262482, 0.098039217293262482, 0.098039217293262482)
		textButton.BorderSizePixel = 0
		textButton.Text = "AIM LOCK"
		textButton.TextColor3 = Color3.new(0.90196079015731812, 0.90196079015731812, 0.90196079015731812)
		textButton.Font = Enum.Font.GothamBold
		textButton.TextSize = 13
		textButton.AutoButtonColor = false
		textButton.Parent = screenGui
		Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 10)
		local uiStroke = Instance.new("UIStroke", textButton)
		uiStroke.Color = Color3.new(0.50980395078659058, 0.50980395078659058, 0.50980395078659058)
		uiStroke.Thickness = 1.5
		uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		local v7, position, position2
		local flag3 = false
		local inputBegan = textButton.InputBegan
		local connect = inputBegan.Connect
		local function fn8(arg)
			if arg.UserInputType ~= Enum.UserInputType.Touch and arg.UserInputType == Enum.UserInputType.MouseButton1 and not v7 or arg.UserInputType == Enum.UserInputType.Touch and not v7 then
				v7 = arg
				position = arg.Position
				position2 = textButton.Position
				flag3 = false
				return
			end
		end
		connect(inputBegan, fn8)
		local inputChanged = textButton.InputChanged
		local connect2 = inputChanged.Connect
		local function fn9(arg)
			if arg == v7 then
				local n3
				if arg.UserInputType == Enum.UserInputType.Touch or arg.UserInputType == Enum.UserInputType.MouseMovement then
					n3 = arg.Position - position
					if n3.Magnitude >= 8 then
						flag3 = true
					end
					if flag3 then
						textButton.Position = UDim2.new(position2.X.Scale, position2.X.Offset + n3.X, position2.Y.Scale, position2.Y.Offset + n3.Y)
						return
					end
				end
			end
		end
		connect2(inputChanged, fn9)
		local inputEnded = textButton.InputEnded
		local connect3 = inputEnded.Connect
		local function fn10(arg)
			if arg == v7 then
				if arg.UserInputType ~= Enum.UserInputType.Touch and arg.UserInputType ~= Enum.UserInputType.MouseButton1 then
					return
				end
				if not flag3 then
					tbl2.Enabled = not tbl2.Enabled
					if tbl2.Enabled then
						fn5()
						notif("Aim Lock: ON")
					else
						fn6()
						notif("Aim Lock: OFF")
					end
					fn7()
				end
				v7 = nil
				position = nil
				position2 = nil
				flag3 = false
			end
		end
		connect3(inputEnded, fn10)
		v = screenGui
		fn7()
	end
	local function fn8()
		if v then
			v:Destroy()
			v = nil
		end
	end
	DestroyAimLockButton = fn8
	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if not gameProcessed and tbl2.Enabled and input.UserInputType == Enum.UserInputType.MouseButton1 and LocalPlayer.Character and LocalPlayer.Team and LocalPlayer.Team.Name == "Killer" then
			tbl2.Holding = true
			return
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
			return
		end
		tbl2.Holding = false
	end)
	local function fn9()
		for _, v7 in pairs(tbl3) do
			pcall(function()
				v7:Disconnect()
			end)
		end
		tbl3 = {}
	end
	local function fn10()
		if UserInputService.TouchEnabled then
			fn9()
			task.spawn(function()
				local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 10)
				if not playerGui then
					return
				end
				local tbl4 = {
					"attack",
					"shoot",
					"fire",
					"basicattack",
					"tembak",
					"gui-mob",
					"skill",
					"ability",
					"power",
					"skill1",
					"ability1",
				}
				local function fn11(arg)
					if arg then
						local str
						if arg:IsA("GuiButton") or arg:IsA("ImageButton") or arg:IsA("TextButton") then
							str = arg.Name:lower()
							for _, v7 in ipairs(tbl4) do
								if str ~= v7 then
									if str:find(v7, 1, true) then
										return true
									end
									continue
								end
								return true
							end
						end
					end
					return false
				end
				local function fn12(arg)
					if arg and not arg:GetAttribute("W424_AimLockHook") then
						arg:SetAttribute("W424_AimLockHook", true)
						table.insert(tbl3, arg.InputBegan:Connect(function(input)
							if input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType == Enum.UserInputType.MouseButton1 and tbl2.Enabled and LocalPlayer.Character and LocalPlayer.Team and LocalPlayer.Team.Name == "Killer" or input.UserInputType == Enum.UserInputType.Touch and tbl2.Enabled and LocalPlayer.Character and LocalPlayer.Team and LocalPlayer.Team.Name == "Killer" then
								tbl2.Holding = true
								return
							end
						end))
						table.insert(tbl3, arg.InputEnded:Connect(function(input)
							if input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then
								return
							end
							tbl2.Holding = false
						end))
						table.insert(tbl3, arg:GetPropertyChangedSignal("Visible"):Connect(function()
							if arg.Visible then
								return
							end
							tbl2.Holding = false
						end))
						return
					end
				end
				local function fn13()
					for _, child in ipairs(playerGui:GetChildren()) do
						local controls = child:FindFirstChild("Controls")
						if controls then
							for _, descendant in ipairs(controls:GetDescendants()) do
								if fn11(descendant) then
									fn12(descendant)
								end
							end
						end
					end
				end
				fn13()
				table.insert(tbl3, playerGui.ChildAdded:Connect(function()
					task.wait(0.3)
					fn13()
				end))
			end)
		end
	end
	if UserInputService.TouchEnabled then
		fn10()
	end
	LocalPlayer.CharacterAdded:Connect(function()
		tbl2.Holding = false
		if UserInputService.TouchEnabled then
			task.wait(2)
			fn10()
		end
	end)
	AutoAttackSection:AddToggle({
		Title = "Enable Aim Lock Survivor",
		Content = "Auto lock kamera ke survivor saat menyerang",
		Default = false,
		Keybind = true,
		Callback = function(enabled)
			tbl2.Enabled = enabled
			if enabled then
				fn5()
				notif("Aim Lock: ON")
			else
				fn6()
				notif("Aim Lock: OFF")
			end
			fn7()
		end,
	})
	AutoAttackSection:AddToggle({
		Title = "Show Aim Lock Button",
		Content = "Tampilkan floating button",
		Default = false,
		Keybind = true,
		Callback = function(arg)
			if arg then
				CreateAimLockButton()
				notif("Aim Lock Button: ON")
				return
			end
			DestroyAimLockButton()
			notif("Aim Lock Button: OFF")
		end,
	})
	AutoAttackSection:AddToggle({
		Title = "Show FOV Circle",
		Content = "Tampilkan lingkaran lock radius",
		Default = false,
		Callback = function(showFOV)
			tbl2.ShowFOV = showFOV
		end,
	})
end
;(Killer or {}).BypassLeap = false
do
	local flag3 = false
	local n = 12
	AutoAttackSection:AddToggle({
		Title = "Enable Auto Attack (No Animation)",
		Default = false,
		Keybind = true,
		Callback = function(arg)
			flag3 = arg
			if arg then
				task.spawn(function()
					local basicAttack = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Attacks"):WaitForChild("BasicAttack")
					while flag3 do
						local v = GetRoot()
						if v then
							for _, player in ipairs(Players:GetPlayers()) do
								if player ~= LocalPlayer and player.Character then
									local humanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
									local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
									if humanoidRootPart and humanoid and humanoid.Health > 0 and (humanoidRootPart.Position - v.Position).Magnitude <= n then
										pcall(function()
											basicAttack:FireServer(false)
										end)
										break
									end
								end
							end
						end
						task.wait(0.1)
					end
				end)
			end
		end,
	})
	AutoAttackSection:AddInput({
		Title = "Attack Range (studs)",
		Default = "12",
		Placeholder = "Write ur input here...",
		Callback = function(arg)
			local num = tonumber(arg)
			if num then
				n = num
			end
		end,
	})
end
do
	local v = tbl.Killer:AddSection("Bypass All Killer")
	local tbl2
	tbl2 = {
		Config = { Enabled = false, LungeBoost = 999999, RoleFilter = "killer", BlockScanInterval = 0.5 },
		State = {
			Enabled = false,
			Conn = nil,
			OrigLungeBoost = nil,
			Blocked = nil,
			DetectConns = nil,
			LastChar = nil,
		},
		getRole = function(arg)
			local ok, result = pcall(function()
				if arg.Team then
					local str = arg.Team.Name:lower()
					if str then
						return str
					end
				end
				return ""
			end)
			if ok and result:find("killer") then
				return "killer"
			end
			return "survivor"
		end,
		BlockLungeDetect = function()
			if type(getconnections) == "function" then
				local remotes = ReplicatedStorage:FindFirstChild("Remotes")
				if remotes then
					local attacks = remotes:FindFirstChild("Attacks")
					if attacks then
						local lungeDetect = attacks:FindFirstChild("LungeDetect")
						if lungeDetect and lungeDetect:IsA("RemoteEvent") then
							local ok, connections = pcall(getconnections, lungeDetect.OnClientEvent)
							if ok and connections then
								tbl2.State.Blocked = tbl2.State.Blocked or {}
								tbl2.State.DetectConns = tbl2.State.DetectConns or {}
								for _, connection in ipairs(connections) do
									if connection and not tbl2.State.Blocked[connection] then
										local function fn3()
											connection:Disable()
										end
										if pcall(fn3) then
											tbl2.State.Blocked[connection] = true
											tbl2.State.DetectConns[#tbl2.State.DetectConns + 1] = connection
										end
									end
								end
							end
						end
					end
				end
			end
		end,
		ApplyToCharacter = function(arg)
			if arg then
				local lungeboost = arg:GetAttribute("lungeboost")
				if lungeboost ~= tbl2.Config.LungeBoost then
					if tbl2.State.OrigLungeBoost == nil then
						tbl2.State.OrigLungeBoost = lungeboost or 1
					end
					pcall(function()
						arg:SetAttribute("lungeboost", tbl2.Config.LungeBoost)
					end)
					return
				end
			end
		end,
		Start = function()
			if tbl2.State.Conn then
				return
			end
			tbl2.State.OrigLungeBoost = nil
			tbl2.State.Blocked = {}
			tbl2.ApplyToCharacter(LocalPlayer.Character)
			tbl2.BlockLungeDetect()
			local n = 0
			local heartbeat = RunService.Heartbeat
			local connect = heartbeat.Connect
			local function fn3()
				if tbl2.State.Enabled then
					local roleFilter = tbl2.Config.RoleFilter
					if tbl2.getRole(LocalPlayer) == roleFilter then
						local character = LocalPlayer.Character
						if character ~= tbl2.State.LastChar then
							tbl2.State.LastChar = character
							tbl2.State.OrigLungeBoost = nil
						end
						tbl2.ApplyToCharacter(character)
						local now = tick()
						if tbl2.Config.BlockScanInterval <= now - n then
							n = now
							tbl2.BlockLungeDetect()
							return
						end
					end
				end
			end
			tbl2.State.Conn = connect(heartbeat, fn3)
		end,
		Stop = function()
			if tbl2.State.Conn then
				tbl2.State.Conn:Disconnect()
				tbl2.State.Conn = nil
			end
			if tbl2.State.OrigLungeBoost ~= nil then
				local character = LocalPlayer.Character
				if character then
					local function fn3()
						character:SetAttribute("lungeboost", tbl2.State.OrigLungeBoost)
					end
					pcall(fn3)
				end
				tbl2.State.OrigLungeBoost = nil
			end
			if tbl2.State.DetectConns then
				for i = 1, #tbl2.State.DetectConns do
					local v6 = tbl2.State.DetectConns[i]
					if v6 then
						local function fn3()
							v6:Enable()
						end
						pcall(fn3)
					end
				end
				tbl2.State.DetectConns = nil
			end
			tbl2.State.Blocked = nil
			tbl2.State.LastChar = nil
		end,
		SetEnabled = function(arg)
			local state = tbl2.State
			local enabled
			if arg then
				enabled = true
			else
				enabled = false
			end
			state.Enabled = enabled
			if tbl2.State.Enabled then
				tbl2.Start()
				return
			end
			tbl2.Stop()
		end,
		IsEnabled = function()
			return tbl2.State.Enabled
		end,
	}
	local function setConfig(arg)
		if type(arg) == "table" then
			for k, v6 in pairs(arg) do
				if tbl2.Config[k] ~= nil then
					tbl2.Config[k] = v6
				end
			end
		end
	end
	tbl2.SetConfig = setConfig
	tbl2.GetConfig = function()
		local tbl3 = {}
		for k, v6 in pairs(tbl2.Config) do
			tbl3[k] = v6
		end
		return tbl3
	end
	v:AddToggle({
		Title = "Enable Lunge Boost",
		Default = tbl2.IsEnabled(),
		Keybind = true,
		Callback = function(arg)
			tbl2.SetEnabled(arg)
			local lungeBoost
			if arg then
				lungeBoost = "ON"
			else
				lungeBoost = "OFF"
			end
			notif("Lunge Boost: " .. lungeBoost)
		end,
	})
	v:AddInput({
		Title = "Lunge Boost Value",
		Default = tostring(tbl2.GetConfig().LungeBoost),
		Placeholder = "999999",
		Callback = function(arg)
			local num = tonumber(arg)
			if num and num >= 1 then
				tbl2.SetConfig({ LungeBoost = math.floor(num) })
				return
			end
		end,
	})
	LocalPlayer.CharacterAdded:Connect(function()
		task.wait(0.5)
		if tbl2.IsEnabled() then
			tbl2.Start()
		end
	end)
	local localPlayer = Players.LocalPlayer
	local tbl3 = {
		Enabled = false,
		StalkRange = 40,
		MinHealth = 0,
		RequireLineOfSight = true,
		StalkInterval = 0.25,
		Debug = false,
	}
	local v6
	local function fn3()
		if v6 and v6.Parent then
			return v6
		end
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		if remotes then
			remotes = remotes:FindFirstChild("Killers")
			if remotes then
				remotes = remotes:FindFirstChild("Stalker")
				remotes = remotes and remotes:FindFirstChild("StartStalking")
			end
		end
		v6 = remotes
		return v6
	end
	local function fn4()
		local character = localPlayer.Character
		if character then
			return (character:FindFirstChild("HumanoidRootPart"))
		end
		return character
	end
	local function fn5()
		local v7 = fn4()
		if v7 then
			local team = localPlayer.Team
			local huge = math.huge
			local v8
			for _, v9 in pairs(_GetPlayers()) do
				if v9 ~= localPlayer and v9.Character then
					if team and v9.Team == team then
						continue
					end
					local humanoid = v9.Character:FindFirstChildOfClass("Humanoid")
					local humanoidRootPart = v9.Character:FindFirstChild("HumanoidRootPart")
					if humanoid and humanoidRootPart and not (humanoid.Health <= 0) then
						local dead = Enum.HumanoidStateType.Dead
						if humanoid:GetState() ~= dead then
							if tbl3.MinHealth > 0 and humanoid.Health <= tbl3.MinHealth then
								continue
							end
							local magnitude = (humanoidRootPart.Position - v7.Position).Magnitude
							if not (tbl3.StalkRange < magnitude) and not (huge <= magnitude) then
								if tbl3.RequireLineOfSight then
									local raycastParams = RaycastParams.new()
									raycastParams.FilterType = Enum.RaycastFilterType.Exclude
									raycastParams.FilterDescendantsInstances = { localPlayer.Character, v9.Character }
									raycastParams.IgnoreWater = true
									if Workspace:Raycast(v7.Position, humanoidRootPart.Position - v7.Position, raycastParams) then
										continue
									end
								end
								huge = magnitude
								v8 = v9
							end
						end
					end
				end
			end
			return v8
		end
		return nil
	end
	local v7
	local n2 = 0
	local function fn6()
		if Connections.Stalk then
			return
		end
		Connections.Stalk = RunService.Heartbeat:Connect(function()
			if tbl3.Enabled then
				local character = localPlayer.Character
				if character then
					local humanoid = character:FindFirstChildOfClass("Humanoid")
					if humanoid and not (humanoid.Health <= 0) then
						local now = tick()
						if not (now - n2 < tbl3.StalkInterval) then
							local v8 = fn5()
							if v8 and v8.Character then
								if v8 ~= v7 then
									local v9 = fn3()
									if v9 then
										n2 = now
										v7 = v8
										local ok, result = pcall(function()
											v9:FireServer(v8)
										end)
										if not ok and tbl3.Debug then
											warn("[AutoStalk]", result)
											return
										end
									end
								end
								return
							end
							v7 = nil
							return
						end
					end
				end
			end
		end)
	end
	local function fn7()
		if Connections.Stalk then
			Connections.Stalk:Disconnect()
			Connections.Stalk = nil
		end
		v7 = nil
		n2 = 0
	end
	v:AddToggle({
		Title = "Auto Stalk Myers",
		Default = false,
		Premium = true,
		Callback = function(enabled)
			tbl3.Enabled = enabled
			if enabled then
				fn6()
				return
			end
			fn7()
		end,
	})
end
do
	local w424ButcherSilent = {
		Enabled = false,
		HookOk = false,
		Dead = false,
		Conns = {},
		Cands = {},
		Target = nil,
		Snap = nil,
		Casting = false,
		CastUntil = 0,
		Pending = nil,
		Bypass = false,
		MaxAngle = 180,
		Lead = 0.03,
		PingSec = 0,
		CamPos = nil,
		FaceActive = false,
		SavedAuto = true,
		Fired = 0,
		Changed = 0,
		LastSent = nil,
		LastSentT = 0,
		_snapPool = nil,
		_snapIdx = 0,
		_filter = {},
		_nextPing = 0,
	}
	local tbl2 = {
		ProjectileSpeed = 140,
		MaxRange = 220,
		ExtraLead = 0.03,
		MaxPredictTime = 0.6,
		MaxTargetSpeed = 40,
		HistoryWindow = 0.35,
		HistoryMax = 16,
		ReversalFactor = 0.3,
		AimHeightOffset = 0,
		RemoteName = "ChainThrow",
		CooldownAttribute = "ChainMove1CD",
		FaceTarget = true,
		CastTimeout = 2.5,
		FaceHold = 0.35,
		IncludeBots = true,
		VelRefresh = 0.066,
		PingRefresh = 1,
		CandRefresh = 0.2,
		TickRate = 0.033333333333333333,
	}
	local genv2
	if getgenv then
		genv2 = getgenv() or _G
	else
		genv2 = _G
	end
	if genv2.__W424_ButcherSilent then
		pcall(function()
			genv2.__W424_ButcherSilent.Destroy()
		end)
	end
	genv2.__W424_ButcherSilent = w424ButcherSilent
	local vector = Vector3.zero
	local Stats = game:GetService("Stats")
	local raycastParams = RaycastParams.new()
	if not pcall(function()
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	end) then
		pcall(function()
			raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
		end)
	end
	local tbl3 = {}
	local tbl4 = {}
	local function fn3(arg)
		local v = tbl3[arg]
		if v then
			return v
		end
		local tbl5 = tbl4[#tbl4]
		if tbl5 then
			tbl4[#tbl4] = nil
			tbl5.head = 0
			tbl5.count = 0
		else
			tbl5 = { t = {}, px = {}, py = {}, pz = {}, head = 0, count = 0 }
		end
		tbl3[arg] = tbl5
		return tbl5
	end
	local function fn4(arg, arg2, arg3, arg4, arg5)
		local historyMax = tbl2.HistoryMax
		local head = arg.head % historyMax + 1
		arg.head = head
		local px = arg.px
		local py = arg.py
		local pz = arg.pz
		arg.t[head] = arg5
		px[head] = arg2
		py[head] = arg3
		pz[head] = arg4
		if arg.count < historyMax then
			arg.count = arg.count + 1
		end
		if arg.count == historyMax and tbl2.HistoryWindow < arg5 - (arg.t[head % historyMax + 1] or arg5) then
			arg.count = arg.count - 1
			return
		end
	end
	local function fn5(arg)
		local team = arg.Team
		if team then
			local v = string.lower(team.Name)
			if not string.find(v, "killer", 1, true) and not string.find(v, "spect", 1, true) and not string.find(v, "lobby", 1, true) and not string.find(v, "dead", 1, true) then
				return true
			end
			return false
		end
		return true
	end
	local function fn6(arg, arg2)
		local humanoid = arg2:FindFirstChildOfClass("Humanoid")
		local humanoidRootPart = arg2:FindFirstChild("HumanoidRootPart")
		if humanoid and humanoidRootPart and humanoid.Health > 0 and humanoidRootPart.ClassName ~= "Model" then
			arg[#arg + 1] = { key = arg2, hrp = humanoidRootPart, hum = humanoid }
			return
		end
	end
	local v
	local n2 = 0
	local function fn7()
		local now = os.clock()
		if v and now - n2 < 1 then
			return v
		end
		local ok, result = pcall(function()
			return CollectionService:GetTagged("SurvivorBot")
		end)
		if ok then
			result = result or {}
		else
			result = {}
			v = result
			n2 = now
			return v
		end
		v = result
		n2 = now
		return v
	end
	local tbl5 = {}
	local function fn8()
		local v6 = tbl5[1]
		if v6 then
			table.remove(tbl5, 1)
			for i = #v6, 1, -1 do
				v6[i] = nil
			end
			return v6
		end
		return {}
	end
	local function fn9(arg)
		for i = #arg, 1, -1 do
			arg[i] = nil
		end
		if not (#tbl5 < 4) then
			return
		end
		tbl5[#tbl5 + 1] = arg
	end
	local function fn10()
		local v6 = fn8()
		local character = LocalPlayer.Character
		local players = Players:GetPlayers()
		for i = 1, #players do
			local v7 = players[i]
			if v7 ~= LocalPlayer and fn5(v7) then
				local character2 = v7.Character
				if character2 and character2 ~= character and character2.Parent then
					fn6(v6, character2, v7)
				end
			end
		end
		if tbl2.IncludeBots then
			local v7 = fn7()
			for i = 1, #v7 do
				local v8 = v7[i]
				if v8 ~= character and v8.Parent and v8:IsA("Model") then
					local humanoidRootPart = v8:FindFirstChild("HumanoidRootPart")
					if humanoidRootPart and not humanoidRootPart.Anchored then
						fn6(v6, v8, nil)
					end
				end
			end
		end
		return v6
	end
	local function fn11(arg, arg2, arg3)
		local v6 = tbl3[arg]
		local assemblyLinearVelocity
		if v6 then
			local count = v6.count
			if count then
				assemblyLinearVelocity = arg2.AssemblyLinearVelocity
				if not (count < 3) then
					local head = v6.head
					local historyMax = tbl2.HistoryMax
					local n3 = (head - count) % historyMax + 1
					local v7 = v6.t[n3]
					local v8 = v6.px[n3]
					local v9 = v6.pz[n3]
					local v10 = v6.t[head]
					local v11 = v6.px[head]
					local v12 = v6.pz[head]
					local n4 = v10 - v7
					if not (n4 < 0.06) then
						local n5 = (n3 - 1 + math.floor(count / 2)) % historyMax + 1
						local v13 = v6.t[n5]
						local v14 = v6.px[n5]
						local v15 = v6.pz[n5]
						local n6 = (v11 - v8) / n4
						local n7 = (v12 - v9) / n4
						local n8 = v13 - v7
						local n9 = v10 - v13
						local n10, x, z, v16, v17, n11, n12, reversalFactor, x2, z2, v18, n13, n14, n15, v19, v20, n16
						if not (n8 > 0.01) then
							n10 = 0
							if not (n9 > 0.01) then
								x = n6 * 0.6 + assemblyLinearVelocity.X * 0.4
								z = n7 * 0.6 + assemblyLinearVelocity.Z * 0.4
								local v21 = math.sqrt(0)
								v16 = math.sqrt(0)
								if not (v21 > 2) then
									v17 = math.sqrt(x * x + z * z)
									if not (v17 < 1.5) then
										if tbl2.MaxTargetSpeed < v17 then
											n11 = tbl2.MaxTargetSpeed / v17
											x *= n11
											z *= n11
										end
									else
										x = 0
										z = 0
										if tbl2.MaxTargetSpeed < v17 then
											n12 = tbl2.MaxTargetSpeed / v17
											x *= n12
											z = 0 * n12
										end
									end
									arg3.x = x
									arg3.z = z
									return 1
								end
								if not (v16 > 2) then
									v17 = math.sqrt(x * x + z * z)
									if not (v17 < 1.5) then
										if tbl2.MaxTargetSpeed < v17 then
											n11 = tbl2.MaxTargetSpeed / v17
											x *= n11
											z *= n11
										end
									else
										x = 0
										z = 0
										if tbl2.MaxTargetSpeed < v17 then
											n12 = tbl2.MaxTargetSpeed / v17
											x *= n12
											z = 0 * n12
										end
									end
									arg3.x = x
									arg3.z = z
									return 1
								end
								local n17 = 0 / v21 * 0 / v16
								local n18 = 0 / v21
								if not (n17 + n18 * 0 / v16 < 0.2) then
									v17 = math.sqrt(x * x + z * z)
									if not (v17 < 1.5) then
										if tbl2.MaxTargetSpeed < v17 then
											n11 = tbl2.MaxTargetSpeed / v17
											x *= n11
											z *= n11
										end
									else
										x = 0
										z = 0
										if tbl2.MaxTargetSpeed < v17 then
											n12 = tbl2.MaxTargetSpeed / v17
											x *= n12
											z = 0 * n12
										end
									end
									arg3.x = x
									arg3.z = z
									return 1
								end
								reversalFactor = tbl2.ReversalFactor
								x2 = n10
								z2 = 0
								v18 = math.sqrt(x2 * x2 + 0)
								if v18 < 1.5 then
									x2 = 0
								end
								if tbl2.MaxTargetSpeed < v18 then
									n13 = tbl2.MaxTargetSpeed / v18
									x2 *= n13
									z2 = 0 * n13
								end
							else
								n14 = (v11 - v14) / n9
								n15 = (v12 - v15) / n9
								x = n6 * 0.6 + assemblyLinearVelocity.X * 0.4
								z = n7 * 0.6 + assemblyLinearVelocity.Z * 0.4
								local v21 = math.sqrt(0)
								v19 = math.sqrt(n14 * n14 + n15 * n15)
								if not (v21 > 2) then
									v17 = math.sqrt(x * x + z * z)
									if not (v17 < 1.5) then
										if tbl2.MaxTargetSpeed < v17 then
											n11 = tbl2.MaxTargetSpeed / v17
											x *= n11
											z *= n11
										end
									else
										x = 0
										z = 0
										if tbl2.MaxTargetSpeed < v17 then
											n12 = tbl2.MaxTargetSpeed / v17
											x *= n12
											z = 0 * n12
										end
									end
									arg3.x = x
									arg3.z = z
									return 1
								end
								if not (v19 > 2) then
									v17 = math.sqrt(x * x + z * z)
									if not (v17 < 1.5) then
										if tbl2.MaxTargetSpeed < v17 then
											n11 = tbl2.MaxTargetSpeed / v17
											x *= n11
											z *= n11
										end
									else
										x = 0
										z = 0
										if tbl2.MaxTargetSpeed < v17 then
											n12 = tbl2.MaxTargetSpeed / v17
											x *= n12
											z = 0 * n12
										end
									end
									arg3.x = x
									arg3.z = z
									return 1
								end
								local n17 = 0 / v21 * n14 / v19
								local n18 = 0 / v21
								if not (n17 + n18 * n15 / v19 < 0.2) then
									v17 = math.sqrt(x * x + z * z)
									if not (v17 < 1.5) then
										if tbl2.MaxTargetSpeed < v17 then
											n11 = tbl2.MaxTargetSpeed / v17
											x *= n11
											z *= n11
										end
									else
										x = 0
										z = 0
										if tbl2.MaxTargetSpeed < v17 then
											n12 = tbl2.MaxTargetSpeed / v17
											x *= n12
											z = 0 * n12
										end
									end
									arg3.x = x
									arg3.z = z
									return 1
								end
								reversalFactor = tbl2.ReversalFactor
								x2 = n14
								z2 = n15
								v20 = math.sqrt(x2 * x2 + z2 * z2)
								if v20 < 1.5 then
									x2 = 0
									z2 = 0
								end
								if tbl2.MaxTargetSpeed < v20 then
									n16 = tbl2.MaxTargetSpeed / v20
									x2 *= n16
									z2 *= n16
								end
							end
						else
							local n17 = (v14 - v8) / n8
							local n18 = (v15 - v9) / n8
							n10 = 0
							if not (n9 > 0.01) then
								x = n6 * 0.6 + assemblyLinearVelocity.X * 0.4
								z = n7 * 0.6 + assemblyLinearVelocity.Z * 0.4
								local v21 = math.sqrt(n17 * n17 + n18 * n18)
								v16 = math.sqrt(0)
								if not (v21 > 2) then
									v17 = math.sqrt(x * x + z * z)
									if not (v17 < 1.5) then
										if tbl2.MaxTargetSpeed < v17 then
											n11 = tbl2.MaxTargetSpeed / v17
											x *= n11
											z *= n11
										end
									else
										x = 0
										z = 0
										if tbl2.MaxTargetSpeed < v17 then
											n12 = tbl2.MaxTargetSpeed / v17
											x *= n12
											z = 0 * n12
										end
									end
									arg3.x = x
									arg3.z = z
									return 1
								end
								if not (v16 > 2) then
									v17 = math.sqrt(x * x + z * z)
									if not (v17 < 1.5) then
										if tbl2.MaxTargetSpeed < v17 then
											n11 = tbl2.MaxTargetSpeed / v17
											x *= n11
											z *= n11
										end
									else
										x = 0
										z = 0
										if tbl2.MaxTargetSpeed < v17 then
											n12 = tbl2.MaxTargetSpeed / v17
											x *= n12
											z = 0 * n12
										end
									end
									arg3.x = x
									arg3.z = z
									return 1
								end
								if not (n17 / v21 * 0 / v16 + n18 / v21 * 0 / v16 < 0.2) then
									v17 = math.sqrt(x * x + z * z)
									if not (v17 < 1.5) then
										if tbl2.MaxTargetSpeed < v17 then
											n11 = tbl2.MaxTargetSpeed / v17
											x *= n11
											z *= n11
										end
									else
										x = 0
										z = 0
										if tbl2.MaxTargetSpeed < v17 then
											n12 = tbl2.MaxTargetSpeed / v17
											x *= n12
											z = 0 * n12
										end
									end
									arg3.x = x
									arg3.z = z
									return 1
								end
								reversalFactor = tbl2.ReversalFactor
								x2 = n10
								z2 = 0
								v18 = math.sqrt(x2 * x2 + 0)
								if v18 < 1.5 then
									x2 = 0
								end
								if tbl2.MaxTargetSpeed < v18 then
									n13 = tbl2.MaxTargetSpeed / v18
									x2 *= n13
									z2 = 0 * n13
								end
							else
								n14 = (v11 - v14) / n9
								n15 = (v12 - v15) / n9
								x = n6 * 0.6 + assemblyLinearVelocity.X * 0.4
								z = n7 * 0.6 + assemblyLinearVelocity.Z * 0.4
								local v21 = math.sqrt(n17 * n17 + n18 * n18)
								v19 = math.sqrt(n14 * n14 + n15 * n15)
								if not (v21 > 2) then
									v17 = math.sqrt(x * x + z * z)
									if not (v17 < 1.5) then
										if tbl2.MaxTargetSpeed < v17 then
											n11 = tbl2.MaxTargetSpeed / v17
											x *= n11
											z *= n11
										end
									else
										x = 0
										z = 0
										if tbl2.MaxTargetSpeed < v17 then
											n12 = tbl2.MaxTargetSpeed / v17
											x *= n12
											z = 0 * n12
										end
									end
									arg3.x = x
									arg3.z = z
									return 1
								end
								if not (v19 > 2) then
									v17 = math.sqrt(x * x + z * z)
									if not (v17 < 1.5) then
										if tbl2.MaxTargetSpeed < v17 then
											n11 = tbl2.MaxTargetSpeed / v17
											x *= n11
											z *= n11
										end
									else
										x = 0
										z = 0
										if tbl2.MaxTargetSpeed < v17 then
											n12 = tbl2.MaxTargetSpeed / v17
											x *= n12
											z = 0 * n12
										end
									end
									arg3.x = x
									arg3.z = z
									return 1
								end
								if not (n17 / v21 * n14 / v19 + n18 / v21 * n15 / v19 < 0.2) then
									v17 = math.sqrt(x * x + z * z)
									if not (v17 < 1.5) then
										if tbl2.MaxTargetSpeed < v17 then
											n11 = tbl2.MaxTargetSpeed / v17
											x *= n11
											z *= n11
										end
									else
										x = 0
										z = 0
										if tbl2.MaxTargetSpeed < v17 then
											n12 = tbl2.MaxTargetSpeed / v17
											x *= n12
											z = 0 * n12
										end
									end
									arg3.x = x
									arg3.z = z
									return 1
								end
								reversalFactor = tbl2.ReversalFactor
								x2 = n14
								z2 = n15
								v20 = math.sqrt(x2 * x2 + z2 * z2)
								if v20 < 1.5 then
									x2 = 0
									z2 = 0
								end
								if tbl2.MaxTargetSpeed < v20 then
									n16 = tbl2.MaxTargetSpeed / v20
									x2 *= n16
									z2 *= n16
								end
							end
						end
						arg3.x = x2
						arg3.z = z2
						return reversalFactor
					end
					local x = assemblyLinearVelocity.X
					local z = assemblyLinearVelocity.Z
					if math.sqrt(x * x + z * z) < 1.5 then
						x = 0
						z = 0
					end
					arg3.x = x
					arg3.z = z
					return 1
				end
			else
				assemblyLinearVelocity = arg2.AssemblyLinearVelocity
			end
		else
			assemblyLinearVelocity = arg2.AssemblyLinearVelocity
		end
		local x = assemblyLinearVelocity.X
		local z = assemblyLinearVelocity.Z
		if not (math.sqrt(x * x + z * z) < 1.5) then
			arg3.x = x
			arg3.z = z
		else
			arg3.x = 0
			arg3.z = 0
		end
		return 1
	end
	local function fn12()
		local value = Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
		if type(value) ~= "number" then
			value = 0
		end
		return math.clamp(value / 1000, 0, 1)
	end
	local function fn13()
		local snapPool = w424ButcherSilent._snapPool
		if not snapPool then
			snapPool = {}
			for i = 1, 4 do
				snapPool[i] = { pos = vector, vx = 0, vz = 0, factor = 1, lead = 0 }
			end
			w424ButcherSilent._snapPool = snapPool
		end
		local snapIdx = w424ButcherSilent._snapIdx % #snapPool + 1
		w424ButcherSilent._snapIdx = snapIdx
		return snapPool[snapIdx]
	end
	local tbl6 = { x = 0, z = 0 }
	local function fn14()
		local target = w424ButcherSilent.Target
		if target and target.hrp.Parent then
			if not (target.hum.Health > 0) then
				w424ButcherSilent.Snap = nil
				return
			end
			local v6 = fn13()
			tbl6.x = 0
			tbl6.z = 0
			local v8 = fn11(target.key, target.hrp, tbl6)
			local position = target.hrp.Position
			v6.pos = Vector3.new(position.X, position.Y + tbl2.AimHeightOffset, position.Z)
			v6.vx = tbl6.x
			v6.vz = tbl6.z
			v6.factor = v8
			v6.lead = w424ButcherSilent.Lead
			w424ButcherSilent.Snap = v6
			return
		end
		w424ButcherSilent.Snap = nil
	end
	local function fn15()
		local currentCamera = Workspace.CurrentCamera
		local character = LocalPlayer.Character
		if character then
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			if humanoidRootPart then
				local position = humanoidRootPart.Position
				local x = position.X
				local n3 = position.Y + 1.5
				local z = position.Z
				local cands = w424ButcherSilent.Cands
				local n4 = #cands
				if n4 ~= 0 then
					local n5 = tbl2.MaxRange * tbl2.MaxRange
					local huge = math.huge
					local v6, v7
					local huge2 = math.huge
					local huge3 = math.huge
					local v8
					for i = 1, n4 do
						local v9 = cands[i]
						local position2 = v9.hrp.Position
						local n6 = position2.X - x
						local n7 = position2.Y - n3
						local n8 = position2.Z - z
						local n9 = n6 * n6 + n7 * n7 + n8 * n8
						if n9 <= n5 then
							if not (n9 < huge) then
								if not (n9 < huge2) then
									if n9 < huge3 then
										v7 = v9
										huge3 = n9
									end
								else
									v7 = v6
									huge3 = huge2
									v6 = v9
									huge2 = n9
								end
							else
								v7 = v6
								huge3 = huge2
								v6 = v8
								huge2 = huge
								v8 = v9
								huge = n9
							end
						end
					end
					if v8 then
						local filter = w424ButcherSilent._filter
						filter[1] = character
						filter[2] = currentCamera
						raycastParams.FilterDescendantsInstances = filter
						local vector2 = Vector3.new(x, n3, z)
						local function fn16(arg)
							local hit = Workspace:Raycast(vector2, arg.hrp.Position - vector2, raycastParams)
							if hit ~= nil and not hit.Instance:IsDescendantOf(arg.key) then
								return false
							end
							return true
						end
						if not fn16(v8, 256874071) then
							if v6 and fn16(v6, 256874071) then
								return v6
							end
							if v7 and fn16(v7, 256874071) then
								return v7
							end
						end
						return v8
					end
				end
			end
		end
		return nil
	end
	local function fn16(arg, arg2, arg3, arg4)
		local x = arg.pos.X
		local y = arg.pos.Y
		local z = arg.pos.Z
		local vx = arg.vx
		local vz = arg.vz
		local factor = arg.factor
		local lead = arg.lead
		local n3 = x - arg2
		local n4 = y - arg3
		local n5 = z - arg4
		local n6 = n3 * n3 + n4 * n4
		local projectileSpeed = tbl2.ProjectileSpeed
		local n7 = math.sqrt(n6 + n5 * n5) / projectileSpeed
		local n8 = x
		local n9 = z
		for i = 1, 4 do
			local n10 = math.min(n7 + lead, tbl2.MaxPredictTime) * factor
			n8 = x + vx * n10
			n9 = z + vz * n10
			local n11 = n8 - arg2
			local n12 = y - arg3
			local n13 = n9 - arg4
			local n14 = n11 * n11 + n12 * n12
			local projectileSpeed2 = tbl2.ProjectileSpeed
			n7 = math.sqrt(n14 + n13 * n13) / projectileSpeed2
		end
		return n8, y, n9
	end
	local function fn17(arg)
		local tbl7 = { n = arg.n }
		for i = 1, arg.n do
			tbl7[i] = arg[i]
		end
		return tbl7
	end
	local function fn18(arg, arg2)
		if w424ButcherSilent.Dead then
			return nil
		end
		local flowJoin2 = false
		local flowJoin8 = false
		local v6 = arg2[1]
		local now = os.clock()
		if typeof(v6) == "Vector3" then
			local flowJoin1 = false
			local flowJoin3 = false
			if w424ButcherSilent.LastSent then
				if v6 ~= w424ButcherSilent.LastSent then
					flowJoin1 = true
				elseif now - w424ButcherSilent.LastSentT < 0.15 then
					flowJoin3 = true
				else
					flowJoin1 = true
				end
			else
				flowJoin1 = true
			end
			if flowJoin1 then
				w424ButcherSilent.Fired = w424ButcherSilent.Fired + 1
				if w424ButcherSilent.Enabled then
					if v6 ~= "windup" then
						if w424ButcherSilent.Casting then
							w424ButcherSilent.CastUntil = now + tbl2.FaceHold
						end
						local snap = w424ButcherSilent.Snap
						if snap then
							local flowJoin4 = false
							local flowJoin5 = false
							local v7 = arg2[3]
							local x, y, z
							if type(v7) ~= "table" then
								flowJoin4 = true
							else
								local origin = v7.Origin
								if typeof(origin) ~= "Vector3" then
									flowJoin4 = true
								else
									x = origin.X
									y = origin.Y
									z = origin.Z
									if x then
										flowJoin5 = true
									else
										flowJoin4 = true
									end
								end
							end
							if flowJoin4 then
								local camPos = w424ButcherSilent.CamPos
								if camPos then
									x = camPos.X
									y = camPos.Y
									z = camPos.Z
									flowJoin5 = true
								else
									return nil
								end
							end
							if flowJoin5 then
								local v8, v9, v10 = fn16(snap, x, y, z)
								local n3 = v8 - x
								local n4 = v9 - y
								local n5 = v10 - z
								local v11 = math.sqrt(n3 * n3 + n4 * n4 + n5 * n5)
								if v11 ~= v11 then
									flowJoin8 = true
								elseif not (v11 < 0.5) then
									if v11 ~= math.huge then
										local n6 = n3 / v11
										local n7 = n4 / v11
										local n8 = n5 / v11
										local n9, n10, n11
										if not (v6.Magnitude > 0.001) then
											n9 = n6
											n10 = n7
											n11 = n8
										else
											local magnitude = v6.Magnitude
											n9 = v6.X / magnitude
											n10 = v6.Y / magnitude
											n11 = v6.Z / magnitude
										end
										if w424ButcherSilent.MaxAngle < 180 then
											local flowJoin6 = false
											local n12 = n9 * n6 + n10 * n7 + n11 * n8
											local n13, n14, n15
											if n12 > 1 then
												if w424ButcherSilent.MaxAngle < math.deg(math.acos(1)) then
													n13 = n6 - n9 * 1
													n14 = n7 - n10 * 1
													n15 = n11 * 1
													flowJoin6 = true
												end
											elseif not (n12 < -1) then
												if w424ButcherSilent.MaxAngle < math.deg(math.acos(n12)) then
													n13 = n6 - n9 * n12
													n14 = n7 - n10 * n12
													n15 = n11 * n12
													flowJoin6 = true
												end
											elseif w424ButcherSilent.MaxAngle < math.deg(math.acos(-1)) then
												n13 = n6 - n9 * -1
												n14 = n7 - n10 * -1
												n15 = n11 * -1
												flowJoin6 = true
											end
											if flowJoin6 then
												local n16 = n8 - n15
												local v12 = math.sqrt(n13 * n13 + n14 * n14 + n16 * n16)
												if v12 > 0.0001 then
													local n17 = n13 / v12
													local n18 = n14 / v12
													local n19 = n16 / v12
													local v13 = math.rad(w424ButcherSilent.MaxAngle)
													local v14 = math.cos(v13)
													local v15 = math.sin(v13)
													local n20 = n9 * v14 + n17 * v15
													local n21 = n10 * v14 + n18 * v15
													local n22 = n11 * v14 + n19 * v15
													local v16 = math.sqrt(n20 * n20 + n21 * n21 + n22 * n22)
													n6 = n20 / v16
													n7 = n21 / v16
													n8 = n22 / v16
												end
											end
										end
										local vector2 = Vector3.new(n6, n7, n8)
										local v12 = fn17(arg2)
										v12[1] = vector2
										local character = LocalPlayer.Character
										w424ButcherSilent.Changed = w424ButcherSilent.Changed + 1
										w424ButcherSilent.LastSent = vector2
										w424ButcherSilent.LastSentT = now
										local pending = { t = now, remote = arg, orig = arg2, dev = 0 }
										local attribute
										if character then
											attribute = character:GetAttribute(tbl2.CooldownAttribute)
											if not attribute then
												attribute = nil
											end
										end
										pending.a = attribute
										pending.b = LocalPlayer:GetAttribute(tbl2.CooldownAttribute)
										w424ButcherSilent.Pending = pending
										return v12
									end
									flowJoin8 = true
								else
									flowJoin8 = true
								end
							end
						else
							flowJoin3 = true
						end
					else
						flowJoin2 = true
					end
				else
					flowJoin8 = true
				end
			end
			if flowJoin3 then
				return nil
			end
		elseif w424ButcherSilent.Enabled then
			if v6 ~= "windup" then
				return nil
			end
			flowJoin2 = true
		else
			flowJoin8 = true
		end
		if flowJoin2 then
			w424ButcherSilent.Casting = true
			w424ButcherSilent.CastUntil = now + tbl2.CastTimeout
			return nil
		end
		if flowJoin8 then
			return nil
		end
	end
	local v6, v7
	local function fn19(arg, ...)
		local v8 = table.pack(...)
		if not w424ButcherSilent.Bypass and not checkcaller() and w424ButcherSilent.Enabled then
			local v9 = ...
			local v10, ok, result
			if typeof(v9) == "Vector3" or v9 == "windup" then
				v10 = table.pack(table.unpack(v8, 1, v8.n))
				ok, result = pcall(fn18, arg, v10)
				if ok and result then
					return w424Hooks.fire(arg, table.unpack(result, 1, result.n))
				end
			end
			return w424Hooks.fire(arg, table.unpack(v8, 1, v8.n))
		end
		return w424Hooks.fire(arg, ...)
	end
	local function fn20()
		if not v7 and v6 then
			v7 = genv.__W424Hooks.on(v6, "FireServer", fn19)
			w424ButcherSilent.Bypass = false
			w424ButcherSilent.HookOk = true
			return
		end
	end
	local function fn21()
		if v7 then
			pcall(function()
				v7:Disconnect()
			end)
			v7 = nil
			return
		end
		w424ButcherSilent.Bypass = true
	end
	task.spawn(function()
		local remotes = ReplicatedStorage:WaitForChild("Remotes", 5)
		v6 = remotes and remotes:FindFirstChild(tbl2.RemoteName, true)
		if v6 and w424ButcherSilent.Enabled then
			fn20()
			return
		end
	end)
	local function fn22()
		if not w424ButcherSilent.Dead and tbl2.FaceTarget then
			local now, character, humanoid, position, v8, v9, v10, n3, n4, lookVector, lookVector2, n5, v11
			if w424ButcherSilent.Casting or w424ButcherSilent.FaceActive then
				now = os.clock()
				if w424ButcherSilent.Casting and w424ButcherSilent.CastUntil <= now then
					w424ButcherSilent.Casting = false
				end
				character = LocalPlayer.Character
				if character then
					humanoid = character:FindFirstChildOfClass("Humanoid")
					character = character:FindFirstChild("HumanoidRootPart")
				else
					humanoid = character
				end
				if w424ButcherSilent.Enabled then
					if w424ButcherSilent.Casting then
						if w424ButcherSilent.Snap ~= nil then
							if humanoid then
								if character then
									if not w424ButcherSilent.FaceActive then
										w424ButcherSilent.FaceActive = true
										w424ButcherSilent.SavedAuto = humanoid.AutoRotate
									end
									humanoid.AutoRotate = false
									position = character.Position
									v8, v9, v10 = fn16(w424ButcherSilent.Snap, position.X, position.Y + 1.5, position.Z)
									n3 = v8 - position.X
									n4 = v10 - position.Z
									if math.sqrt(n3 * n3 + n4 * n4) > 0.5 then
										lookVector = character.CFrame.LookVector
										lookVector2 = CFrame.lookAt(position, Vector3.new(position.X + n3, position.Y, position.Z + n4)).LookVector
										n5 = math.clamp(lookVector.X * lookVector2.X + lookVector.Z * lookVector2.Z, -1, 1)
										if math.deg(math.acos(n5)) > 3 then
											v11 = lookVector:Lerp(lookVector2, 0.2)
											if v11.Magnitude > 0.01 then
												character.CFrame = CFrame.lookAt(position, position + Vector3.new(v11.X, 0, v11.Z))
											end
										end
									end
								elseif w424ButcherSilent.FaceActive then
									w424ButcherSilent.FaceActive = false
									if humanoid then
										humanoid.AutoRotate = w424ButcherSilent.SavedAuto ~= false
										return
									end
								end
							elseif w424ButcherSilent.FaceActive then
								w424ButcherSilent.FaceActive = false
								if humanoid then
									humanoid.AutoRotate = w424ButcherSilent.SavedAuto ~= false
									return
								end
							end
						elseif w424ButcherSilent.FaceActive then
							w424ButcherSilent.FaceActive = false
							if humanoid then
								humanoid.AutoRotate = w424ButcherSilent.SavedAuto ~= false
								return
							end
						end
					elseif w424ButcherSilent.FaceActive then
						w424ButcherSilent.FaceActive = false
						if humanoid then
							humanoid.AutoRotate = w424ButcherSilent.SavedAuto ~= false
							return
						end
					end
				elseif w424ButcherSilent.FaceActive then
					w424ButcherSilent.FaceActive = false
					if humanoid then
						humanoid.AutoRotate = w424ButcherSilent.SavedAuto ~= false
						return
					end
				end
			end
		end
	end
	local function fn23()
		local n3 = 0
		local n4 = 0
		while not w424ButcherSilent.Dead do
			task.wait(tbl2.TickRate)
			if not w424ButcherSilent.Dead then
				if w424ButcherSilent.Enabled then
					local now = os.clock()
					local currentCamera = Workspace.CurrentCamera
					if currentCamera then
						w424ButcherSilent.CamPos = currentCamera.CFrame.Position
					end
					if tbl2.PingRefresh <= now - w424ButcherSilent._nextPing then
						w424ButcherSilent._nextPing = now
						w424ButcherSilent.PingSec = fn12()
						local extraLead = tbl2.ExtraLead
						w424ButcherSilent.Lead = math.clamp(w424ButcherSilent.PingSec / 2, 0, 0.25) + extraLead
					end
					if tbl2.CandRefresh <= now - n3 then
						local cands = w424ButcherSilent.Cands
						local v8 = fn10()
						w424ButcherSilent.Cands = v8
						if cands then
							fn9(cands)
						end
						local tbl7 = {}
						for i = 1, #v8 do
							tbl7[v8[i].key] = true
						end
						for k in pairs(tbl3) do
							if not tbl7[k] then
								tbl3[k] = nil
							end
						end
						w424ButcherSilent.Target = fn15()
						local target = w424ButcherSilent.Target
						if target then
							local v9 = fn3(target.key)
							local position = target.hrp.Position
							fn4(v9, position.X, position.Y, position.Z, now)
						end
						n3 = now
					end
					local target = w424ButcherSilent.Target
					if target and target.hrp.Parent then
						local v8 = fn3(target.key)
						local position = target.hrp.Position
						fn4(v8, position.X, position.Y, position.Z, now)
					end
					if tbl2.VelRefresh <= now - n4 then
						fn14()
						n4 = now
					end
					fn22()
				else
					task.wait(0.25)
				end
				continue
			end
			break
		end
	end
	table.insert(w424ButcherSilent.Conns, { Disconnect = function()
		w424ButcherSilent.Dead = true
	end })
	task.spawn(fn23)
	LocalPlayer.CharacterAdded:Connect(function()
		w424ButcherSilent.Casting = false
		w424ButcherSilent.FaceActive = false
		tbl3 = {}
		v = nil
	end)
	w424ButcherSilent.Destroy = function()
		w424ButcherSilent.Dead = true
		pcall(function()
			if w424ButcherSilent.FaceActive then
				local character = LocalPlayer.Character
				if character then
					local humanoid = character:FindFirstChildOfClass("Humanoid")
					if humanoid then
						humanoid.AutoRotate = w424ButcherSilent.SavedAuto ~= false
						return
					end
				end
			end
		end)
		fn21()
		for _, conn in ipairs(w424ButcherSilent.Conns) do
			pcall(function()
				conn:Disconnect()
			end)
		end
		w424ButcherSilent.Conns = {}
		tbl3 = {}
		tbl5 = {}
	end
	local v8 = tbl.Killer:AddSection("Silent Aim Butcher")
	v8:AddToggle({
		Title = "Enable Butcher Silent Aim",
		Content = "Auto aim ChainThrow ke survivor",
		Default = false,
		Keybind = true,
		Callback = function(enabled)
			w424ButcherSilent.Enabled = enabled
			if enabled then
				if v6 then
					w424ButcherSilent.Bypass = false
					fn20()
					if w424ButcherSilent.HookOk then
						tbl3 = {}
						v = nil
						w424ButcherSilent._nextPing = 0
						notif("Butcher Aim: ON")
						return
					end
					notif("Butcher Aim: Hook gagal! Executor gak support.")
					w424ButcherSilent.Enabled = false
					return
				end
				notif("Butcher Aim: Remote belum siap, coba lagi.")
				w424ButcherSilent.Enabled = false
				return
			end
			fn21()
			w424ButcherSilent.Snap = nil
			w424ButcherSilent.Target = nil
			w424ButcherSilent.Cands = {}
			tbl3 = {}
			notif("Butcher Aim: OFF")
		end,
	})
	v8:AddSlider({
		Title = "Range Studs",
		Min = 50,
		Max = 500,
		Default = 220,
		Rounding = 0,
		Callback = function(maxRange)
			tbl2.MaxRange = maxRange
		end,
	})
	v8:AddSlider({
		Title = "Predict Time",
		Min = 0.1,
		Max = 1.5,
		Default = 0.6,
		Rounding = 2,
		Callback = function(maxPredictTime)
			tbl2.MaxPredictTime = maxPredictTime
		end,
	})
end
local Players_ = game:GetService("Players")
local RunService_ = game:GetService("RunService")
game:GetService("UserInputService")
local localPlayer, CoreGui_, genv2, tbl2, tbl3, tbl4, flag3, tbl5, obj, tbl6, n, spearthrow, vfx
local connection, fn3, fn4, fn5, fn6
do
	local ReplicatedStorage_ = game:GetService("ReplicatedStorage")
	localPlayer = Players_.LocalPlayer
	CoreGui_ = game:GetService("CoreGui")
	if getgenv then
		genv2 = getgenv() or _G
	else
		genv2 = _G
	end
	if genv2.__SILENTAIM_CLEANUP then
		pcall(genv2.__SILENTAIM_CLEANUP)
	end
	genv2.__SILENTAIM_CALIB = nil
	local silentaimCalib = { ver = 2, g = nil, speed = nil, bySpeed = {}, count = 0 }
	genv2.__SILENTAIM_CALIB = silentaimCalib
	tbl2 = {
		DEFAULT_SILENT = true,
		DEFAULT_VISUAL = true,
		DEFAULT_FOV = 35,
		PROJECTILE_GRAVITY = 96,
		DEFAULT_SPEED = 185,
		AIM_OFFSET_Y = 0,
		PREDICT_MOVEMENT = true,
		PREDICT_MAX_TIME = 2.2,
		MAX_PREDICT_SPEED = 60,
		MAX_TARGET_DISTANCE = 900,
		TARGET_STALE_TIME = 0.3,
		TARGET_HYSTERESIS = 3,
		LEAD_PING_MULT = 2.2,
		EXTRA_LEAD = 0.12,
		VELOCITY_SMOOTH = 0.25,
		ZIGZAG_WINDOW = 0.5,
		ZIGZAG_DEADZONE = 0.35,
		ZIGZAG_FULL = 1.2,
		ZIGZAG_LEAD_MIN = 0.4,
		AUTO_CALIBRATE = false,
		HOLD_VALID = 0.6,
		JOB_TIMEOUT = 2,
		PICK_RADIUS = 90,
		PICK_WINDOW = 0.8,
		PICK_MIN_RATIO = 0.15,
		STEER_DELAY = 0.3,
		STEER_MAX_TIME = 5,
		STEER_MAX_TIME_CAP = 20,
		STEER_TURN_RATE = 40,
		STEER_NEAR_DIST = 60,
		STEER_STOP_DIST = 2.5,
		MIN_SPEED_RATIO = 0.4,
		MIN_STEER_SPEED = 30,
		LOG_TO_CONSOLE = false,
		SPEED_BOOST = 1.6,
		STEER_SPEED_BOOST = 1.5,
		COLOR_MAIN = Color3.new(1, 0, 0),
		COLOR_GHOST = Color3.new(0.58823531866073608, 0.58823531866073608, 0.58823531866073608),
		PREVIEW = true,
		PREVIEW_POINTS = 24,
		PREVIEW_AFTER = 0.8,
	}
	tbl3 = { silent = tbl2.DEFAULT_SILENT, visual = tbl2.DEFAULT_VISUAL, fov = tbl2.DEFAULT_FOV }
	tbl4 = {
		target = nil,
		prevRoot = nil,
		updatedAt = 0,
		list = {},
		holding = false,
		holdStart = nil,
		lastHold = 0,
		lastHoldEnd = nil,
		job = nil,
		steer = nil,
		thrownRoot = nil,
		thrownName = nil,
		armedUntil = 0,
	}
	flag3 = false
	tbl5 = {}
	local obj2 = setmetatable({}, { __mode = "k" })
	local obj3 = setmetatable({}, { __mode = "k" })
	obj = setmetatable({}, { __mode = "k" })
	tbl6 = {}
	n = 0
	spearthrow = nil
	vfx = nil
	connection = nil
	fn3 = function()
		if not connection and not flag3 then
			connection = workspace.DescendantAdded:Connect(function(R)local v=os.clock();if v> tbl4 .armedUntil then return;end;if R:IsA("BasePart")then  tbl6 [# tbl6 +1]={part=R,t=v};if# tbl6 >200 then table.remove( tbl6 ,1);end;end;end)
			return
		end
	end
	fn4 = function(arg)
		if notif then
			pcall(notif, arg, 2)
			return
		end
		print("[Veil]", arg)
	end
	fn5 = function()
		local ok, result = pcall(function()
			return localPlayer:GetNetworkPing()
		end)
		if ok and type(result) == "number" then
			n = math.clamp(result, 0, 0.4)
			return
		end
		n = 0
	end
	fn6 = function()
		local remotes = ReplicatedStorage_:FindFirstChild("Remotes")
		if remotes then
			local killers = remotes:FindFirstChild("Killers")
			if killers then
				local veil = killers:FindFirstChild("Veil")
				if veil then
					spearthrow = veil:FindFirstChild("Spearthrow")
					vfx = veil:FindFirstChild("vfx")
					return
				end
			end
		end
	end
	local function fn7(arg, arg2)
		local v = obj2[arg]
		if v then
			if v.isKiller then
				return true
			end
			if arg2 - v.t < 5 then
				return false
			end
		end
		local playerFromCharacter = Players_:GetPlayerFromCharacter(arg)
		if playerFromCharacter then
			local team = playerFromCharacter.Team
			if team and team.Name == "Killer" then
				obj2[arg] = { isKiller = true, t = arg2 }
				return true
			end
		end
		local flag4 = arg:FindFirstChild("Lookscriptkiller", true) ~= nil
		obj2[arg] = { isKiller = flag4, t = arg2 }
		return flag4
	end
	local function fn8(arg)
		local model = arg:FindFirstAncestorOfClass("Model")
		local flag4 = model ~= nil
		if flag4 then
			return model:FindFirstChildOfClass("Humanoid") ~= nil
		end
		return flag4
	end
	local function fn9()
		if tbl2.PROJECTILE_GRAVITY ~= nil then
			return tbl2.PROJECTILE_GRAVITY
		end
		local g = silentaimCalib.g
		if g then
			return g
		end
		return workspace.Gravity
	end
	local function fn10()
		return tbl2.DEFAULT_SPEED
	end
	local function fn11(arg)
		if tbl4.holding and tbl4.holdStart then
			return math.clamp(arg - tbl4.holdStart, 0, 10)
		end
		if tbl4.lastHoldEnd and arg - tbl4.lastHoldEnd <= tbl2.HOLD_VALID then
			return math.clamp(tbl4.lastHold or 0, 0, 10)
		end
		return 0
	end
	local function fn12(arg)
		if typeof(arg) ~= "Vector3" then
			return nil
		end
		local character = localPlayer.Character
		if character then
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			if humanoidRootPart and (arg - humanoidRootPart.Position).Magnitude > 25 then
				return humanoidRootPart.Position + Vector3.new(0, 1.5, 0)
			end
		end
		return arg
	end
	local function fn13(arg, arg2)
		local hist = arg.hist
		local n3 = arg2 - tbl2.ZIGZAG_WINDOW
		while #hist > 0 do
			if hist[1].t < n3 then
				table.remove(hist, 1)
				continue
			end
			break
		end
		local n4 = #hist
		if not (n4 < 4) and not (hist[n4].t - hist[1].t < 0.2) then
			local t = hist[1].t
			local x = hist[1].x
			local z = hist[1].z
			local n7 = n4 + 0
			local n8 = 1 - 1 + 1
			local n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, sqrt, n22, n23
			if 1 <= n4 then
				local n24 = hist[1].t - t
				local n25 = hist[1].x - x
				local n26 = hist[1].z - z
				local n27 = 0 + n24
				local n28 = 0 + n24 * n24
				local n29 = 0 + n25
				local n30 = 0 + n24 * n25
				local n31 = 0 + n26
				local n32 = 0 + n24 * n26
				while true do
					n8 += 1
					local n33, n34, n35
					if 1 <= 0 then
						if n8 >= n7 then
							n33 = hist[n8].t - t
							n34 = hist[n8].x - x
							n35 = hist[n8].z - z
							n27 += n33
							n28 += n33 * n33
							n29 += n34
							n30 += n33 * n34
							n31 += n35
							n32 += n33 * n35
							continue
						end
						break
					end
					if not (n8 <= n7) then
						break
					end
					n33 = hist[n8].t - t
					n34 = hist[n8].x - x
					n35 = hist[n8].z - z
					n27 += n33
					n28 += n33 * n33
					n29 += n34
					n30 += n33 * n34
					n31 += n35
					n32 += n33 * n35
				end
				local n33 = n4 * n28 - n27 * n27
				if not (math.abs(n33) < 1e-09) then
					n9 = (n4 * n30 - n27 * n29) / n33
					n10 = (n29 - n9 * n27) / n4
					n11 = (n4 * n32 - n27 * n31) / n33
					local n34 = n31 - n11 * n27
					n12 = n34 / n4
					n13 = n4 + 0
					n14 = 1 - 1 + 1
					if 1 <= n4 then
						n15 = hist[1].t - t
						n16 = hist[1].x - x - n10 + n9 * n15
						n17 = hist[1].z - z - n12 + n11 * n15
						n18 = 0 + n16 * n16
						while true do
							n19 = n18 + n17 * n17
							n14 += 1
							if 1 <= 0 then
								if n14 >= n13 then
									n20 = hist[n14].t - t
									n21 = hist[n14].x - x - n10 + n9 * n20
									n17 = hist[n14].z - z - n12 + n11 * n20
									n18 = n19 + n21 * n21
									continue
								end
								break
							end
							if not (n14 <= n13) then
								break
							end
							n20 = hist[n14].t - t
							n21 = hist[n14].x - x - n10 + n9 * n20
							n17 = hist[n14].z - z - n12 + n11 * n20
							n18 = n19 + n21 * n21
						end
						sqrt = math.sqrt
						n22 = n19 / n4
					else
						sqrt = math.sqrt
						n22 = 0 / n4
					end
					n23 = math.clamp(1 - (sqrt(n22) - tbl2.ZIGZAG_DEADZONE) / math.max(tbl2.ZIGZAG_FULL - tbl2.ZIGZAG_DEADZONE, 0.01), 0, 1)
					return Vector3.new(n9, 0, n11), n23
				end
			else
				local n24 = n4 * 0 - 0
				if not (math.abs(n24) < 1e-09) then
					n9 = (n4 * 0 - 0) / n24
					n10 = (0 - n9 * 0) / n4
					n11 = (n4 * 0 - 0) / n24
					n12 = (0 - n11 * 0) / n4
					n13 = n4 + 0
					n14 = 1 - 1 + 1
					if 1 <= n4 then
						n15 = hist[1].t - t
						n16 = hist[1].x - x - n10 + n9 * n15
						n17 = hist[1].z - z - n12 + n11 * n15
						n18 = 0 + n16 * n16
						while true do
							n19 = n18 + n17 * n17
							n14 += 1
							if 1 <= 0 then
								if n14 >= n13 then
									n20 = hist[n14].t - t
									n21 = hist[n14].x - x - n10 + n9 * n20
									n17 = hist[n14].z - z - n12 + n11 * n20
									n18 = n19 + n21 * n21
									continue
								end
								break
							end
							if not (n14 <= n13) then
								break
							end
							n20 = hist[n14].t - t
							n21 = hist[n14].x - x - n10 + n9 * n20
							n17 = hist[n14].z - z - n12 + n11 * n20
							n18 = n19 + n21 * n21
						end
						sqrt = math.sqrt
						n22 = n19 / n4
					else
						sqrt = math.sqrt
						n22 = 0 / n4
					end
					n23 = math.clamp(1 - (sqrt(n22) - tbl2.ZIGZAG_DEADZONE) / math.max(tbl2.ZIGZAG_FULL - tbl2.ZIGZAG_DEADZONE, 0.01), 0, 1)
					return Vector3.new(n9, 0, n11), n23
				end
			end
		end
		return nil, 1
	end
	local function fn14(arg, t)
		local position = arg.Position
		local tbl7 = obj3[arg]
		if not tbl7 then
			tbl7 = { pos = position, t = t, vel = Vector3.zero, hist = {}, pred = nil, stable = 1 }
			obj3[arg] = tbl7
		end
		local magnitude = (position - tbl7.pos).Magnitude
		if not (magnitude > 15) then
			table.insert(tbl7.hist, { t = t, x = position.X, z = position.Z })
			local v, v6 = fn13(tbl7, t)
			tbl7.pred = v
			tbl7.stable = v6
			if not (magnitude < 0.001) then
				local n3 = t - tbl7.t
				if not (n3 <= 0) and not (n3 > 0.35) then
					local n4 = (position - tbl7.pos) / n3
					if not (n4.Magnitude > 180) then
						tbl7.vel = tbl7.vel:Lerp(n4, 1 - (1 - tbl2.VELOCITY_SMOOTH) ^ (n3 * 60))
					else
						tbl7.vel = Vector3.zero
					end
				else
					tbl7.vel = Vector3.zero
					tbl7.pos = position
					tbl7.t = t
					return tbl7.vel
				end
				tbl7.pos = position
				tbl7.t = t
				return tbl7.vel
			end
			if t - tbl7.t > 0.15 then
				tbl7.vel = Vector3.zero
			end
			return tbl7.vel
		end
		tbl7.hist = { { t = t, x = position.X, z = position.Z } }
		tbl7.vel = Vector3.zero
		tbl7.pred = nil
		tbl7.stable = 1
		tbl7.pos = position
		tbl7.t = t
		return tbl7.vel
	end
	local function fn15(arg, arg2, arg3, arg4, arg5, arg6)
		local n3 = (arg3 - arg).Magnitude / arg2
		local unit
		local n4 = arg3
		for i = 1, 8 do
			n4 = arg3 + arg4 * (math.min(n3, tbl2.PREDICT_MAX_TIME) + arg6)
			local n5 = n4 - arg
			local vector = Vector3.new(n5.X, 0, n5.Z)
			local magnitude = vector.Magnitude
			local y = n5.Y
			if not (magnitude < 0.01) then
				if not (arg5 <= 0) then
					local n6 = arg2 * arg2
					local n7 = n6 * n6 - arg5 * (arg5 * magnitude * magnitude + 2 * y * n6)
					if not (n7 >= 0) then
						unit = n5.Unit
						n3 = n5.Magnitude / arg2
					else
						local v = math.atan((n6 - math.sqrt(n7)) / arg5 * magnitude)
						local vector2 = Vector3.new
						unit = vector / magnitude * math.cos(v) + vector2(0, math.sin(v), 0)
						local n8 = arg2 * math.cos(v)
						if n8 > 0.01 then
							n3 = magnitude / n8
						end
					end
					continue
				end
				unit = n5.Unit
				n3 = n5.Magnitude / arg2
			else
				local vector2 = Vector3.new
				local n6
				if y >= 0 then
					n6 = 1
				else
					n6 = -1
				end
				unit = vector2(0, n6, 0)
				n3 = math.abs(y) / arg2
			end
		end
		if unit and unit.X == unit.X and unit.Y == unit.Y and unit.Z == unit.Z then
			return unit, n4
		end
		return nil
	end
	local function fn16(arg)
		local v = arg[1]
		if type(v) ~= "table" then
			if typeof(v) ~= "Vector3" then
				return nil
			end
			local v6 = arg[2]
			if type(v6) ~= "number" then
				return nil
			end
			if not (v6 <= 1) then
				return { tbl = false, dir = v, origin = arg[3], speed = v6 }
			end
		else
			local direction = v.Direction
			local origin = v.Origin
			if typeof(direction) ~= "Vector3" then
				return nil
			end
			if typeof(origin) == "Vector3" then
				local speed = v.Speed
				if type(speed) ~= "number" or speed <= 1 then
					speed = nil
				end
				return { tbl = true, dir = direction, origin = origin, speed = speed }
			end
		end
		return nil
	end
	local function fn17(arg, arg2, direction, speed)
		if arg2.tbl then
			local tbl7 = {}
			for k, v in pairs(arg[1]) do
				tbl7[k] = v
			end
			tbl7.Direction = direction
			if speed and type(arg[1].Speed) == "number" then
				tbl7.Speed = speed
			end
			arg[1] = tbl7
			return
		end
		arg[1] = direction
		if speed then
			arg[2] = speed
		end
	end
	local function fn18(arg)
		if tbl3.silent then
			local target = tbl4.target
			if target then
				local updatedAt = tbl4.updatedAt
				if not (tbl2.TARGET_STALE_TIME < os.clock() - updatedAt) then
					local root = target.root
					if root and root.Parent then
						local v = fn12(arg.origin)
						if not v then
							return nil
						end
						if type(arg.speed) ~= "number" then
							return nil
						end
						if not (arg.speed <= 1) then
							local speed = arg.speed
							if arg.fromArgs then
								speed = arg.speed * tbl2.SPEED_BOOST
							end
							local v6 = fn9()
							local stable = target.stable
							local n4
							local n3 = n * tbl2.LEAD_PING_MULT + tbl2.EXTRA_LEAD
							local zigzagLeadMin = tbl2.ZIGZAG_LEAD_MIN
							if stable then
								n4 = (1 - tbl2.ZIGZAG_LEAD_MIN) * stable
							else
								n4 = (1 - tbl2.ZIGZAG_LEAD_MIN) * 1
							end
							local n5 = n3 * (zigzagLeadMin + n4)
							local v7 = fn15(v, speed, root.Position + Vector3.new(0, tbl2.AIM_OFFSET_Y, 0), target.hv or Vector3.zero, v6, n5)
							if v7 then
								if arg.fromArgs then
									speed = speed or nil
								else
									speed = nil
									arg.boostedSpeed = speed
									tbl4.thrownRoot = root
									tbl4.thrownName = target.name
									return v7
								end
								arg.boostedSpeed = speed
								tbl4.thrownRoot = root
								tbl4.thrownName = target.name
								return v7
							end
							return nil
						end
					end
				end
			end
		end
		return nil
	end
	local function fn19(arg)
		local v = fn12(arg.origin)
		local speed = arg.speed
		if v and type(speed) == "number" and not (speed <= 1) then
			local flag4 = tbl3.silent and tbl4.thrownRoot ~= nil
			if not tbl2.AUTO_CALIBRATE and not flag4 then
				return
			end
			local now = os.clock()
			local v6 = tbl4
			local job = {
				t0 = now,
				origin = v,
				speed = speed,
				charge = arg.charge or 0,
				dir = arg.dir,
				cands = {},
				part = nil,
				firstT = 0,
				samples = {},
			}
			local thrownRoot
			if flag4 then
				thrownRoot = tbl4.thrownRoot or nil
			else
				job.root = thrownRoot
				job.name = tbl4.thrownName
				v6.job = job
				tbl4.steer = nil
				tbl4.armedUntil = now + 3
				fn3()
				return
			end
			job.root = thrownRoot
			job.name = tbl4.thrownName
			v6.job = job
			tbl4.steer = nil
			tbl4.armedUntil = now + 3
			fn3()
			return
		end
	end
	local function fn20()
		if spearthrow and vfx then
			local function fn21(arg, ...)
				if not flag3 and not checkcaller() then
					local v = table.pack(...)
					tbl4.thrownRoot = nil
					tbl4.thrownName = nil
					local ok, result = pcall(fn16, v)
					if ok and result then
						local v6 = fn11(os.clock())
						if fn11 then
							result.charge = v6
							result.fromArgs = result.speed ~= nil
							ok = result.speed
						end
						if not ok then
							result.speed = fn10(result.charge)
						end
						local ok2, result2 = pcall(fn18, result)
						if ok2 and result2 then
							pcall(fn17, v, result, result2, result.boostedSpeed)
						end
						pcall(fn19, result)
					end
					return w424Hooks.fire(arg, table.unpack(v, 1, v.n))
				end
				return w424Hooks.fire(arg, ...)
			end
			genv.__W424Hooks.on(spearthrow, "FireServer", fn21)
			local function fn22(arg, arg2, arg3, holding, ...)
				if not flag3 and not checkcaller() and type(holding) == "boolean" then
					local now = os.clock()
					if holding then
						if not tbl4.holding then
							tbl4.holdStart = now
						end
					elseif tbl4.holding and tbl4.holdStart then
						tbl4.lastHold = now - tbl4.holdStart
						tbl4.lastHoldEnd = now
					end
					tbl4.holding = holding
					tbl4.armedUntil = now + 3
					fn3()
				end
				local fire = w424Hooks.fire
				local v = table.pack(...)
				v.n = 5 + v.n - 1
				table.move(v, 1, v.n, 5, v)
				v[1] = arg
				v[2] = arg2
				v[3] = arg3
				v[4] = holding
				return fire(table.unpack(v, 1, v.n))
			end
			genv.__W424Hooks.on(vfx, "FireServer", fn22)
			return 175776010, true
		end
		return 175776010, false
	end
	local function fn21(arg, arg2)
		local samples = arg.samples
		local n3 = #samples
		local n4
		if n3 >= 2 then
			local n5 = samples[n3].t - samples[1].t
			if n5 > 0.05 then
				n4 = (samples[n3].pos - samples[1].pos).Magnitude / n5
			end
		end
		if tbl3.silent and arg.root and arg.root.Parent and arg.part and arg.part.Parent then
			if n4 then
				if n4 < tbl2.MIN_STEER_SPEED then
					return
				end
			else
				n4 = arg.speed
			end
			tbl4.steer = {
				part = arg.part,
				root = arg.root,
				name = arg.name,
				t0 = arg2,
				maxTime = math.clamp((arg.root.Position - arg.part.Position).Magnitude / math.max(n4, 1) * 2 + 1.5, tbl2.STEER_MAX_TIME, tbl2.STEER_MAX_TIME_CAP),
				speed = n4,
				minSpeed = n4 * tbl2.MIN_SPEED_RATIO,
				slow = 0,
			}
			return
		end
	end
	local function fn22(arg, arg2)
		for i = 1, #tbl6 do
			local v = tbl6[i]
			local part = v.part
			if part and part.Parent and arg.t0 - tbl2.PICK_WINDOW <= v.t and not obj[part] and not arg.cands[part] and not fn8(part) and (part.Position - arg.origin).Magnitude <= tbl2.PICK_RADIUS then
				arg.cands[part] = { pos = part.Position, t = arg2 }
			end
		end
		local n3 = 0
		local v
		for k, cand in pairs(arg.cands) do
			if k.Parent then
				local n4 = arg2 - cand.t
				if n4 >= 0.1 then
					local n5 = (k.Position - cand.pos).Magnitude / n4
					if n3 < n5 then
						n3 = n5
						v = k
					end
				end
			else
				arg.cands[k] = nil
			end
		end
		if v and math.max(10, arg.speed * tbl2.PICK_MIN_RATIO) <= n3 then
			return v
		end
		return nil
	end
	local function fn23(firstT)
		for i = #tbl6, 1, -1 do
			if firstT - tbl6[i].t > 4 then
				table.remove(tbl6, i)
			end
		end
		local job = tbl4.job
		if job then
			if job.part then
				local part = job.part
				if not part.Parent then
					tbl4.job = nil
					fn21(job, firstT)
					return
				end
				local position = part.Position
				if (position - job.samples[#job.samples].pos).Magnitude > 0.001 then
					table.insert(job.samples, { t = firstT - job.firstT, pos = position })
				end
				if tbl2.STEER_DELAY <= firstT - job.firstT then
					tbl4.job = nil
					fn21(job, firstT)
					return
				end
			else
				if tbl2.JOB_TIMEOUT < firstT - job.t0 then
					tbl4.job = nil
					return
				end
				local v = fn22(job, firstT)
				if v then
					job.part = v
					job.firstT = firstT
					obj[v] = true
					table.insert(job.samples, { t = 0, pos = v.Position })
					return
				end
			end
		end
	end
	local function fn24()
		tbl4.steer = nil
	end
	local function fn25(arg, arg2)
		local steer = tbl4.steer
		if steer then
			local part = steer.part
			local root = steer.root
			if part and part.Parent and root and root.Parent and not (steer.maxTime < arg - steer.t0) and tbl3.silent then
				local position = part.Position
				local magnitude = (root.Position - position).Magnitude
				if not (magnitude <= tbl2.STEER_STOP_DIST) then
					local v = obj3[root]
					local vector = Vector3.zero
					local anchored, assemblyLinearVelocity, n3, n4, predictMaxTime, n5, n6, unit, unit2, v6, n7, n8, v7, speed, magnitude2
					if tbl2.PREDICT_MOVEMENT then
						vector = Vector3.zero
						local n9, zigzagLeadMin, n10
						if v then
							local vector2 = Vector3.new(v.vel.X, 0, v.vel.Z)
							local stable = v.stable
							if stable then
								if v.pred then
									vector = v.pred:Lerp(vector2, stable)
								else
									vector = vector2
								end
								if vector.Magnitude < 1 and stable > 0.6 then
									local function fn26()
										return root.AssemblyLinearVelocity
									end
									local ok, result = pcall(fn26)
									if ok and typeof(result) == "Vector3" then
										vector = Vector3.new(result.X, 0, result.Z):Lerp(vector, 0.3)
									end
								end
								if tbl2.MAX_PREDICT_SPEED < vector.Magnitude then
									vector = vector.Unit * tbl2.MAX_PREDICT_SPEED
								end
								anchored = part.Anchored
								local speed2 = steer.speed
								if anchored then
									n3 = speed2 * tbl2.STEER_SPEED_BOOST
									n9 = n * tbl2.LEAD_PING_MULT + tbl2.EXTRA_LEAD
									zigzagLeadMin = tbl2.ZIGZAG_LEAD_MIN
									n10 = (1 - tbl2.ZIGZAG_LEAD_MIN) * stable
									n4 = n9 * (zigzagLeadMin + n10)
									predictMaxTime = tbl2.PREDICT_MAX_TIME
									n5 = math.min(magnitude / math.max(n3, 1), predictMaxTime)
									n6 = root.Position + Vector3.new(0, tbl2.AIM_OFFSET_Y, 0) + vector * (n5 + n4) - position
									if not (n6.Magnitude < 0.001) then
										unit = n6.Unit
										if assemblyLinearVelocity then
											unit2 = assemblyLinearVelocity.Unit
											v6 = math.acos(math.clamp(unit2:Dot(unit), -1, 1))
											n7 = tbl2.STEER_TURN_RATE * arg2
											if not (tbl2.STEER_NEAR_DIST < magnitude) or not (n7 < v6) or not (v6 > 0) then
												if anchored then
													n8 = position + unit * math.min(n3 * arg2, magnitude)
													part.CFrame = CFrame.new(n8, n8 + unit)
													return
												end
											else
												v7 = unit2:Lerp(unit, n7 / v6)
												if v7.Magnitude > 0.001 then
													unit = v7.Unit
													if anchored then
														n8 = position + unit * math.min(n3 * arg2, magnitude)
														part.CFrame = CFrame.new(n8, n8 + unit)
														return
													end
													part.AssemblyLinearVelocity = unit * n3
													return
												end
												if anchored then
													n8 = position + unit * math.min(n3 * arg2, magnitude)
													part.CFrame = CFrame.new(n8, n8 + unit)
													return
												end
											end
											part.AssemblyLinearVelocity = unit * n3
											return
										elseif anchored then
											n8 = position + unit * math.min(n3 * arg2, magnitude)
											part.CFrame = CFrame.new(n8, n8 + unit)
											return
										end
										part.AssemblyLinearVelocity = unit * n3
										return
									end
								else
									assemblyLinearVelocity = part.AssemblyLinearVelocity
									local magnitude3 = assemblyLinearVelocity.Magnitude
									if not (magnitude3 < steer.minSpeed) then
										steer.slow = 0
										n3 = math.max(magnitude3, steer.speed * 0.9) * tbl2.STEER_SPEED_BOOST
										n9 = n * tbl2.LEAD_PING_MULT + tbl2.EXTRA_LEAD
										zigzagLeadMin = tbl2.ZIGZAG_LEAD_MIN
										n10 = (1 - tbl2.ZIGZAG_LEAD_MIN) * stable
										n4 = n9 * (zigzagLeadMin + n10)
										predictMaxTime = tbl2.PREDICT_MAX_TIME
										n5 = math.min(magnitude / math.max(n3, 1), predictMaxTime)
										n6 = root.Position + Vector3.new(0, tbl2.AIM_OFFSET_Y, 0) + vector * (n5 + n4) - position
										if not (n6.Magnitude < 0.001) then
											unit = n6.Unit
											if assemblyLinearVelocity then
												unit2 = assemblyLinearVelocity.Unit
												v6 = math.acos(math.clamp(unit2:Dot(unit), -1, 1))
												n7 = tbl2.STEER_TURN_RATE * arg2
												if not (tbl2.STEER_NEAR_DIST < magnitude) then
													if anchored then
														n8 = position + unit * math.min(n3 * arg2, magnitude)
														part.CFrame = CFrame.new(n8, n8 + unit)
														return
													end
													part.AssemblyLinearVelocity = unit * n3
													return
												end
												if not (n7 < v6) then
													if anchored then
														n8 = position + unit * math.min(n3 * arg2, magnitude)
														part.CFrame = CFrame.new(n8, n8 + unit)
														return
													end
													part.AssemblyLinearVelocity = unit * n3
													return
												end
												if not (v6 > 0) then
													if anchored then
														n8 = position + unit * math.min(n3 * arg2, magnitude)
														part.CFrame = CFrame.new(n8, n8 + unit)
														return
													end
													part.AssemblyLinearVelocity = unit * n3
													return
												end
												v7 = unit2:Lerp(unit, n7 / v6)
												if not (v7.Magnitude > 0.001) then
													if anchored then
														n8 = position + unit * math.min(n3 * arg2, magnitude)
														part.CFrame = CFrame.new(n8, n8 + unit)
														return
													end
													part.AssemblyLinearVelocity = unit * n3
													return
												end
												unit = v7.Unit
												if anchored then
													n8 = position + unit * math.min(n3 * arg2, magnitude)
													part.CFrame = CFrame.new(n8, n8 + unit)
													return
												end
											elseif anchored then
												n8 = position + unit * math.min(n3 * arg2, magnitude)
												part.CFrame = CFrame.new(n8, n8 + unit)
												return
											end
											part.AssemblyLinearVelocity = unit * n3
											return
										end
									else
										steer.slow = steer.slow + arg2
										if steer.slow > 0.25 then
											fn24()
											return
										end
									end
								end
								return
							end
							if v.pred then
								vector = v.pred:Lerp(vector2, 1)
							else
								vector = vector2
							end
							if vector.Magnitude < 1 then
								local function fn26()
									return root.AssemblyLinearVelocity
								end
								local ok, result = pcall(fn26)
								if ok and typeof(result) == "Vector3" then
									vector = Vector3.new(result.X, 0, result.Z):Lerp(vector, 0.3)
								end
							end
							if not (tbl2.MAX_PREDICT_SPEED < vector.Magnitude) then
								anchored = part.Anchored
								speed = steer.speed
								if not anchored then
									assemblyLinearVelocity = part.AssemblyLinearVelocity
									magnitude2 = assemblyLinearVelocity.Magnitude
									if magnitude2 < steer.minSpeed then
										steer.slow = steer.slow + arg2
										if not (steer.slow > 0.25) then
											return
										end
										fn24()
										return
									end
									steer.slow = 0
									speed = math.max(magnitude2, steer.speed * 0.9)
								end
								n3 = speed * tbl2.STEER_SPEED_BOOST
								n9 = n * tbl2.LEAD_PING_MULT + tbl2.EXTRA_LEAD
								zigzagLeadMin = tbl2.ZIGZAG_LEAD_MIN
								n10 = (1 - tbl2.ZIGZAG_LEAD_MIN) * 1
								n4 = n9 * (zigzagLeadMin + n10)
								predictMaxTime = tbl2.PREDICT_MAX_TIME
								n5 = math.min(magnitude / math.max(n3, 1), predictMaxTime)
								n6 = root.Position + Vector3.new(0, tbl2.AIM_OFFSET_Y, 0) + vector * (n5 + n4) - position
								if not (n6.Magnitude < 0.001) then
									unit = n6.Unit
									if assemblyLinearVelocity then
										unit2 = assemblyLinearVelocity.Unit
										v6 = math.acos(math.clamp(unit2:Dot(unit), -1, 1))
										n7 = tbl2.STEER_TURN_RATE * arg2
										if not (tbl2.STEER_NEAR_DIST < magnitude) then
											if anchored then
												n8 = position + unit * math.min(n3 * arg2, magnitude)
												part.CFrame = CFrame.new(n8, n8 + unit)
												return
											end
											part.AssemblyLinearVelocity = unit * n3
											return
										end
										if not (n7 < v6) then
											if anchored then
												n8 = position + unit * math.min(n3 * arg2, magnitude)
												part.CFrame = CFrame.new(n8, n8 + unit)
												return
											end
											part.AssemblyLinearVelocity = unit * n3
											return
										end
										if not (v6 > 0) then
											if anchored then
												n8 = position + unit * math.min(n3 * arg2, magnitude)
												part.CFrame = CFrame.new(n8, n8 + unit)
												return
											end
											part.AssemblyLinearVelocity = unit * n3
											return
										end
										v7 = unit2:Lerp(unit, n7 / v6)
										if not (v7.Magnitude > 0.001) then
											if anchored then
												n8 = position + unit * math.min(n3 * arg2, magnitude)
												part.CFrame = CFrame.new(n8, n8 + unit)
												return
											end
											part.AssemblyLinearVelocity = unit * n3
											return
										end
										unit = v7.Unit
									end
									if anchored then
										n8 = position + unit * math.min(n3 * arg2, magnitude)
										part.CFrame = CFrame.new(n8, n8 + unit)
										return
									end
									part.AssemblyLinearVelocity = unit * n3
								end
								return
							end
							vector = vector.Unit * tbl2.MAX_PREDICT_SPEED
							anchored = part.Anchored
							speed = steer.speed
							if not anchored then
								assemblyLinearVelocity = part.AssemblyLinearVelocity
								magnitude2 = assemblyLinearVelocity.Magnitude
								if magnitude2 < steer.minSpeed then
									steer.slow = steer.slow + arg2
									if not (steer.slow > 0.25) then
										return
									end
									fn24()
									return
								end
								steer.slow = 0
								speed = math.max(magnitude2, steer.speed * 0.9)
							end
							n3 = speed * tbl2.STEER_SPEED_BOOST
							n9 = n * tbl2.LEAD_PING_MULT + tbl2.EXTRA_LEAD
							zigzagLeadMin = tbl2.ZIGZAG_LEAD_MIN
							n10 = (1 - tbl2.ZIGZAG_LEAD_MIN) * 1
							n4 = n9 * (zigzagLeadMin + n10)
							predictMaxTime = tbl2.PREDICT_MAX_TIME
							n5 = math.min(magnitude / math.max(n3, 1), predictMaxTime)
							n6 = root.Position + Vector3.new(0, tbl2.AIM_OFFSET_Y, 0) + vector * (n5 + n4) - position
							if not (n6.Magnitude < 0.001) then
								unit = n6.Unit
								if assemblyLinearVelocity then
									unit2 = assemblyLinearVelocity.Unit
									v6 = math.acos(math.clamp(unit2:Dot(unit), -1, 1))
									n7 = tbl2.STEER_TURN_RATE * arg2
									if not (tbl2.STEER_NEAR_DIST < magnitude) then
										if anchored then
											n8 = position + unit * math.min(n3 * arg2, magnitude)
											part.CFrame = CFrame.new(n8, n8 + unit)
											return
										end
										part.AssemblyLinearVelocity = unit * n3
										return
									end
									if not (n7 < v6) then
										if anchored then
											n8 = position + unit * math.min(n3 * arg2, magnitude)
											part.CFrame = CFrame.new(n8, n8 + unit)
											return
										end
										part.AssemblyLinearVelocity = unit * n3
										return
									end
									if not (v6 > 0) then
										if anchored then
											n8 = position + unit * math.min(n3 * arg2, magnitude)
											part.CFrame = CFrame.new(n8, n8 + unit)
											return
										end
										part.AssemblyLinearVelocity = unit * n3
										return
									end
									v7 = unit2:Lerp(unit, n7 / v6)
									if not (v7.Magnitude > 0.001) then
										if anchored then
											n8 = position + unit * math.min(n3 * arg2, magnitude)
											part.CFrame = CFrame.new(n8, n8 + unit)
											return
										end
										part.AssemblyLinearVelocity = unit * n3
										return
									end
									unit = v7.Unit
								end
								if anchored then
									n8 = position + unit * math.min(n3 * arg2, magnitude)
									part.CFrame = CFrame.new(n8, n8 + unit)
									return
								end
								part.AssemblyLinearVelocity = unit * n3
							end
							return
						end
						anchored = part.Anchored
						speed = steer.speed
						if not anchored then
							assemblyLinearVelocity = part.AssemblyLinearVelocity
							magnitude2 = assemblyLinearVelocity.Magnitude
							if magnitude2 < steer.minSpeed then
								steer.slow = steer.slow + arg2
								if not (steer.slow > 0.25) then
									return
								end
								fn24()
								return
							end
							steer.slow = 0
							speed = math.max(magnitude2, steer.speed * 0.9)
						end
						n3 = speed * tbl2.STEER_SPEED_BOOST
						n9 = n * tbl2.LEAD_PING_MULT + tbl2.EXTRA_LEAD
						zigzagLeadMin = tbl2.ZIGZAG_LEAD_MIN
						n10 = (1 - tbl2.ZIGZAG_LEAD_MIN) * 1
						n4 = n9 * (zigzagLeadMin + n10)
						predictMaxTime = tbl2.PREDICT_MAX_TIME
						n5 = math.min(magnitude / math.max(n3, 1), predictMaxTime)
						n6 = root.Position + Vector3.new(0, tbl2.AIM_OFFSET_Y, 0) + vector * (n5 + n4) - position
						if not (n6.Magnitude < 0.001) then
							unit = n6.Unit
							if assemblyLinearVelocity then
								unit2 = assemblyLinearVelocity.Unit
								v6 = math.acos(math.clamp(unit2:Dot(unit), -1, 1))
								n7 = tbl2.STEER_TURN_RATE * arg2
								if not (tbl2.STEER_NEAR_DIST < magnitude) then
									if anchored then
										n8 = position + unit * math.min(n3 * arg2, magnitude)
										part.CFrame = CFrame.new(n8, n8 + unit)
										return
									end
									part.AssemblyLinearVelocity = unit * n3
									return
								end
								if not (n7 < v6) then
									if anchored then
										n8 = position + unit * math.min(n3 * arg2, magnitude)
										part.CFrame = CFrame.new(n8, n8 + unit)
										return
									end
									part.AssemblyLinearVelocity = unit * n3
									return
								end
								if not (v6 > 0) then
									if anchored then
										n8 = position + unit * math.min(n3 * arg2, magnitude)
										part.CFrame = CFrame.new(n8, n8 + unit)
										return
									end
									part.AssemblyLinearVelocity = unit * n3
									return
								end
								v7 = unit2:Lerp(unit, n7 / v6)
								if not (v7.Magnitude > 0.001) then
									if anchored then
										n8 = position + unit * math.min(n3 * arg2, magnitude)
										part.CFrame = CFrame.new(n8, n8 + unit)
										return
									end
									part.AssemblyLinearVelocity = unit * n3
									return
								end
								unit = v7.Unit
							end
							if anchored then
								n8 = position + unit * math.min(n3 * arg2, magnitude)
								part.CFrame = CFrame.new(n8, n8 + unit)
								return
							end
							part.AssemblyLinearVelocity = unit * n3
						end
						return
					end
					anchored = part.Anchored
					speed = steer.speed
					if not anchored then
						assemblyLinearVelocity = part.AssemblyLinearVelocity
						magnitude2 = assemblyLinearVelocity.Magnitude
						if magnitude2 < steer.minSpeed then
							steer.slow = steer.slow + arg2
							if not (steer.slow > 0.25) then
								return
							end
							fn24()
							return
						end
						steer.slow = 0
						speed = math.max(magnitude2, steer.speed * 0.9)
					end
					n3 = speed * tbl2.STEER_SPEED_BOOST
					n4 = (n * tbl2.LEAD_PING_MULT + tbl2.EXTRA_LEAD) * (tbl2.ZIGZAG_LEAD_MIN + (1 - tbl2.ZIGZAG_LEAD_MIN) * 1)
					predictMaxTime = tbl2.PREDICT_MAX_TIME
					n5 = math.min(magnitude / math.max(n3, 1), predictMaxTime)
					n6 = root.Position + Vector3.new(0, tbl2.AIM_OFFSET_Y, 0) + vector * (n5 + n4) - position
					if not (n6.Magnitude < 0.001) then
						unit = n6.Unit
						if assemblyLinearVelocity then
							unit2 = assemblyLinearVelocity.Unit
							v6 = math.acos(math.clamp(unit2:Dot(unit), -1, 1))
							n7 = tbl2.STEER_TURN_RATE * arg2
							if not (tbl2.STEER_NEAR_DIST < magnitude) then
								if anchored then
									n8 = position + unit * math.min(n3 * arg2, magnitude)
									part.CFrame = CFrame.new(n8, n8 + unit)
									return
								end
								part.AssemblyLinearVelocity = unit * n3
								return
							end
							if not (n7 < v6) then
								if anchored then
									n8 = position + unit * math.min(n3 * arg2, magnitude)
									part.CFrame = CFrame.new(n8, n8 + unit)
									return
								end
								part.AssemblyLinearVelocity = unit * n3
								return
							end
							if not (v6 > 0) then
								if anchored then
									n8 = position + unit * math.min(n3 * arg2, magnitude)
									part.CFrame = CFrame.new(n8, n8 + unit)
									return
								end
								part.AssemblyLinearVelocity = unit * n3
								return
							end
							v7 = unit2:Lerp(unit, n7 / v6)
							if not (v7.Magnitude > 0.001) then
								if anchored then
									n8 = position + unit * math.min(n3 * arg2, magnitude)
									part.CFrame = CFrame.new(n8, n8 + unit)
									return
								end
								part.AssemblyLinearVelocity = unit * n3
								return
							end
							unit = v7.Unit
						end
						if anchored then
							n8 = position + unit * math.min(n3 * arg2, magnitude)
							part.CFrame = CFrame.new(n8, n8 + unit)
							return
						end
						part.AssemblyLinearVelocity = unit * n3
					end
					return
				end
			end
			fn24()
		end
	end
	local function fn26(updatedAt)
		local list = tbl4.list
		for i = #list, 1, -1 do
			list[i] = nil
		end
		local currentCamera = workspace.CurrentCamera
		if currentCamera then
			local cFrame = currentCamera.CFrame
			local position = cFrame.Position
			local lookVector = cFrame.LookVector
			local huge = math.huge
			local v
			for _, player in ipairs(Players_:GetPlayers()) do
				if player ~= localPlayer then
					local character = player.Character
					if character then
						local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
						local humanoid = character:FindFirstChildOfClass("Humanoid")
						if humanoidRootPart and humanoid and humanoid.Health > 0 and not fn7(character, updatedAt) and not player:GetAttribute("IsDead") and not character:GetAttribute("IsCarried") and not character:GetAttribute("IsHooked") then
							local n3 = humanoidRootPart.Position - position
							local magnitude = n3.Magnitude
							if magnitude > 0.5 and magnitude <= tbl2.MAX_TARGET_DISTANCE then
								local v6 = math.deg(math.acos(math.clamp(lookVector:Dot(n3 / magnitude), -1, 1)))
								local v7 = fn14(humanoidRootPart, updatedAt)
								local v8 = obj3[humanoidRootPart]
								local tbl7, vector, assemblyLinearVelocity
								if v8 then
									local stable = v8.stable
									if stable then
										local vector2 = Vector3.new(v7.X, 0, v7.Z)
										if v8.pred then
											vector2 = v8.pred:Lerp(vector2, stable)
										end
										if vector2.Magnitude < 1 and stable > 0.6 then
											local assemblyLinearVelocity2 = humanoidRootPart.AssemblyLinearVelocity
											vector2 = Vector3.new(assemblyLinearVelocity2.X, 0, assemblyLinearVelocity2.Z):Lerp(vector2, 0.3)
										end
										if tbl2.PREDICT_MOVEMENT then
											if tbl2.MAX_PREDICT_SPEED < vector2.Magnitude then
												vector2 = vector2.Unit * tbl2.MAX_PREDICT_SPEED
											end
										else
											vector2 = Vector3.zero
										end
										tbl7 = {
											root = humanoidRootPart,
											name = player.Name,
											dist = magnitude,
											angle = v6,
											hv = vector2,
											stable = stable,
										}
									else
										vector = Vector3.new(v7.X, 0, v7.Z)
										if v8 and v8.pred then
											vector = v8.pred:Lerp(vector, 1)
										end
										if vector.Magnitude < 1 then
											assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity
											vector = Vector3.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z):Lerp(vector, 0.3)
										end
										if tbl2.PREDICT_MOVEMENT then
											if tbl2.MAX_PREDICT_SPEED < vector.Magnitude then
												vector = vector.Unit * tbl2.MAX_PREDICT_SPEED
											end
										else
											vector = Vector3.zero
										end
										tbl7 = {
											root = humanoidRootPart,
											name = player.Name,
											dist = magnitude,
											angle = v6,
											hv = vector,
											stable = 1,
										}
									end
								else
									vector = Vector3.new(v7.X, 0, v7.Z)
									if v8 and v8.pred then
										vector = v8.pred:Lerp(vector, 1)
									end
									if vector.Magnitude < 1 then
										assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity
										vector = Vector3.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z):Lerp(vector, 0.3)
									end
									if tbl2.PREDICT_MOVEMENT then
										if tbl2.MAX_PREDICT_SPEED < vector.Magnitude then
											vector = vector.Unit * tbl2.MAX_PREDICT_SPEED
										end
									else
										vector = Vector3.zero
									end
									tbl7 = {
										root = humanoidRootPart,
										name = player.Name,
										dist = magnitude,
										angle = v6,
										hv = vector,
										stable = 1,
									}
								end
								table.insert(list, tbl7)
								if v6 <= tbl3.fov and v6 < huge then
									huge = v6
									v = tbl7
								end
							end
						end
					end
				end
			end
			local prevRoot = tbl4.prevRoot
			if v then
				if prevRoot then
					if v.root ~= prevRoot then
						for i = 1, #list do
							local v6 = list[i]
							if v6.root == prevRoot and v6.angle <= tbl3.fov and v6.angle - huge < tbl2.TARGET_HYSTERESIS then
								v = v6
								break
							end
						end
					end
				elseif not v then
					tbl4.target = nil
					return
				end
			elseif not v then
				tbl4.target = nil
				return
			end
			tbl4.target = v
			tbl4.prevRoot = v.root
			tbl4.updatedAt = updatedAt
			return
		end
		tbl4.target = nil
	end
	local highlight = Instance.new("Highlight")
	highlight.Name = "VD_VeilTarget"
	highlight.FillColor = tbl2.COLOR_MAIN
	highlight.OutlineColor = Color3.new(1, 1, 1)
	highlight.FillTransparency = 0.5
	highlight.OutlineTransparency = 0
	local flag4 = false
	local frame, frame2, v6, frame3
	local flag5 = true
	local n3 = 150
	local function fn27()
		local fovCircleGuiStandalone = CoreGui_:FindFirstChild("FOVCircleGui_Standalone")
		if not fovCircleGuiStandalone then
			fovCircleGuiStandalone = Instance.new("ScreenGui")
			fovCircleGuiStandalone.Name = "FOVCircleGui_Standalone"
			fovCircleGuiStandalone.Parent = CoreGui_
			fovCircleGuiStandalone.ResetOnSpawn = false
			fovCircleGuiStandalone.IgnoreGuiInset = true
		end
		local veilFOVFrame = fovCircleGuiStandalone:FindFirstChild("VeilFOVFrame")
		if veilFOVFrame then
			veilFOVFrame:Destroy()
		end
		frame3 = Instance.new("Frame")
		frame3.Name = "VeilFOVFrame"
		frame3.BackgroundTransparency = 1
		frame3.AnchorPoint = Vector2.new(0.5, 0.5)
		frame3.Position = UDim2.new(0.5, 0, 0.5, 0)
		frame3.Visible = false
		frame3.Parent = fovCircleGuiStandalone
		Instance.new("UICorner", frame3).CornerRadius = UDim.new(1, 0)
		local uiStroke = Instance.new("UIStroke", frame3)
		uiStroke.Color = tbl2.COLOR_MAIN
		uiStroke.Thickness = 1.5
	end
	fn27()
	local function fn28()
		local veilTrackerGui = CoreGui_:FindFirstChild("VeilTrackerGui")
		if veilTrackerGui then
			veilTrackerGui:Destroy()
		end
		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "VeilTrackerGui"
		screenGui.IgnoreGuiInset = true
		screenGui.ResetOnSpawn = false
		screenGui.Parent = CoreGui_
		frame = Instance.new("Frame")
		frame.Name = "Line"
		frame.AnchorPoint = Vector2.new(0.5, 0.5)
		frame.BackgroundColor3 = tbl2.COLOR_MAIN
		frame.BackgroundTransparency = 0.15
		frame.BorderSizePixel = 0
		frame.Visible = false
		frame.Parent = screenGui
		frame2 = Instance.new("Frame")
		frame2.Name = "Dot"
		frame2.AnchorPoint = Vector2.new(0.5, 0.5)
		frame2.Size = UDim2.new(0, 10, 0, 10)
		frame2.BackgroundColor3 = tbl2.COLOR_MAIN
		frame2.BorderSizePixel = 0
		frame2.Visible = false
		frame2.Parent = screenGui
		Instance.new("UICorner", frame2).CornerRadius = UDim.new(1, 0)
	end
	fn28(471401960)
	local function fn29()
		if frame then
			frame.Visible = false
		end
		if frame2 then
			frame2.Visible = false
		end
	end
	local function fn30(arg)
		local parent = arg.Parent
		if parent and parent:IsA("Model") then
			local ok, result = pcall(function()
				return parent:GetBoundingBox()
			end)
			if ok and typeof(result) == "CFrame" then
				return result.Position
			end
		end
		return arg.Position
	end
	local folder
	local tbl7 = {}
	local v7
	local flag6 = false
	local function fn31()
		if folder then
			return true
		end
		local function fn32(size)
			local part = Instance.new("Part")
			part.Anchored = true
			part.CanCollide = false
			part.CanQuery = false
			part.CanTouch = false
			part.CastShadow = false
			part.Material = Enum.Material.SmoothPlastic
			part.Color = tbl2.COLOR_GHOST
			part.Transparency = 0.45
			part.Size = size
			obj[part] = true
			return 488259473, part
		end
		folder = Instance.new("Folder")
		folder.Name = "VD_VeilPreview"
		tbl7 = {}
		for i = 1, tbl2.PREVIEW_POINTS do
			local _, v = fn32(Vector3.new(0.4, 0.4, 0.4), 259829829)
			v.Shape = Enum.PartType.Ball
			v.Transparency = 0.55
			v.Parent = folder
			tbl7[i] = v
		end
		v7 = select(2, fn32(Vector3.new(0.35, 0.35, 4.5), 259829829))
		v7.Parent = folder
		return true
	end
	local function fn32()
		if flag6 then
			flag6 = false
			if folder then
				folder.Parent = nil
				return
			end
		end
	end
	local function fn33(arg)
		if tbl2.PREVIEW and tbl3.silent then
			local holding = tbl4.holding or tbl4.lastHoldEnd ~= nil and arg - tbl4.lastHoldEnd <= tbl2.PREVIEW_AFTER
			local target = tbl4.target
			if holding and target and target.root and target.root.Parent then
				local character = localPlayer.Character
				if character then
					local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
					local currentCamera = workspace.CurrentCamera
					if humanoidRootPart and currentCamera then
						local n6 = humanoidRootPart.Position + Vector3.new(0, 1.5, 0)
						local n7 = tbl2.DEFAULT_SPEED * tbl2.SPEED_BOOST
						local v = fn9()
						local stable = target.stable
						local n9
						local n8 = n * tbl2.LEAD_PING_MULT + tbl2.EXTRA_LEAD
						local zigzagLeadMin = tbl2.ZIGZAG_LEAD_MIN
						if stable then
							n9 = (1 - tbl2.ZIGZAG_LEAD_MIN) * stable
						else
							n9 = (1 - tbl2.ZIGZAG_LEAD_MIN) * 1
						end
						local n10 = n8 * (zigzagLeadMin + n9)
						local v8, v9 = fn15(n6, n7, target.root.Position + Vector3.new(0, tbl2.AIM_OFFSET_Y, 0), target.hv or Vector3.zero, v, n10)
						if v8 and v9 then
							if fn31() then
								local n11 = v9 - n6
								local magnitude = Vector3.new(n11.X, 0, n11.Z).Magnitude
								local n12 = n7 * math.sqrt(v8.X * v8.X + v8.Z * v8.Z)
								local n13
								if not (n12 > 0.01) then
									n13 = n11.Magnitude / n7
								else
									n13 = magnitude / n12
								end
								local previewPoints = tbl2.PREVIEW_POINTS
								for i = 1, previewPoints do
									local n14 = n13 * i / previewPoints
									tbl7[i].CFrame = CFrame.new(n6 + v8 * n7 * n14 + Vector3.new(0, -0.5 * v * n14 * n14, 0))
								end
								local n14 = n6 + v8 * n7 * n13 + Vector3.new(0, -0.5 * v * n13 * n13, 0)
								local n15 = v8 * n7 + Vector3.new(0, -v * n13, 0)
								if not (n15.Magnitude > 0.01) then
									v7.CFrame = CFrame.new(n14)
								else
									v7.CFrame = CFrame.lookAt(n14, n14 + n15)
								end
								if not flag6 then
									flag6 = true
									folder.Parent = currentCamera
									return
								end
							end
							return
						end
					end
				end
			end
		end
		return fn32()
	end
	local function silentaimCleanup()
		flag3 = true
		if connection then
			connection:Disconnect()
			connection = nil
		end
		for _, v in ipairs(tbl5) do
			pcall(function()
				v:Disconnect()
			end)
		end
		tbl5 = {}
		tbl4.target = nil
		tbl4.job = nil
		tbl4.steer = nil
		fn29()
		if v6 then
			v6:Destroy()
			v6 = nil
		end
		if highlight then
			highlight.Parent = nil
		end
		if folder then
			folder:Destroy()
			folder = nil
			tbl7 = {}
			v7 = nil
			flag6 = false
		end
	end
	genv2.__SILENTAIM_CLEANUP = silentaimCleanup
	fn6()
	if not (select(2, fn20(408071274))) then
		warn("[Veil] Silent aim TIDAK AKTIF — hook gagal. Executor lo gak support hookmetamethod/getrawmetatable.")
	end
	table.insert(tbl5, localPlayer.CharacterAdded:Connect(function()
		tbl4.holding = false
		tbl4.holdStart = nil
		tbl4.lastHoldEnd = nil
		tbl4.job = nil
		tbl4.steer = nil
	end))
	local n6 = 0
	local n7 = 0
	local n8 = 0
	table.insert(tbl5, RunService_.Heartbeat:Connect(function(R)
		local d = os.clock()
		if (d - n6) >= 0.5 then
			n6 = d
			fn5()
			if connection and (d > (tbl4.armedUntil + 0.5)) then
				connection:Disconnect()
				connection = nil
				local G = #tbl6
				for a = G, 1, -1 do
					tbl6[a] = nil
				end
			end
		end
		if (d - n7) >= 1 then
			n7 = d
			if not spearthrow or not spearthrow.Parent or not vfx or not (vfx.Parent) then
				fn6()
			end
		end
		if tbl4.holding then
			tbl4.armedUntil = d + 2
			fn3()
		end
		local G = localPlayer.Character
		local a = tbl3.silent and (((tbl4.holding or (tbl4.job ~= nil)) or (tbl4.steer ~= nil)) or ((G ~= nil) and (G:GetAttribute("spearmode") == true)))
		if a then
			if (d - n8) >= 0.033 then
				n8 = d
				fn26(d)
			end
		elseif tbl4.target or (#tbl4.list > 0) then
			tbl4.target = nil
			G = #tbl4.list
			for a = G, 1, -1 do
				tbl4.list[a] = nil
			end
		end
		if tbl4.job or (#tbl6 > 0) then
			G = pcall(fn23, d)
			if not G then
				tbl4.job = nil
			end
		end
		if tbl4.steer then
			G = pcall(fn25, d, R)
			if not G then
				fn24()
			end
		end
	end))
	local flag7 = false
	local v8
	table.insert(tbl5, RunService_.RenderStepped:Connect(function()
		local R, d = localPlayer.Character, tbl4.target
		local G = (R ~= nil) and (R:GetAttribute("spearmode") == true)
		local a = if R then if G then not G else not ((d and d.root) and d.root.Parent) else not R
		if a then
			fn32()
			if not flag7 then
				flag7 = true
				if frame3 then
					frame3.Visible = false
				end
				fn29()
				if highlight.Parent then
					highlight.Parent = nil
				end
				if v6 then
					v6:Destroy()
					v6 = nil
				end
			end
			return
		end
		flag7 = false
		a = workspace.CurrentCamera
		if not a then
			return
		end
		if frame3 then
			if flag5 then
				if G then
					if not (frame3.Visible) then
						frame3.Visible = true
					end
					if v8 ~= n3 then
						v8 = n3
						frame3.Size = UDim2.new(0, n3 * 2, 0, n3 * 2)
					end
				elseif frame3.Visible then
					frame3.Visible = false
				end
			elseif frame3.Visible then
				frame3.Visible = false
			end
		end
		pcall(fn33, os.clock())
		if (d and d.root) and d.root.Parent then
			G = d.root.Parent
			if highlight.Parent ~= G then
				highlight.Parent = G
			end
			if flag4 and frame then
				if if v6 then v6.Parent ~= d.root else not v6 then
					if v6 then
						v6:Destroy()
					end
					R = Instance.new("BillboardGui")
					R.Name = "VeilTrackerBillboard"
					R.Size = UDim2.fromOffset(14, 14)
					R.AlwaysOnTop = true
					R.LightInfluence = 0
					R.MaxDistance = 1000
					R.Adornee = d.root
					R.Parent = d.root
					local G = Instance.new("Frame")
					G.AnchorPoint = Vector2.new(0.5, 0.5)
					G.Position = UDim2.fromScale(0.5, 0.5)
					G.Size = UDim2.fromScale(1, 1)
					G.BackgroundTransparency = 1
					G.Parent = R
					Instance.new("UICorner", G).CornerRadius = UDim.new(1, 0)
					local v = Instance.new("UIStroke")
					v.Color = tbl2.COLOR_MAIN
					v.Thickness = 1
					v.Transparency = 0.1
					v.Parent = G
					v6 = R
				end
				local R = fn30(d.root)
				local G, v = a:WorldToViewportPoint(R)
				if v and G.Z > 0 then
					R = a.ViewportSize
					local a, v, t, w = R.X * 0.5, R.Y, G.X, G.Y
					local R, G = t - a, w - v
					local N = math.sqrt((R * R) + (G * G))
					frame.Size = UDim2.fromOffset(math.max(N, 1), 2)
					frame.Position = UDim2.fromOffset((a + t) * 0.5, (v + w) * 0.5)
					frame.Rotation = math.deg(math.atan2(G, R))
					frame.Visible = true
					if frame2 then
						frame2.Position = UDim2.fromOffset(t, w)
						frame2.Visible = true
					end
				else
					fn29()
				end
			else
				if v6 then
					v6:Destroy()
					v6 = nil
				end
				fn29()
			end
		else
			if highlight.Parent then
				highlight.Parent = nil
			end
			if v6 then
				v6:Destroy()
				v6 = nil
			end
			fn29()
		end
	end))
	local v = tbl.Killer:AddSection("Silent Aim Veil")
	v:AddToggle({
		Title = "Silent Aim",
		Content = "Auto aim spear ke survivor terdekat",
		Default = false,
		Keybind = true,
		Callback = function(silent)
			tbl3.silent = silent
			local silentAim
			if silent then
				silentAim = "ON"
			else
				silentAim = "OFF"
			end
			fn4("Silent Aim: " .. silentAim)
		end,
	})
	v:AddSlider({
		Title = "Spear",
		Min = 10,
		Max = 90,
		Default = 35,
		Callback = function(fov)
			tbl3.fov = fov
		end,
	})
	v:AddToggle({
		Title = "ESP Tracker",
		Content = "Garis + ring merah ke target",
		Default = false,
		Callback = function(arg)
			flag4 = arg
			local espTracker
			if arg then
				if arg then
					espTracker = "ON"
				else
					espTracker = "OFF"
				end
			else
				fn29()
				if v6 then
					v6:Destroy()
					v6 = nil
					espTracker = "OFF"
					fn4("ESP Tracker: " .. espTracker)
					return
				end
				espTracker = "OFF"
				if arg then
					espTracker = "ON"
				else
					fn4("ESP Tracker: " .. espTracker)
					return
				end
			end
			fn4("ESP Tracker: " .. espTracker)
		end,
	})
	v:AddToggle({
		Title = "Veil FOV Circle",
		Content = "Lingkaran merah saat spearmode",
		Default = true,
		Callback = function(arg)
			flag5 = arg
			local veilFovCircle
			if arg then
				veilFovCircle = "ON"
			else
				veilFovCircle = "OFF"
			end
			fn4("Veil FOV Circle: " .. veilFovCircle)
		end,
	})
	v:AddSlider({
		Title = "Veil FOV Radius",
		Min = 50,
		Max = 500,
		Default = 150,
		Callback = function(arg)
			n3 = arg
		end,
	})
end
do
	local flag4 = false
	KillerUtilitySection = tbl.Killer:AddSection("Killer Utility")
	local killerIndicators = workspace:FindFirstChild("KillerIndicators")
	local v
	if killerIndicators then
		v = killerIndicators
	else
		local folder = Instance.new("Folder")
		folder.Name = "KillerIndicators"
		folder.Parent = workspace
		v = folder
	end
	local color = Color3.new(0, 1, 1)
	local color2 = Color3.new(0, 1, 1)
	local killerIndicator = { Enabled = false, Line = true, Radius = false, Conn = nil, Cache = {} }
	local function fn7(arg)
		if arg then
			local playerFromCharacter = Players:GetPlayerFromCharacter(arg)
			if not playerFromCharacter then
				return arg.Name:lower():find("killer") ~= nil
			end
			local humanoid
			if playerFromCharacter.Team then
				if not playerFromCharacter.Team.Name:lower():find("killer") and playerFromCharacter:GetAttribute("IsKiller") ~= true then
					local str = arg.Name:lower()
					if not str:find("killer") then
						humanoid = arg:FindFirstChildOfClass("Humanoid")
						if humanoid and humanoid.WalkSpeed > 20 then
							return true
						end
						return false
					end
				end
				return true
			end
			if playerFromCharacter:GetAttribute("IsKiller") == true then
				return true
			end
			if arg.Name:lower():find("killer") then
				return true
			end
			humanoid = arg:FindFirstChildOfClass("Humanoid")
			if humanoid and humanoid.WalkSpeed > 20 then
				return true
			end
		end
		return false
	end
	local function createPart()
		local part = Instance.new("Part")
		part.Name = "LineKiller"
		part.Anchored = true
		part.CanCollide = false
		part.CanQuery = false
		part.CanTouch = false
		part.Material = Enum.Material.Neon
		part.Color = color2
		part.Transparency = 0.1
		part.Size = Vector3.new(0.15, 0.15, 10)
		part.Parent = v
		return part
	end
	local function createPart2()
		local part = Instance.new("Part")
		part.Name = "TriangleSolid"
		part.Anchored = true
		part.CanCollide = false
		part.CanQuery = false
		part.CanTouch = false
		part.Material = Enum.Material.Neon
		part.Color = color
		part.Transparency = 0.3
		part.Size = Vector3.new(1, 0.05, 1)
		local specialMesh = Instance.new("SpecialMesh")
		specialMesh.MeshType = Enum.MeshType.Wedge
		specialMesh.Scale = Vector3.one
		specialMesh.Parent = part
		part.Parent = v
		return part
	end
	local function fn8(arg)
		if not killerIndicator.Cache[arg] then
			killerIndicator.Cache[arg] = { line = createPart(), tri = createPart2() }
		end
		return killerIndicator.Cache[arg]
	end
	local function fn9(arg)
		local v6 = killerIndicator.Cache[arg]
		if v6 then
			if v6.line then
				v6.line:Destroy()
			end
			if v6.tri then
				v6.tri:Destroy()
			end
			killerIndicator.Cache[arg] = nil
		end
	end
	local function fn10()
		for k in pairs(killerIndicator.Cache) do
			fn9(k)
		end
		killerIndicator.Cache = {}
	end
	local function fn11(arg)
		local humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")
		local v6 = killerIndicator.Cache[arg]
		if v6 then
			if humanoidRootPart then
				local n4 = humanoidRootPart.Position + Vector3.new(0, 1.5, 0)
				local lookVector = humanoidRootPart.CFrame.LookVector
				local vector = Vector3.new(lookVector.X, 0, lookVector.Z)
				if vector.Magnitude < 0.001 then
					vector = Vector3.new(0, 0, -1)
				end
				local unit = vector.Unit
				local n5 = n4 + unit * 10
				if killerIndicator.Line then
					v6.line.Transparency = 0.1
					v6.line.Size = Vector3.new(0.15, 0.15, 10)
					v6.line.CFrame = CFrame.lookAt(n4 + unit * 5, n5)
				else
					v6.line.Transparency = 1
				end
				if killerIndicator.Radius then
					local n6 = humanoidRootPart.Position - Vector3.new(0, 2.8, 0)
					local rightVector = humanoidRootPart.CFrame.RightVector
					local n7 = n6 + unit * 8
					local magnitude = (n7 + rightVector * 3 - n7 - rightVector * 3).Magnitude
					local magnitude2 = (n6 - n7).Magnitude
					local n8 = (n6 + n7) / 2
					local unit2 = Vector3.new(unit.X, 0, unit.Z).Unit
					local unit3 = unit2:Cross(Vector3.new(0, 1, 0)).Unit
					v6.tri.Transparency = 0.3
					v6.tri.Size = Vector3.new(magnitude, 0.05, magnitude2)
					v6.tri.CFrame = CFrame.fromMatrix(n8, unit3, Vector3.new(0, 1, 0), -unit2)
					return
				end
				v6.tri.Transparency = 1
				return
			end
			v6.line.Transparency = 1
			v6.tri.Transparency = 1
		end
	end
	local function fn12()
		if killerIndicator.Conn then
			return
		end
		killerIndicator.Conn = RunService.RenderStepped:Connect(function()
			if killerIndicator.Enabled then
				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= LocalPlayer then
						local character = player.Character
						if character then
							if fn7(character) then
								fn8(character)
								fn11(character)
							elseif killerIndicator.Cache[character] then
								fn9(character)
							end
						elseif killerIndicator.Cache[character] then
							fn9(character)
						end
					end
				end
				for k in pairs(killerIndicator.Cache) do
					if not k.Parent then
						fn9(k)
					end
				end
			end
		end)
	end
	local function fn13()
		if killerIndicator.Conn then
			killerIndicator.Conn:Disconnect()
			killerIndicator.Conn = nil
		end
		fn10()
	end
	_G.KillerIndicator = killerIndicator
	KillerUtilitySection:AddToggle({
		Title = "Enable Killer Indicator",
		Content = "Tampilkan indikator killer",
		Default = false,
		Keybind = true,
		Callback = function(enabled)
			killerIndicator.Enabled = enabled
			if enabled then
				fn12()
				notif("Killer Indicator: ON")
				return
			end
			fn13()
			notif("Killer Indicator: OFF")
		end,
	})
	KillerUtilitySection:AddButton({
		Title = "Block All Vault",
		Callback = function()
			local vaultEvent = game:GetService("ReplicatedStorage").Remotes.Window.VaultEvent
			local n4 = 0
			local map = workspace:FindFirstChild("Map")
			if map then
				for _, descendant in ipairs(map:GetDescendants()) do
					if descendant.Name == "VaultTrigger" then
						local function fn14()
							vaultEvent:FireServer(descendant, true)
							n4 += 1
						end
						pcall(fn14)
					end
				end
				game.StarterGui:SetCore("SendNotification", { Title = "Anti Looping", Text = "Successfully Block " .. n4 .. " Vault!", Duration = 5 })
				return
			end
			game.StarterGui:SetCore("SendNotification", { Title = "Error", Text = "Map tidak ditemukan", Duration = 3 })
		end,
	})
	KillerUtilitySection:AddButton({
		Title = "Unblock All Vault",
		Callback = function()
			local vaultCompleteEvent = game:GetService("ReplicatedStorage").Remotes.Window.VaultCompleteEvent
			local n4 = 0
			local map = workspace:FindFirstChild("Map")
			if map then
				for _, descendant in ipairs(map:GetDescendants()) do
					if descendant.Name == "VaultPointInUse" then
						local parent = descendant.Parent
						if parent then
							local function fn14()
								vaultCompleteEvent:FireServer(parent, false)
								n4 += 1
							end
							pcall(fn14)
						end
					end
				end
				game.StarterGui:SetCore("SendNotification", { Title = "Anti Looping", Text = "Successfully Unblock " .. n4 .. " Vaults!", Duration = 5 })
				return
			end
			game.StarterGui:SetCore("SendNotification", { Title = "Error", Text = "Map tidak ditemukan", Duration = 3 })
		end,
	})
	KillerUtilitySection:AddToggle({
		Title = "Veil Prediction (Killer)",
		Content = "Garis lintasan tombak saat charge (khusus Veil)",
		Default = false,
		Premium = true,
		Keybind = true,
		Callback = function(selfOnly)
			local w424VeilPredict = getgenv().W424_VeilPredict
			if w424VeilPredict then
				w424VeilPredict.Config.SelfOnly = selfOnly
				w424VeilPredict.Config.AlwaysDashed = selfOnly
				w424VeilPredict.SetEnabled(selfOnly)
				local veilPrediction
				if selfOnly then
					veilPrediction = "ON"
				else
					veilPrediction = "OFF"
				end
				notif("Veil Prediction: " .. veilPrediction)
				return
			end
			notif("Veil Prediction belum ter-load")
		end,
	})
	local n4 = 40
	local folder, part
	local tbl7 = {}
	local v6, connection2
	local tbl8 = {}
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	local function fn14()
		if folder and folder.Parent then
			return
		end
		folder = Instance.new("Folder")
		folder.Name = "W424_HiddenPredict"
		folder.Parent = workspace
		tbl7 = {}
		part = Instance.new("Part")
		part.Shape = Enum.PartType.Ball
		part.Size = Vector3.new(0.9, 0.9, 0.9)
		local v7 = part
		local v8 = part
		local v9 = part
		local v10 = part
		part.Anchored = true
		v7.CanCollide = false
		v8.CanQuery = false
		v9.CanTouch = false
		v10.CastShadow = false
		part.Material = Enum.Material.Neon
		part.Transparency = 1
		part.Parent = folder
	end
	local function createPart3(arg)
		local v7 = tbl7[arg]
		if v7 and v7.Parent then
			return v7
		end
		local part2 = Instance.new("Part")
		part2.Anchored = true
		part2.CanCollide = false
		part2.CanQuery = false
		part2.CanTouch = false
		part2.CastShadow = false
		part2.Material = Enum.Material.Neon
		part2.Transparency = 1
		part2.Parent = folder
		tbl7[arg] = part2
		return part2
	end
	local function fn15()
		for _, v7 in pairs(tbl7) do
			v7.Transparency = 1
		end
		if part then
			part.Transparency = 1
		end
	end
	local function fn16()
		local currentCamera = workspace.CurrentCamera
		local character = LocalPlayer.Character
		local humanoidRootPart, n5, lookVector, vector, unit, hit, position, magnitude, hiddenPalletLeapCooldownUntil, color3, v7, n6, n7, n8, v8, n9
		if character then
			humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			if currentCamera and humanoidRootPart then
				fn14()
				n5 = humanoidRootPart.Position + Vector3.new(0, 1, 0)
				lookVector = currentCamera.CFrame.LookVector
				vector = Vector3.new(lookVector.X, 0, lookVector.Z)
				if not (vector.Magnitude < 0.01) then
					unit = vector.Unit
					raycastParams.FilterDescendantsInstances = { character, folder, currentCamera }
					hit = workspace:Raycast(n5, unit * n4, raycastParams)
					if hit then
						position = hit.Position
						if position then
							magnitude = (position - n5).Magnitude
							hiddenPalletLeapCooldownUntil = character:GetAttribute("HiddenPalletLeapCooldownUntil")
							if type(hiddenPalletLeapCooldownUntil) ~= "number" then
								color3 = Color3.new(1, 1, 1)
							else
								v7 = workspace
								if hiddenPalletLeapCooldownUntil <= v7:GetServerTimeNow() then
									color3 = Color3.new(1, 1, 1)
									n6 = math.min(math.floor(magnitude / 3.5) + 1, 40)
									for i = 1, n6 do
										n7 = (i - 1) * 3.5
										n8 = math.min(2, magnitude - n7)
										v8 = createPart3(i)
										if not (n8 > 0.05) then
											v8.Transparency = 1
										else
											n9 = n5 + unit * (n7 + n8 / 2)
											v8.Size = Vector3.new(0.25, 0.25, n8)
											v8.CFrame = CFrame.lookAt(n9, n9 + unit)
											v8.Color = color3
											v8.Transparency = 0.1
										end
									end
									for i = n6 + 1, #tbl7 do
										if tbl7[i] then
											tbl7[i].Transparency = 1
										end
									end
									part.Position = position
									part.Color = color3
									part.Transparency = 0.2
									return
								end
								color3 = Color3.new(0.58823531866073608, 0.58823531866073608, 0.58823531866073608)
							end
							n6 = math.min(math.floor(magnitude / 3.5) + 1, 40)
							for i = 1, n6 do
								n7 = (i - 1) * 3.5
								n8 = math.min(2, magnitude - n7)
								v8 = createPart3(i)
								if not (n8 > 0.05) then
									v8.Transparency = 1
								else
									n9 = n5 + unit * (n7 + n8 / 2)
									v8.Size = Vector3.new(0.25, 0.25, n8)
									v8.CFrame = CFrame.lookAt(n9, n9 + unit)
									v8.Color = color3
									v8.Transparency = 0.1
								end
							end
							for i = n6 + 1, #tbl7 do
								if tbl7[i] then
									tbl7[i].Transparency = 1
								end
							end
							part.Position = position
							part.Color = color3
							part.Transparency = 0.2
							return
						end
						position = n5 + unit * n4
						magnitude = (position - n5).Magnitude
						hiddenPalletLeapCooldownUntil = character:GetAttribute("HiddenPalletLeapCooldownUntil")
						if type(hiddenPalletLeapCooldownUntil) ~= "number" then
							color3 = Color3.new(1, 1, 1)
							n6 = math.min(math.floor(magnitude / 3.5) + 1, 40)
							for i = 1, n6 do
								n7 = (i - 1) * 3.5
								n8 = math.min(2, magnitude - n7)
								v8 = createPart3(i)
								if not (n8 > 0.05) then
									v8.Transparency = 1
								else
									n9 = n5 + unit * (n7 + n8 / 2)
									v8.Size = Vector3.new(0.25, 0.25, n8)
									v8.CFrame = CFrame.lookAt(n9, n9 + unit)
									v8.Color = color3
									v8.Transparency = 0.1
								end
							end
							for i = n6 + 1, #tbl7 do
								if tbl7[i] then
									tbl7[i].Transparency = 1
								end
							end
							part.Position = position
							part.Color = color3
							part.Transparency = 0.2
							return
						end
						v7 = workspace
						if not (hiddenPalletLeapCooldownUntil <= v7:GetServerTimeNow()) then
							color3 = Color3.new(0.58823531866073608, 0.58823531866073608, 0.58823531866073608)
							n6 = math.min(math.floor(magnitude / 3.5) + 1, 40)
							for i = 1, n6 do
								n7 = (i - 1) * 3.5
								n8 = math.min(2, magnitude - n7)
								v8 = createPart3(i)
								if not (n8 > 0.05) then
									v8.Transparency = 1
								else
									n9 = n5 + unit * (n7 + n8 / 2)
									v8.Size = Vector3.new(0.25, 0.25, n8)
									v8.CFrame = CFrame.lookAt(n9, n9 + unit)
									v8.Color = color3
									v8.Transparency = 0.1
								end
							end
							for i = n6 + 1, #tbl7 do
								if tbl7[i] then
									tbl7[i].Transparency = 1
								end
							end
							part.Position = position
							part.Color = color3
							part.Transparency = 0.2
							return
						end
						color3 = Color3.new(1, 1, 1)
						n6 = math.min(math.floor(magnitude / 3.5) + 1, 40)
						for i = 1, n6 do
							n7 = (i - 1) * 3.5
							n8 = math.min(2, magnitude - n7)
							v8 = createPart3(i)
							if not (n8 > 0.05) then
								v8.Transparency = 1
							else
								n9 = n5 + unit * (n7 + n8 / 2)
								v8.Size = Vector3.new(0.25, 0.25, n8)
								v8.CFrame = CFrame.lookAt(n9, n9 + unit)
								v8.Color = color3
								v8.Transparency = 0.1
							end
						end
						for i = n6 + 1, #tbl7 do
							if tbl7[i] then
								tbl7[i].Transparency = 1
							end
						end
						part.Position = position
						part.Color = color3
						part.Transparency = 0.2
						return
					end
					position = n5 + unit * n4
					magnitude = (position - n5).Magnitude
					hiddenPalletLeapCooldownUntil = character:GetAttribute("HiddenPalletLeapCooldownUntil")
					if type(hiddenPalletLeapCooldownUntil) ~= "number" then
						color3 = Color3.new(1, 1, 1)
					else
						v7 = workspace
						if hiddenPalletLeapCooldownUntil <= v7:GetServerTimeNow() then
							color3 = Color3.new(1, 1, 1)
							n6 = math.min(math.floor(magnitude / 3.5) + 1, 40)
							for i = 1, n6 do
								n7 = (i - 1) * 3.5
								n8 = math.min(2, magnitude - n7)
								v8 = createPart3(i)
								if not (n8 > 0.05) then
									v8.Transparency = 1
								else
									n9 = n5 + unit * (n7 + n8 / 2)
									v8.Size = Vector3.new(0.25, 0.25, n8)
									v8.CFrame = CFrame.lookAt(n9, n9 + unit)
									v8.Color = color3
									v8.Transparency = 0.1
								end
							end
							for i = n6 + 1, #tbl7 do
								if tbl7[i] then
									tbl7[i].Transparency = 1
								end
							end
							part.Position = position
							part.Color = color3
							part.Transparency = 0.2
							return
						end
						color3 = Color3.new(0.58823531866073608, 0.58823531866073608, 0.58823531866073608)
					end
					n6 = math.min(math.floor(magnitude / 3.5) + 1, 40)
					for i = 1, n6 do
						n7 = (i - 1) * 3.5
						n8 = math.min(2, magnitude - n7)
						v8 = createPart3(i)
						if not (n8 > 0.05) then
							v8.Transparency = 1
						else
							n9 = n5 + unit * (n7 + n8 / 2)
							v8.Size = Vector3.new(0.25, 0.25, n8)
							v8.CFrame = CFrame.lookAt(n9, n9 + unit)
							v8.Color = color3
							v8.Transparency = 0.1
						end
					end
					for i = n6 + 1, #tbl7 do
						if tbl7[i] then
							tbl7[i].Transparency = 1
						end
					end
					part.Position = position
					part.Color = color3
					part.Transparency = 0.2
					return
				end
			end
		else
			humanoidRootPart = character
			if currentCamera and humanoidRootPart then
				fn14()
				n5 = humanoidRootPart.Position + Vector3.new(0, 1, 0)
				lookVector = currentCamera.CFrame.LookVector
				vector = Vector3.new(lookVector.X, 0, lookVector.Z)
				if not (vector.Magnitude < 0.01) then
					unit = vector.Unit
					raycastParams.FilterDescendantsInstances = { character, folder, currentCamera }
					hit = workspace:Raycast(n5, unit * n4, raycastParams)
					if hit then
						position = hit.Position
						if position then
							magnitude = (position - n5).Magnitude
							hiddenPalletLeapCooldownUntil = character:GetAttribute("HiddenPalletLeapCooldownUntil")
							if type(hiddenPalletLeapCooldownUntil) ~= "number" then
								color3 = Color3.new(1, 1, 1)
								n6 = math.min(math.floor(magnitude / 3.5) + 1, 40)
								for i = 1, n6 do
									n7 = (i - 1) * 3.5
									n8 = math.min(2, magnitude - n7)
									v8 = createPart3(i)
									if not (n8 > 0.05) then
										v8.Transparency = 1
									else
										n9 = n5 + unit * (n7 + n8 / 2)
										v8.Size = Vector3.new(0.25, 0.25, n8)
										v8.CFrame = CFrame.lookAt(n9, n9 + unit)
										v8.Color = color3
										v8.Transparency = 0.1
									end
								end
								for i = n6 + 1, #tbl7 do
									if tbl7[i] then
										tbl7[i].Transparency = 1
									end
								end
								part.Position = position
								part.Color = color3
								part.Transparency = 0.2
								return
							end
							v7 = workspace
							if not (hiddenPalletLeapCooldownUntil <= v7:GetServerTimeNow()) then
								color3 = Color3.new(0.58823531866073608, 0.58823531866073608, 0.58823531866073608)
								n6 = math.min(math.floor(magnitude / 3.5) + 1, 40)
								for i = 1, n6 do
									n7 = (i - 1) * 3.5
									n8 = math.min(2, magnitude - n7)
									v8 = createPart3(i)
									if not (n8 > 0.05) then
										v8.Transparency = 1
									else
										n9 = n5 + unit * (n7 + n8 / 2)
										v8.Size = Vector3.new(0.25, 0.25, n8)
										v8.CFrame = CFrame.lookAt(n9, n9 + unit)
										v8.Color = color3
										v8.Transparency = 0.1
									end
								end
								for i = n6 + 1, #tbl7 do
									if tbl7[i] then
										tbl7[i].Transparency = 1
									end
								end
								part.Position = position
								part.Color = color3
								part.Transparency = 0.2
								return
							end
							color3 = Color3.new(1, 1, 1)
							n6 = math.min(math.floor(magnitude / 3.5) + 1, 40)
							for i = 1, n6 do
								n7 = (i - 1) * 3.5
								n8 = math.min(2, magnitude - n7)
								v8 = createPart3(i)
								if not (n8 > 0.05) then
									v8.Transparency = 1
								else
									n9 = n5 + unit * (n7 + n8 / 2)
									v8.Size = Vector3.new(0.25, 0.25, n8)
									v8.CFrame = CFrame.lookAt(n9, n9 + unit)
									v8.Color = color3
									v8.Transparency = 0.1
								end
							end
							for i = n6 + 1, #tbl7 do
								if tbl7[i] then
									tbl7[i].Transparency = 1
								end
							end
							part.Position = position
							part.Color = color3
							part.Transparency = 0.2
							return
						end
						position = n5 + unit * n4
						magnitude = (position - n5).Magnitude
						hiddenPalletLeapCooldownUntil = character:GetAttribute("HiddenPalletLeapCooldownUntil")
						if type(hiddenPalletLeapCooldownUntil) ~= "number" then
							color3 = Color3.new(1, 1, 1)
							n6 = math.min(math.floor(magnitude / 3.5) + 1, 40)
							for i = 1, n6 do
								n7 = (i - 1) * 3.5
								n8 = math.min(2, magnitude - n7)
								v8 = createPart3(i)
								if not (n8 > 0.05) then
									v8.Transparency = 1
								else
									n9 = n5 + unit * (n7 + n8 / 2)
									v8.Size = Vector3.new(0.25, 0.25, n8)
									v8.CFrame = CFrame.lookAt(n9, n9 + unit)
									v8.Color = color3
									v8.Transparency = 0.1
								end
							end
							for i = n6 + 1, #tbl7 do
								if tbl7[i] then
									tbl7[i].Transparency = 1
								end
							end
							part.Position = position
							part.Color = color3
							part.Transparency = 0.2
							return
						end
						v7 = workspace
						if not (hiddenPalletLeapCooldownUntil <= v7:GetServerTimeNow()) then
							color3 = Color3.new(0.58823531866073608, 0.58823531866073608, 0.58823531866073608)
							n6 = math.min(math.floor(magnitude / 3.5) + 1, 40)
							for i = 1, n6 do
								n7 = (i - 1) * 3.5
								n8 = math.min(2, magnitude - n7)
								v8 = createPart3(i)
								if not (n8 > 0.05) then
									v8.Transparency = 1
								else
									n9 = n5 + unit * (n7 + n8 / 2)
									v8.Size = Vector3.new(0.25, 0.25, n8)
									v8.CFrame = CFrame.lookAt(n9, n9 + unit)
									v8.Color = color3
									v8.Transparency = 0.1
								end
							end
							for i = n6 + 1, #tbl7 do
								if tbl7[i] then
									tbl7[i].Transparency = 1
								end
							end
							part.Position = position
							part.Color = color3
							part.Transparency = 0.2
							return
						end
						color3 = Color3.new(1, 1, 1)
						n6 = math.min(math.floor(magnitude / 3.5) + 1, 40)
						for i = 1, n6 do
							n7 = (i - 1) * 3.5
							n8 = math.min(2, magnitude - n7)
							v8 = createPart3(i)
							if not (n8 > 0.05) then
								v8.Transparency = 1
							else
								n9 = n5 + unit * (n7 + n8 / 2)
								v8.Size = Vector3.new(0.25, 0.25, n8)
								v8.CFrame = CFrame.lookAt(n9, n9 + unit)
								v8.Color = color3
								v8.Transparency = 0.1
							end
						end
						for i = n6 + 1, #tbl7 do
							if tbl7[i] then
								tbl7[i].Transparency = 1
							end
						end
						part.Position = position
						part.Color = color3
						part.Transparency = 0.2
						return
					end
					position = n5 + unit * n4
					magnitude = (position - n5).Magnitude
					hiddenPalletLeapCooldownUntil = character:GetAttribute("HiddenPalletLeapCooldownUntil")
					if type(hiddenPalletLeapCooldownUntil) ~= "number" then
						color3 = Color3.new(1, 1, 1)
						n6 = math.min(math.floor(magnitude / 3.5) + 1, 40)
						for i = 1, n6 do
							n7 = (i - 1) * 3.5
							n8 = math.min(2, magnitude - n7)
							v8 = createPart3(i)
							if not (n8 > 0.05) then
								v8.Transparency = 1
							else
								n9 = n5 + unit * (n7 + n8 / 2)
								v8.Size = Vector3.new(0.25, 0.25, n8)
								v8.CFrame = CFrame.lookAt(n9, n9 + unit)
								v8.Color = color3
								v8.Transparency = 0.1
							end
						end
						for i = n6 + 1, #tbl7 do
							if tbl7[i] then
								tbl7[i].Transparency = 1
							end
						end
						part.Position = position
						part.Color = color3
						part.Transparency = 0.2
						return
					end
					if not (hiddenPalletLeapCooldownUntil <= workspace:GetServerTimeNow()) then
						color3 = Color3.new(0.58823531866073608, 0.58823531866073608, 0.58823531866073608)
						n6 = math.min(math.floor(magnitude / 3.5) + 1, 40)
						for i = 1, n6 do
							n7 = (i - 1) * 3.5
							n8 = math.min(2, magnitude - n7)
							v8 = createPart3(i)
							if not (n8 > 0.05) then
								v8.Transparency = 1
							else
								n9 = n5 + unit * (n7 + n8 / 2)
								v8.Size = Vector3.new(0.25, 0.25, n8)
								v8.CFrame = CFrame.lookAt(n9, n9 + unit)
								v8.Color = color3
								v8.Transparency = 0.1
							end
						end
						for i = n6 + 1, #tbl7 do
							if tbl7[i] then
								tbl7[i].Transparency = 1
							end
						end
						part.Position = position
						part.Color = color3
						part.Transparency = 0.2
						return
					end
					color3 = Color3.new(1, 1, 1)
					n6 = math.min(math.floor(magnitude / 3.5) + 1, 40)
					for i = 1, n6 do
						n7 = (i - 1) * 3.5
						n8 = math.min(2, magnitude - n7)
						v8 = createPart3(i)
						if not (n8 > 0.05) then
							v8.Transparency = 1
						else
							n9 = n5 + unit * (n7 + n8 / 2)
							v8.Size = Vector3.new(0.25, 0.25, n8)
							v8.CFrame = CFrame.lookAt(n9, n9 + unit)
							v8.Color = color3
							v8.Transparency = 0.1
						end
					end
					for i = n6 + 1, #tbl7 do
						if tbl7[i] then
							tbl7[i].Transparency = 1
						end
					end
					part.Position = position
					part.Color = color3
					part.Transparency = 0.2
					return
				end
			end
		end
		return fn15()
	end
	local function fn17(arg)
		for _, v7 in ipairs(tbl8) do
			pcall(function()
				v7:Disconnect()
			end)
		end
		tbl8 = {}
		local humanoid = arg:WaitForChild("Humanoid", 5)
		if humanoid then
			local animator = humanoid:WaitForChild("Animator", 5)
			if animator then
				tbl8[#tbl8 + 1] = animator.AnimationPlayed:Connect(function(arg2)
					local animationId
					if arg2.Animation then
						animationId = arg2.Animation.AnimationId or ""
					else
						animationId = ""
					end
					if tostring(animationId):match("%d+") == "109928123357793" then
						local humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")
						if humanoidRootPart then
							local position = humanoidRootPart.Position
							arg2.Stopped:Once(function()
								local humanoidRootPart2 = arg:FindFirstChild("HumanoidRootPart")
								if humanoidRootPart2 then
									local n5 = humanoidRootPart2.Position - position
									local vector = Vector3.new(n5.X, 0, n5.Z)
									if vector.Magnitude > 3 then
										n4 = math.clamp(vector.Magnitude, 10, 150)
										notif(("Leap: %.1f studs (garis disesuaikan)"):format(n4))
										return
									end
								end
							end)
							return
						end
					end
				end)
				return
			end
		end
	end
	local function fn18()
		fn14()
		if v6 then
			v6:Disconnect()
		end
		local renderStepped = RunService.RenderStepped
		local connect = renderStepped.Connect
		local function fn19()
			pcall(fn16)
		end
		v6 = connect(renderStepped, fn19)
		if LocalPlayer.Character then
			task.spawn(fn17, LocalPlayer.Character)
		end
		if connection2 then
			connection2:Disconnect()
		end
		connection2 = LocalPlayer.CharacterAdded:Connect(function(character)
			task.spawn(fn17, character)
		end)
	end
	local function fn19()
		if v6 then
			v6:Disconnect()
			v6 = nil
		end
		if connection2 then
			connection2:Disconnect()
			connection2 = nil
		end
		for _, v7 in ipairs(tbl8) do
			pcall(function()
				v7:Disconnect()
			end)
		end
		tbl8 = {}
		if folder then
			folder:Destroy()
			folder = nil
		end
		tbl7 = {}
		part = nil
	end
	KillerUtilitySection:AddToggle({
		Title = "Hidden Leap Prediction",
		Content = "Garis arah leap, panjang otomatis dari leap terakhir",
		Default = false,
		Premium = true,
		Keybind = true,
		Callback = function(arg)
			if arg then
				fn18()
			else
				fn19()
			end
			local hiddenLeapPrediction
			if arg then
				hiddenLeapPrediction = "ON"
			else
				hiddenLeapPrediction = "OFF"
			end
			notif("Hidden Leap Prediction: " .. hiddenLeapPrediction)
		end,
	})
	local function fn20(arg)
		flag4 = arg
		if arg then
			task.spawn(function()
				while flag4 do
					local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
					if playerGui then
						for _, descendant in pairs(playerGui:GetDescendants()) do
							if descendant:IsA("GuiObject") and descendant.Name == "Blind" then
								descendant:Destroy()
							end
						end
					end
					task.wait(0.5)
				end
			end)
		end
	end
	KillerUtilitySection:AddToggle({ Title = "No Flashlight (Anti Blind)", Default = false, Callback = fn20 })
end
local flag4 = false
local flag5 = true
local flag6 = true
local flag7 = true
local flag8 = false
local flag9 = false
local flag10 = false
local flag11 = true
local flag12 = true
local flag13 = false
local flag14 = false
local flag15 = false
local flag16 = false
local flag17 = false
local flag18 = false
local tbl7, tbl8, tbl9, tbl10, tbl11, tbl12, flag19, color, color2, color3, color4, color5, color6
local color7, fn7, fn8, fn9, fn10, fn11, fn12
do
	local tbl13 = {
		["Adrenaline Shot"] = "rbxassetid://135388781922226",
		Bandage = "rbxassetid://97791520639443",
		Flashlight = "rbxassetid://103299939715311",
		Gate = "rbxassetid://131249244284700",
		["Holy Water"] = "rbxassetid://86130208614143",
		["Motion Tracker"] = "rbxassetid://92303584765773",
		["Riot Shield"] = "rbxassetid://95718705901699",
		["Shadow Clone"] = "rbxassetid://134088840518889",
		["Twist of Fate"] = "rbxassetid://98397448432071",
		["WaxBound Candle"] = "rbxassetid://110413686590821",
	}
	local v
	local tbl14 = {}
	local v6
	local items = ReplicatedStorage:FindFirstChild("Items")
	local function fn13(arg)
		return tostring(arg):match("%d+")
	end
	local function fn14(arg)
		if items and arg then
			if arg == "" then
				return nil
			end
			local v7 = items:FindFirstChild(arg)
			if not v7 then
				return nil
			end
			local texture
			pcall(function()
				texture = v7.Texture or v7.Image
			end)
			if texture and texture ~= "" then
				local v8 = fn13(texture)
				if v8 then
					return ("rbxthumb://type=Asset&id=%s&w=420&h=420"):format(v8)
				end
			end
		end
		return nil
	end
	tbl7 = {}
	tbl8 = {}
	tbl9 = {}
	tbl10 = {}
	tbl11 = {}
	local tbl15 = {}
	tbl12 = {}
	local tbl16 = {}
	flag19 = false
	color = Color3.new(0.25098040699958801, 0.87843137979507446, 1)
	color2 = Color3.new(1, 0.364705890417099, 0.42352941632270813)
	color3 = Color3.new(1, 1, 1)
	color4 = Color3.new(1, 1, 1)
	color5 = Color3.new(0.51764708757400513, 1, 0.66274511814117432)
	color6 = Color3.new(0.29019609093666077, 1, 0.70980393886566162)
	color7 = Color3.new(1, 0.78431373834609985, 0)
	local tbl17 = {}
	local tbl18 = {}
	local genConnections = _G.GenConnections or {}
	_G.GenConnections = genConnections
	fn7 = function(arg)
		if arg then
			local v7 = tbl11[arg]
			if v7 then
				if v7.box then
					pcall(function()
						v7.box:Destroy()
					end)
				end
				if v7.highlight then
					pcall(function()
						v7.highlight:Destroy()
					end)
				end
				if v7.bottomPart and v7.bottomPart.Parent then
					pcall(function()
						local espOrigTrans = v7.bottomPart:GetAttribute("ESP_OrigTrans")
						if espOrigTrans ~= nil then
							v7.bottomPart.Transparency = espOrigTrans
							v7.bottomPart:SetAttribute("ESP_OrigTrans", nil)
						end
					end)
				end
				tbl11[arg] = nil
			end
			tbl10[arg] = nil
		end
	end
	fn8 = function(arg)
		local v7 = tbl8[arg]
		if v7 then
			if v7.highlight then
				v7.highlight:Destroy()
			end
			if v7.bill then
				v7.bill:Destroy()
			end
			if v7.genBill then
				v7.genBill:Destroy()
			end
			tbl8[arg] = nil
		end
		if arg.Name:lower():match("generator") then
			if arg:GetAttribute("Completed") ~= true then
				local repairProgress = arg:GetAttribute("RepairProgress")
				if not repairProgress or not (repairProgress >= 100) then
					tbl10[arg] = nil
				end
			end
		else
			tbl10[arg] = nil
		end
		if genConnections[arg] then
			for _, v8 in pairs(genConnections[arg]) do
				local function fn15()
					v8:Disconnect()
				end
				pcall(fn15)
			end
			genConnections[arg] = nil
		end
		if tbl11[arg] then
			fn7(arg)
		end
	end
	fn9 = function(arg)
		local v7 = tbl7[arg]
		local peModern
		if v7 then
			if v7.highlight then
				v7.highlight:Destroy()
			end
			if v7.bill then
				v7.bill:Destroy()
			end
			tbl7[arg] = nil
			tbl9[arg] = nil
			if arg then
				peModern = arg:FindFirstChild("PE_Modern")
				if peModern then
					peModern:Destroy()
					return
				end
			end
		elseif arg then
			peModern = arg:FindFirstChild("PE_Modern")
			if peModern then
				peModern:Destroy()
				return
			end
		end
	end
	local function fn15(arg)
		local v7 = tbl17[arg]
		if v7 then
			if v7.highlight then
				v7.highlight:Destroy()
			end
			if v7.bill then
				v7.bill:Destroy()
			end
			tbl17[arg] = nil
		end
	end
	local function fn16(arg)
		if arg then
			local character = arg.Character
			if character then
				for _, child in pairs(character:GetChildren()) do
					if tbl13[child.Name] then
						return child.Name, tbl13[child.Name]
					end
					for _, child2 in pairs(child:GetChildren()) do
						if tbl13[child2.Name] then
							return child2.Name, tbl13[child2.Name]
						end
					end
				end
				return nil, nil
			end
		end
		return nil, nil
	end
	local function fn17(arg)
		local v7 = tbl14[arg]
		if v7 and v7.frame and v7.frame.Parent then
			v7.frame:Destroy()
		end
		tbl14[arg] = nil
	end
	local function fn18()
		for k in pairs(tbl14) do
			fn17(k)
		end
		if v and v.Parent then
			v:Destroy()
			v = nil
			return
		end
	end
	local function fn19()
		if v6 then
			pcall(task.cancel, v6)
			v6 = nil
		end
		fn18()
	end
	local tbl19 = {}
	local tbl20 = {}
	local obj2 = setmetatable({}, { __mode = "k" })
	local tbl21 = { CamLook = true, VeilRenderedAt = true, chasereward = true }
	local tbl22 = { "cooldown", "cd", "until", "readyat", "endsat", "endtime" }
	local function fn20(arg, arg2, arg3)
		if arg and arg2 and type(arg3) == "number" and not (arg3 < 0.1) and not (arg3 > 600) then
			local tbl23 = tbl20[arg]
			if not tbl23 then
				tbl23 = {}
				tbl20[arg] = tbl23
			end
			tbl23[arg2] = { endT = workspace:GetServerTimeNow() + arg3, total = arg3 }
			return
		end
	end
	local function fn21(arg)
		local str = arg:lower()
		if not str:find("duration", 1, true) then
			for _, v7 in ipairs(tbl22) do
				if str:find(v7, 1, true) then
					return true
				end
			end
		end
		return false
	end
	local function fn22(arg, arg2)
		if arg then
			while arg ~= game do
				if tbl13[arg.Name] then
					return arg.Name
				end
				arg = arg.Parent
				if arg then
					continue
				end
				break
			end
		end
		return (fn16(arg2))
	end
	local function fn23(arg, arg2, arg3)
		local attribute = arg:GetAttribute(arg3)
		if fn21(arg3) and type(attribute) == "number" then
			if attribute > 100000 then
				attribute -= workspace:GetServerTimeNow()
			end
			local v7 = fn22(arg, arg2)
			if v7 then
				fn20(arg2, v7, attribute)
				return
			end
		end
	end
	local function fn24(arg, arg2)
		if not obj2[arg] then
			obj2[arg] = true
			arg.AttributeChanged:Connect(function(attribute)
				if tbl21[attribute] then
					return
				end
				pcall(fn23, arg, arg2, attribute)
			end)
			for k in pairs(arg:GetAttributes()) do
				if fn21(k) then
					pcall(fn23, arg, arg2, k)
				end
			end
		end
	end
	local function fn25(arg, arg2)
		local humanoid = arg:FindFirstChildOfClass("Humanoid")
		if humanoid then
			local animator = humanoid:FindFirstChildOfClass("Animator")
			if animator and not obj2[animator] then
				obj2[animator] = true
				animator.AnimationPlayed:Connect(function(arg3)
					local animationId
					if arg3.Animation then
						animationId = arg3.Animation.AnimationId or ""
					else
						animationId = ""
					end
					local match = tostring(animationId):match("%d+")
					if match then
						local v8 = tbl19[match]
						if v8 then
							fn20(arg2, v8.item, v8.cd)
						end
					end
				end)
				return
			end
		end
	end
	local flag20 = false
	local function fn26()
		if not flag20 then
			local remotes = ReplicatedStorage:FindFirstChild("Remotes")
			if remotes then
				local items2 = remotes:FindFirstChild("Items")
				if items2 then
					flag20 = true
					for _, descendant in ipairs(items2:GetDescendants()) do
						if descendant:IsA("RemoteEvent") then
							local parent = descendant
							while parent.Parent do
								if parent.Parent ~= items2 then
									parent = parent.Parent
									continue
								end
								break
							end
							local name = parent.Name
							descendant.OnClientEvent:Connect(function(...)
								local v7 = LocalPlayer
								local v8
								for _, v9 in ipairs({ ... }) do
									if typeof(v9) ~= "Instance" then
										if type(v9) == "number" and v9 >= 1 and v9 <= 600 then
											v8 = v8 or v9
										end
									else
										local playerFromCharacter
										if v9:IsA("Player") then
											playerFromCharacter = v9
										else
											playerFromCharacter = Players:GetPlayerFromCharacter(v9)
											if not playerFromCharacter then
												continue
											end
										end
										v7 = playerFromCharacter
									end
								end
								if v8 then
									fn20(v7, name, v8)
								end
							end)
						end
					end
				end
			end
		end
	end
	task.spawn(function()
		while true do
			if flag4 then
				pcall(fn26)
				for _, player in ipairs(Players:GetPlayers()) do
					pcall(fn24, player, player)
					local character = player.Character
					if character then
						pcall(fn24, character, player)
						pcall(fn25, character, player)
						for _, child in ipairs(character:GetChildren()) do
							if not child:IsA("Tool") and not child:IsA("Model") then
								continue
							end
							pcall(fn24, child, player)
							for _, child2 in ipairs(child:GetChildren()) do
								pcall(fn24, child2, player)
							end
						end
					end
				end
			end
			local wait = task.wait
			local n3
			if flag4 then
				n3 = 2
			else
				n3 = 5
			end
			wait(n3)
		end
	end)
	local function createTextLabel(parent, name, layoutOrder)
		local textLabel = Instance.new("TextLabel")
		textLabel.Name = name
		textLabel.LayoutOrder = layoutOrder
		textLabel.AutomaticSize = Enum.AutomaticSize.XY
		textLabel.Size = UDim2.new(0, 0, 0, 0)
		textLabel.BackgroundTransparency = 1
		textLabel.Font = Enum.Font.Code
		textLabel.TextStrokeTransparency = 0.4
		textLabel.TextXAlignment = Enum.TextXAlignment.Left
		textLabel.Visible = false
		textLabel.Parent = parent
		return textLabel
	end
	local function fn27(parent, name, arg)
		local humanoidRootPart = parent:FindFirstChild("HumanoidRootPart")
		local folder, billboardGui, frame, frame2, billboardGui2, billboardGui3, name2, frame3, uiListLayout, imageLabel, frame4, uiPadding, frame5, layoutOrder, barGui, infoGui, root, card, info, icon, icon2, fn28, n4, str, nameGui, name3, name4, enabled, bar, fill
		if humanoidRootPart then
			folder = parent:FindFirstChild(name)
			if not folder then
				folder = Instance.new("Folder")
				folder.Name = name
				folder.Parent = parent
				billboardGui = Instance.new("BillboardGui")
				billboardGui.Name = "BarGui"
				billboardGui.AlwaysOnTop = true
				billboardGui.Size = UDim2.new(0.070000000298023224, 0, 5.5999999046325684, 0)
				billboardGui.StudsOffset = Vector3.new(-1.6, 0, 0)
				billboardGui.Adornee = humanoidRootPart
				billboardGui.Parent = folder
				frame = Instance.new("Frame", billboardGui)
				frame.Name = "Bar"
				frame.Size = UDim2.new(1, 0, 1, 0)
				frame.BackgroundTransparency = 1
				frame.BorderSizePixel = 0
				frame2 = Instance.new("Frame", frame)
				frame2.Name = "Fill"
				frame2.AnchorPoint = Vector2.new(0, 1)
				frame2.Position = UDim2.new(0, 0, 1, 0)
				frame2.BorderSizePixel = 0
				frame2.BackgroundTransparency = 0.4
				billboardGui2 = Instance.new("BillboardGui")
				billboardGui2.Name = "InfoGui"
				billboardGui2.AlwaysOnTop = true
				billboardGui2.Size = UDim2.new(0, 240, 0, 200)
				billboardGui2.StudsOffset = Vector3.new(1.7, 1.6, 0)
				billboardGui2.Adornee = humanoidRootPart
				billboardGui2.Parent = folder
				billboardGui3 = Instance.new("BillboardGui")
				billboardGui3.Name = "NameGui"
				billboardGui3.AlwaysOnTop = true
				billboardGui3.Size = UDim2.new(0, 200, 0, 20)
				billboardGui3.StudsOffset = Vector3.new(0, 3.4, 0)
				billboardGui3.Adornee = humanoidRootPart
				billboardGui3.Parent = folder
				name2 = createTextLabel(billboardGui3, "Name", 1)
				name2.AutomaticSize = Enum.AutomaticSize.None
				name2.Size = UDim2.new(1, 0, 1, 0)
				name2.TextXAlignment = Enum.TextXAlignment.Center
				name2.Visible = true
				frame3 = Instance.new("Frame", billboardGui2)
				frame3.Name = "Root"
				frame3.AnchorPoint = Vector2.new(0, 0.5)
				frame3.Position = UDim2.new(0.5, 0, 0.5, 0)
				frame3.AutomaticSize = Enum.AutomaticSize.XY
				frame3.BackgroundTransparency = 1
				uiListLayout = Instance.new("UIListLayout", frame3)
				uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
				uiListLayout.Padding = UDim.new(0, 3)
				uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
				imageLabel = Instance.new("ImageLabel", frame3)
				imageLabel.Name = "Icon"
				imageLabel.LayoutOrder = 1
				imageLabel.BackgroundColor3 = Color3.new(0.23529411852359772, 0.11764705926179886, 0.35294118523597717)
				imageLabel.BackgroundTransparency = 0.3
				imageLabel.Visible = false
				Instance.new("UICorner", imageLabel).CornerRadius = UDim.new(0, 4)
				Instance.new("UIStroke", imageLabel).Color = Color3.new(0.66666668653488159, 0.35294118523597717, 1)
				frame4 = Instance.new("Frame", frame3)
				frame4.Name = "Card"
				frame4.LayoutOrder = 2
				frame4.AutomaticSize = Enum.AutomaticSize.XY
				frame4.BackgroundTransparency = 1
				frame4.BorderSizePixel = 0
				uiPadding = Instance.new("UIPadding", frame4)
				uiPadding.PaddingLeft = UDim.new(0, 6)
				uiPadding.PaddingRight = UDim.new(0, 6)
				uiPadding.PaddingTop = UDim.new(0, 3)
				uiPadding.PaddingBottom = UDim.new(0, 3)
				frame5 = Instance.new("Frame", frame4)
				frame5.Name = "Info"
				frame5.AutomaticSize = Enum.AutomaticSize.XY
				frame5.BackgroundTransparency = 1
				layoutOrder = Enum.SortOrder.LayoutOrder
				Instance.new("UIListLayout", frame5).SortOrder = layoutOrder
				createTextLabel(frame5, "Role", 2)
				createTextLabel(frame5, "Item", 3)
				createTextLabel(frame5, "Dist", 4)
			end
			barGui = folder.BarGui
			infoGui = folder.InfoGui
			barGui.Adornee = humanoidRootPart
			infoGui.Adornee = humanoidRootPart
			folder.NameGui.Adornee = humanoidRootPart
			root = infoGui.Root
			card = root.Card
			info = card.Info
			icon = root.Icon
			icon2 = arg.icon
			if icon2 then
				icon2 = arg.icon ~= ""
				if icon2 then
					icon.Visible = true
					icon.Size = UDim2.new(0, 33, 0, 33)
					if icon2 then
						icon.Image = arg.icon
					end
					fn28 = function(arg2, arg3, text, textColor3)
						local v7 = info:FindFirstChild(arg3)
						v7.TextSize = 11
						if text and text ~= "" then
							v7.Text = text
							v7.TextColor3 = textColor3
							v7.Visible = true
							return 414859880, 1
						end
						v7.Visible = false
						return 414859880, 0
					end
					n4 = 0 + (select(2, fn28(358201804, "Role", arg.role, arg.color))) + (select(2, fn28(358201804, "Item", arg.item, Color3.new(1, 1, 1))))
					if arg.distance then
						str = arg.distance .. "m"
					else
						str = ""
					end
					card.Visible = n4 + (select(2, fn28(358201804, "Dist", str, Color3.new(1, 1, 1)))) > 0
					nameGui = folder.NameGui
					name3 = nameGui:FindFirstChild("Name")
					name3.TextSize = 12
					name4 = arg.name or ""
					name3.Text = name4
					name3.TextColor3 = Color3.new(1, 1, 1)
					enabled = arg.name ~= nil and arg.name ~= ""
					nameGui.Enabled = enabled
					bar = barGui.Bar
					barGui.Enabled = arg.hp ~= nil
					if arg.hp then
						fill = bar.Fill
						fill.Size = UDim2.new(1, 0, arg.hp, 0)
						fill.BackgroundColor3 = (Color3.new(0.78431373834609985, 0.15686275064945221, 0.15686275064945221)):Lerp(Color3.new(0.078431375324726105, 0.54901963472366333, 0.19607843458652496), arg.hp)
						return
					end
				else
					icon.Visible = false
					icon.Size = UDim2.new(0, 33, 0, 33)
					if icon2 then
						icon.Image = arg.icon
					end
					fn28 = function(arg2, arg3, text, textColor3)
						local v7 = info:FindFirstChild(arg3)
						v7.TextSize = 11
						if text and text ~= "" then
							v7.Text = text
							v7.TextColor3 = textColor3
							v7.Visible = true
							return 414859880, 1
						end
						v7.Visible = false
						return 414859880, 0
					end
					n4 = 0 + (select(2, fn28(358201804, "Role", arg.role, arg.color))) + (select(2, fn28(358201804, "Item", arg.item, Color3.new(1, 1, 1))))
					if arg.distance then
						str = arg.distance .. "m"
					else
						str = ""
					end
					card.Visible = n4 + (select(2, fn28(358201804, "Dist", str, Color3.new(1, 1, 1)))) > 0
					nameGui = folder.NameGui
					name3 = nameGui:FindFirstChild("Name")
					name3.TextSize = 12
					name4 = arg.name or ""
					name3.Text = name4
					name3.TextColor3 = Color3.new(1, 1, 1)
					enabled = arg.name ~= nil and arg.name ~= ""
					nameGui.Enabled = enabled
					bar = barGui.Bar
					barGui.Enabled = arg.hp ~= nil
					if arg.hp then
						fill = bar.Fill
						fill.Size = UDim2.new(1, 0, arg.hp, 0)
						fill.BackgroundColor3 = (Color3.new(0.78431373834609985, 0.15686275064945221, 0.15686275064945221)):Lerp(Color3.new(0.078431375324726105, 0.54901963472366333, 0.19607843458652496), arg.hp)
						return
					end
				end
			else
				icon.Visible = false
				icon.Size = UDim2.new(0, 33, 0, 33)
				if icon2 then
					icon.Image = arg.icon
				end
				fn28 = function(arg2, arg3, text, textColor3)
					local v7 = info:FindFirstChild(arg3)
					v7.TextSize = 11
					if text and text ~= "" then
						v7.Text = text
						v7.TextColor3 = textColor3
						v7.Visible = true
						return 414859880, 1
					end
					v7.Visible = false
					return 414859880, 0
				end
				n4 = 0 + (select(2, fn28(358201804, "Role", arg.role, arg.color))) + (select(2, fn28(358201804, "Item", arg.item, Color3.new(1, 1, 1))))
				if arg.distance then
					str = arg.distance .. "m"
				else
					str = ""
				end
				card.Visible = n4 + (select(2, fn28(358201804, "Dist", str, Color3.new(1, 1, 1)))) > 0
				nameGui = folder.NameGui
				name3 = nameGui:FindFirstChild("Name")
				name3.TextSize = 12
				name4 = arg.name or ""
				name3.Text = name4
				name3.TextColor3 = Color3.new(1, 1, 1)
				enabled = arg.name ~= nil and arg.name ~= ""
				nameGui.Enabled = enabled
				bar = barGui.Bar
				barGui.Enabled = arg.hp ~= nil
				if arg.hp then
					fill = bar.Fill
					fill.Size = UDim2.new(1, 0, arg.hp, 0)
					fill.BackgroundColor3 = (Color3.new(0.78431373834609985, 0.15686275064945221, 0.15686275064945221)):Lerp(Color3.new(0.078431375324726105, 0.54901963472366333, 0.19607843458652496), arg.hp)
					return
				end
			end
		else
			humanoidRootPart = parent:FindFirstChild("Head")
			if humanoidRootPart then
				folder = parent:FindFirstChild(name)
				if not folder then
					folder = Instance.new("Folder")
					folder.Name = name
					folder.Parent = parent
					billboardGui = Instance.new("BillboardGui")
					billboardGui.Name = "BarGui"
					billboardGui.AlwaysOnTop = true
					billboardGui.Size = UDim2.new(0.070000000298023224, 0, 5.5999999046325684, 0)
					billboardGui.StudsOffset = Vector3.new(-1.6, 0, 0)
					billboardGui.Adornee = humanoidRootPart
					billboardGui.Parent = folder
					frame = Instance.new("Frame", billboardGui)
					frame.Name = "Bar"
					frame.Size = UDim2.new(1, 0, 1, 0)
					frame.BackgroundTransparency = 1
					frame.BorderSizePixel = 0
					frame2 = Instance.new("Frame", frame)
					frame2.Name = "Fill"
					frame2.AnchorPoint = Vector2.new(0, 1)
					frame2.Position = UDim2.new(0, 0, 1, 0)
					frame2.BorderSizePixel = 0
					frame2.BackgroundTransparency = 0.4
					billboardGui2 = Instance.new("BillboardGui")
					billboardGui2.Name = "InfoGui"
					billboardGui2.AlwaysOnTop = true
					billboardGui2.Size = UDim2.new(0, 240, 0, 200)
					billboardGui2.StudsOffset = Vector3.new(1.7, 1.6, 0)
					billboardGui2.Adornee = humanoidRootPart
					billboardGui2.Parent = folder
					billboardGui3 = Instance.new("BillboardGui")
					billboardGui3.Name = "NameGui"
					billboardGui3.AlwaysOnTop = true
					billboardGui3.Size = UDim2.new(0, 200, 0, 20)
					billboardGui3.StudsOffset = Vector3.new(0, 3.4, 0)
					billboardGui3.Adornee = humanoidRootPart
					billboardGui3.Parent = folder
					name2 = createTextLabel(billboardGui3, "Name", 1)
					name2.AutomaticSize = Enum.AutomaticSize.None
					name2.Size = UDim2.new(1, 0, 1, 0)
					name2.TextXAlignment = Enum.TextXAlignment.Center
					name2.Visible = true
					frame3 = Instance.new("Frame", billboardGui2)
					frame3.Name = "Root"
					frame3.AnchorPoint = Vector2.new(0, 0.5)
					frame3.Position = UDim2.new(0.5, 0, 0.5, 0)
					frame3.AutomaticSize = Enum.AutomaticSize.XY
					frame3.BackgroundTransparency = 1
					uiListLayout = Instance.new("UIListLayout", frame3)
					uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
					uiListLayout.Padding = UDim.new(0, 3)
					uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
					imageLabel = Instance.new("ImageLabel", frame3)
					imageLabel.Name = "Icon"
					imageLabel.LayoutOrder = 1
					imageLabel.BackgroundColor3 = Color3.new(0.23529411852359772, 0.11764705926179886, 0.35294118523597717)
					imageLabel.BackgroundTransparency = 0.3
					imageLabel.Visible = false
					Instance.new("UICorner", imageLabel).CornerRadius = UDim.new(0, 4)
					Instance.new("UIStroke", imageLabel).Color = Color3.new(0.66666668653488159, 0.35294118523597717, 1)
					frame4 = Instance.new("Frame", frame3)
					frame4.Name = "Card"
					frame4.LayoutOrder = 2
					frame4.AutomaticSize = Enum.AutomaticSize.XY
					frame4.BackgroundTransparency = 1
					frame4.BorderSizePixel = 0
					uiPadding = Instance.new("UIPadding", frame4)
					uiPadding.PaddingLeft = UDim.new(0, 6)
					uiPadding.PaddingRight = UDim.new(0, 6)
					uiPadding.PaddingTop = UDim.new(0, 3)
					uiPadding.PaddingBottom = UDim.new(0, 3)
					frame5 = Instance.new("Frame", frame4)
					frame5.Name = "Info"
					frame5.AutomaticSize = Enum.AutomaticSize.XY
					frame5.BackgroundTransparency = 1
					layoutOrder = Enum.SortOrder.LayoutOrder
					Instance.new("UIListLayout", frame5).SortOrder = layoutOrder
					createTextLabel(frame5, "Role", 2)
					createTextLabel(frame5, "Item", 3)
					createTextLabel(frame5, "Dist", 4)
				end
				barGui = folder.BarGui
				infoGui = folder.InfoGui
				barGui.Adornee = humanoidRootPart
				infoGui.Adornee = humanoidRootPart
				folder.NameGui.Adornee = humanoidRootPart
				root = infoGui.Root
				card = root.Card
				info = card.Info
				icon = root.Icon
				icon2 = arg.icon
				if icon2 then
					icon2 = arg.icon ~= ""
					if icon2 then
						icon.Visible = true
						icon.Size = UDim2.new(0, 33, 0, 33)
						if icon2 then
							icon.Image = arg.icon
						end
						fn28 = function(arg2, arg3, text, textColor3)
							local v7 = info:FindFirstChild(arg3)
							v7.TextSize = 11
							if text and text ~= "" then
								v7.Text = text
								v7.TextColor3 = textColor3
								v7.Visible = true
								return 414859880, 1
							end
							v7.Visible = false
							return 414859880, 0
						end
						n4 = 0 + (select(2, fn28(358201804, "Role", arg.role, arg.color))) + (select(2, fn28(358201804, "Item", arg.item, Color3.new(1, 1, 1))))
						if arg.distance then
							str = arg.distance .. "m"
						else
							str = ""
						end
						card.Visible = n4 + (select(2, fn28(358201804, "Dist", str, Color3.new(1, 1, 1)))) > 0
						nameGui = folder.NameGui
						name3 = nameGui:FindFirstChild("Name")
						name3.TextSize = 12
						name4 = arg.name or ""
						name3.Text = name4
						name3.TextColor3 = Color3.new(1, 1, 1)
						enabled = arg.name ~= nil and arg.name ~= ""
						nameGui.Enabled = enabled
						bar = barGui.Bar
						barGui.Enabled = arg.hp ~= nil
						if arg.hp then
							fill = bar.Fill
							fill.Size = UDim2.new(1, 0, arg.hp, 0)
							fill.BackgroundColor3 = (Color3.new(0.78431373834609985, 0.15686275064945221, 0.15686275064945221)):Lerp(Color3.new(0.078431375324726105, 0.54901963472366333, 0.19607843458652496), arg.hp)
							return
						end
					else
						icon.Visible = false
						icon.Size = UDim2.new(0, 33, 0, 33)
						if icon2 then
							icon.Image = arg.icon
						end
						fn28 = function(arg2, arg3, text, textColor3)
							local v7 = info:FindFirstChild(arg3)
							v7.TextSize = 11
							if text and text ~= "" then
								v7.Text = text
								v7.TextColor3 = textColor3
								v7.Visible = true
								return 414859880, 1
							end
							v7.Visible = false
							return 414859880, 0
						end
						n4 = 0 + (select(2, fn28(358201804, "Role", arg.role, arg.color))) + (select(2, fn28(358201804, "Item", arg.item, Color3.new(1, 1, 1))))
						if arg.distance then
							str = arg.distance .. "m"
						else
							str = ""
						end
						card.Visible = n4 + (select(2, fn28(358201804, "Dist", str, Color3.new(1, 1, 1)))) > 0
						nameGui = folder.NameGui
						name3 = nameGui:FindFirstChild("Name")
						name3.TextSize = 12
						name4 = arg.name or ""
						name3.Text = name4
						name3.TextColor3 = Color3.new(1, 1, 1)
						enabled = arg.name ~= nil and arg.name ~= ""
						nameGui.Enabled = enabled
						bar = barGui.Bar
						barGui.Enabled = arg.hp ~= nil
						if arg.hp then
							fill = bar.Fill
							fill.Size = UDim2.new(1, 0, arg.hp, 0)
							fill.BackgroundColor3 = (Color3.new(0.78431373834609985, 0.15686275064945221, 0.15686275064945221)):Lerp(Color3.new(0.078431375324726105, 0.54901963472366333, 0.19607843458652496), arg.hp)
							return
						end
					end
				else
					icon.Visible = false
					icon.Size = UDim2.new(0, 33, 0, 33)
					if icon2 then
						icon.Image = arg.icon
					end
					fn28 = function(arg2, arg3, text, textColor3)
						local v7 = info:FindFirstChild(arg3)
						v7.TextSize = 11
						if text and text ~= "" then
							v7.Text = text
							v7.TextColor3 = textColor3
							v7.Visible = true
							return 414859880, 1
						end
						v7.Visible = false
						return 414859880, 0
					end
					n4 = 0 + (select(2, fn28(358201804, "Role", arg.role, arg.color))) + (select(2, fn28(358201804, "Item", arg.item, Color3.new(1, 1, 1))))
					if arg.distance then
						str = arg.distance .. "m"
					else
						str = ""
					end
					card.Visible = n4 + (select(2, fn28(358201804, "Dist", str, Color3.new(1, 1, 1)))) > 0
					nameGui = folder.NameGui
					name3 = nameGui:FindFirstChild("Name")
					name3.TextSize = 12
					name3.Text = arg.name or ""
					name3.TextColor3 = Color3.new(1, 1, 1)
					nameGui.Enabled = arg.name ~= nil and arg.name ~= ""
					bar = barGui.Bar
					barGui.Enabled = arg.hp ~= nil
					if arg.hp then
						fill = bar.Fill
						fill.Size = UDim2.new(1, 0, arg.hp, 0)
						fill.BackgroundColor3 = (Color3.new(0.78431373834609985, 0.15686275064945221, 0.15686275064945221)):Lerp(Color3.new(0.078431375324726105, 0.54901963472366333, 0.19607843458652496), arg.hp)
						return
					end
				end
			end
		end
	end
	fn10 = function(adornee, fillColor, arg)
		local highlight, color8
		if arg ~= "Generator" and arg ~= "Window" then
			if arg then
				if arg:lower():find("killer") or arg:lower():find("survivor") then
					highlight = Instance.new("Highlight")
					highlight.Adornee = adornee
					highlight.FillColor = fillColor
					highlight.FillTransparency = 0.75
					color8 = Color3.new(1, 1, 1)
				elseif fillColor ~= color7 then
					if fillColor ~= color then
						if fillColor == color2 then
							highlight = Instance.new("Highlight")
							highlight.Adornee = adornee
							highlight.FillColor = fillColor
							highlight.FillTransparency = 0.75
							color8 = Color3.new(1, 1, 1)
						else
							highlight = Instance.new("Highlight")
							highlight.Adornee = adornee
							highlight.FillColor = fillColor
							highlight.FillTransparency = 0.75
							color8 = fillColor
						end
					else
						highlight = Instance.new("Highlight")
						highlight.Adornee = adornee
						highlight.FillColor = fillColor
						highlight.FillTransparency = 0.75
						color8 = Color3.new(1, 1, 1)
					end
				else
					highlight = Instance.new("Highlight")
					highlight.Adornee = adornee
					highlight.FillColor = fillColor
					highlight.FillTransparency = 0.75
					color8 = Color3.new(1, 1, 1)
				end
			elseif fillColor ~= color7 then
				if fillColor ~= color then
					if fillColor == color2 then
						highlight = Instance.new("Highlight")
						highlight.Adornee = adornee
						highlight.FillColor = fillColor
						highlight.FillTransparency = 0.75
						color8 = Color3.new(1, 1, 1)
					else
						highlight = Instance.new("Highlight")
						highlight.Adornee = adornee
						highlight.FillColor = fillColor
						highlight.FillTransparency = 0.75
						color8 = fillColor
					end
				else
					highlight = Instance.new("Highlight")
					highlight.Adornee = adornee
					highlight.FillColor = fillColor
					highlight.FillTransparency = 0.75
					color8 = Color3.new(1, 1, 1)
				end
			else
				highlight = Instance.new("Highlight")
				highlight.Adornee = adornee
				highlight.FillColor = fillColor
				highlight.FillTransparency = 0.75
				color8 = Color3.new(1, 1, 1)
			end
		else
			highlight = Instance.new("Highlight")
			highlight.Adornee = adornee
			highlight.FillColor = fillColor
			highlight.FillTransparency = 0.75
			color8 = Color3.new(1, 1, 1)
		end
		highlight.OutlineColor = color8
		highlight.OutlineTransparency = 0.3
		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		highlight.Enabled = true
		highlight.Parent = adornee
		local billboardGui = Instance.new("BillboardGui")
		billboardGui.Size = UDim2.new(0, 400, 0, 30)
		billboardGui.Adornee = adornee
		billboardGui.AlwaysOnTop = true
		billboardGui.StudsOffsetWorldSpace = Vector3.new(0, 4, 0)
		billboardGui.Parent = adornee
		local textLabel = Instance.new("TextLabel", billboardGui)
		textLabel.Size = UDim2.new(1, 0, 1, 0)
		textLabel.BackgroundTransparency = 1
		textLabel.Font = Enum.Font.GothamBold
		textLabel.TextSize = 13
		textLabel.TextColor3 = fillColor
		textLabel.TextStrokeTransparency = 0
		textLabel.TextXAlignment = Enum.TextXAlignment.Center
		local flag21 = fillColor == color2
		local flag22 = arg == "Generator"
		local name = arg or adornee.Name
		if _G.HiddenNameEnabled and not flag21 then
			name = "W424"
		end
		textLabel.Text = name
		textLabel.Visible = false
		local billboardGui2
		if flag22 then
			billboardGui2 = Instance.new("BillboardGui")
			billboardGui2.Size = UDim2.new(0, 120, 0, 26)
			billboardGui2.MaxDistance = 90
			billboardGui2.Adornee = adornee
			billboardGui2.AlwaysOnTop = true
			billboardGui2.StudsOffsetWorldSpace = Vector3.new(0, 0.5, 0)
			billboardGui2.LightInfluence = 0
			billboardGui2.Parent = adornee
			local frame = Instance.new("Frame", billboardGui2)
			frame.Size = UDim2.new(1, 0, 0, 10)
			frame.Position = UDim2.new(0, 0, 0, 0)
			frame.BackgroundColor3 = Color3.new(0.15686275064945221, 0.15686275064945221, 0.15686275064945221)
			frame.BorderSizePixel = 0
			Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 3)
			local frame2 = Instance.new("Frame", frame)
			frame2.Name = "Fill"
			frame2.Size = UDim2.new(0, 0, 1, 0)
			frame2.BackgroundColor3 = Color3.new(1, 0, 0)
			frame2.BorderSizePixel = 0
			Instance.new("UICorner", frame2).CornerRadius = UDim.new(0, 3)
			local textLabel2 = Instance.new("TextLabel", billboardGui2)
			textLabel2.Name = "PctLabel"
			textLabel2.Size = UDim2.new(1, 0, 0, 12)
			textLabel2.Position = UDim2.new(0, 0, 0, 10)
			textLabel2.BackgroundTransparency = 1
			textLabel2.Font = Enum.Font.GothamBold
			textLabel2.TextSize = 12
			textLabel2.TextColor3 = Color3.new(1, 1, 1)
			textLabel2.TextStrokeTransparency = 0
			textLabel2.Text = "0%"
			textLabel2.TextXAlignment = Enum.TextXAlignment.Center
			local function fn28()
				if adornee and adornee.Parent then
					local repairProgress = adornee:GetAttribute("RepairProgress")
					if repairProgress == nil then
						repairProgress = adornee:GetAttribute("ProgressRepair")
					end
					local n5 = math.clamp(tonumber(repairProgress) or 0, 0, 100)
					local n6 = n5 / 100
					local color9
					if not (n6 < 0.5) then
						color9 = Color3.new(1 - (n6 - 0.5) * 2, 1, 0)
					else
						color9 = Color3.new(1, n6 * 2, 0)
					end
					frame2.Size = UDim2.new(n6, 0, 1, 0)
					frame2.BackgroundColor3 = color9
					textLabel2.Text = math.floor(n5) .. "%"
					textLabel2.TextColor3 = color9
					return
				end
			end
			fn28()
			adornee:GetAttributeChangedSignal("RepairProgress"):Connect(fn28)
			adornee:GetAttributeChangedSignal("ProgressRepair"):Connect(fn28)
		end
		return { highlight = highlight, bill = billboardGui, mainLbl = textLabel, baseName = arg or adornee.Name, genBill = billboardGui2 }
	end
	local function fn28()
		local tbl23 = {}
		local map = workspace:FindFirstChild("Map")
		if map then
			table.insert(tbl23, map)
			for _, child in pairs(map:GetChildren()) do
				if not child:IsA("Folder") and not child:IsA("Model") then
					continue
				end
				table.insert(tbl23, child)
			end
			return tbl23
		end
		table.insert(tbl23, workspace)
		return tbl23
	end
	local function fn29(arg, arg2)
		if arg then
			local attribute = arg:GetAttribute(arg2)
			if attribute ~= nil then
				return attribute
			end
			local v7 = arg:FindFirstChild(arg2)
			if v7 then
				local ok, result = pcall(function()
					return v7.Value
				end)
				if ok then
					return result
				end
			end
		end
		return nil
	end
	local function fn30(arg)
		local humanoid = arg:FindFirstChildOfClass("Humanoid")
		if humanoid and not (humanoid.Health <= 0) and not arg:FindFirstChild("Knocked") and arg:GetAttribute("Knocked") ~= true or not humanoid and not arg:FindFirstChild("Knocked") and arg:GetAttribute("Knocked") ~= true then
			return false
		end
		return true
	end
	local function fn31()
		for _, v7 in pairs(tbl18) do
			local function fn32()
				v7:Disconnect()
			end
			pcall(fn32)
		end
		tbl18 = {}
		for k in pairs(tbl17) do
			fn15(k)
		end
		if flag12 and flag4 then
			local function fn32(arg)
				if arg and arg:IsA("Model") and arg.Name:lower():find("^scp") then
					local humanoid = arg:FindFirstChildOfClass("Humanoid")
					local head = arg:FindFirstChild("Head")
					if head then
						if humanoid and not tbl17[arg] or not humanoid and head and not tbl17[arg] then
							tbl17[arg] = fn10(arg, color7, arg.Name)
							return
						end
					else
						head = arg:FindFirstChild("HumanoidRootPart")
						if head then
							if humanoid and not tbl17[arg] or not humanoid and head and not tbl17[arg] then
								tbl17[arg] = fn10(arg, color7, arg.Name)
								return
							end
						else
							head = arg:FindFirstChild("Torso")
							if humanoid and not tbl17[arg] or not humanoid and head and not tbl17[arg] then
								tbl17[arg] = fn10(arg, color7, arg.Name)
								return
							end
						end
					end
				end
			end
			for _, child in pairs(workspace:GetChildren()) do
				fn32(child)
			end
			local map = workspace:FindFirstChild("Map")
			if map then
				for _, descendant in pairs(map:GetDescendants()) do
					fn32(descendant)
				end
			end
			local function fn33(child)
				task.wait(0.1)
				fn32(child)
			end
			table.insert(tbl18, workspace.ChildAdded:Connect(fn33))
			if map then
				table.insert(tbl18, map.DescendantAdded:Connect(function(descendant)
					task.wait(0.2)
					fn32(descendant)
				end))
			end
			local function fn34(descendant)
				if tbl17[descendant] then
					fn15(descendant)
				end
			end
			table.insert(tbl18, workspace.DescendantRemoving:Connect(fn34))
			return
		end
	end
	local function fn32(playerRef)
		local character = playerRef.Character
		if character and character.Name ~= "Lobby" then
			local exitTo
			for i = 1, 10 do
				if playerRef.Team and playerRef.Team.Name ~= "Neutral" then
					if playerRef.Team.Name ~= "" then
						exitTo = 1
						break
					end
					task.wait(0.5)
				else
					task.wait(0.5)
				end
			end
			local v7, v8
			if exitTo == 1 then
				local flag21 = playerRef.Team.Name == "Killer"
				v7 = tbl7[character]
				local selectedKiller, str, v9
				if v7 then
					if v7.isMurder ~= flag21 then
						fn9(character)
						v7 = nil
						if flag21 then
							if flag6 then
								if v7 then
									return
								end
								selectedKiller = fn29(playerRef, "SelectedKiller")
								if selectedKiller then
									if tostring(selectedKiller) ~= "" then
										str = tostring(selectedKiller)
									else
										str = playerRef.Name
									end
								else
									str = playerRef.Name
									v9 = fn10(character, color2, str)
									v9.isMurder = true
									v9.isKiller = true
									v9.playerRef = playerRef
									tbl7[character] = v9
									return
								end
								v9 = fn10(character, color2, str)
								v9.isMurder = true
								v9.isKiller = true
								v9.playerRef = playerRef
								tbl7[character] = v9
								return
							end
						elseif flag5 then
							if v7 then
								return
							end
							v8 = fn10(character, color, playerRef.Name)
							v8.isMurder = false
							v8.isKiller = false
							v8.wasKnocked = false
							v8.playerRef = playerRef
							tbl7[character] = v8
							return
						end
					elseif flag21 then
						if flag6 then
							if v7 then
								return
							end
							selectedKiller = fn29(playerRef, "SelectedKiller")
							if selectedKiller then
								if tostring(selectedKiller) ~= "" then
									str = tostring(selectedKiller)
								else
									str = playerRef.Name
								end
							else
								str = playerRef.Name
								v9 = fn10(character, color2, str)
								v9.isMurder = true
								v9.isKiller = true
								v9.playerRef = playerRef
								tbl7[character] = v9
								return
							end
							v9 = fn10(character, color2, str)
							v9.isMurder = true
							v9.isKiller = true
							v9.playerRef = playerRef
							tbl7[character] = v9
							return
						end
					elseif flag5 then
						if v7 then
							return
						end
						v8 = fn10(character, color, playerRef.Name)
						v8.isMurder = false
						v8.isKiller = false
						v8.wasKnocked = false
						v8.playerRef = playerRef
						tbl7[character] = v8
						return
					end
				elseif flag21 then
					if flag6 then
						if v7 then
							return
						end
						selectedKiller = fn29(playerRef, "SelectedKiller")
						if selectedKiller then
							if tostring(selectedKiller) ~= "" then
								str = tostring(selectedKiller)
							else
								str = playerRef.Name
							end
						else
							str = playerRef.Name
							v9 = fn10(character, color2, str)
							v9.isMurder = true
							v9.isKiller = true
							v9.playerRef = playerRef
							tbl7[character] = v9
							return
						end
						v9 = fn10(character, color2, str)
						v9.isMurder = true
						v9.isKiller = true
						v9.playerRef = playerRef
						tbl7[character] = v9
						return
					end
				elseif flag5 then
					if v7 then
						return
					end
					v8 = fn10(character, color, playerRef.Name)
					v8.isMurder = false
					v8.isKiller = false
					v8.wasKnocked = false
					v8.playerRef = playerRef
					tbl7[character] = v8
					return
				end
			else
				v7 = tbl7[character]
				if v7 then
					if v7.isMurder ~= false then
						fn9(character)
						v7 = nil
						if flag5 then
							if v7 then
								return
							end
							v8 = fn10(character, color, playerRef.Name)
							v8.isMurder = false
							v8.isKiller = false
							v8.wasKnocked = false
							v8.playerRef = playerRef
							tbl7[character] = v8
							return
						end
					elseif flag5 then
						if v7 then
							return
						end
						v8 = fn10(character, color, playerRef.Name)
						v8.isMurder = false
						v8.isKiller = false
						v8.wasKnocked = false
						v8.playerRef = playerRef
						tbl7[character] = v8
						return
					end
				elseif flag5 then
					if v7 then
						return
					end
					v8 = fn10(character, color, playerRef.Name)
					v8.isMurder = false
					v8.isKiller = false
					v8.wasKnocked = false
					v8.playerRef = playerRef
					tbl7[character] = v8
					return
				end
			end
			fn9(character)
			return
		end
	end
	local function fn33()
		for _, v7 in pairs(tbl15) do
			pcall(function()
				v7:Disconnect()
			end)
		end
		tbl15 = {}
	end
	local function fn34()
		for k in pairs(tbl8) do
			fn8(k)
		end
		for k in pairs(tbl11) do
			fn7(k)
		end
		tbl10 = {}
	end
	local function fn35(arg)
		if flag11 and arg.Name == "VaultTrigger" then
			local parent = arg.Parent
			if parent and parent:IsA("Model") and not tbl10[parent] and not tbl11[parent] then
				tbl10[parent] = true
				local bottom = parent:FindFirstChild("Bottom")
				local n3, v7, v8, exitTo
				if bottom then
					if not bottom:IsA("BasePart") then
						local v9, v10, v11 = ipairs(parent:GetChildren())
						n3 = 0
						v7 = (function(arg2, arg3, arg4) return coroutine.wrap(function() for k, v12 in arg2, arg3, arg4 do coroutine.yield(true, k, v12) end end) end)(v9, v10, v11)
						local exitTo3
						while true do
							local v12 = table.pack(v7())
							if v12[1] then
								v8 = v12[3]
								exitTo = nil
								while true do
									if v8:IsA("BasePart") then
										if v8.Name ~= "VaultTrigger" and v8.Name ~= "inviswall" then
											if not (n3 < v8.Size.Magnitude) then
												exitTo = 1
												break
											end
											n3 = v8.Size.Magnitude
											bottom = v8
											local v13 = table.pack(v7())
											if v13[1] then
												v8 = v13[3]
												continue
											end
										else
											exitTo = 1
											break
										end
										break
									end
									exitTo = 1
									break
								end
								if exitTo ~= 1 then
									exitTo3 = 1
									break
								end
							else
								break
							end
						end
						if exitTo3 == 1 and not bottom or exitTo3 ~= 1 and not bottom then
							return
						end
					end
				else
					local v9, v10, v11 = ipairs(parent:GetChildren())
					n3 = 0
					v7 = (function(arg2, arg3, arg4) return coroutine.wrap(function() for k, v12 in arg2, arg3, arg4 do coroutine.yield(true, k, v12) end end) end)(v9, v10, v11)
					local v12 = table.pack(v7())
					if not v12[1] then
						return
					end
					v8 = v12[3]
					local exitTo2
					while true do
						if v8:IsA("BasePart") then
							if v8.Name ~= "VaultTrigger" and v8.Name ~= "inviswall" then
								if not (n3 < v8.Size.Magnitude) then
									exitTo2 = 1
									break
								end
								n3 = v8.Size.Magnitude
								bottom = v8
								local v13 = table.pack(v7())
								if v13[1] then
									v8 = v13[3]
									continue
								end
							else
								exitTo2 = 1
								break
							end
							break
						end
						exitTo2 = 1
						break
					end
					if exitTo2 == 1 then
						local exitTo4
						while true do
							local v13 = table.pack(v7())
							if v13[1] then
								v8 = v13[3]
								exitTo = nil
								while true do
									if v8:IsA("BasePart") then
										if v8.Name ~= "VaultTrigger" and v8.Name ~= "inviswall" then
											if not (n3 < v8.Size.Magnitude) then
												exitTo = 1
												break
											end
											n3 = v8.Size.Magnitude
											bottom = v8
											local v14 = table.pack(v7())
											if v14[1] then
												v8 = v14[3]
												continue
											end
										else
											exitTo = 1
											break
										end
										break
									end
									exitTo = 1
									break
								end
								if exitTo ~= 1 then
									exitTo4 = 1
									break
								end
							else
								break
							end
						end
						if exitTo4 == 1 and not bottom or exitTo4 ~= 1 and not bottom then
							return
						end
					elseif not bottom then
						return
					end
				end
				if bottom:GetAttribute("ESP_OrigTrans") == nil then
					bottom:SetAttribute("ESP_OrigTrans", bottom.Transparency)
				end
				if bottom.Transparency > 0 then
					bottom.Transparency = 0
				end
				local highlight = Instance.new("Highlight")
				highlight.Name = "WindowHL"
				highlight.Adornee = bottom
				highlight.FillColor = Color3.new(1, 1, 1)
				highlight.FillTransparency = 0
				highlight.OutlineColor = Color3.new(1, 1, 1)
				highlight.OutlineTransparency = 0
				highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				highlight.Enabled = true
				highlight.Parent = bottom
				tbl11[parent] = { highlight = highlight, bottomPart = bottom }
				return
			end
		end
	end
	local function fn36(arg)
		if flag4 then
			local parent
			if arg:IsA("Model") or arg:IsA("Folder") then
				parent = arg
			elseif arg.Parent then
				if arg.Parent:IsA("Model") or arg.Parent:IsA("Folder") then
					parent = arg.Parent
				else
					parent = arg
				end
			else
				parent = arg
			end
			if not tbl10[parent] then
				local str = parent.Name:lower()
				local v7, v8, str2, str3, str4, name, model
				if parent:IsA("Model") then
					if parent.Name ~= "Generator" then
						if str:find("newpallet") then
							if parent:IsA("Model") and flag10 and not tbl8[parent] then
								tbl10[parent] = true
								v7 = tbl8
								v8 = color6
								if str:match("wrong") then
									str2 = "Fake Pallet"
								else
									str2 = "Pallet"
								end
								v7[parent] = fn10(parent, v8, str2)
								return
							end
						else
							if arg.Name ~= "VaultTrigger" and arg.Name ~= "Bottom" then
								if arg.Name == "ExitLever" or arg.Name == "RightGate" or arg.Name == "LeftGate" then
									if flag8 and not tbl8[arg] and not tbl10[arg] then
										tbl10[arg] = true
										if arg.Name == "ExitLever" then
											str3 = "Gate Lever"
										else
											str3 = "Gate Door"
										end
										tbl8[arg] = fn10(arg, color4, str3)
										return
									end
								elseif arg:IsA("Folder") or arg:IsA("Model") then
									if str:match("gate") then
										if flag8 then
											for _, child in pairs(arg:GetChildren()) do
												if child.Name ~= "ExitLever" and child.Name ~= "RightGate" and child.Name ~= "LeftGate" then
													continue
												end
												if not tbl8[child] and not tbl10[child] then
													tbl10[child] = true
													if child.Name == "ExitLever" then
														str4 = "Gate Lever"
													else
														str4 = "Gate Door"
													end
													tbl8[child] = fn10(child, color4, str4)
												end
											end
										end
									else
										name = arg.Name
										if name:match("^%d+$") then
											if flag8 then
												for _, child in pairs(arg:GetChildren()) do
													if child.Name ~= "ExitLever" and child.Name ~= "RightGate" and child.Name ~= "LeftGate" then
														continue
													end
													if not tbl8[child] and not tbl10[child] then
														tbl10[child] = true
														if child.Name == "ExitLever" then
															str4 = "Gate Lever"
														else
															str4 = "Gate Door"
														end
														tbl8[child] = fn10(child, color4, str4)
													end
												end
											end
										elseif str:match("hook") and not str:match("meat") and flag9 then
											model = parent:FindFirstChild("Model") or parent
											if not tbl8[model] and not tbl10[model] then
												tbl10[model] = true
												tbl8[model] = fn10(model, color5, "Hook")
												return
											end
										end
									end
								elseif str:match("hook") and not str:match("meat") and flag9 then
									model = parent:FindFirstChild("Model") or parent
									if not tbl8[model] and not tbl10[model] then
										tbl10[model] = true
										tbl8[model] = fn10(model, color5, "Hook")
										return
									end
								end
								return
							end
							fn35(arg)
							return
						end
					else
						local fn37, fn38, fn39, fn40, v9, tbl23, connection2, connection3, attributeChangedSignal, connect
						if parent:GetAttribute("RepairProgress") ~= nil or parent:GetAttribute("ProgressRepair") ~= nil or parent:GetAttribute("kickcount") ~= nil then
							if flag7 then
								fn37 = function(arg2)
									if arg2 then
										local repairProgress = arg2:GetAttribute("RepairProgress")
										if repairProgress == nil then
											repairProgress = arg2:GetAttribute("ProgressRepair")
										end
										local num = tonumber(repairProgress)
										if num then
											return num
										end
									end
									return 0
								end
								fn38 = function(arg2)
									if arg2 then
										local flag21 = arg2:GetAttribute("Completed") == true
										if flag21 then
											return flag21
										end
										return fn37(arg2) >= 100
									end
									return false
								end
								if fn38(parent) then
									if tbl8[parent] then
										fn8(parent)
									end
									tbl10[parent] = true
									return
								end
								tbl10[parent] = true
								tbl8[parent] = fn10(parent, color3, "Generator")
								fn39 = function()
									if parent then
										if parent.Parent then
											if fn38(parent) then
												local v10 = tbl8[parent]
												if v10 then
													if v10.highlight then
														pcall(function()
															v10.highlight:Destroy()
														end)
													end
													if v10.bill then
														pcall(function()
															v10.bill:Destroy()
														end)
													end
													if v10.genBill then
														pcall(function()
															v10.genBill:Destroy()
														end)
													end
													tbl8[parent] = nil
												end
												if genConnections[parent] then
													for _, v11 in pairs(genConnections[parent]) do
														pcall(function()
															v11:Disconnect()
														end)
													end
													genConnections[parent] = nil
												end
											end
										elseif tbl8[parent] then
											fn8(parent)
											return
										end
									elseif tbl8[parent] then
										fn8(parent)
										return
									end
								end
								if genConnections[parent] then
									for _, v10 in pairs(genConnections[parent]) do
										fn40 = function()
											v10:Disconnect()
										end
										pcall(fn40)
									end
									genConnections[parent] = nil
								end
								v9 = genConnections
								tbl23 = {}
								connection2 = parent:GetAttributeChangedSignal("Completed"):Connect(fn39)
								connection3 = parent:GetAttributeChangedSignal("RepairProgress"):Connect(fn39)
								attributeChangedSignal = parent:GetAttributeChangedSignal("ProgressRepair")
								connect = attributeChangedSignal.Connect
								tbl23[1] = connection2
								tbl23[2] = connection3
								do
									local values = table.pack(connect(attributeChangedSignal, fn39))
									table.move(values, 1, values.n, 3, tbl23)
								end
								v9[parent] = tbl23
								task.spawn(function()
									while parent do
										if parent.Parent and tbl8[parent] then
											task.wait(2)
											if parent and parent.Parent then
												fn39()
												continue
											end
										end
										break
									end
								end)
								return
							end
						else
							if not str:find("newpallet") then
								if arg.Name ~= "VaultTrigger" and arg.Name ~= "Bottom" then
									if arg.Name == "ExitLever" then
										if flag8 then
											if tbl8[arg] then
												return
											end
											if tbl10[arg] then
												return
											end
											tbl10[arg] = true
											if arg.Name == "ExitLever" then
												str3 = "Gate Lever"
											else
												str3 = "Gate Door"
											end
											tbl8[arg] = fn10(arg, color4, str3)
										end
										return
									end
									if arg.Name == "RightGate" then
										if flag8 then
											if tbl8[arg] then
												return
											end
											if tbl10[arg] then
												return
											end
											tbl10[arg] = true
											if arg.Name == "ExitLever" then
												str3 = "Gate Lever"
											else
												str3 = "Gate Door"
											end
											tbl8[arg] = fn10(arg, color4, str3)
										end
										return
									end
									if arg.Name == "LeftGate" then
										if flag8 then
											if tbl8[arg] then
												return
											end
											if tbl10[arg] then
												return
											end
											tbl10[arg] = true
											if arg.Name == "ExitLever" then
												str3 = "Gate Lever"
											else
												str3 = "Gate Door"
											end
											tbl8[arg] = fn10(arg, color4, str3)
										end
										return
									end
									if arg:IsA("Folder") then
										if str:match("gate") then
											if flag8 then
												for _, child in pairs(arg:GetChildren()) do
													if child.Name ~= "ExitLever" and child.Name ~= "RightGate" and child.Name ~= "LeftGate" then
														continue
													end
													if not tbl8[child] and not tbl10[child] then
														tbl10[child] = true
														if child.Name == "ExitLever" then
															str4 = "Gate Lever"
														else
															str4 = "Gate Door"
														end
														tbl8[child] = fn10(child, color4, str4)
													end
												end
											end
											return
										end
										name = arg.Name
										if name:match("^%d+$") then
											if flag8 then
												for _, child in pairs(arg:GetChildren()) do
													if child.Name ~= "ExitLever" and child.Name ~= "RightGate" and child.Name ~= "LeftGate" then
														continue
													end
													if not tbl8[child] and not tbl10[child] then
														tbl10[child] = true
														if child.Name == "ExitLever" then
															str4 = "Gate Lever"
														else
															str4 = "Gate Door"
														end
														tbl8[child] = fn10(child, color4, str4)
													end
												end
											end
											return
										end
										if str:match("hook") then
											if str:match("meat") then
												return
											end
											if flag9 then
												model = parent:FindFirstChild("Model") or parent
												if tbl8[model] then
													return
												end
												if tbl10[model] then
													return
												end
												tbl10[model] = true
												tbl8[model] = fn10(model, color5, "Hook")
											end
										end
										return
									end
									if arg:IsA("Model") then
										if str:match("gate") then
											if flag8 then
												for _, child in pairs(arg:GetChildren()) do
													if child.Name ~= "ExitLever" and child.Name ~= "RightGate" and child.Name ~= "LeftGate" then
														continue
													end
													if not tbl8[child] and not tbl10[child] then
														tbl10[child] = true
														if child.Name == "ExitLever" then
															str4 = "Gate Lever"
														else
															str4 = "Gate Door"
														end
														tbl8[child] = fn10(child, color4, str4)
													end
												end
											end
											return
										end
										name = arg.Name
										if name:match("^%d+$") then
											if flag8 then
												for _, child in pairs(arg:GetChildren()) do
													if child.Name ~= "ExitLever" and child.Name ~= "RightGate" and child.Name ~= "LeftGate" then
														continue
													end
													if not tbl8[child] and not tbl10[child] then
														tbl10[child] = true
														if child.Name == "ExitLever" then
															str4 = "Gate Lever"
														else
															str4 = "Gate Door"
														end
														tbl8[child] = fn10(child, color4, str4)
													end
												end
											end
											return
										end
										if str:match("hook") then
											if str:match("meat") then
												return
											end
											if flag9 then
												model = parent:FindFirstChild("Model") or parent
												if tbl8[model] then
													return
												end
												if tbl10[model] then
													return
												end
												tbl10[model] = true
												tbl8[model] = fn10(model, color5, "Hook")
											end
										end
										return
									end
									if str:match("hook") then
										if str:match("meat") then
											return
										end
										if flag9 then
											model = parent:FindFirstChild("Model") or parent
											if tbl8[model] then
												return
											end
											if tbl10[model] then
												return
											end
											tbl10[model] = true
											tbl8[model] = fn10(model, color5, "Hook")
										end
									end
									return
								end
								fn35(arg)
								return
							end
							if parent:IsA("Model") and flag10 and not tbl8[parent] then
								tbl10[parent] = true
								v7 = tbl8
								v8 = color6
								if str:match("wrong") then
									str2 = "Fake Pallet"
								else
									str2 = "Pallet"
								end
								v7[parent] = fn10(parent, v8, str2)
								return
							end
						end
					end
				else
					if not str:find("newpallet") then
						if arg.Name ~= "VaultTrigger" and arg.Name ~= "Bottom" then
							if arg.Name == "ExitLever" then
								if flag8 then
									if tbl8[arg] then
										return
									end
									if tbl10[arg] then
										return
									end
									tbl10[arg] = true
									if arg.Name == "ExitLever" then
										str3 = "Gate Lever"
									else
										str3 = "Gate Door"
									end
									tbl8[arg] = fn10(arg, color4, str3)
								end
								return
							end
							if arg.Name == "RightGate" then
								if flag8 then
									if tbl8[arg] then
										return
									end
									if tbl10[arg] then
										return
									end
									tbl10[arg] = true
									if arg.Name == "ExitLever" then
										str3 = "Gate Lever"
									else
										str3 = "Gate Door"
									end
									tbl8[arg] = fn10(arg, color4, str3)
								end
								return
							end
							if arg.Name == "LeftGate" then
								if flag8 then
									if tbl8[arg] then
										return
									end
									if tbl10[arg] then
										return
									end
									tbl10[arg] = true
									if arg.Name == "ExitLever" then
										str3 = "Gate Lever"
									else
										str3 = "Gate Door"
									end
									tbl8[arg] = fn10(arg, color4, str3)
								end
								return
							end
							if arg:IsA("Folder") then
								if str:match("gate") then
									if flag8 then
										for _, child in pairs(arg:GetChildren()) do
											if child.Name ~= "ExitLever" and child.Name ~= "RightGate" and child.Name ~= "LeftGate" then
												continue
											end
											if not tbl8[child] and not tbl10[child] then
												tbl10[child] = true
												if child.Name == "ExitLever" then
													str4 = "Gate Lever"
												else
													str4 = "Gate Door"
												end
												tbl8[child] = fn10(child, color4, str4)
											end
										end
									end
									return
								end
								name = arg.Name
								if name:match("^%d+$") then
									if flag8 then
										for _, child in pairs(arg:GetChildren()) do
											if child.Name ~= "ExitLever" and child.Name ~= "RightGate" and child.Name ~= "LeftGate" then
												continue
											end
											if not tbl8[child] and not tbl10[child] then
												tbl10[child] = true
												if child.Name == "ExitLever" then
													str4 = "Gate Lever"
												else
													str4 = "Gate Door"
												end
												tbl8[child] = fn10(child, color4, str4)
											end
										end
									end
									return
								end
								if str:match("hook") then
									if str:match("meat") then
										return
									end
									if flag9 then
										model = parent:FindFirstChild("Model") or parent
										if tbl8[model] then
											return
										end
										if tbl10[model] then
											return
										end
										tbl10[model] = true
										tbl8[model] = fn10(model, color5, "Hook")
									end
								end
								return
							end
							if arg:IsA("Model") then
								if str:match("gate") then
									if flag8 then
										for _, child in pairs(arg:GetChildren()) do
											if child.Name ~= "ExitLever" and child.Name ~= "RightGate" and child.Name ~= "LeftGate" then
												continue
											end
											if not tbl8[child] and not tbl10[child] then
												tbl10[child] = true
												if child.Name == "ExitLever" then
													str4 = "Gate Lever"
												else
													str4 = "Gate Door"
												end
												tbl8[child] = fn10(child, color4, str4)
											end
										end
									end
									return
								end
								if arg.Name:match("^%d+$") then
									if flag8 then
										for _, child in pairs(arg:GetChildren()) do
											if child.Name ~= "ExitLever" and child.Name ~= "RightGate" and child.Name ~= "LeftGate" then
												continue
											end
											if not tbl8[child] and not tbl10[child] then
												tbl10[child] = true
												if child.Name == "ExitLever" then
													str4 = "Gate Lever"
												else
													str4 = "Gate Door"
												end
												tbl8[child] = fn10(child, color4, str4)
											end
										end
									end
									return
								end
								if str:match("hook") then
									if str:match("meat") then
										return
									end
									if flag9 then
										model = parent:FindFirstChild("Model") or parent
										if tbl8[model] then
											return
										end
										if tbl10[model] then
											return
										end
										tbl10[model] = true
										tbl8[model] = fn10(model, color5, "Hook")
									end
								end
								return
							end
							if str:match("hook") then
								if str:match("meat") then
									return
								end
								if flag9 then
									model = parent:FindFirstChild("Model") or parent
									if tbl8[model] then
										return
									end
									if tbl10[model] then
										return
									end
									tbl10[model] = true
									tbl8[model] = fn10(model, color5, "Hook")
								end
							end
							return
						end
						fn35(arg)
						return
					end
					if parent:IsA("Model") and flag10 and not tbl8[parent] then
						tbl10[parent] = true
						v7 = tbl8
						v8 = color6
						if str:match("wrong") then
							str2 = "Fake Pallet"
						else
							str2 = "Pallet"
						end
						v7[parent] = fn10(parent, v8, str2)
						return
					end
				end
			end
		end
	end
	fn11 = function()
		if flag4 and not flag19 then
			flag19 = true
			fn33()
			fn34()
			local fn37
			for _, v7 in pairs(fn28()) do
				fn37 = function(arg, arg2, arg3)
					if not (arg3 > 5) then
						for _, child in pairs(arg2:GetChildren()) do
							fn36(child)
							if not child:IsA("Folder") and not child:IsA("Model") then
								continue
							end
							if child:IsA("Model") then
								if child.Name ~= "Generator" or child:GetAttribute("RepairProgress") == nil and child:GetAttribute("ProgressRepair") == nil and child:GetAttribute("kickcount") == nil then
									fn37(arg, child, arg3 + 1)
								end
							else
								fn37(300204437, child, arg3 + 1)
							end
						end
					end
					return 307589164
				end
				fn37(300204437, v7, 1)
				table.insert(tbl15, v7.DescendantAdded:Connect(function(descendant)
					task.wait()
					fn36(descendant)
				end))
				table.insert(tbl15, v7.DescendantRemoving:Connect(function(descendant)
					fn8(descendant)
					if descendant.Parent and tbl8[descendant.Parent] then
						fn8(descendant.Parent)
						return
					end
				end))
			end
			fn31()
			return
		end
	end
	local function fn37()
		local v7 = flag13
		if not flag13 then
			v7 = flag14
			if not flag14 then
				v7 = flag16
				if not flag16 then
					v7 = flag17
					if not flag17 then
						v7 = flag15
						if not flag15 then
							return flag18
						end
					end
				end
			end
		end
		return v7
	end
	fn12 = function()
		if _G.MengHubThread then
			pcall(task.cancel, _G.MengHubThread)
			_G.MengHubThread = nil
		end
		_G.MengHubThread = task.spawn(function()
			while flag4 do
				local humanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				for k, v7 in pairs(tbl7) do
					if k and k.Parent then
						if v7.highlight then
							v7.highlight.Enabled = true
						end
						local head = k:FindFirstChild("Head")
						if head then
							local color8
							if v7.isKiller then
								color8 = color2 or color
							else
								color8 = color
							end
							if not v7.isKiller then
								local v8 = fn30(k)
								if v7.wasKnocked ~= v8 then
									v7.wasKnocked = v8
									if v7.highlight then
										local color9
										if v8 then
											color9 = Color3.new(1, 0.64705884456634521, 0)
										else
											color9 = color
										end
										v7.highlight.FillColor = color9
										v7.highlight.OutlineColor = Color3.new(1, 1, 1)
										if v8 then
											color8 = Color3.new(1, 0.64705884456634521, 0)
										end
									elseif v8 then
										color8 = Color3.new(1, 0.64705884456634521, 0)
									end
								elseif v8 then
									color8 = Color3.new(1, 0.64705884456634521, 0)
								end
							end
							if v7.mainLbl then
								v7.mainLbl.Visible = false
							end
							local baseName = v7.baseName
							if _G.HiddenNameEnabled and not v7.isKiller then
								baseName = "W424HUB #1"
							end
							local humanoid = k:FindFirstChildOfClass("Humanoid")
							local hp
							if humanoid then
								hp = math.clamp(humanoid.Health / math.max(humanoid.MaxHealth, 1), 0, 1)
							else
								hp = 1
							end
							local str = ""
							if not v7.isKiller then
								if fn30(k) then
									str = " [Downed]"
								elseif hp < 1 then
									str = " [Injured]"
								end
							end
							local equippedItem = v7.playerRef and v7.playerRef:GetAttribute("EquippedItem")
							local isKiller = v7.isKiller
							local flag21 = not isKiller
							if isKiller then
								flag21 = flag21 and equippedItem ~= ""
							else
								flag21 = equippedItem and equippedItem ~= ""
							end
							local distance
							if flag14 then
								if humanoidRootPart then
									distance = math.floor((head.Position - humanoidRootPart.Position).Magnitude)
								end
							end
							if fn37() then
								if flag13 then
									baseName = baseName or ""
								else
									baseName = ""
								end
								local tbl23 = { name = baseName }
								local role
								if flag18 then
									local str2
									if v7.isKiller then
										str2 = "Killer"
									else
										str2 = "Survivor"
									end
									role = str2 .. str
								else
									role = ""
								end
								tbl23.role = role
								local item
								if flag17 and flag21 then
									item = tostring(equippedItem)
								else
									item = ""
								end
								tbl23.item = item
								local v8
								if flag16 and flag21 then
									v8 = fn14(equippedItem) or nil
								end
								tbl23.icon = v8
								tbl23.distance = distance
								if not flag15 then
									hp = nil
								end
								tbl23.hp = hp
								tbl23.color = color8
								tbl23.offsetY = 5
								fn27(k, "PE_Modern", tbl23)
							else
								local peModern = k:FindFirstChild("PE_Modern")
								if peModern then
									peModern:Destroy()
								end
							end
						else
							fn9(k)
						end
						continue
					end
					fn9(k)
				end
				for k, v7 in pairs(tbl17) do
					if k then
						if k.Parent then
							if v7.highlight then
								v7.highlight.Enabled = true
							end
						else
							fn15(k)
						end
						continue
					end
					fn15(k)
				end
				task.wait(0.3)
			end
		end)
	end
	local function fn38(arg)
		if tbl12[arg] then
			for _, v7 in pairs(tbl12[arg]) do
				pcall(function()
					v7:Disconnect()
				end)
			end
			tbl12[arg] = nil
		end
		if arg.Character then
			fn9(arg.Character)
		end
	end
	local function fn39(arg)
		if arg ~= LocalPlayer then
			if tbl12[arg] then
				for _, v7 in pairs(tbl12[arg]) do
					pcall(function()
						v7:Disconnect()
					end)
				end
			end
			local v7 = tbl12
			local connection2 = arg.CharacterAdded:Connect(function()
				task.wait(2)
				if flag4 then
					fn32(arg)
				end
			end)
			local connection3 = arg.CharacterRemoving:Connect(function(character)
				fn9(character)
			end)
			local signal = arg:GetPropertyChangedSignal("Team")
			local connect = signal.Connect
			local function fn40()
				task.wait(0.5)
				if flag4 and arg.Character and arg.Character.Name ~= "Lobby" then
					local character = arg.Character
					if tbl7[character] then
						fn9(character)
					end
					fn32(arg)
					return
				end
			end
			local tbl23 = { connection2, connection3, connect(signal, fn40) }
			v7[arg] = tbl23
			if arg.Character and flag4 then
				fn32(arg)
				return
			end
		end
	end
	local function fn40()
		for k in pairs(tbl12) do
			fn38(k)
		end
		tbl12 = {}
		for _, v7 in pairs(tbl16) do
			pcall(function()
				v7:Disconnect()
			end)
		end
		tbl16 = {}
		for _, player in pairs(Players:GetPlayers()) do
			fn39(player)
		end
		table.insert(tbl16, Players.PlayerAdded:Connect(function(player)
			fn39(player)
		end))
		table.insert(tbl16, Players.PlayerRemoving:Connect(function(player)
			fn38(player)
		end))
	end
	LocalPlayer.CharacterAdded:Connect(function()
		flag19 = false
		tbl9 = {}
		fn34()
		fn33()
		fn19()
		for k in pairs(tbl17) do
			fn15(k)
		end
		for _, v7 in pairs(tbl18) do
			pcall(function()
				v7:Disconnect()
			end)
		end
		tbl18 = {}
		for k in pairs(tbl7) do
			fn9(k)
		end
		task.wait(2)
		if flag4 then
			fn40()
			fn11()
			fn12()
		end
	end)
	local v7 = tbl.ESP:AddSection("Enable ESP")
	v7:AddToggle({
		Title = "Enable ESP",
		Default = false,
		Callback = function(arg)
			flag4 = arg
			if arg then
				fn40()
				fn11()
				fn12()
				return
			end
			if _G.MengHubThread then
				pcall(task.cancel, _G.MengHubThread)
				_G.MengHubThread = nil
			end
			fn19()
			for k in pairs(tbl7) do
				fn9(k)
			end
			for _, player in ipairs(Players:GetPlayers()) do
				if player.Character then
					local peModern = player.Character:FindFirstChild("PE_Modern")
					if peModern then
						peModern:Destroy()
					end
				end
			end
			fn34()
			fn33()
			for k in pairs(tbl17) do
				fn15(k)
			end
			for _, v8 in pairs(tbl18) do
				local function fn41()
					v8:Disconnect()
				end
				pcall(fn41)
			end
			tbl18 = {}
			for k in pairs(tbl12) do
				fn38(k)
			end
			for _, v8 in pairs(tbl16) do
				local function fn41()
					v8:Disconnect()
				end
				pcall(fn41)
			end
			tbl16 = {}
			tbl9 = {}
			flag19 = false
		end,
	})
	v7:AddToggle({
		Title = "Enable Killer Prediction",
		Default = false,
		Callback = function(killerPredictEnabled)
			local function fn41()
				local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
				if playerGui then
					return playerGui
				end
				return LocalPlayer.PlayerGui
			end
			local killerPredictUI = fn41():FindFirstChild("KillerPredictUI")
			if killerPredictUI then
				killerPredictUI:Destroy()
			end
			getgenv().KillerPredictEnabled = killerPredictEnabled
			if killerPredictEnabled then
				local function createScreenGui()
					local v8 = fn41()
					local killerPredictUI2 = v8:FindFirstChild("KillerPredictUI")
					if killerPredictUI2 then
						killerPredictUI2:Destroy()
					end
					local screenGui = Instance.new("ScreenGui")
					screenGui.Name = "KillerPredictUI"
					screenGui.ResetOnSpawn = false
					screenGui.IgnoreGuiInset = true
					screenGui.Parent = v8
					local frame = Instance.new("Frame")
					frame.Name = "MainFrame"
					frame.Size = UDim2.new(0, 160, 0, 45)
					frame.Position = UDim2.new(0.5, -80, 0, 55)
					frame.BackgroundColor3 = Color3.new(0.058823529630899429, 0.058823529630899429, 0.098039217293262482)
					frame.BackgroundTransparency = 0.35
					frame.BorderSizePixel = 0
					frame.Visible = false
					frame.Parent = screenGui
					Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
					local uiStroke = Instance.new("UIStroke", frame)
					uiStroke.Color = Color3.new(0.19607843458652496, 0.58823531866073608, 1)
					uiStroke.Thickness = 1.8
					uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					local textLabel = Instance.new("TextLabel")
					textLabel.Size = UDim2.new(1, 0, 0.44999998807907104, 0)
					textLabel.Position = UDim2.new(0, 0, 0, 0)
					textLabel.BackgroundTransparency = 1
					textLabel.Text = "Predict Next Killer"
					textLabel.TextColor3 = Color3.new(1, 0.39215686917304993, 0.39215686917304993)
					textLabel.Font = Enum.Font.GothamBold
					textLabel.TextSize = 11
					textLabel.TextXAlignment = Enum.TextXAlignment.Center
					textLabel.Parent = frame
					local textLabel2 = Instance.new("TextLabel")
					textLabel2.Name = "PredictName"
					textLabel2.Size = UDim2.new(1, 0, 0.55000001192092896, 0)
					textLabel2.Position = UDim2.new(0, 0, 0.44999998807907104, 0)
					textLabel2.BackgroundTransparency = 1
					textLabel2.Text = "Scanning..."
					textLabel2.TextColor3 = Color3.new(1, 1, 1)
					textLabel2.Font = Enum.Font.GothamBold
					textLabel2.TextSize = 13
					textLabel2.TextXAlignment = Enum.TextXAlignment.Center
					textLabel2.Parent = frame
					return screenGui
				end
				createScreenGui()
				local function fn42()
					local mainFrame = (fn41():FindFirstChild("KillerPredictUI") or createScreenGui()):FindFirstChild("MainFrame")
					if mainFrame then
						return mainFrame, (mainFrame:FindFirstChild("PredictName"))
					end
					return mainFrame, mainFrame
				end
				task.spawn(function()
					while getgenv().KillerPredictEnabled do
						pcall(function()
							local state = 1
							local v8, flowExit4, info, n3, text, v9, v10, kc, num, flowExit13, flowExit11, num2, flowExit6
							while true do
								if state == 1 then
									local team = LocalPlayer.Team
									team = team and team.Name == "Spectator"
									local v11
									v11, v8 = fn42()
									if v11 and v11.Visible ~= team then
										v11.Visible = team
										if not team then
											flowExit4 = 0
										end
									else
										if not team then
											flowExit4 = 0
										end
									end
									if team then
										local flowJoin3 = false
										local spectator = fn41():FindFirstChild("Spectator")
										if spectator then
											info = spectator:FindFirstChild("Info")
											if info then
												local leaderboard = info:FindFirstChild("Leaderboard")
												if leaderboard then
													local leaderboard2 = leaderboard:FindFirstChild("Leaderboard")
													if leaderboard2 then
														local v12, v13, v14 = ipairs(leaderboard2:GetChildren())
														n3 = -1
														text = "Unknown"
														v9 = (function(arg, arg2, arg3) return coroutine.wrap(function() for k, v15 in arg, arg2, arg3 do coroutine.yield(true, k, v15) end end) end)(v12, v13, v14)
														local v15 = table.pack(v9())
														if v15[1] then
															v10 = v15[3]
															if v10:IsA("GuiObject") then
																kc = v10:FindFirstChild("kc")
																if kc then
																	flowExit4 = 3
																else
																	flowExit4 = 2
																end
															else
																flowExit4 = 2
															end
														else
															flowExit4 = 1
														end
													else
														flowJoin3 = true
													end
												else
													flowJoin3 = true
												end
											else
												flowJoin3 = true
											end
										else
											flowJoin3 = true
										end
										if flowJoin3 then
											if v8 and v8.Text ~= "Waiting..." then
												v8.Text = "Waiting..."
												return
											end
											flowExit4 = 0
										end
									end
									if flowExit4 == 0 then
										state = 11
									elseif flowExit4 == 1 then
										state = 6
									elseif flowExit4 == 2 then
										state = 2
									else
										while true do
											local kc2 = kc:FindFirstChild("kc")
											if kc2 then
												num = tonumber(kc2.Text)
												if num then
													if not (num > -1) then
														while true do
															local v12 = table.pack(v9())
															if v12[1] then
																v10 = v12[3]
																if v10:IsA("GuiObject") then
																	kc = v10:FindFirstChild("kc")
																	if kc then
																		flowExit11 = 1
																		break
																	end
																end
															else
																local your = info:FindFirstChild("Your")
																if your then
																	local killerChance = your:FindFirstChild("KillerChance")
																	if killerChance then
																		num2 = tonumber(killerChance.Text)
																		if num2 then
																			flowExit11 = 2
																			break
																		end
																	end
																end
																flowExit11 = 0
																break
															end
														end
														if flowExit11 == 0 then
															flowExit13 = 3
															break
														elseif flowExit11 ~= 1 then
															flowExit13 = 4
															break
														end
													else
														flowExit13 = 2
														break
													end
												else
													flowExit13 = 1
													break
												end
											else
												flowExit13 = 0
												break
											end
										end
										if flowExit13 == 0 then
											state = 2
										elseif flowExit13 == 1 then
											state = 4
										elseif flowExit13 == 2 then
											state = 5
										elseif flowExit13 == 3 then
											state = 8
										else
											state = 7
										end
									end
								elseif state == 2 then
									local v11 = table.pack(v9())
									if v11[1] then
										v10 = v11[3]
										state = 3
									else
										state = 6
									end
								elseif state == 3 then
									if v10:IsA("GuiObject") then
										local kc2 = v10:FindFirstChild("kc")
										if kc2 then
											local kc3 = kc2:FindFirstChild("kc")
											if kc3 then
												num = tonumber(kc3.Text)
												if num then
													if not (n3 < num) then
														state = 2
													else
														state = 5
													end
												elseif not (n3 < 0) then
													state = 2
												else
													state = 4
												end
											else
												state = 2
											end
										else
											state = 2
										end
									else
										state = 2
									end
								elseif state == 4 then
									text = v10.Name
									n3 = 0
									local v11 = table.pack(v9())
									if v11[1] then
										v10 = v11[3]
										if v10:IsA("GuiObject") then
											local kc2 = v10:FindFirstChild("kc")
											if kc2 then
												local kc3 = kc2:FindFirstChild("kc")
												if kc3 then
													num = tonumber(kc3.Text)
													if num then
														if not (num > 0) then
															state = 2
														else
															state = 5
														end
													else
														state = 2
													end
												else
													state = 2
												end
											else
												state = 2
											end
										else
											state = 2
										end
									else
										local your = info:FindFirstChild("Your")
										if your then
											local killerChance = your:FindFirstChild("KillerChance")
											if killerChance then
												num2 = tonumber(killerChance.Text)
												if num2 then
													state = 7
												else
													state = 9
												end
											else
												state = 9
											end
										else
											state = 9
										end
									end
								elseif state == 5 then
									text = v10.Name
									n3 = num
									local v11 = table.pack(v9())
									if v11[1] then
										v10 = v11[3]
										state = 3
									else
										state = 6
									end
								elseif state == 6 then
									local flowJoin5 = false
									local your = info:FindFirstChild("Your")
									if your then
										local killerChance = your:FindFirstChild("KillerChance")
										if killerChance then
											num2 = tonumber(killerChance.Text)
											if num2 then
												flowExit6 = 0
											else
												flowJoin5 = true
											end
										else
											flowJoin5 = true
										end
									else
										flowJoin5 = true
									end
									if flowJoin5 then
										if not (n3 < 0) then
											flowExit6 = 1
										else
											flowExit6 = 2
										end
									end
									if flowExit6 == 0 then
										state = 7
									elseif flowExit6 == 1 then
										state = 9
									else
										state = 8
									end
								elseif state == 7 then
									if not (n3 < num2) then
										state = 9
									else
										state = 8
									end
								elseif state == 8 then
									text = LocalPlayer.Name .. " (You)"
									if v8 then
										state = 10
									else
										state = 11
									end
								elseif state == 9 then
									if v8 then
										state = 10
									else
										state = 11
									end
								elseif state == 10 then
									if v8.Text ~= text then
										v8.Text = text
										return
									end
									state = 11
								elseif state == 11 then
									return
								end
							end
						end)
						task.wait(1)
					end
				end)
			end
		end,
	})
	local v8 = tbl.ESP:AddSection("ESP Role")
	v8:AddToggle({
		Title = "ESP Survivor",
		Default = true,
		Callback = function(arg)
			flag5 = arg
		end,
	})
	v8:AddToggle({
		Title = "ESP Killer",
		Default = true,
		Callback = function(arg)
			flag6 = arg
		end,
	})
	v8:AddToggle({
		Title = "ESP Zombie Dummy",
		Default = true,
		Callback = function(arg)
			flag12 = arg
			if arg then
				if flag4 then
					fn31()
					return
				end
			else
				for k in pairs(tbl17) do
					fn15(k)
				end
			end
		end,
	})
	local v9 = tbl.ESP:AddSection("ESP Object")
	v9:AddToggle({
		Title = "ESP Generator",
		Default = true,
		Callback = function(arg)
			flag7 = arg
			if arg and flag4 then
				flag19 = false
				fn11()
				return
			end
		end,
	})
	local w424GenInfo = { Enabled = false, Hidden = false, Thread = nil, Entries = {} }
	local function fn41(arg)
		local primaryPart = arg.PrimaryPart
		if primaryPart then
			return primaryPart
		end
		return (arg:FindFirstChildWhichIsA("BasePart"))
	end
	local tbl23 = {}
	local n3 = 0
	local function fn42()
		if not (os.clock() - n3 < 3) then
			n3 = os.clock()
			local tbl24 = {}
			local map = workspace:FindFirstChild("Map") or workspace
			for _, descendant in ipairs(map:GetDescendants()) do
				if descendant:IsA("Model") and descendant.Name == "Generator" then
					if descendant:GetAttribute("RepairProgress") == nil and descendant:GetAttribute("ProgressRepair") == nil and descendant:GetAttribute("kickcount") == nil then
						continue
					end
					tbl24[#tbl24 + 1] = descendant
				end
			end
			tbl23 = tbl24
			return tbl24
		end
		return tbl23
	end
	local function fn43(arg, arg2, adornee)
		local billboardGui = Instance.new("BillboardGui")
		billboardGui.Name = "W424_GenName"
		billboardGui.Adornee = adornee
		billboardGui.AlwaysOnTop = true
		billboardGui.Size = UDim2.new(0, 200, 0, 26)
		billboardGui.StudsOffsetWorldSpace = Vector3.new(0, 4, 0)
		billboardGui.MaxDistance = 200
		billboardGui.LightInfluence = 0
		billboardGui.Enabled = not w424GenInfo.Hidden
		billboardGui.Parent = adornee
		local textLabel = Instance.new("TextLabel", billboardGui)
		textLabel.Size = UDim2.new(1, 0, 1, 0)
		textLabel.BackgroundTransparency = 1
		textLabel.Font = Enum.Font.GothamBold
		textLabel.TextSize = 14
		textLabel.TextStrokeTransparency = 0
		textLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
		textLabel.Text = "Gen #" .. arg2
		textLabel.TextColor3 = Color3.new(1, 1, 1)
		w424GenInfo.Entries[arg] = { billboard = billboardGui, label = textLabel, index = arg2, part = adornee }
	end
	local function fn44(arg)
		local v10 = w424GenInfo.Entries[arg]
		if not v10 then
			return
		end
		if v10.billboard then
			pcall(function()
				v10.billboard:Destroy()
			end)
		end
		w424GenInfo.Entries[arg] = nil
	end
	local function fn45()
		for k in pairs(w424GenInfo.Entries) do
			fn44(k)
		end
		w424GenInfo.Entries = {}
	end
	local function fn46()
		if w424GenInfo.Thread then
			pcall(task.cancel, w424GenInfo.Thread)
			w424GenInfo.Thread = nil
		end
		w424GenInfo.Thread = task.spawn(function()
			while w424GenInfo.Enabled do
				pcall(function()
					local v10 = fn42()
					for k in pairs(w424GenInfo.Entries) do
						if k and k.Parent and table.find(v10, k) then
							continue
						end
						fn44(k)
					end
					for i, v11 in ipairs(v10) do
						local v12 = fn41(v11)
						if v12 then
							local v13 = w424GenInfo.Entries[v11]
							if v13 then
								if v13.index ~= i then
									v13.index = i
									v13.label.Text = "Gen #" .. i
								end
								if v13.part ~= v12 then
									v13.part = v12
									v13.billboard.Adornee = v12
								end
							else
								fn43(v11, i, v12)
							end
						end
					end
				end)
				task.wait(0.5)
			end
			fn45()
		end)
	end
	w424GenInfo.SetEnabled = function(arg, enabled)
		arg.Enabled = enabled
		if enabled then
			n3 = 0
			fn46()
			notif("Gen Info: ON")
			return
		end
		fn45()
		if arg.Thread then
			pcall(task.cancel, arg.Thread)
			arg.Thread = nil
		end
		notif("Gen Info: OFF")
	end
	w424GenInfo.SetHidden = function(arg, hidden)
		arg.Hidden = hidden
		for _, entry in pairs(arg.Entries) do
			if entry.billboard then
				entry.billboard.Enabled = not hidden
			end
		end
	end
	w424GenInfo.Cleanup = function(arg)
		arg.Enabled = false
		arg.Hidden = false
		fn45()
		if arg.Thread then
			pcall(task.cancel, arg.Thread)
			arg.Thread = nil
		end
	end
	getgenv().W424_GenInfo = w424GenInfo
	LocalPlayer.CharacterAdded:Connect(function()
		if w424GenInfo.Enabled then
			task.wait(2)
			if w424GenInfo.Enabled then
				n3 = 0
				fn45()
				fn46()
				return
			end
		end
	end)
	v9:AddToggle({
		Title = "Gen Name",
		Content = "Tampilkan nama + angka gen",
		Default = false,
		Keybind = true,
		Callback = function(arg)
			w424GenInfo:SetEnabled(arg)
		end,
	})
	espTrap = false
	C_TRAP = Color3.new(0, 1, 0)
	local function fn47()
		for k, v10 in pairs(tbl8) do
			if v10 and v10.baseName == "Trap" then
				fn8(k)
			end
		end
	end
	v9:AddToggle({
		Title = "ESP Trap",
		Default = false,
		Callback = function(arg)
			espTrap = arg
			if arg and flag4 then
				flag19 = false
				fn11()
				return
			end
			fn47()
		end,
	})
	if not getgenv().W424_TrapHookInstalled then
		getgenv().W424_TrapHookInstalled = true
		local v10 = fn36
		fn36 = function(arg)
			v10(arg)
			if flag4 and espTrap then
				if not arg:IsA("Model") and not arg:IsA("Folder") and arg.Parent and (arg.Parent:IsA("Model") or arg.Parent:IsA("Folder")) then
					arg = arg.Parent
				end
				if not tbl10[arg] then
					local str = arg.Name:lower()
					local model
					if str:match("trap") or str:match("beartrap") or str:match("bear_trap") or str:match("spiketrap") or str:match("spike_trap") then
						model = arg:FindFirstChild("Model") or arg
						if not tbl8[model] and not tbl10[model] then
							tbl10[model] = true
							tbl8[model] = fn10(model, C_TRAP, "Trap")
							return
						end
					end
				end
			end
		end
	end
	local flag21 = true
	local function fn48()
		if flag21 and flag4 then
			local map = workspace:FindFirstChild("Map")
			if map then
				local pumpkins = map:FindFirstChild("Pumpkins")
				if pumpkins then
					for _, child in pairs(pumpkins:GetChildren()) do
						if not tbl8[child] and not tbl10[child] then
							tbl10[child] = true
							local v10 = fn10(child, Color3.new(1, 0.54901963472366333, 0), "")
							tbl8[child] = v10
							if v10.mainLbl then
								v10.mainLbl.Text = ""
								v10.mainLbl.Visible = false
							end
						end
					end
				end
			end
		end
	end
	task.spawn(function()
		while true do
			local wait = task.wait
			local n4
			if flag4 then
				n4 = 1
			else
				n4 = 3
			end
			wait(n4)
			pcall(fn48)
		end
	end)
	v9:AddToggle({
		Title = "ESP Pumpkin (Event)",
		Default = true,
		Callback = function(arg)
			flag21 = arg
			if arg then
				if flag4 then
					fn48()
					return
				end
			else
				for k, v10 in pairs(tbl8) do
					if v10.baseName == "" then
						fn8(k)
					end
				end
			end
		end,
	})
	v9:AddToggle({
		Title = "ESP Gate",
		Default = false,
		Callback = function(arg)
			flag8 = arg
			if arg and flag4 then
				flag19 = false
				fn11()
				return
			end
		end,
	})
	v9:AddToggle({
		Title = "ESP Hook",
		Default = false,
		Callback = function(arg)
			flag9 = arg
			if arg and flag4 then
				flag19 = false
				fn11()
				return
			end
		end,
	})
	v9:AddToggle({
		Title = "ESP Pallet",
		Default = false,
		Callback = function(arg)
			flag10 = arg
			if arg and flag4 then
				flag19 = false
				fn11()
				return
			end
		end,
	})
	v9:AddToggle({
		Title = "ESP Vault",
		Default = true,
		Callback = function(arg)
			flag11 = arg
			if arg then
				if flag4 then
					flag19 = false
					fn11()
					return
				end
			else
				for k in pairs(tbl11) do
					fn7(k)
				end
			end
		end,
	})
end
do
	local function fn13()
		if flag4 then
			fn12()
		end
	end
	local v = tbl.ESP:AddSection("ESP Settings")
	v:AddToggle({
		Title = "ESP Name",
		Default = false,
		Callback = function(arg)
			flag13 = arg
			fn13()
		end,
	})
	v:AddToggle({
		Title = "ESP Role",
		Default = false,
		Callback = function(arg)
			flag18 = arg
			fn13()
		end,
	})
	v:AddToggle({
		Title = "ESP Distance",
		Default = false,
		Callback = function(arg)
			flag14 = arg
			fn13()
		end,
	})
	v:AddToggle({
		Title = "ESP Item Name",
		Default = false,
		Callback = function(arg)
			flag17 = arg
			fn13()
		end,
	})
	v:AddToggle({
		Title = "ESP Item Icon",
		Default = false,
		Callback = function(arg)
			flag16 = arg
			fn13()
		end,
	})
	v:AddToggle({
		Title = "ESP Health",
		Default = false,
		Callback = function(arg)
			flag15 = arg
			fn13()
		end,
	})
end
do
	local tbl13 = {
		["Default Survivor"] = Color3.new(0.25098040699958801, 0.87843137979507446, 1),
		["Default Killer"] = Color3.new(1, 0.364705890417099, 0.42352941632270813),
		["Default Generator"] = Color3.new(1, 1, 1),
		["Default Gate"] = Color3.new(1, 1, 1),
		["Default Hook"] = Color3.new(0.51764708757400513, 1, 0.66274511814117432),
		["Default Pallet"] = Color3.new(0.29019609093666077, 1, 0.70980393886566162),
		["Default Zombie Dummy"] = Color3.new(1, 0.78431373834609985, 0),
		["Merah (Red)"] = Color3.new(1, 0, 0),
		["Hijau (Green)"] = Color3.new(0, 1, 0),
		["Biru (Blue)"] = Color3.new(0, 0, 1),
		["Kuning (Yellow)"] = Color3.new(1, 1, 0),
		["Ungu (Purple)"] = Color3.new(0.50196081399917603, 0, 0.50196081399917603),
		Cyan = Color3.new(0, 1, 1),
		["Putih (White)"] = Color3.new(1, 1, 1),
		["Hitam (Black)"] = Color3.new(0, 0, 0),
		Pink = Color3.new(1, 0.75294119119644165, 0.79607844352722168),
		Orange = Color3.new(1, 0.64705884456634521, 0),
	}
	local tbl14 = {}
	for k in pairs(tbl13) do
		table.insert(tbl14, k)
	end
	local v = tbl.ESP:AddSection("Custom ESP Colors")
	pcall(function()
		v:AddDropdown({
			Title = "Survivor Color",
			Options = tbl14,
			Default = "Default Survivor",
			Callback = function(arg)
				if tbl13[arg] then
					color = tbl13[arg]
				end
			end,
		})
		repeat
			v:AddDropdown({
				Title = "Killer Color",
				Options = tbl14,
				Default = "Default Killer",
				Callback = function(arg)
					if tbl13[arg] then
						color2 = tbl13[arg]
					end
				end,
			})
		until tbl14
		local function fn13(arg)
			if tbl13[arg] then
				color7 = tbl13[arg]
			end
		end
		v:AddDropdown({ Title = "Zombie Dummy Color", Options = tbl14, Default = "Default Zombie Dummy", Callback = fn13 })
		local function fn14(arg)
			if tbl13[arg] then
				color3 = tbl13[arg]
			end
		end
		v:AddDropdown({ Title = "Generator Color", Options = tbl14, Default = "Default Generator", Callback = fn14 })
		v:AddDropdown({
			Title = "Gate Color",
			Options = tbl14,
			Default = "Default Gate",
			Callback = function(arg)
				if tbl13[arg] then
					color4 = tbl13[arg]
				end
			end,
		})
		local function fn15(arg)
			if tbl13[arg] then
				color5 = tbl13[arg]
			end
		end
		v:AddDropdown({ Title = "Hook Color", Options = tbl14, Default = "Default Hook", Callback = fn15 })
		local function fn16(arg)
			if tbl13[arg] then
				color6 = tbl13[arg]
			end
		end
		v:AddDropdown({ Title = "Pallet Color", Options = tbl14, Default = "Default Pallet", Callback = fn16 })
	end)
end
;(LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()):WaitForChild("Humanoid")
do
	local v, sound
	local tbl13 = {}
	local tbl14 = {}
	for _, child in pairs(ReplicatedStorage.Emotes:GetChildren()) do
		if child:IsA("Folder") then
			table.insert(tbl14, child.Name)
		end
		table.sort(tbl14)
	end
	local v6 = tbl14[1]
	local flag20 = false
	local function fn13(arg, parent)
		for _, v7 in pairs(tbl13) do
			if v7 and v7.Parent then
				v7:Destroy()
			end
		end
		tbl13 = {}
		for _, child in pairs(arg:GetChildren()) do
			if child.Name == "emoteitem" and child:IsA("Model") then
				local clone = child:Clone()
				clone.Parent = parent
				local primaryPart = clone.PrimaryPart
				if primaryPart then
					local part0 = clone:GetAttribute("Part0") or "Left Arm"
					local position = clone:GetAttribute("position")
					local orientation = clone:GetAttribute("orientation")
					local v7 = parent:FindFirstChild(part0)
					if v7 then
						local cframe = CFrame.new()
						if orientation then
							local rad = math.rad
							local z = orientation.Z
							cframe = CFrame.Angles(math.rad(orientation.X), math.rad(orientation.Y), rad(z))
						end
						local c0 = CFrame.new(position or Vector3.new()) * cframe
						local motor6D = Instance.new("Motor6D")
						motor6D.Name = "EmoteItemMotor_" .. part0
						motor6D.Part0 = v7
						motor6D.Part1 = primaryPart
						motor6D.C0 = c0
						motor6D.C1 = CFrame.new()
						motor6D.Parent = v7
					end
					for _, descendant in pairs(clone:GetDescendants()) do
						if descendant:IsA("BasePart") then
							descendant.CanCollide = false
							descendant.Massless = true
						end
					end
				end
				table.insert(tbl13, clone)
			end
		end
	end
	local function fn14()
		for _, v7 in pairs(tbl13) do
			if v7 and v7.Parent then
				v7:Destroy()
			end
		end
		tbl13 = {}
	end
	local function fn15()
		return LocalPlayer.Character
	end
	local function fn16()
		local v7 = fn15()
		if v7 then
			return (v7:FindFirstChildOfClass("Humanoid"))
		end
		return v7
	end
	local function fn17()
		local v7 = fn15()
		local v8 = fn16()
		if v7 and v8 then
			if v then
				v:Stop()
			end
			if sound then
				sound:Stop()
				sound:Destroy()
			end
			fn14()
			if flag20 and v6 then
				local v9 = game.ReplicatedStorage.Emotes:FindFirstChild(v6)
				if v9 then
					local animationid = v9:GetAttribute("animationid")
					local song = v9:GetAttribute("Song")
					if animationid then
						local animation = Instance.new("Animation")
						if not tostring(animationid):find("rbxassetid://") then
							animationid = "rbxassetid://" .. tostring(animationid)
						end
						animation.AnimationId = animationid
						v = v8:LoadAnimation(animation)
						v.Looped = true
						v:Play()
						if song then
							local str = tostring(song)
							if not str:find("rbxassetid://") then
								song = "rbxassetid://" .. tostring(song)
							end
							sound = Instance.new("Sound")
							sound.SoundId = song
							sound.Volume = 0.05
							local v10 = sound
							local humanoidRootPart = v7:FindFirstChild("HumanoidRootPart") or v7
							v10.Parent = humanoidRootPart
							sound.Looped = true
							sound:Play()
						end
					elseif song then
						if not tostring(song):find("rbxassetid://") then
							song = "rbxassetid://" .. tostring(song)
						end
						sound = Instance.new("Sound")
						sound.SoundId = song
						sound.Volume = 0.05
						sound.Parent = v7:FindFirstChild("HumanoidRootPart") or v7
						sound.Looped = true
						sound:Play()
					end
					fn13(v9, v7)
					return
				end
			end
		end
	end
	EmoteSection = tbl.Emote:AddSection("Emote Features")
	EmoteSection:AddDropdown({
		Title = "Select Emote",
		Options = tbl14,
		Default = tbl14[1],
		Callback = function(arg)
			v6 = arg
			if flag20 then
				fn17()
			end
		end,
	})
	EmoteSection:AddToggle({
		Title = "Play Emote",
		Default = false,
		Keybind = true,
		Callback = function(arg)
			flag20 = arg
			if flag20 then
				fn17()
				return
			end
			if v then
				v:Stop()
			end
			if sound then
				sound:Stop()
				sound:Destroy()
			end
			fn14()
		end,
	})
	LocalPlayer.CharacterAdded:Connect(function()
		v = nil
		sound = nil
		fn14()
		if flag20 then
			task.wait(1)
			fn17()
		end
	end)
end
FakeAvatarSection = tbl.Emote:AddSection("Fake Avatar")
do
	local flag20 = false
	local v
	local function fn13(arg, parent, parent2)
		local children = arg:GetChildren()
		local function fn14(arg2, arg3)
			local v6
			if arg3:IsA("CharacterMesh") or arg3:IsA("BodyColors") or arg3:IsA("Shirt") or arg3:IsA("Pants") then
				v6 = parent:FindFirstChild(arg3.Name)
				if v6 and v6.ClassName == arg3.ClassName then
					v6:Destroy()
				end
				arg3:Clone().Parent = parent
			end
			return 144219840
		end
		for _, child in pairs(children) do
			if child:IsA("Folder") or child:IsA("Model") then
				for _, child2 in pairs(child:GetChildren()) do
					fn14(311714716, child2)
				end
			else
				fn14(311714716, child)
			end
		end
		for _, child in pairs(children) do
			if child:IsA("SpecialMesh") then
				if parent2 then
					local specialMesh = parent2:FindFirstChildOfClass("SpecialMesh") or Instance.new("SpecialMesh", parent2)
					specialMesh.MeshType = Enum.MeshType.FileMesh
					specialMesh.MeshId = child.MeshId
					specialMesh.TextureId = child.TextureId
				elseif child:IsA("Decal") and child.Name == "face" and parent2 then
					if parent2:FindFirstChild("face") then
						parent2.face:Destroy()
					end
					child:Clone().Parent = parent2
				end
			elseif child:IsA("Decal") and child.Name == "face" and parent2 then
				if parent2:FindFirstChild("face") then
					parent2.face:Destroy()
				end
				child:Clone().Parent = parent2
			end
		end
		for _, child in pairs(children) do
			if child:IsA("Accessory") then
				local clone = child:Clone()
				local handle = clone:FindFirstChild("Handle")
				if handle then
					local attachment = handle:FindFirstChildOfClass("Attachment")
					if attachment then
						local v6 = parent:FindFirstChild(attachment.Name, true)
						if v6 then
							local weld = Instance.new("Weld")
							weld.Part0 = handle
							weld.Part1 = v6.Parent
							weld.C0 = attachment.CFrame
							weld.C1 = v6.CFrame
							weld.Parent = handle
						end
					end
					handle.CanCollide = false
					handle.Massless = true
					clone.Parent = parent
				end
			end
		end
	end
	ApplyFakeAvaAppearance = function()
		local character = LocalPlayer.Character
		if character and v then
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoid then
				task.spawn(function()
					local function fn14()
						return game:GetService("Players"):GetCharacterAppearanceAsync(v)
					end
					local ok, result = pcall(fn14)
					if ok and result then
						for _, child in pairs(character:GetChildren()) do
							if not child:IsA("Accessory") and not child:IsA("Shirt") and not child:IsA("Pants") and not child:IsA("BodyColors") and not child:IsA("CharacterMesh") and not child:IsA("ShirtGraphic") then
								continue
							end
							child:Destroy()
						end
						local head = character:FindFirstChild("Head")
						if head then
							for _, child in pairs(head:GetChildren()) do
								if not child:IsA("SpecialMesh") and not child:IsA("Decal") then
									continue
								end
								child:Destroy()
							end
							local specialMesh = Instance.new("SpecialMesh", head)
							specialMesh.MeshType = Enum.MeshType.Head
							specialMesh.Scale = Vector3.one
						end
						for k, v6 in pairs({
							BodyDepthScale = 1,
							BodyHeightScale = 1,
							BodyWidthScale = 1,
							HeadScale = 1,
							BodyTypeScale = 0,
							BodyProportionScale = 0,
						}) do
							local v7 = humanoid:FindFirstChild(k)
							if v7 then
								v7.Value = v6
							end
						end
						task.wait(0.1)
						fn13(result, character, head)
						local function fn15()
							local characterAppearanceInfoAsync = game:GetService("Players"):GetCharacterAppearanceInfoAsync(v)
							if head and characterAppearanceInfoAsync.assets then
								for _, asset in pairs(characterAppearanceInfoAsync.assets) do
									if asset.assetType.name ~= "Face" then
										continue
									end
									if head:FindFirstChild("face") then
										head.face:Destroy()
									end
									local decal = Instance.new("Decal", head)
									decal.Name = "face"
									decal.Texture = "rbxassetid://" .. asset.id
									return
								end
							end
						end
						pcall(fn15)
						return
					end
					warn("Gagal load data avatar!")
				end)
				return
			end
		end
	end
	FakeAvatarSection:AddDropdown({
		Title = "Fake Avatar",
		Options = {
			"Self Avatar",
			"Random 1",
			"Random 2",
			"Random 3",
			"Random 4",
			"Random 5",
			"Random 6",
			"Random 7",
			"WoozyNate",
			"Nicholas",
			"yvlyf",
			"traevp",
			"J0LLY",
			"LucashDev",
			"CEOofIsaac",
			"Stealthy",
			"Wildes",
			"Talon",
			"Relukt",
			"Sammy",
			"Diesel",
			"S4ans03",
			"Aura",
			"iJava",
			"White Guy",
			"Purple King",
			"Kachaaaa Gay",
			"Mpruyyy",
		},
		Default = "Self Avatar",
		Callback = function(arg)
			v = ({
				["Self Avatar"] = LocalPlayer.UserId,
				["Random 1"] = 2888298851,
				["Random 2"] = 10074747755,
				["Random 3"] = 5209567453,
				["Random 4"] = 8991982843,
				["Random 5"] = 5796319029,
				["Random 6"] = 9744452117,
				["Random 7"] = 8476755006,
				WoozyNate = 146089324,
				Nicholas = 909635,
				yvlyf = 181751703,
				traevp = 471607078,
				J0LLY = 1073847038,
				LucashDev = 2525651744,
				CEOofIsaac = 63238912,
				Stealthy = 56602747,
				Wildes = 40397833,
				Talon = 75974130,
				Relukt = 65042011,
				Sammy = 2678001507,
				Diesel = 9123921576,
				S4ans03 = 35439794,
				Aura = 2275806428,
				iJava = 276557820,
				["White Guy"] = 8843268357,
				["Purple King"] = 9070758608,
				["Kachaaaa Gay"] = 8956318334,
				Mpruyyy = 8340163775,
			})[arg]
			if flag20 then
				ApplyFakeAvaAppearance()
			end
		end,
	})
	FakeAvatarSection:AddToggle({
		Title = "Fake Avatar",
		Default = false,
		Keybind = true,
		Callback = function(arg)
			flag20 = arg
			if arg then
				ApplyFakeAvaAppearance()
			end
		end,
	})
	local usernameTidakDitemukan = ""
	FakeAvatarSection:AddSubSection("Fake Avatar Via Username")
	FakeAvatarSection:AddInput({
		Title = "Input Username (@username)",
		Placeholder = "Write ur input here",
		Callback = function(arg)
			usernameTidakDitemukan = arg:gsub("^@", "")
		end,
	})
	FakeAvatarSection:AddButton({
		Title = "Apply Fake Avatar",
		Callback = function()
			if usernameTidakDitemukan ~= "" then
				local ok, result = pcall(function()
					return game:GetService("Players"):GetUserIdFromNameAsync(usernameTidakDitemukan)
				end)
				if ok and result then
					v = result
					ApplyFakeAvaAppearance()
					notif("Fake avatar diterapkan: @" .. usernameTidakDitemukan)
					return
				end
				notif("Username tidak ditemukan: " .. usernameTidakDitemukan)
				return
			end
			notif("Masukkan username dulu!")
		end,
	})
	local v6
	local flag21 = false
	local function fn14()
		if flag21 then
			return
		end
		flag21 = true
		local Players_2 = game:GetService("Players")
		local HttpService = game:GetService("HttpService")
		local UserInputService_ = game:GetService("UserInputService")
		local TweenService_ = game:GetService("TweenService")
		local ok, parent = pcall(function()
			return game:GetService("CoreGui")
		end)
		local localPlayer2
		if not ok or not parent then
			localPlayer2 = Players_2.LocalPlayer
			parent = localPlayer2:WaitForChild("PlayerGui", 10) or localPlayer2:FindFirstChildOfClass("PlayerGui")
		end
		local localPlayer3 = Players_2.LocalPlayer
		local function fn15(arg, arg2)
			pcall(function()
				notif(tostring(arg), arg2 or 2)
			end)
			print("[W424 CopyAva]", arg)
		end
		local tbl13 = { 978663613, 5261700291, 1846241644, 4993456331, 424866237, 4312175249 }
		local tbl14
		local userId = localPlayer3.UserId
		local tbl15 = {}
		local flag22 = false
		local v7, id, v8
		local function fn16(arg, parent2, parent3)
			if arg and parent2 then
				local tbl16 = {}
				local v9, v10, v11, v12
				local tbl17 = {}
				local fn17
				fn17 = function(arg2, arg3)
					if arg2 then
						for _, child in pairs(arg2:GetChildren()) do
							if not child:IsA("CharacterMesh") then
								if child:IsA("BodyColors") then
									v9 = child
								elseif child:IsA("Shirt") then
									v10 = child
								elseif child:IsA("Pants") then
									v11 = child
								elseif child:IsA("ShirtGraphic") then
									v12 = child
								elseif child:IsA("Accessory") then
									table.insert(tbl17, child)
								else
									if not child:IsA("SpecialMesh") then
										if child:IsA("Decal") then
											if child.Name == "face" then
												table.insert(tbl16, child)
											elseif child:IsA("Folder") then
												fn17(child, arg3)
											elseif child:IsA("Model") then
												fn17(child, 295352067)
											end
										elseif child:IsA("Folder") then
											fn17(child, arg3)
										elseif child:IsA("Model") then
											fn17(child, 295352067)
										end
										continue
									end
									table.insert(tbl16, child)
									continue
								end
								continue
							end
							table.insert(tbl16, child)
						end
					end
					return 285757194
				end
				fn17(arg, 295352067)
				local shirt, pants, shirtGraphic
				if v9 then
					if parent2 then
						local bodyColors = parent2:FindFirstChildOfClass("BodyColors")
						if bodyColors then
							bodyColors:Destroy()
						else
							bodyColors = parent2:FindFirstChild("Body Colors")
							if bodyColors then
								bodyColors:Destroy()
							end
						end
						v9:Clone().Parent = parent2
						if v10 then
							if parent2 then
								shirt = parent2:FindFirstChildOfClass("Shirt")
								if shirt then
									shirt:Destroy()
								end
								v10:Clone().Parent = parent2
								if v11 then
									if parent2 then
										pants = parent2:FindFirstChildOfClass("Pants")
										if pants then
											pants:Destroy()
										end
										v11:Clone().Parent = parent2
										if v12 and parent2 then
											shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
											if shirtGraphic then
												shirtGraphic:Destroy()
											end
											v12:Clone().Parent = parent2
										end
									elseif v12 and parent2 then
										shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
										if shirtGraphic then
											shirtGraphic:Destroy()
										end
										v12:Clone().Parent = parent2
									end
								elseif v12 and parent2 then
									shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
									if shirtGraphic then
										shirtGraphic:Destroy()
									end
									v12:Clone().Parent = parent2
								end
							elseif v11 then
								if parent2 then
									pants = parent2:FindFirstChildOfClass("Pants")
									if pants then
										pants:Destroy()
									end
									v11:Clone().Parent = parent2
									if v12 and parent2 then
										shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
										if shirtGraphic then
											shirtGraphic:Destroy()
										end
										v12:Clone().Parent = parent2
									end
								elseif v12 and parent2 then
									shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
									if shirtGraphic then
										shirtGraphic:Destroy()
									end
									v12:Clone().Parent = parent2
								end
							elseif v12 and parent2 then
								shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
								if shirtGraphic then
									shirtGraphic:Destroy()
								end
								v12:Clone().Parent = parent2
							end
						elseif v11 then
							if parent2 then
								pants = parent2:FindFirstChildOfClass("Pants")
								if pants then
									pants:Destroy()
								end
								v11:Clone().Parent = parent2
								if v12 and parent2 then
									shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
									if shirtGraphic then
										shirtGraphic:Destroy()
									end
									v12:Clone().Parent = parent2
								end
							elseif v12 and parent2 then
								shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
								if shirtGraphic then
									shirtGraphic:Destroy()
								end
								v12:Clone().Parent = parent2
							end
						elseif v12 and parent2 then
							shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
							if shirtGraphic then
								shirtGraphic:Destroy()
							end
							v12:Clone().Parent = parent2
						end
					elseif v10 then
						if parent2 then
							shirt = parent2:FindFirstChildOfClass("Shirt")
							if shirt then
								shirt:Destroy()
							end
							v10:Clone().Parent = parent2
							if v11 then
								if parent2 then
									pants = parent2:FindFirstChildOfClass("Pants")
									if pants then
										pants:Destroy()
									end
									v11:Clone().Parent = parent2
									if v12 and parent2 then
										shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
										if shirtGraphic then
											shirtGraphic:Destroy()
										end
										v12:Clone().Parent = parent2
									end
								elseif v12 and parent2 then
									shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
									if shirtGraphic then
										shirtGraphic:Destroy()
									end
									v12:Clone().Parent = parent2
								end
							elseif v12 and parent2 then
								shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
								if shirtGraphic then
									shirtGraphic:Destroy()
								end
								v12:Clone().Parent = parent2
							end
						elseif v11 then
							if parent2 then
								pants = parent2:FindFirstChildOfClass("Pants")
								if pants then
									pants:Destroy()
								end
								v11:Clone().Parent = parent2
								if v12 and parent2 then
									shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
									if shirtGraphic then
										shirtGraphic:Destroy()
									end
									v12:Clone().Parent = parent2
								end
							elseif v12 and parent2 then
								shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
								if shirtGraphic then
									shirtGraphic:Destroy()
								end
								v12:Clone().Parent = parent2
							end
						elseif v12 and parent2 then
							shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
							if shirtGraphic then
								shirtGraphic:Destroy()
							end
							v12:Clone().Parent = parent2
						end
					elseif v11 then
						if parent2 then
							pants = parent2:FindFirstChildOfClass("Pants")
							if pants then
								pants:Destroy()
							end
							v11:Clone().Parent = parent2
							if v12 and parent2 then
								shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
								if shirtGraphic then
									shirtGraphic:Destroy()
								end
								v12:Clone().Parent = parent2
							end
						elseif v12 and parent2 then
							shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
							if shirtGraphic then
								shirtGraphic:Destroy()
							end
							v12:Clone().Parent = parent2
						end
					elseif v12 and parent2 then
						shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
						if shirtGraphic then
							shirtGraphic:Destroy()
						end
						v12:Clone().Parent = parent2
					end
				elseif v10 then
					if parent2 then
						shirt = parent2:FindFirstChildOfClass("Shirt")
						if shirt then
							shirt:Destroy()
						end
						v10:Clone().Parent = parent2
						if v11 then
							if parent2 then
								pants = parent2:FindFirstChildOfClass("Pants")
								if pants then
									pants:Destroy()
								end
								v11:Clone().Parent = parent2
								if v12 and parent2 then
									shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
									if shirtGraphic then
										shirtGraphic:Destroy()
									end
									v12:Clone().Parent = parent2
								end
							elseif v12 and parent2 then
								shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
								if shirtGraphic then
									shirtGraphic:Destroy()
								end
								v12:Clone().Parent = parent2
							end
						elseif v12 and parent2 then
							shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
							if shirtGraphic then
								shirtGraphic:Destroy()
							end
							v12:Clone().Parent = parent2
						end
					elseif v11 then
						if parent2 then
							pants = parent2:FindFirstChildOfClass("Pants")
							if pants then
								pants:Destroy()
							end
							v11:Clone().Parent = parent2
							if v12 and parent2 then
								shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
								if shirtGraphic then
									shirtGraphic:Destroy()
								end
								v12:Clone().Parent = parent2
							end
						elseif v12 and parent2 then
							shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
							if shirtGraphic then
								shirtGraphic:Destroy()
							end
							v12:Clone().Parent = parent2
						end
					elseif v12 and parent2 then
						shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
						if shirtGraphic then
							shirtGraphic:Destroy()
						end
						v12:Clone().Parent = parent2
					end
				elseif v11 then
					if parent2 then
						pants = parent2:FindFirstChildOfClass("Pants")
						if pants then
							pants:Destroy()
						end
						v11:Clone().Parent = parent2
						if v12 and parent2 then
							shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
							if shirtGraphic then
								shirtGraphic:Destroy()
							end
							v12:Clone().Parent = parent2
						end
					elseif v12 and parent2 then
						shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
						if shirtGraphic then
							shirtGraphic:Destroy()
						end
						v12:Clone().Parent = parent2
					end
				elseif v12 and parent2 then
					shirtGraphic = parent2:FindFirstChildOfClass("ShirtGraphic")
					if shirtGraphic then
						shirtGraphic:Destroy()
					end
					v12:Clone().Parent = parent2
				end
				for _, v13 in pairs(tbl16) do
					if v13 and v13:IsA("CharacterMesh") then
						local function fn18()
							v13:Clone().Parent = parent2
						end
						pcall(fn18)
					end
				end
				if parent3 then
					for _, v13 in pairs(tbl16) do
						local fn18
						if v13 then
							if v13:IsA("SpecialMesh") then
								local function fn19()
									local specialMesh = parent3:FindFirstChildOfClass("SpecialMesh")
									if specialMesh then
										specialMesh:Destroy()
									end
									v13:Clone().Parent = parent3
								end
								pcall(fn19)
							elseif v13 and v13:IsA("Decal") and v13.Name == "face" then
								fn18 = function()
									local face = parent3:FindFirstChild("face")
									if face then
										face:Destroy()
									end
									v13:Clone().Parent = parent3
								end
								pcall(fn18)
							end
						elseif v13 and v13:IsA("Decal") and v13.Name == "face" then
							fn18 = function()
								local face = parent3:FindFirstChild("face")
								if face then
									face:Destroy()
								end
								v13:Clone().Parent = parent3
							end
							pcall(fn18)
						end
					end
				end
				if #tbl17 > 0 then
					local function fn18()
						for _, v13 in pairs(tbl17) do
							pcall(function()
								local clone = v13:Clone()
								local handle = clone:FindFirstChild("Handle")
								if handle then
									handle.CanCollide = false
									handle.Massless = true
									local attachment = handle:FindFirstChildOfClass("Attachment")
									if attachment then
										local v14 = parent2:FindFirstChild(attachment.Name, true)
										if v14 and v14.Parent then
											local weld = Instance.new("Weld")
											weld.Part0 = handle
											weld.Part1 = v14.Parent
											weld.C0 = attachment.CFrame
											weld.C1 = v14.CFrame
											weld.Parent = handle
										end
									end
								end
								clone.Parent = parent2
							end)
						end
					end
					task.spawn(fn18)
					return
				end
			end
		end
		local function fn17(arg)
			if arg then
				local character = localPlayer3.Character
				if character then
					local humanoid = character:FindFirstChildOfClass("Humanoid")
					if humanoid then
						local function fn18()
							return Players_2:GetCharacterAppearanceAsync(arg)
						end
						local ok2, result = pcall(fn18)
						if ok2 and result then
							for _, child in pairs(character:GetChildren()) do
								if not child:IsA("Accessory") and not child:IsA("Shirt") and not child:IsA("Pants") and not child:IsA("ShirtGraphic") and not child:IsA("BodyColors") and not child:IsA("CharacterMesh") and child.Name ~= "Body Colors" then
									continue
								end
								child:Destroy()
							end
							local head = character:FindFirstChild("Head")
							if head then
								local specialMesh = head:FindFirstChildOfClass("SpecialMesh")
								if specialMesh then
									specialMesh:Destroy()
								end
								local face = head:FindFirstChild("face")
								if face then
									face:Destroy()
								end
							end
							local function fn19()
								return Players_2:GetCharacterAppearanceInfoAsync(arg)
							end
							local ok3, result2 = pcall(fn19)
							local v10, numberValue
							if ok3 then
								if result2 then
									v10 = result2
									if v10.scales then
										for k, scale in pairs(v10.scales) do
											numberValue = humanoid:FindFirstChild(k)
											if not numberValue then
												numberValue = Instance.new("NumberValue")
												numberValue.Name = k
												numberValue.Parent = humanoid
											end
											numberValue.Value = scale
										end
									end
								else
									if v10 and v10.scales then
										for k, scale in pairs(v10.scales) do
											numberValue = humanoid:FindFirstChild(k)
											if not numberValue then
												numberValue = Instance.new("NumberValue")
												numberValue.Name = k
												numberValue.Parent = humanoid
											end
											numberValue.Value = scale
										end
									end
								end
							else
								if v10 and v10.scales then
									for k, scale in pairs(v10.scales) do
										numberValue = humanoid:FindFirstChild(k)
										if not numberValue then
											numberValue = Instance.new("NumberValue")
											numberValue.Name = k
											numberValue.Parent = humanoid
										end
										numberValue.Value = scale
									end
								end
							end
							task.wait(0.2)
							fn16(result, character, head)
							if v10 and v10.assets and head then
								local function fn20()
									for _, asset in pairs(v10.assets) do
										if asset.assetType then
											if asset.assetType.name ~= "Face" then
												continue
											end
											local face = head:FindFirstChild("face")
											if face then
												face:Destroy()
											end
											pcall(function()
												local decal = Instance.new("Decal")
												decal.Name = "face"
												decal.Texture = "rbxassetid://" .. asset.id
												decal.Face = Enum.NormalId.Front
												decal.Parent = head
											end)
											return
										end
									end
								end
								task.spawn(fn20)
							end
							local function fn20()
								result:Destroy()
							end
							pcall(fn20)
							return true
						end
						fn15("Gagal load appearance")
						return false
					end
				end
			end
			return false
		end
		local function fn18(arg)
			if arg ~= nil then
				local str = tostring(arg):gsub("%s+", ""):gsub("^@", "")
				if str == "" then
					return nil, nil
				end
				local num = tonumber(str)
				if num then
					local ok2, result = pcall(function()
						return Players_2:GetNameFromUserIdAsync(num)
					end)
					if ok2 and result then
						return num, result
					end
				else
					local ok2, result = pcall(function()
						return Players_2:GetUserIdFromNameAsync(str)
					end)
					if ok2 and result then
						local ok3, result2 = pcall(function()
							return Players_2:GetNameFromUserIdAsync(result)
						end)
						if ok3 and result2 then
							return result, result2
						end
					end
				end
			end
			return nil, nil
		end
		local function fn19(arg)
			if flag22 then
				return
			end
			flag22 = true
			task.spawn(function()
				local connection2, v9 = fn18(arg)
				if connection2 then
					tbl14 = { id = connection2, name = v9 }
					if v7 then
						v7:Disconnect()
						v7 = nil
					end
					local flag23 = false
					if localPlayer3.Character then
						if fn17 then
							flag23 = fn17(connection2)
							connection2 = localPlayer3.CharacterAdded:Connect(function()
								task.wait(1)
								if tbl14 then
									fn17(tbl14.id)
								end
							end)
						end
					else
						connection2 = localPlayer3.CharacterAdded:Connect(function()
							task.wait(1)
							if tbl14 then
								fn17(tbl14.id)
							end
						end)
					end
					v7 = connection2
					local str
					if flag23 then
						str = "Berhasil copy " .. v9
					else
						str = "Gagal apply " .. v9
					end
					fn15(str)
					flag22 = false
					return
				end
				fn15("User tidak ditemukan")
				flag22 = false
			end)
		end
		local function fn20()
			tbl15 = {}
			local function fn21()
				if not isfolder("W424CopyAvatar") then
					makefolder("W424CopyAvatar")
				end
				if isfile("W424CopyAvatar/favorites.json") then
					tbl15 = HttpService:JSONDecode(readfile("W424CopyAvatar/favorites.json"))
				end
			end
			pcall(fn21)
			if type(tbl15) ~= "table" then
				tbl15 = {}
			end
		end
		local function fn21()
			pcall(function()
				if not isfolder("W424CopyAvatar") then
					makefolder("W424CopyAvatar")
				end
				writefile("W424CopyAvatar/favorites.json", HttpService:JSONEncode(tbl15))
			end)
		end
		fn20(223822092)
		if parent then
			if parent:FindFirstChild("W424_COPY_AVA") then
				parent.W424_COPY_AVA:Destroy()
			end
			local screenGui = Instance.new("ScreenGui")
			screenGui.Name = "W424_COPY_AVA"
			screenGui.ResetOnSpawn = false
			screenGui.IgnoreGuiInset = true
			screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			screenGui.Parent = parent
			local color8 = Color3.new(0.11764705926179886, 0.35294118523597717, 0.70588237047195435)
			local color9 = Color3.new(0.27450981736183167, 0.54901963472366333, 0.92156863212585449)
			local function fn22(arg, arg2)
				local flag23 = math.abs(arg.R - arg2.R) < 0.05
				if flag23 then
					flag23 = math.abs(arg.G - arg2.G) < 0.05
					if flag23 then
						return math.abs(arg.B - arg2.B) < 0.05
					end
				end
				return flag23
			end
			local function fn23(arg)
				local backgroundColor3
				local function fn24()
					if backgroundColor3 then
						arg.BackgroundColor3 = backgroundColor3
						backgroundColor3 = nil
					end
				end
				arg.MouseButton1Down:Connect(function()
					backgroundColor3 = arg.BackgroundColor3
					if fn22(backgroundColor3, Color3.new(0.11764705926179886, 0.35294118523597717, 0.70588237047195435)) then
						arg.BackgroundColor3 = color9
						return
					end
					arg.BackgroundColor3 = color8
				end)
				arg.MouseButton1Up:Connect(fn24)
				arg.MouseLeave:Connect(fn24)
			end
			local frame = Instance.new("Frame", screenGui)
			frame.Name = "MainBox"
			frame.AnchorPoint = Vector2.new(0.5, 0)
			frame.Position = UDim2.new(0.5, 0, 0.5, -92)
			frame.Size = UDim2.new(0, 175, 0, 185)
			frame.BackgroundColor3 = Color3.new(0.070588238537311554, 0.070588238537311554, 0.086274512112140656)
			frame.BackgroundTransparency = 0.1
			frame.BorderSizePixel = 0
			frame.Active = true
			Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)
			local uiStroke = Instance.new("UIStroke", frame)
			uiStroke.Color = Color3.new(0.17647059261798859, 0.17647059261798859, 0.21568627655506134)
			uiStroke.Thickness = 1
			frame.ClipsDescendants = true
			local frame2 = Instance.new("Frame", frame)
			frame2.Name = "Body"
			frame2.Position = UDim2.new(0, 0, 0, 24)
			frame2.Size = UDim2.new(1, 0, 0, 161)
			frame2.BackgroundTransparency = 1
			frame2.ClipsDescendants = true
			local frame3 = Instance.new("Frame", frame)
			frame3.Size = UDim2.new(1, 0, 0, 4)
			frame3.BackgroundColor3 = Color3.new(0.11764705926179886, 0.35294118523597717, 0.70588237047195435)
			frame3.BorderSizePixel = 0
			Instance.new("UICorner", frame3).CornerRadius = UDim.new(0, 6)
			local frame4 = Instance.new("Frame", frame3)
			frame4.Size = UDim2.new(1, 0, 0.5, 0)
			frame4.Position = UDim2.new(0, 0, 0.5, 0)
			frame4.BackgroundColor3 = Color3.new(0.11764705926179886, 0.35294118523597717, 0.70588237047195435)
			frame4.BorderSizePixel = 0
			local frame5 = Instance.new("Frame", frame)
			frame5.Size = UDim2.new(1, 0, 0, 20)
			frame5.Position = UDim2.new(0, 0, 0, 4)
			frame5.BackgroundTransparency = 1
			frame5.Active = true
			local textLabel = Instance.new("TextLabel", frame5)
			textLabel.Size = UDim2.new(1, -24, 1, 0)
			textLabel.BackgroundTransparency = 1
			textLabel.Font = Enum.Font.GothamBold
			textLabel.Text = "W424 HUB"
			textLabel.TextColor3 = Color3.new(0.90196079015731812, 0.90196079015731812, 0.90196079015731812)
			textLabel.TextSize = 10
			textLabel.TextXAlignment = Enum.TextXAlignment.Center
			local textButton = Instance.new("TextButton", frame5)
			textButton.Size = UDim2.new(0, 18, 0, 18)
			textButton.Position = UDim2.new(1, -20, 0, 1)
			textButton.BackgroundTransparency = 1
			textButton.Text = "−"
			textButton.TextColor3 = Color3.new(0.70588237047195435, 0.70588237047195435, 0.70588237047195435)
			textButton.Font = Enum.Font.GothamBold
			textButton.TextSize = 13
			textButton.AutoButtonColor = false
			local frame6 = Instance.new("Frame", frame2)
			frame6.Size = UDim2.new(1, -12, 0, 1)
			frame6.Position = UDim2.new(0, 6, 0, 1)
			frame6.BackgroundColor3 = Color3.new(0.23529411852359772, 0.23529411852359772, 0.27450981736183167)
			frame6.BorderSizePixel = 0
			local frame7 = Instance.new("Frame", frame2)
			frame7.Size = UDim2.new(1, -12, 0, 18)
			frame7.Position = UDim2.new(0, 6, 0, 5)
			frame7.BackgroundColor3 = Color3.new(0.098039217293262482, 0.098039217293262482, 0.11764705926179886)
			frame7.BorderSizePixel = 0
			Instance.new("UICorner", frame7).CornerRadius = UDim.new(0, 3)
			local uiListLayout = Instance.new("UIListLayout", frame7)
			uiListLayout.FillDirection = Enum.FillDirection.Horizontal
			uiListLayout.Padding = UDim.new(0, 3)
			uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
			uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
			local frame8 = Instance.new("Frame", frame2)
			frame8.Size = UDim2.new(1, -12, 0, 107)
			frame8.Position = UDim2.new(0, 6, 0, 26)
			frame8.BackgroundTransparency = 1
			frame8.ClipsDescendants = true
			local scrollingFrame = Instance.new("ScrollingFrame", frame8)
			scrollingFrame.Size = UDim2.new(1, 0, 1, 0)
			scrollingFrame.BackgroundTransparency = 1
			scrollingFrame.BorderSizePixel = 0
			scrollingFrame.ScrollBarThickness = 3
			scrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
			scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
			local uiListLayout2 = Instance.new("UIListLayout", scrollingFrame)
			uiListLayout2.Padding = UDim.new(0, 5)
			uiListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
			local frame9 = Instance.new("Frame", frame8)
			frame9.Size = UDim2.new(1, 0, 1, 0)
			frame9.BackgroundTransparency = 1
			frame9.Visible = false
			local uiListLayout3 = Instance.new("UIListLayout", frame9)
			uiListLayout3.Padding = UDim.new(0, 3)
			uiListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
			local tbl16 = { Main = scrollingFrame, Fav = frame9 }
			local tbl17 = {}
			for i, v9 in ipairs({ "Main", "Fav" }) do
				local textButton2 = Instance.new("TextButton")
				textButton2.Size = UDim2.new(0.5, -2, 1, -3)
				textButton2.BackgroundColor3 = Color3.new(0.13725490868091583, 0.13725490868091583, 0.15686275064945221)
				textButton2.BorderSizePixel = 0
				textButton2.Text = v9
				textButton2.TextColor3 = Color3.new(0.70588237047195435, 0.70588237047195435, 0.70588237047195435)
				textButton2.Font = Enum.Font.GothamBold
				textButton2.TextSize = 8
				textButton2.AutoButtonColor = false
				textButton2.LayoutOrder = i
				textButton2.Parent = frame7
				Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 2)
				tbl17[v9] = textButton2
			end
			local function fn24(arg)
				for k, v9 in pairs(tbl17) do
					if k ~= arg then
						v9.BackgroundColor3 = Color3.new(0.13725490868091583, 0.13725490868091583, 0.15686275064945221)
						v9.TextColor3 = Color3.new(0.70588237047195435, 0.70588237047195435, 0.70588237047195435)
					else
						v9.BackgroundColor3 = Color3.new(0.11764705926179886, 0.35294118523597717, 0.70588237047195435)
						v9.TextColor3 = Color3.new(1, 1, 1)
					end
					if tbl16[k] then
						tbl16[k].Visible = k == arg
					end
				end
			end
			for k, v9 in pairs(tbl17) do
				v9.MouseButton1Click:Connect(function()
					fn24(k)
				end)
			end
			fn24("Main")
			local function createTextLabel(arg, text, layoutOrder, parent2)
				local textLabel2 = Instance.new("TextLabel")
				textLabel2.Size = UDim2.new(1, 0, 0, 11)
				textLabel2.BackgroundTransparency = 1
				textLabel2.Font = Enum.Font.Gotham
				textLabel2.Text = text
				textLabel2.TextColor3 = Color3.new(0.62745100259780884, 0.62745100259780884, 0.66666668653488159)
				textLabel2.TextSize = 9
				textLabel2.TextXAlignment = Enum.TextXAlignment.Left
				textLabel2.LayoutOrder = layoutOrder
				textLabel2.Parent = parent2
				return textLabel2
			end
			local function fn25(text, backgroundColor3, textColor3, layoutOrder, parent2, arg)
				local textButton2 = Instance.new("TextButton")
				textButton2.Size = UDim2.new(arg or 0.333, -2, 1, 0)
				textButton2.BackgroundColor3 = backgroundColor3
				textButton2.BorderSizePixel = 0
				textButton2.Text = text
				textButton2.TextColor3 = textColor3
				textButton2.Font = Enum.Font.GothamBold
				textButton2.TextSize = 9
				textButton2.AutoButtonColor = false
				textButton2.LayoutOrder = layoutOrder
				textButton2.Parent = parent2
				Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 3)
				fn23(textButton2)
				return 361924850, textButton2
			end
			createTextLabel(238923334, "Username / ID", 1, scrollingFrame)
			local textBox = Instance.new("TextBox")
			textBox.Size = UDim2.new(1, 0, 0, 22)
			textBox.BackgroundColor3 = Color3.new(0.098039217293262482, 0.098039217293262482, 0.11764705926179886)
			textBox.BorderSizePixel = 0
			textBox.Font = Enum.Font.Gotham
			textBox.TextSize = 10
			textBox.PlaceholderText = "Username atau UserID"
			textBox.Text = ""
			textBox.TextColor3 = Color3.new(0.90196079015731812, 0.90196079015731812, 0.90196079015731812)
			textBox.PlaceholderColor3 = Color3.new(0.47058823704719543, 0.47058823704719543, 0.47058823704719543)
			textBox.ClearTextOnFocus = false
			textBox.LayoutOrder = 2
			textBox.Parent = scrollingFrame
			Instance.new("UICorner", textBox).CornerRadius = UDim.new(0, 3)
			local uiStroke2 = Instance.new("UIStroke", textBox)
			uiStroke2.Color = Color3.new(0.19607843458652496, 0.19607843458652496, 0.21568627655506134)
			uiStroke2.Thickness = 1
			createTextLabel(238923334, "Player Online", 3, scrollingFrame)
			local textButton2 = Instance.new("TextButton")
			textButton2.Size = UDim2.new(1, 0, 0, 22)
			textButton2.BackgroundColor3 = Color3.new(0.098039217293262482, 0.098039217293262482, 0.11764705926179886)
			textButton2.BorderSizePixel = 0
			textButton2.Font = Enum.Font.Gotham
			textButton2.TextSize = 10
			textButton2.Text = "  Pilih Player..."
			textButton2.TextColor3 = Color3.new(0.70588237047195435, 0.70588237047195435, 0.70588237047195435)
			textButton2.TextXAlignment = Enum.TextXAlignment.Left
			textButton2.AutoButtonColor = false
			textButton2.LayoutOrder = 4
			textButton2.Parent = scrollingFrame
			Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 3)
			local uiStroke3 = Instance.new("UIStroke", textButton2)
			uiStroke3.Color = Color3.new(0.19607843458652496, 0.19607843458652496, 0.21568627655506134)
			uiStroke3.Thickness = 1
			fn23(textButton2)
			local scrollingFrame2 = Instance.new("ScrollingFrame")
			scrollingFrame2.Size = UDim2.new(1, 0, 0, 65)
			scrollingFrame2.BackgroundColor3 = Color3.new(0.086274512112140656, 0.086274512112140656, 0.10196078568696976)
			scrollingFrame2.BorderSizePixel = 0
			scrollingFrame2.ScrollBarThickness = 3
			scrollingFrame2.Visible = false
			scrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y
			scrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, 0)
			scrollingFrame2.LayoutOrder = 5
			scrollingFrame2.Parent = scrollingFrame
			Instance.new("UICorner", scrollingFrame2).CornerRadius = UDim.new(0, 3)
			Instance.new("UIListLayout", scrollingFrame2).Padding = UDim.new(0, 2)
			local frame10 = Instance.new("Frame")
			frame10.Size = UDim2.new(1, 0, 0, 24)
			frame10.BackgroundTransparency = 1
			frame10.LayoutOrder = 6
			frame10.Parent = scrollingFrame
			local uiListLayout4 = Instance.new("UIListLayout", frame10)
			uiListLayout4.FillDirection = Enum.FillDirection.Horizontal
			uiListLayout4.Padding = UDim.new(0, 3)
			uiListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
			local _, v9 = fn25("APPLY", Color3.new(0.13725490868091583, 0.13725490868091583, 0.15686275064945221), Color3.new(0.78431373834609985, 0.78431373834609985, 0.78431373834609985), 1, frame10, 0.4, 278302117)
			local _, v10 = fn25("RANDOM", Color3.new(0.13725490868091583, 0.13725490868091583, 0.15686275064945221), Color3.new(0.78431373834609985, 0.78431373834609985, 0.78431373834609985), 2, frame10, 0.3, 278302117)
			local _, v11 = fn25("RESET", Color3.new(0.13725490868091583, 0.13725490868091583, 0.15686275064945221), Color3.new(0.78431373834609985, 0.78431373834609985, 0.78431373834609985), 3, frame10, 0.3, 278302117)
			local textLabel2 = Instance.new("TextLabel")
			textLabel2.Size = UDim2.new(1, 0, 0, 14)
			textLabel2.BackgroundTransparency = 1
			textLabel2.Font = Enum.Font.Gotham
			textLabel2.Text = "Selected: -"
			textLabel2.TextColor3 = Color3.new(0.47058823704719543, 0.70588237047195435, 1)
			textLabel2.TextSize = 9
			textLabel2.TextXAlignment = Enum.TextXAlignment.Center
			textLabel2.LayoutOrder = 7
			textLabel2.Parent = scrollingFrame
			local scrollingFrame3 = Instance.new("ScrollingFrame", frame9)
			scrollingFrame3.Size = UDim2.new(1, 0, 1, -28)
			scrollingFrame3.BackgroundColor3 = Color3.new(0.086274512112140656, 0.086274512112140656, 0.10196078568696976)
			scrollingFrame3.BorderSizePixel = 0
			scrollingFrame3.ScrollBarThickness = 3
			scrollingFrame3.AutomaticCanvasSize = Enum.AutomaticSize.Y
			scrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, 0)
			Instance.new("UICorner", scrollingFrame3).CornerRadius = UDim.new(0, 3)
			Instance.new("UIListLayout", scrollingFrame3).Padding = UDim.new(0, 2)
			local frame11 = Instance.new("Frame", frame9)
			frame11.Size = UDim2.new(1, 0, 0, 22)
			frame11.Position = UDim2.new(0, 0, 1, -22)
			frame11.BackgroundTransparency = 1
			local uiListLayout5 = Instance.new("UIListLayout", frame11)
			uiListLayout5.FillDirection = Enum.FillDirection.Horizontal
			uiListLayout5.Padding = UDim.new(0, 3)
			uiListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
			local _, v12 = fn25("+ ADD", Color3.new(0.13725490868091583, 0.13725490868091583, 0.15686275064945221), Color3.new(0.78431373834609985, 0.78431373834609985, 0.78431373834609985), 1, frame11, 0.5, 278302117)
			local _, v13 = fn25("− DEL", Color3.new(0.47058823704719543, 0.17647059261798859, 0.17647059261798859), Color3.new(1, 0.78431373834609985, 0.78431373834609985), 2, frame11, 0.5, 278302117)
			local frame12 = Instance.new("Frame", frame2)
			frame12.Size = UDim2.new(1, -12, 0, 18)
			frame12.Position = UDim2.new(0, 6, 0, 137)
			frame12.BackgroundTransparency = 1
			local textButton3 = Instance.new("TextButton", frame12)
			textButton3.Size = UDim2.new(1, 0, 1, 0)
			textButton3.BackgroundColor3 = Color3.new(0.47058823704719543, 0.17647059261798859, 0.17647059261798859)
			textButton3.BorderSizePixel = 0
			textButton3.Text = "✕  CLOSE"
			textButton3.TextColor3 = Color3.new(1, 0.78431373834609985, 0.78431373834609985)
			textButton3.Font = Enum.Font.GothamBold
			textButton3.TextSize = 9
			textButton3.AutoButtonColor = false
			Instance.new("UICorner", textButton3).CornerRadius = UDim.new(0, 3)
			fn23(textButton3)
			textButton3.MouseButton1Click:Connect(function()
				if v7 then
					v7:Disconnect()
					v7 = nil
				end
				screenGui:Destroy()
				if v6 then
					pcall(function()
						v6:Set(false)
					end)
				end
				flag21 = false
				print("[W424 CopyAva] GUI closed")
			end)
			local flag23 = false
			local tweenInfo = TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			local function fn26(arg)
				flag23 = arg
				local n6 = 185
				local n7
				if arg then
					n6 = 24
					n7 = -167
				else
					n7 = 24
				end
				TweenService_:Create(frame, tweenInfo, { Size = UDim2.new(0, 175, 0, n6) }):Play()
				TweenService_:Create(frame2, tweenInfo, { Position = UDim2.new(0, 0, 0, n7) }):Play()
				local text
				if arg then
					text = "+"
				else
					text = "−"
				end
				textButton.Text = text
			end
			textButton.MouseButton1Click:Connect(function()
				fn26(not flag23)
			end)
			local flag24 = false
			local position, position2
			frame5.InputBegan:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				flag24 = true
				position = input.Position
				position2 = frame.Position
			end)
			UserInputService_.InputChanged:Connect(function(input)
				if flag24 then
					if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
						return
					end
					local n6 = input.Position - position
					frame.Position = UDim2.new(position2.X.Scale, position2.X.Offset + n6.X, position2.Y.Scale, position2.Y.Offset + n6.Y)
				end
			end)
			UserInputService_.InputEnded:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				flag24 = false
			end)
			local function fn27()
				for _, child in ipairs(scrollingFrame2:GetChildren()) do
					if child:IsA("TextButton") then
						child:Destroy()
					end
				end
				for _, player in ipairs(Players_2:GetPlayers()) do
					if player ~= localPlayer3 then
						local textButton4 = Instance.new("TextButton", scrollingFrame2)
						textButton4.Size = UDim2.new(1, -4, 0, 20)
						textButton4.Text = "  " .. (player.DisplayName or player.Name)
						textButton4.Font = Enum.Font.Gotham
						textButton4.TextSize = 10
						textButton4.BackgroundColor3 = Color3.new(0.13725490868091583, 0.13725490868091583, 0.15686275064945221)
						textButton4.TextColor3 = Color3.new(0.86274510622024536, 0.86274510622024536, 0.86274510622024536)
						textButton4.TextXAlignment = Enum.TextXAlignment.Left
						textButton4.BorderSizePixel = 0
						textButton4.AutoButtonColor = false
						Instance.new("UICorner", textButton4).CornerRadius = UDim.new(0, 3)
						fn23(textButton4)
						local mouseEnter = textButton4.MouseEnter
						local connect = mouseEnter.Connect
						local function fn28()
							textButton4.BackgroundColor3 = Color3.new(0.17647059261798859, 0.17647059261798859, 0.21568627655506134)
						end
						connect(mouseEnter, fn28)
						local mouseLeave = textButton4.MouseLeave
						local connect2 = mouseLeave.Connect
						local function fn29()
							textButton4.BackgroundColor3 = Color3.new(0.13725490868091583, 0.13725490868091583, 0.15686275064945221)
						end
						connect2(mouseLeave, fn29)
						local mouseButton1Click = textButton4.MouseButton1Click
						local connect3 = mouseButton1Click.Connect
						local function fn30()
							v8 = player
							textButton2.Text = "  " .. player.Name
							textButton2.TextColor3 = Color3.new(0.90196079015731812, 0.90196079015731812, 0.90196079015731812)
							textLabel2.Text = "Selected: " .. player.Name
							scrollingFrame2.Visible = false
						end
						connect3(mouseButton1Click, fn30)
					end
				end
			end
			fn27()
			local playerAdded = Players_2.PlayerAdded
			local connect = playerAdded.Connect
			local function fn28()
				task.wait(0.1)
				fn27()
			end
			connect(playerAdded, fn28)
			Players_2.PlayerRemoving:Connect(function()
				task.wait(0.1)
				fn27()
			end)
			textButton2.MouseButton1Click:Connect(function()
				scrollingFrame2.Visible = not scrollingFrame2.Visible
				if scrollingFrame2.Visible then
					fn27()
				end
			end)
			local function fn29()
				for _, child in ipairs(scrollingFrame3:GetChildren()) do
					if child:IsA("TextButton") then
						child:Destroy()
					end
				end
				for _, v15 in ipairs(tbl15) do
					local textButton4 = Instance.new("TextButton", scrollingFrame3)
					textButton4.Size = UDim2.new(1, -4, 0, 22)
					textButton4.Text = "  " .. tostring(v15.name or "?")
					textButton4.Font = Enum.Font.Gotham
					textButton4.TextSize = 9
					textButton4.BackgroundColor3 = Color3.new(0.13725490868091583, 0.13725490868091583, 0.15686275064945221)
					textButton4.TextColor3 = Color3.new(0.86274510622024536, 0.86274510622024536, 0.86274510622024536)
					textButton4.TextXAlignment = Enum.TextXAlignment.Left
					textButton4.BorderSizePixel = 0
					textButton4.AutoButtonColor = false
					Instance.new("UICorner", textButton4).CornerRadius = UDim.new(0, 3)
					fn23(textButton4)
					local mouseEnter = textButton4.MouseEnter
					local connect2 = mouseEnter.Connect
					local function fn30()
						textButton4.BackgroundColor3 = Color3.new(0.17647059261798859, 0.17647059261798859, 0.21568627655506134)
					end
					connect2(mouseEnter, fn30)
					local mouseLeave = textButton4.MouseLeave
					local connect3 = mouseLeave.Connect
					local function fn31()
						textButton4.BackgroundColor3 = Color3.new(0.13725490868091583, 0.13725490868091583, 0.15686275064945221)
					end
					connect3(mouseLeave, fn31)
					local mouseButton1Click = textButton4.MouseButton1Click
					local connect4 = mouseButton1Click.Connect
					local function fn32()
						id = v15.id
						textLabel2.Text = "Selected: " .. tostring(v15.name or "?")
						fn19(v15.id)
					end
					connect4(mouseButton1Click, fn32)
				end
			end
			fn29()
			v9.MouseButton1Click:Connect(function()
				if textBox.Text ~= "" then
					fn19(textBox.Text)
					return
				end
				if v8 then
					fn19(v8.UserId)
					return
				end
				fn15("Masukkan username atau pilih player")
			end)
			v10.MouseButton1Click:Connect(function()
				fn19(tbl13[math.random(1, #tbl13)])
			end)
			v11.MouseButton1Click:Connect(function()
				tbl14 = nil
				if v7 then
					v7:Disconnect()
					v7 = nil
				end
				task.spawn(function()
					local str
					if fn17(userId) then
						str = "Avatar direset"
					else
						str = "Gagal reset"
					end
					fn15(str)
				end)
			end)
			v12.MouseButton1Click:Connect(function()
				if tbl14 then
					for _, v15 in ipairs(tbl15) do
						if tonumber(v15.id) ~= tonumber(tbl14.id) then
							continue
						end
						fn15("Sudah ada di favorite")
						return
					end
					table.insert(tbl15, { id = tbl14.id, name = tbl14.name })
					fn21()
					fn29()
					fn15("Ditambahkan ke favorite")
					return
				end
				fn15("Tidak ada avatar")
			end)
			v13.MouseButton1Click:Connect(function()
				if id then
					for i, v15 in ipairs(tbl15) do
						if tonumber(v15.id) == tonumber(id) then
							table.remove(tbl15, i)
							break
						end
					end
					fn21()
					fn29()
					id = nil
					fn15("Favorite dihapus")
					return
				end
				fn15("Pilih favorite dulu")
			end)
			fn15("W424 HUB Copy Ava loaded")
			print("✅ W424 HUB COPY AVA ready with close button")
			return
		end
		fn15("CoreGui tidak tersedia, GUI tidak bisa dibuat")
		flag21 = false
	end
	local function fn15()
		flag21 = false
		pcall(function()
			local CoreGui_2 = game:GetService("CoreGui")
			if CoreGui_2 then
				local w424CopyAva = CoreGui_2:FindFirstChild("W424_COPY_AVA")
				if w424CopyAva then
					w424CopyAva:Destroy()
					return
				end
			end
		end)
	end
	v6 = tbl.Emote:AddSection("Fake Avatar V2"):AddToggle({
		Title = "Fake Ava",
		Content = "Buka / tutup panel Copy Avatar",
		Default = false,
		Keybind = true,
		Callback = function(arg)
			if arg then
				fn14()
				return
			end
			fn15()
		end,
	})
	LocalPlayer.CharacterAdded:Connect(function()
		if flag20 then
			task.wait(1)
			ApplyFakeAvaAppearance()
		end
	end)
end
FakeKarlossSection = tbl.Emote:AddSection("Fake Karloss")
do
	local tbl13 = { Enabled = false, Connection = nil }
	local function fn13()
		local localPlayer2 = game.Players.LocalPlayer
		local function fn14()
			while true do
				task.wait()
				if not localPlayer2.Character then
					continue
				end
				if not localPlayer2.Character:FindFirstChild("HumanoidRootPart") then
					continue
				end
				if localPlayer2.Character:FindFirstChild("Right Leg") then
					break
				end
			end
			task.wait(0.1)
			local character = localPlayer2.Character
			pcall(function()
				character.Head.Transparency = 1
				local face = character.Head:FindFirstChild("face")
				if face then
					face:Destroy()
				end
				character["Right Leg"].Transparency = 1
				local meshPart = Instance.new("MeshPart")
				meshPart.Name = "KorlessHead"
				meshPart.Size = Vector3.new(1.5, 1.5, 1.5)
				meshPart.CanCollide = false
				meshPart.MeshId = "rbxassetid://902942096"
				meshPart.TextureID = "rbxassetid://902843398"
				meshPart.CFrame = character["Right Leg"].CFrame * CFrame.new(0, 0.5, 0)
				meshPart.Parent = character
				local weldConstraint = Instance.new("WeldConstraint")
				weldConstraint.Part0 = character["Right Leg"]
				weldConstraint.Part1 = meshPart
				weldConstraint.Parent = meshPart
			end)
		end
		fn14()
		if tbl13.Connection then
			tbl13.Connection:Disconnect()
		end
		tbl13.Connection = localPlayer2.CharacterAdded:Connect(function()
			task.wait(1)
			fn14()
		end)
	end
	local function fn14()
		local character = LocalPlayer.Character
		if character then
			local korlessHead = character:FindFirstChild("KorlessHead")
			if korlessHead then
				korlessHead:Destroy()
			end
			if character:FindFirstChild("Head") then
				character.Head.Transparency = 0
			end
			if character:FindFirstChild("Right Leg") then
				character["Right Leg"].Transparency = 0
			end
		end
		if tbl13.Connection then
			tbl13.Connection:Disconnect()
			tbl13.Connection = nil
		end
	end
	FakeKarlossSection:AddParagraph({
		Title = "Korblox + Accessories",
		Content = [[Korblox leg kanan + 4 aksesori kustom.
⚠️ Fitur ini client-side, cuma kamu yang lihat.]],
	})
	FakeKarlossSection:AddToggle({
		Title = "Korless Morph",
		Default = false,
		Callback = function(enabled)
			tbl13.Enabled = enabled
			if enabled then
				fn13()
				Library:Notify({ Title = "Korless Morph", Description = "Diaktifkan", Duration = 3 })
				return
			end
			fn14()
			Library:Notify({ Title = "Korless Morph", Description = "Dinonaktifkan", Duration = 3 })
		end,
	})
end
do
	local localPlayer2 = game:GetService("Players").LocalPlayer
	local tbl13 = { 74891470, 10159610478, 10159600649, 141742418 }
	local function fn13(arg)
		if not arg then
			return
		end
		arg.Transparency = 1
		pcall(function()
			arg:GetPropertyChangedSignal("LocalTransparencyModifier"):Connect(function()
				arg.LocalTransparencyModifier = 1
			end)
			arg.LocalTransparencyModifier = 1
		end)
	end
	local function fn14(arg)
		if arg then
			fn13(arg)
			local function fn15(child)
				if child:IsA("Decal") then
					child.Transparency = 1
					return
				end
				if child:IsA("SpecialMesh") then
					child.Scale = Vector3.zero
					return
				end
				if not child:IsA("SurfaceAppearance") and not child:IsA("WrapTarget") then
					if child:IsA("WrapLayer") then
						child.Enabled = false
					end
					return
				end
				child:Destroy()
			end
			for _, child in ipairs(arg:GetChildren()) do
				fn15(child)
			end
			arg.ChildAdded:Connect(fn15)
		end
	end
	local function fn15(arg)
		local rightUpperLeg = arg:WaitForChild("RightUpperLeg", 8)
		local rightLowerLeg = arg:WaitForChild("RightLowerLeg", 8)
		local rightFoot = arg:WaitForChild("RightFoot", 8)
		if rightUpperLeg and rightLowerLeg and rightFoot then
			fn13(rightUpperLeg)
			fn13(rightLowerLeg)
			fn13(rightFoot)
			for _, v in ipairs({ rightUpperLeg, rightLowerLeg, rightFoot }) do
				for _, child in ipairs(v:GetChildren()) do
					if not child:IsA("SurfaceAppearance") then
						if child:IsA("WrapTarget") then
							child:Destroy()
						elseif child:IsA("WrapLayer") then
							child.Enabled = false
						end
						continue
					end
					child:Destroy()
				end
			end
			local korbloxVisualPart = rightUpperLeg:FindFirstChild("KorbloxVisualPart")
			if korbloxVisualPart then
				korbloxVisualPart:Destroy()
			end
			local part = Instance.new("Part")
			part.Name = "KorbloxVisualPart"
			part.CanCollide = false
			part.CanTouch = false
			part.CanQuery = false
			part.Massless = true
			part.CFrame = rightUpperLeg.CFrame
			local specialMesh = Instance.new("SpecialMesh")
			specialMesh.MeshType = Enum.MeshType.FileMesh
			specialMesh.MeshId = "rbxassetid://902942096"
			specialMesh.TextureId = "rbxassetid://902843398"
			specialMesh.Scale = Vector3.one
			specialMesh.Parent = part
			local weld = Instance.new("Weld")
			weld.Part0 = rightUpperLeg
			weld.Part1 = part
			weld.Parent = part
			part.Parent = rightUpperLeg
			return
		end
	end
	local function fn16(parent)
		local rightLeg = parent:WaitForChild("Right Leg", 8)
		if not rightLeg then
			return
		end
		for _, child in ipairs(parent:GetChildren()) do
			if child:IsA("CharacterMesh") and child.BodyPart == Enum.BodyPart.RightLeg then
				child:Destroy()
			end
		end
		for _, child in ipairs(rightLeg:GetChildren()) do
			if not child:IsA("SpecialMesh") and not child:IsA("CharacterMesh") and not child:IsA("SurfaceAppearance") and not child:IsA("WrapTarget") then
				continue
			end
			child:Destroy()
		end
		pcall(function()
			local characterMesh = Instance.new("CharacterMesh")
			characterMesh.MeshId = 101851696
			characterMesh.BodyPart = Enum.BodyPart.RightLeg
			characterMesh.Parent = parent
		end)
		pcall(function()
			local specialMesh = Instance.new("SpecialMesh")
			specialMesh.MeshType = Enum.MeshType.FileMesh
			specialMesh.MeshId = "http://www.roblox.com/asset/?id=101851696"
			specialMesh.TextureId = "http://www.roblox.com/asset/?id=101851254"
			specialMesh.Scale = Vector3.one
			specialMesh.Parent = rightLeg
		end)
	end
	local function fn17(parent, arg)
		local name = "CustomAcc_" .. tostring(arg)
		local v = parent:FindFirstChild(name)
		if v then
			v:Destroy()
		end
		local function fn18()
			return game:GetObjects("rbxassetid://" .. tostring(arg))[1]
		end
		local ok, result = pcall(fn18)
		if ok and result then
			result.Name = name
			local handle = result:FindFirstChild("Handle")
			local head = parent:WaitForChild("Head", 8)
			if handle and head then
				handle.CanCollide = false
				handle.Massless = true
				result.Parent = parent
				local humanoid = parent:FindFirstChildOfClass("Humanoid")
				if humanoid then
					local function fn19()
						humanoid:AddAccessory(result)
					end
					pcall(fn19)
				end
				if not handle:FindFirstChildOfClass("Weld") and not handle:FindFirstChildOfClass("WeldConstraint") then
					local attachment = handle:FindFirstChildOfClass("Attachment")
					local v6
					if attachment then
						local v7 = parent:FindFirstChild(attachment.Name, true)
						if v7 then
							if v7:IsA("Attachment") then
								if v7.Parent then
									if v7.Parent:IsA("BasePart") then
										head = v7.Parent
										v6 = v7
									end
								end
							end
						end
					end
					local weld = Instance.new("Weld")
					weld.Part0 = head
					weld.Part1 = handle
					if attachment then
						if v6 then
							weld.C0 = v6.CFrame
							weld.C1 = attachment.CFrame
						else
							weld.C0 = CFrame.new(0, 0.6, 0)
						end
					else
						weld.C0 = CFrame.new(0, 0.6, 0)
						weld.Parent = handle
						return
					end
					weld.Parent = handle
					return
				end
			end
		end
	end
	local function fn18(arg)
		for _, v in ipairs(tbl13) do
			task.spawn(fn17, arg, v)
		end
	end
	local function fn19(arg)
		if arg then
			local humanoid = arg:WaitForChild("Humanoid", 10)
			if humanoid then
				local head = arg:WaitForChild("Head", 10)
				if head then
					fn14(head)
				end
				task.wait(0.1)
				if humanoid.RigType ~= Enum.HumanoidRigType.R15 then
					fn16(arg)
				else
					fn15(arg)
				end
				fn18(arg)
				return
			end
		end
	end
	local connection2
	local function fn20()
		if localPlayer2.Character then
			task.spawn(fn19, localPlayer2.Character)
		end
		if connection2 then
			connection2:Disconnect()
		end
		connection2 = localPlayer2.CharacterAdded:Connect(function(character)
			task.spawn(fn19, character)
		end)
	end
	local function fn21()
		if connection2 then
			connection2:Disconnect()
			connection2 = nil
		end
	end
	FakeKarlossSection:AddToggle({
		Title = "Enable Korblox",
		Default = false,
		Keybind = true,
		Callback = function(arg)
			if arg then
				fn20()
				notif("Korblox: ON")
				return
			end
			fn21()
			notif("Korblox: OFF")
		end,
	})
	getgenv().W424_Korblox = { Start = fn20, Stop = fn21 }
end
do
	local flag20 = false
	local flag21 = false
	local thread
	local flag22 = false
	local function fn13()
		local v = GetRoot()
		if v then
			local name
			if LocalPlayer.Team then
				name = LocalPlayer.Team.Name
				if not name then
					name = ""
				end
			else
				name = ""
			end
			local huge = math.huge
			local v6, name2, flag23
			for _, player in pairs(Players:GetPlayers()) do
				if player ~= LocalPlayer then
					local character = player.Character
					if character then
						local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
						local humanoid = character:FindFirstChildOfClass("Humanoid")
						if player.Team then
							name2 = player.Team.Name
							if name2 then
							else
								name2 = ""
							end
						else
							name2 = ""
						end
						if humanoidRootPart and humanoid and humanoid.Health > 0 then
							local flowJoin5 = false
							if name == "Killer" then
								flag23 = name2 ~= "Killer"
								if flag23 then
									if flag23 then
										flowJoin5 = true
									end
								else
									flag23 = name ~= "Killer"
									if flag23 then
										if name2 == "Killer" then
											flowJoin5 = true
										end
									else
										if flag23 then
											flowJoin5 = true
										end
									end
								end
							else
								flag23 = name ~= "Killer"
								if flag23 then
									if name2 == "Killer" then
										flowJoin5 = true
									end
								else
									if flag23 then
										flowJoin5 = true
									end
								end
							end
							if flowJoin5 then
								local magnitude = (humanoidRootPart.Position - v.Position).Magnitude
								if magnitude < huge then
									huge = magnitude
									v6 = humanoidRootPart
								end
							end
						end
					end
				end
			end
			return v6
		end
		return nil
	end
	local function fn14()
		if thread then
			task.cancel(thread)
		end
		thread = task.spawn(function()
			while flag20 do
				local v
				if flag21 then
					if flag22 then
						v = fn13()
						if v then
							pcall(function()
								Camera.CFrame = CFrame.new(Camera.CFrame.Position, v.Position + Vector3.new(0, 2.5, 0))
							end)
						end
						task.wait()
					else
						task.wait(0.05)
					end
				else
					v = fn13()
					if v then
						pcall(function()
							Camera.CFrame = CFrame.new(Camera.CFrame.Position, v.Position + Vector3.new(0, 2.5, 0))
						end)
					end
					task.wait()
				end
			end
		end)
	end
	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if not gameProcessed then
			if input.UserInputType ~= Enum.UserInputType.MouseButton2 and input.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			flag22 = true
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton2 and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		flag22 = false
	end)
	local flag23 = false
	local n3 = 0
	local n4 = 0
	local n5 = 12
	local ScreenGui
	local function fn15()
		local tbl13 = { OffsetX = n3, OffsetY = n4, Size = n5 }
		local ok, result = pcall(function()
			return game:GetService("HttpService"):JSONEncode(tbl13)
		end)
		if ok then
			pcall(function()
				writefile("Meng Hub_Violence/MengCrosshairConfig.json", result)
			end)
		end
	end
	local function fn16(arg)
		if isfile and isfile("Meng Hub_Violence/MengCrosshairConfig.json") then
			local function fn17()
				return readfile("Meng Hub_Violence/MengCrosshairConfig.json")
			end
			local v7, v8 = pcall(fn17)
			if v7 then
				local function fn18()
					return game:GetService("HttpService"):JSONDecode(v8)
				end
				local ok, result = pcall(fn18)
				if ok and result then
					n3 = result.OffsetX or n3
					n4 = result.OffsetY or n4
					n5 = result.Size or n5
				end
			end
		end
	end
	local function fn17(arg, arg2, arg3)
		local instance = Instance.new(arg)
		arg2 = arg2 or {}
		for k, v6 in pairs(arg2) do
			instance[k] = v6
		end
		arg3 = arg3 or {}
		for _, v7 in ipairs(arg3) do
			v7.Parent = instance
		end
		return instance
	end
	local function fn18(arg)
		local customCrosshairViolenceDistrict = CoreGui:FindFirstChild("CustomCrosshair_ViolenceDistrict")
		local n7, fn19, tbl13, tbl14, tbl15, tbl16, Left, Right, Top
		if customCrosshairViolenceDistrict then
			customCrosshairViolenceDistrict:Destroy()
			if arg then
				n7 = math.clamp(math.round(n5 / 2), 2, 50)
				fn19 = function(arg2, arg3, arg4, arg5)
					return fn17("Frame", {
						Name = arg2,
						Size = arg3,
						Position = arg4,
						AnchorPoint = arg5,
						BackgroundColor3 = Color3.new(1, 0.29411765933036804, 0.29411765933036804),
						BorderSizePixel = 0,
					}, {
						fn17("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }),
					})
				end
				tbl13 = {
					Name = "CustomCrosshair_ViolenceDistrict",
					DisplayOrder = 999999,
					ResetOnSpawn = false,
					Parent = CoreGui,
				}
				tbl14 = {}
				tbl15 = {
					Name = "Center",
					Size = UDim2.new(0, 0, 0, 0),
					Position = UDim2.new(0.5, n3, 0.5, n4),
					AnchorPoint = Vector2.new(0.5, 0.5),
					BackgroundTransparency = 1,
				}
				tbl16 = {}
				Left = fn19("Left", UDim2.new(0, n7, 0, 3), UDim2.new(0, -1, 0, 0), Vector2.new(1, 0.5), 463640650)
				Right = fn19("Right", UDim2.new(0, n7, 0, 3), UDim2.new(0, 1, 0, 0), Vector2.new(0, 0.5), 463640650)
				Top = fn19("Top", UDim2.new(0, 3, 0, n7), UDim2.new(0, 0, 0, -1), Vector2.new(0.5, 1), 463640650)
				tbl16[1] = Left
				tbl16[2] = Right
				tbl16[3] = Top
				do
					local values = table.pack(fn19("Bottom", UDim2.new(0, 3, 0, n7), UDim2.new(0, 0, 0, 1), Vector2.new(0.5, 0), 463640650))
					table.move(values, 1, values.n, 4, tbl16)
				end
				do
					local values = table.pack(fn17("Frame", tbl15, tbl16))
					table.move(values, 1, values.n, 1, tbl14)
				end
				fn17("ScreenGui", tbl13, tbl14)
				return
			end
		elseif arg then
			n7 = math.clamp(math.round(n5 / 2), 2, 50)
			fn19 = function(arg2, arg3, arg4, arg5)
				return fn17("Frame", {
					Name = arg2,
					Size = arg3,
					Position = arg4,
					AnchorPoint = arg5,
					BackgroundColor3 = Color3.new(1, 0.29411765933036804, 0.29411765933036804),
					BorderSizePixel = 0,
				}, {
					fn17("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }),
				})
			end
			tbl13 = {
				Name = "CustomCrosshair_ViolenceDistrict",
				DisplayOrder = 999999,
				ResetOnSpawn = false,
				Parent = CoreGui,
			}
			tbl14 = {}
			tbl15 = {
				Name = "Center",
				Size = UDim2.new(0, 0, 0, 0),
				Position = UDim2.new(0.5, n3, 0.5, n4),
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 1,
			}
			tbl16 = {}
			Left = fn19("Left", UDim2.new(0, n7, 0, 3), UDim2.new(0, -1, 0, 0), Vector2.new(1, 0.5), 463640650)
			Right = fn19("Right", UDim2.new(0, n7, 0, 3), UDim2.new(0, 1, 0, 0), Vector2.new(0, 0.5), 463640650)
			Top = fn19("Top", UDim2.new(0, 3, 0, n7), UDim2.new(0, 0, 0, -1), Vector2.new(0.5, 1), 463640650)
			tbl16[1] = Left
			tbl16[2] = Right
			tbl16[3] = Top
			do
				local values = table.pack(fn19("Bottom", UDim2.new(0, 3, 0, n7), UDim2.new(0, 0, 0, 1), Vector2.new(0.5, 0), 463640650))
				table.move(values, 1, values.n, 4, tbl16)
			end
			do
				local values = table.pack(fn17("Frame", tbl15, tbl16))
				table.move(values, 1, values.n, 1, tbl14)
			end
			fn17("ScreenGui", tbl13, tbl14)
			return
		end
	end
	local function fn19()
		if ScreenGui then
			ScreenGui:Destroy()
			ScreenGui = nil
			return
		end
		local function fn20(arg, arg2, arg3, arg4, arg5, arg6)
			local TextBox = fn17("TextBox", {
				Size = UDim2.new(0.34999999403953552, 0, 1, 0),
				Position = UDim2.new(0.32499998807907104, 0, 0, 0),
				BackgroundTransparency = 1,
				Text = tostring(arg5()),
				TextColor3 = Color3.new(1, 1, 1),
				Font = Enum.Font.Gotham,
				TextSize = 11,
				ClearTextOnFocus = false,
			})
			local TextButton = fn17("TextButton", {
				Size = UDim2.new(0.30000001192092896, 0, 1, 0),
				Position = UDim2.new(0, 0, 0, 0),
				BackgroundColor3 = Color3.new(0.10980392247438431, 0.10980392247438431, 0.10980392247438431),
				Text = "-",
				TextColor3 = Color3.new(0.70588237047195435, 0.70588237047195435, 0.70588237047195435),
				Font = Enum.Font.Gotham,
				TextSize = 13,
				BorderSizePixel = 0,
			}, { fn17("UICorner", { CornerRadius = UDim.new(0, 3) }) })
			local TextButton2 = fn17("TextButton", {
				Size = UDim2.new(0.30000001192092896, 0, 1, 0),
				Position = UDim2.new(0.69999998807907104, 0, 0, 0),
				BackgroundColor3 = Color3.new(0.10980392247438431, 0.10980392247438431, 0.10980392247438431),
				Text = "+",
				TextColor3 = Color3.new(0.70588237047195435, 0.70588237047195435, 0.70588237047195435),
				Font = Enum.Font.Gotham,
				TextSize = 13,
				BorderSizePixel = 0,
			}, { fn17("UICorner", { CornerRadius = UDim.new(0, 3) }) })
			local function fn21(arg7)
				local n9 = math.clamp(arg7, arg3, arg4)
				arg6(n9)
				TextBox.Text = tostring(n9)
				if flag23 then
					fn18(true)
				end
			end
			local mouseButton1Click = TextButton.MouseButton1Click
			local connect = mouseButton1Click.Connect
			local function fn22()
				fn21(arg5() - arg2)
			end
			connect(mouseButton1Click, fn22)
			local mouseButton1Click2 = TextButton2.MouseButton1Click
			local connect2 = mouseButton1Click2.Connect
			local function fn23()
				fn21(arg5() + arg2)
			end
			connect2(mouseButton1Click2, fn23)
			local focusLost = TextBox.FocusLost
			local connect3 = focusLost.Connect
			local function fn24()
				local num = tonumber(TextBox.Text)
				if num then
					fn21(num)
					return
				end
				TextBox.Text = tostring(arg5())
			end
			connect3(focusLost, fn24)
			return fn17("Frame", { Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1 }, {
				fn17("TextLabel", {
					Size = UDim2.new(0.5, 0, 1, 0),
					BackgroundTransparency = 1,
					Text = arg,
					TextColor3 = Color3.new(0.47058823704719543, 0.47058823704719543, 0.47058823704719543),
					Font = Enum.Font.Gotham,
					TextSize = 11,
					TextXAlignment = Enum.TextXAlignment.Left,
				}),
				fn17("Frame", {
					Size = UDim2.new(0.5, 0, 1, 0),
					Position = UDim2.new(0.5, 0, 0, 0),
					BackgroundTransparency = 1,
				}, { TextBox, TextButton, TextButton2 }),
			})
		end
		local UICorner = fn17("UICorner", { CornerRadius = UDim.new(0, 4) })
		local UIPadding = fn17("UIPadding", {
			PaddingTop = UDim.new(0, 10),
			PaddingLeft = UDim.new(0, 10),
			PaddingRight = UDim.new(0, 10),
			PaddingBottom = UDim.new(0, 10),
		})
		local TextLabel = fn17("TextLabel", {
			Size = UDim2.new(1, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = "Settings",
			TextColor3 = Color3.new(1, 1, 1),
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
		})
		local Frame = fn17("Frame", {
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = Color3.new(0.15686275064945221, 0.15686275064945221, 0.15686275064945221),
			BorderSizePixel = 0,
			LayoutOrder = 1,
		})
		local UIListLayout = fn17("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder })
		local offsetX = fn20("Offset X", 5, -500, 500, function()
			return n3
		end, function(arg)
			n3 = arg
		end, 513147107)
		local function fn21()
			return n4
		end
		local function fn22(arg)
			n4 = arg
		end
		local offsetY = fn20("Offset Y", 5, -500, 500, fn21, fn22, 513147107)
		local function fn23()
			return n5
		end
		local function fn24(arg)
			n5 = arg
		end
		local tbl13 = {
			UICorner,
			UIPadding,
			TextLabel,
			Frame,
			UIListLayout,
			offsetX,
			offsetY,
			fn20("Size", 2, 2, 100, fn23, fn24, 513147107),
		}
		local Frame2 = fn17("Frame", {
			Name = "MainPanel",
			Size = UDim2.new(0, 200, 0, 170),
			Position = UDim2.new(0.5, -100, 0.5, -85),
			BackgroundColor3 = Color3.new(0.070588238537311554, 0.070588238537311554, 0.070588238537311554),
			BorderSizePixel = 0,
			Active = true,
			Draggable = true,
		}, tbl13)
		local TextButton = fn17("TextButton", {
			Size = UDim2.new(1, 0, 0, 24),
			BackgroundColor3 = Color3.new(0.10980392247438431, 0.10980392247438431, 0.10980392247438431),
			Text = "Save and Close",
			TextColor3 = Color3.new(0.70588237047195435, 0.70588237047195435, 0.70588237047195435),
			Font = Enum.Font.Gotham,
			TextSize = 11,
			BorderSizePixel = 0,
			Parent = Frame2,
		}, { fn17("UICorner", { CornerRadius = UDim.new(0, 3) }) })
		ScreenGui = fn17("ScreenGui", { Name = "CrosshairSettings", DisplayOrder = 999998, ResetOnSpawn = false, Parent = CoreGui }, { Frame2 })
		local mouseButton1Click = TextButton.MouseButton1Click
		local connect = mouseButton1Click.Connect
		local function fn25()
			fn15()
			ScreenGui:Destroy()
			ScreenGui = nil
		end
		connect(mouseButton1Click, fn25)
	end
	fn16(322979340)
	AimbotSection = tbl.Aimbot:AddSection("Aimbot Features")
	AimbotSection:AddToggle({
		Title = "Enable Aimbot",
		Default = false,
		Callback = function(arg)
			flag20 = arg
			if arg then
				fn14()
				return
			end
			if thread then
				task.cancel(thread)
				thread = nil
			end
		end,
	})
	AimbotSection:AddToggle({
		Title = "Hold RMB / Touch to Aim",
		Default = false,
		Callback = function(arg)
			flag21 = arg
		end,
	})
	AimbotSection:AddToggle({
		Title = "Enable Crosshair",
		Default = false,
		Callback = function(arg)
			flag23 = arg
			fn18(arg)
		end,
	})
	local function fn20()
		fn19()
	end
	AimbotSection:AddButton({ Title = "Open Crosshair Settings", Callback = fn20 })
end
_G.FirstCursor = false
CursorSection = tbl.Settings:AddSection("Cursor Features")
do
	local v
	local flag20 = false
	v = CursorSection:AddToggle({
		Title = "Enable/Disable Cursor",
		Value = false,
		Keybind = true,
		Callback = function(firstCursor)
			if LocalPlayer.Team and LocalPlayer.Team.Name == "Spectator" then
				if firstCursor then
					v:Set(false)
					notif("Anda sedang dilobby, tidak perlu menggunakan ini!")
				end
				UserInputService.MouseIconEnabled = true
				UserInputService.MouseBehavior = Enum.MouseBehavior.Default
				_G.FirstCursor = false
				flag20 = false
				return
			end
			_G.FirstCursor = firstCursor
			flag20 = firstCursor
			UserInputService.MouseIconEnabled = true
			UserInputService.MouseBehavior = Enum.MouseBehavior.Default
		end,
	})
	task.defer(function()
		_G.FirstCursor = false
		if LocalPlayer.Team and LocalPlayer.Team.Name == "Spectator" then
			UserInputService.MouseIconEnabled = true
			UserInputService.MouseBehavior = Enum.MouseBehavior.Default
			return
		end
	end)
	LocalPlayer:GetPropertyChangedSignal("Team"):Connect(function()
		local team = LocalPlayer.Team
		if team and LocalPlayer.Team.Name ~= "Spectator" or not team and team ~= "Spectator" then
			if flag20 then
				return
			end
			UserInputService.MouseIconEnabled = true
			UserInputService.MouseBehavior = Enum.MouseBehavior.Default
			return
		end
		if flag20 then
			v:Set(false)
		end
		_G.FirstCursor = false
		flag20 = false
		UserInputService.MouseIconEnabled = true
		UserInputService.MouseBehavior = Enum.MouseBehavior.Default
	end)
end
do
	local v = tbl.Aimbot:AddSection("Aim Flashlight Features")
	local tbl13 = {
		Enabled = false,
		HoldMode = false,
		MaxDistance = 40,
		YOffset = 2,
		LerpSpeed = 0.3,
		LaserColor = Color3.new(0.70588237047195435, 0, 1),
		LaserThickness = 0.16,
		PredictEnabled = false,
		PredictSpeed = 500,
		PredictMultiplier = 1,
	}
	local part, part2, part3, connection2
	local tbl14 = {}
	local flag20 = false
	local flag21 = false
	local function fn13(arg)
		if arg then
			local flag22 = arg:GetAttribute("Knocked") == true
			if not flag22 then
				flag22 = arg:GetAttribute("IsHooked") == true
				if not flag22 then
					flag22 = arg:GetAttribute("Downed") == true
					if not flag22 then
						return arg:GetAttribute("IsDown") == true
					end
				end
			end
			return flag22
		end
		return false
	end
	local function fn14(arg)
		if arg then
			if arg.Team then
				local str = tostring(arg.Team.Name):lower()
				if not str:find("kill") and not str:find("assassin") and not str:find("hunter") and not str:find("murder") and not str:find("monster") then
					if arg.Character then
						local character = arg.Character
						if character:GetAttribute("IsKiller") ~= true then
							local character2 = arg.Character
							if character2:GetAttribute("Killer") ~= true then
								return false
							end
						end
						return true
					end
					return false
				end
				return true
			elseif arg.Character then
				if arg.Character:GetAttribute("IsKiller") == true then
					return true
				end
				if arg.Character:GetAttribute("Killer") == true then
					return true
				end
			end
		end
		return false
	end
	local function fn15(arg, arg2)
		local v6 = tbl14[arg]
		local now = tick()
		if v6 then
			local n3 = now - v6.time
			if n3 > 0.001 and n3 < 0.15 then
				local v7 = v6.vel:Lerp((arg2 - v6.pos) / n3, 0.4)
				tbl14[arg] = { pos = arg2, vel = v7, time = now }
				return v7
			end
		end
		local humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")
		local assemblyLinearVelocity
		if humanoidRootPart then
			assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity or Vector3.zero
		else
			assemblyLinearVelocity = Vector3.zero
			tbl14[arg] = { pos = arg2, vel = assemblyLinearVelocity, time = now }
			return assemblyLinearVelocity
		end
		tbl14[arg] = { pos = arg2, vel = assemblyLinearVelocity, time = now }
		return assemblyLinearVelocity
	end
	local function fn16(arg, arg2, arg3)
		if tbl13.PredictEnabled then
			local v6 = fn15(arg, arg3)
			local magnitude = (arg3 - arg2).Magnitude
			local predictMultiplier = tbl13.PredictMultiplier
			return arg3 + Vector3.new(v6.X, v6.Y * 0.3, v6.Z) * magnitude / math.max(tbl13.PredictSpeed, 1) * predictMultiplier
		end
		return arg3
	end
	local function fn17()
		local character = LocalPlayer.Character
		if character then
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			if humanoidRootPart then
				local huge = math.huge
				local v6
				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= LocalPlayer and fn14(player) and player.Character then
						local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
						local humanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")
						if humanoid and humanoid.Health > 0 and humanoidRootPart2 and not fn13(player.Character) then
							local magnitude = (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude
							if magnitude <= tbl13.MaxDistance and magnitude < huge then
								huge = magnitude
								v6 = humanoidRootPart2
							end
						end
					end
				end
				return v6
			end
		end
		return nil
	end
	local function fn18()
		if not part then
			part = Instance.new("Part")
			part.Name = "VD_FlashLaser"
			part.Material = Enum.Material.Neon
			part.Color = tbl13.LaserColor
			part.CanCollide = false
			part.CanTouch = false
			local function fn19()
				part.CanQuery = false
			end
			pcall(fn19)
			part.Anchored = true
			part.CastShadow = false
			part.Size = Vector3.new(tbl13.LaserThickness, tbl13.LaserThickness, 1)
			part.Parent = workspace
		end
		if not part2 then
			part2 = Instance.new("Part")
			part2.Name = "VD_FlashGlow"
			part2.Material = Enum.Material.Neon
			part2.Color = tbl13.LaserColor
			part2.CanCollide = false
			part2.CanTouch = false
			local function fn19()
				part2.CanQuery = false
			end
			pcall(fn19)
			part2.Anchored = true
			part2.CastShadow = false
			part2.Size = Vector3.new(tbl13.LaserThickness * 4, tbl13.LaserThickness * 4, 1)
			part2.Transparency = 0.7
			part2.Parent = workspace
		end
		if part3 then
			return
		end
		part3 = Instance.new("Part")
		part3.Name = "VD_FlashTip"
		part3.Shape = Enum.PartType.Ball
		part3.Material = Enum.Material.Neon
		part3.Color = tbl13.LaserColor
		part3.CanCollide = false
		part3.CanTouch = false
		local function fn19()
			part3.CanQuery = false
		end
		pcall(fn19)
		part3.Anchored = true
		part3.CastShadow = false
		part3.Size = Vector3.new(tbl13.LaserThickness * 5, tbl13.LaserThickness * 5, tbl13.LaserThickness * 5)
		part3.Transparency = 0.3
		part3.Parent = workspace
	end
	local function fn19(arg, arg2)
		if arg and arg2 then
			if not part then
				fn18()
			end
			local magnitude = (arg2 - arg).Magnitude
			if magnitude > 0.5 then
				part.Color = tbl13.LaserColor
				part.Size = Vector3.new(tbl13.LaserThickness, tbl13.LaserThickness, magnitude)
				part.CFrame = CFrame.new(arg, arg2) * CFrame.new(0, 0, -magnitude / 2)
				part.Parent = workspace
				part2.Color = tbl13.LaserColor
				part2.Size = Vector3.new(tbl13.LaserThickness * 4, tbl13.LaserThickness * 4, magnitude)
				part2.CFrame = CFrame.new(arg, arg2) * CFrame.new(0, 0, -magnitude / 2)
				part2.Parent = workspace
				part3.Color = tbl13.LaserColor
				part3.CFrame = CFrame.new(arg2)
				part3.Size = Vector3.new(tbl13.LaserThickness * 5, tbl13.LaserThickness * 5, tbl13.LaserThickness * 5)
				part3.Parent = workspace
				return
			end
			if part.Parent then
				part.Parent = nil
			end
			if part2.Parent then
				part2.Parent = nil
			end
			if part3.Parent then
				part3.Parent = nil
			end
		else
			if part and part.Parent then
				part.Parent = nil
			end
			if part2 and part2.Parent then
				part2.Parent = nil
			end
			if part3 and part3.Parent then
				part3.Parent = nil
				return
			end
		end
	end
	local function fn20()
		if part and part.Parent then
			part.Parent = nil
		end
		if part2 and part2.Parent then
			part2.Parent = nil
		end
		if part3 and part3.Parent then
			part3.Parent = nil
			return
		end
	end
	local function fn21()
		if connection2 then
			connection2:Disconnect()
		end
		connection2 = RunService.RenderStepped:Connect(function()
			if tbl13.Enabled then
				local character, v6, humanoidRootPart, currentCamera, position, n3, lerpSpeed, lerpSpeed2
				if not tbl13.HoldMode or flag20 then
					character = LocalPlayer.Character
					if character then
						v6 = fn17()
						if v6 then
							humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
							if humanoidRootPart then
								currentCamera = workspace.CurrentCamera
								if currentCamera then
									if character.Head then
										position = character.Head.Position or humanoidRootPart.Position
									else
										position = humanoidRootPart.Position
										n3 = fn16(v6.Parent, position, v6.Position) + Vector3.new(0, tbl13.YOffset, 0)
										lerpSpeed = tbl13.LerpSpeed
										currentCamera.CFrame = currentCamera.CFrame:Lerp(CFrame.lookAt(currentCamera.CFrame.Position, n3), lerpSpeed)
										lerpSpeed2 = tbl13.LerpSpeed
										humanoidRootPart.CFrame = humanoidRootPart.CFrame:Lerp(CFrame.lookAt(humanoidRootPart.Position, Vector3.new(n3.X, humanoidRootPart.Position.Y, n3.Z)), lerpSpeed2)
										fn19(position, n3)
										return
									end
									n3 = fn16(v6.Parent, position, v6.Position) + Vector3.new(0, tbl13.YOffset, 0)
									lerpSpeed = tbl13.LerpSpeed
									currentCamera.CFrame = currentCamera.CFrame:Lerp(CFrame.lookAt(currentCamera.CFrame.Position, n3), lerpSpeed)
									lerpSpeed2 = tbl13.LerpSpeed
									humanoidRootPart.CFrame = humanoidRootPart.CFrame:Lerp(CFrame.lookAt(humanoidRootPart.Position, Vector3.new(n3.X, humanoidRootPart.Position.Y, n3.Z)), lerpSpeed2)
									fn19(position, n3)
									return
								end
							end
						end
					end
				end
			end
			fn20()
		end)
	end
	local function fn22()
		if connection2 then
			connection2:Disconnect()
			connection2 = nil
		end
		fn20()
		tbl14 = {}
	end
	UserInputService.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton2 then
			return
		end
		flag20 = true
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton2 then
			return
		end
		flag20 = false
	end)
	local function fn23()
		if not flag21 then
			local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
			if playerGui then
				local tbl15 = {
					"gui-mob",
					"attack",
					"shoot",
					"fire",
					"basicattack",
					"skill",
					"ability",
					"power",
					"skill1",
					"ability1",
					"tembak",
				}
				local function fn24(arg)
					if arg then
						local str
						if arg:IsA("GuiButton") or arg:IsA("ImageButton") or arg:IsA("TextButton") then
							str = arg.Name:lower()
							for _, v6 in ipairs(tbl15) do
								if str ~= v6 then
									if str:find(v6, 1, true) then
										return true
									end
									continue
								end
								return true
							end
						end
					end
					return false
				end
				local function fn25(arg)
					if arg then
						local controls = arg:FindFirstChild("Controls")
						if controls then
							local flag22 = false
							for _, descendant in ipairs(controls:GetDescendants()) do
								if fn24(descendant) then
									descendant.InputBegan:Connect(function(input)
										if input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then
											return
										end
										flag20 = true
									end)
									descendant.InputEnded:Connect(function(input)
										if input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then
											return
										end
										flag20 = false
									end)
									flag22 = true
								end
							end
							return flag22
						end
					end
					return false
				end
				local survivorMob = playerGui:FindFirstChild("Survivor-mob")
				if fn25(survivorMob) then
					flag21 = true
					return
				end
				playerGui.ChildAdded:Connect(function(child)
					if not flag21 and child.Name == "Survivor-mob" then
						task.wait(0.5)
						if fn25(child) then
							flag21 = true
							return
						end
					end
				end)
				return
			end
		end
	end
	task.spawn(fn23)
	LocalPlayer.CharacterAdded:Connect(function()
		flag21 = false
		task.wait(2)
		task.spawn(fn23)
	end)
	v:AddToggle({
		Title = "Aim Flashlight",
		Content = "Laser + Lock camera ke killer",
		Default = false,
		Keybind = true,
		Callback = function(enabled)
			tbl13.Enabled = enabled
			if enabled then
				fn21()
				notif("Aim Flashlight: ON")
				return
			end
			fn22()
			notif("Aim Flashlight: OFF")
		end,
	})
	v:AddToggle({
		Title = "Hold Mode",
		Content = "PC: tahan M2 / Mobile: tahan tombol attack",
		Default = true,
		Callback = function(holdMode)
			tbl13.HoldMode = holdMode
			local holdMode2
			if holdMode then
				holdMode2 = "ON"
			else
				holdMode2 = "OFF"
			end
			notif("Hold Mode: " .. holdMode2)
		end,
	})
	v:AddToggle({
		Title = "Predict",
		Content = "Laser nempel ke killer walau dia lari",
		Default = false,
		Callback = function(predictEnabled)
			tbl13.PredictEnabled = predictEnabled
			if not predictEnabled then
				tbl14 = {}
			end
			local predict
			if predictEnabled then
				predict = "ON"
			else
				predict = "OFF"
			end
			notif("Predict: " .. predict)
		end,
	})
	v:AddSlider({
		Title = "Lock Distance",
		Min = 10,
		Max = 150,
		Default = 40,
		Rounding = 0,
		Callback = function(maxDistance)
			tbl13.MaxDistance = maxDistance
		end,
	})
	local function fn24(lerpSpeed)
		tbl13.LerpSpeed = lerpSpeed
	end
	v:AddSlider({
		Title = "Lock Speed",
		Content = "Kecepatan kamera ngunci ke killer (0.1 = lambat, 1.0 = instan)",
		Min = 0.1,
		Max = 1,
		Default = 0.3,
		Rounding = 2,
		Callback = fn24,
	})
	v:AddSlider({
		Title = "Predict Speed",
		Min = 100,
		Max = 1500,
		Default = 500,
		Rounding = 0,
		Callback = function(predictSpeed)
			tbl13.PredictSpeed = predictSpeed
		end,
	})
	local function fn25(predictMultiplier)
		tbl13.PredictMultiplier = predictMultiplier
	end
	v:AddSlider({
		Title = "Predict Multiplier",
		Min = 0.1,
		Max = 2.5,
		Default = 1,
		Rounding = 2,
		Callback = fn25,
	})
end
do
	local flag20 = false
	local flag21 = false
	local flag22 = false
	local flag23 = false
	local flag24 = true
	local flag25 = false
	local flag26 = false
	local connection2, part
	local targetMode = "Killer"
	local udim2 = UDim2.new(0.5, -120, 0, 110)
	local v, connection3
	local tbl13 = {}
	local tbl14 = { PredictionEfficiency = 0.85, LerpSmoothness = 0.6, EnableJitter = false, MaxJitterStuds = 0 }
	local tbl16 = { FlashTime = 0.3, Width = 0.06 }
	local n3 = 0
	local v6, v7
	local function fn13()
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		if remotes then
			remotes = remotes:FindFirstChild("Items")
			if remotes then
				remotes = remotes:FindFirstChild("Twist of Fate")
				if remotes then
					return (remotes:FindFirstChild("Fire"))
				end
			end
		end
		return remotes
	end
	local function fn14()
		local character = LocalPlayer.Character
		local gun
		if character then
			local twistOfFate = character:FindFirstChild("Twist of Fate", true)
			if twistOfFate then
				local rightArm = twistOfFate:FindFirstChild("Right Arm")
				if rightArm then
					gun = rightArm:FindFirstChild("gun")
					if not gun then
						gun = rightArm:FindFirstChild("EmperorGun")
						if not gun then
							return twistOfFate
						end
					end
					return gun
				end
				return twistOfFate
			end
			return nil
		end
		return gun
	end
	local function fn15(arg, arg2, arg3)
		local n4 = arg2 - arg
		local magnitude = n4.Magnitude
		if not (magnitude < 0.1) then
			local raycastParams = RaycastParams.new()
			raycastParams.FilterType = Enum.RaycastFilterType.Exclude
			local filterDescendantsInstances = {}
			local character = LocalPlayer.Character
			if character then
				table.insert(filterDescendantsInstances, character)
				if arg3 and arg3 ~= character then
					table.insert(filterDescendantsInstances, arg3)
				end
			elseif arg3 and arg3 ~= character then
				table.insert(filterDescendantsInstances, arg3)
			end
			if part then
				table.insert(filterDescendantsInstances, part)
			end
			raycastParams.FilterDescendantsInstances = filterDescendantsInstances
			return workspace:Raycast(arg, n4.Unit * magnitude, raycastParams) == nil
		end
		return true
	end
	local tbl17 = {}
	local n4 = 0
	local function fn16()
		if not (tick() - n4 < 0.5) then
			local tbl18 = {}
			local map = workspace:FindFirstChild("Map")
			if map then
				for _, descendant in pairs(map:GetDescendants()) do
					if descendant:IsA("Model") then
						local attributes = descendant:GetAttributes()
						if not descendant:GetAttribute("CorpseCreated0492") and next(attributes) == nil then
							continue
						end
						local humanoidRootPart = descendant:FindFirstChild("HumanoidRootPart")
						if humanoidRootPart then
							table.insert(tbl18, humanoidRootPart)
						end
					end
				end
			end
			tbl17 = tbl18
			n4 = tick()
		end
		return tbl17
	end
	local function fn17(arg)
		local humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")
		if humanoidRootPart then
			local position = humanoidRootPart.Position
			local v8 = tbl13[arg]
			if v8 then
				local time = v8.time
				local n5 = tick() - time
				if n5 > 0.001 and n5 < 0.1 then
					local v9 = v8.vel:Lerp((position - v8.pos) / n5, tbl14.LerpSmoothness)
					tbl13[arg] = { pos = position, vel = v9, time = tick() }
					return v9
				end
			end
			tbl13[arg] = { pos = position, vel = humanoidRootPart.Velocity, time = tick() }
			return humanoidRootPart.Velocity
		end
		return Vector3.zero
	end
	local function fn18(arg, arg2, arg3, arg4)
		local n5 = arg4 or 500
		local position = arg2.Position
		if not ((position - arg).Magnitude < 8) then
			local v8 = fn17(arg3)
			local n6 = position - arg
			local n7 = v8:Dot(v8) - n5 * n5
			local n8 = 2 * n6:Dot(v8)
			local v9 = n6:Dot(n6)
			local n9
			if not (math.abs(n7) < 0.01) then
				local n10 = n8 * n8 - 4 * n7 * v9
				if n10 >= 0 then
					local v10 = math.sqrt(n10)
					n9 = (-n8 - v10) / 2 * n7
					local n11 = (-n8 + v10) / 2 * n7
					if not (n9 > 0.001) then
						n9 = nil
						if n11 > 0.001 then
							n9 = n11
						end
					end
				end
			else
				if math.abs(n8) > 0.01 then
					n9 = -v9 / n8
				end
			end
			if n9 then
				position += v8 * tbl14.PredictionEfficiency * n9
				if tbl14.EnableJitter then
					local maxJitterStuds = tbl14.MaxJitterStuds
					return position + Vector3.new((math.random() - 0.5) * tbl14.MaxJitterStuds, (math.random() - 0.5) * tbl14.MaxJitterStuds / 2, (math.random() - 0.5) * maxJitterStuds)
				end
			end
		end
		return position
	end
	local function fn19()
		local v8 = fn14()
		local character = LocalPlayer.Character
		if v8 and character then
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			if humanoidRootPart then
				local position = humanoidRootPart.Position
				local n5
				if character:GetAttribute("IsCarried") then
					n5 = humanoidRootPart.Position + humanoidRootPart.CFrame.LookVector * 2
				else
					local function fn20()
						local position2
						if v8:IsA("BasePart") then
							position2 = v8.Position or v8:FindFirstChildOfClass("BasePart").Position
						else
							position2 = v8:FindFirstChildOfClass("BasePart").Position
							n5 = position2
							return
						end
						n5 = position2
					end
					pcall(fn20)
					n5 = n5 or Vector3.new(position.X, position.Y + 1.5, position.Z)
				end
				local function fn20(arg, arg2, arg3)
					local position2 = arg.Position
					if flag23 and not fn15(n5, position2, arg3) then
						return nil, nil, nil, nil
					end
					local v9 = fn14()
					local position3 = n5
					local function fn21()
						if v9 and v9:IsA("BasePart") then
							position3 = v9.Position
							return
						end
						if v9 then
							local basePart = v9:FindFirstChildOfClass("BasePart")
							if basePart then
								position3 = basePart.Position
								return
							end
						end
					end
					pcall(fn21)
					if not ((position2 - position3).Magnitude < 8) and flag21 then
						local v10 = fn18(position3, arg, arg3, 500)
						return (v10 - position3).Unit, v9, position3, v10
					end
					return (position2 - position3).Unit, v9, position3, position2
				end
				if targetMode == "Killer" then
					local huge = math.huge
					local v9, character2
					for _, player in ipairs(Players:GetPlayers()) do
						if player ~= LocalPlayer and player.Team and player.Team.Name == "Killer" and player.Character then
							local torso = player.Character:FindFirstChild("Torso")
							if torso then
								local magnitude = (position - torso.Position).Magnitude
								if magnitude < huge then
									character2 = player.Character
									huge = magnitude
									v9 = torso
								end
							end
						end
					end
					if v9 then
						local v10, v11, v12, v13 = fn20(v9, 470944639, character2)
						return v10, v11, v12, v13
					end
				elseif targetMode ~= "Survivors" then
					if targetMode == "Zombie" then
						local v9 = fn16()
						local currentCamera = workspace.CurrentCamera
						local lookVector = currentCamera.CFrame.LookVector
						local n7 = -math.huge
						local v10
						for _, v11 in ipairs(v9) do
							if v11 and v11.Parent then
								local v12 = lookVector:Dot((v11.Position - currentCamera.CFrame.Position).Unit)
								if v12 > 0.5 and n7 < v12 then
									n7 = v12
									v10 = v11
								end
							end
						end
						if v10 then
							local v11, v12, v13, v14 = fn20(v10, 470944639, v10.Parent)
							return v11, v12, v13, v14
						end
					end
				else
					local currentCamera = workspace.CurrentCamera
					local lookVector = currentCamera.CFrame.LookVector
					local n7 = -math.huge
					local v9, character2
					for _, player in ipairs(Players:GetPlayers()) do
						if player ~= LocalPlayer and player.Team and player.Team.Name == "Survivors" and player.Character then
							local torso = player.Character:FindFirstChild("Torso")
							if torso then
								local v10 = lookVector:Dot((torso.Position - currentCamera.CFrame.Position).Unit)
								if v10 > 0.5 and n7 < v10 then
									character2 = player.Character
									n7 = v10
									v9 = torso
								end
							end
						end
					end
					if v9 then
						local v10, v11, v12, v13 = fn20(v9, 470944639, character2)
						return v10, v11, v12, v13
					end
				end
			end
			return nil, nil, nil, nil
		end
		return nil, nil, nil, nil
	end
	local function fn20()
		if part and part.Parent then
			return part
		end
		part = Instance.new("Part")
		part.Name = "ToFLaser"
		part.Anchored = true
		part.CanCollide = false
		part.CanTouch = false
		part.CanQuery = false
		part.CastShadow = false
		part.Material = Enum.Material.Neon
		part.Color = Color3.new(1, 0.19607843458652496, 0.19607843458652496)
		part.Size = Vector3.new(tbl16.Width, tbl16.Width, 0.1)
		part.Transparency = 1
		part.Parent = workspace
		return part
	end
	local function fn21(arg, arg2, transparency)
		local v8 = fn20()
		local magnitude = (arg2 - arg).Magnitude
		if not (magnitude < 0.1) then
			v8.Size = Vector3.new(tbl16.Width, tbl16.Width, magnitude)
			v8.CFrame = CFrame.new((arg + arg2) / 2, arg2)
			v8.Transparency = transparency or 0
			return
		end
		v8.Transparency = 1
	end
	local function fn22()
		if part and n3 <= tick() then
			part.Transparency = 1
			return
		end
	end
	local function fn23()
		if part then
			part:Destroy()
			part = nil
		end
		n3 = 0
		v6 = nil
		v7 = nil
	end
	local function fn24()
		if flag20 and flag26 then
			local character = LocalPlayer.Character
			local v8, v9, v10, v11, v12, flashTime, unit
			if character then
				local v13
				if not flag22 or not IsDowned(character) then
					v8, v13, v9, v10 = fn19()
					v11 = v13
					if v8 and v11 and v10 and v9 then
						v12 = fn13()
						if v12 then
							pcall(function()
								if character then
									local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
									if humanoidRootPart and not character:GetAttribute("IsCarried") then
										humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.Position, Vector3.new(v10.X, humanoidRootPart.Position.Y, v10.Z))
										return
									end
								end
							end)
							if flag24 then
								v6 = v9
								v7 = v10
								flashTime = tbl16.FlashTime
								n3 = tick() + flashTime
								fn21(v9, v10, 0)
							end
							unit = (v10 - v9).Unit
							pcall(function()
								v12:FireServer(v11, unit)
							end)
							return
						end
					end
				end
			else
				v8, v11, v9, v10 = fn19()
				if v8 and v11 and v10 and v9 then
					v12 = fn13()
					if v12 then
						pcall(function()
							if character then
								local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
								if humanoidRootPart and not character:GetAttribute("IsCarried") then
									humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.Position, Vector3.new(v10.X, humanoidRootPart.Position.Y, v10.Z))
									return
								end
							end
						end)
						if flag24 then
							v6 = v9
							v7 = v10
							flashTime = tbl16.FlashTime
							n3 = tick() + flashTime
							fn21(v9, v10, 0)
						end
						unit = (v10 - v9).Unit
						pcall(function()
							v12:FireServer(v11, unit)
						end)
						return
					end
				end
			end
		end
	end
	local function fn25()
		if connection2 then
			return
		end
		fn20()
		connection2 = RunService.RenderStepped:Connect(function()
			local now
			if flag20 then
				if flag26 then
					local v8, v9, v10, v11 = fn19()
					if v8 and v9 then
						if v11 then
							local function fn26()
								local character = LocalPlayer.Character
								if character then
									local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
									if humanoidRootPart and not character:GetAttribute("IsCarried") then
										humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.Position, Vector3.new(v11.X, humanoidRootPart.Position.Y, v11.Z))
										return
									end
								end
							end
							pcall(fn26)
							if flag24 and v10 then
								v6 = v10
								v7 = v11
								fn21(v10, v11, 0)
								return
							end
						else
							now = tick()
							if flag24 then
								if part then
									if v6 and v7 then
										if not (now < n3) then
											if part then
												part.Transparency = 1
											end
											return
										end
										fn21(v6, v7, 1 - (n3 - now) / tbl16.FlashTime)
										return
									end
									part.Transparency = 1
								end
								return
							elseif not part then
								return
							end
							part.Transparency = 1
							return
						end
						return
					end
				end
				now = tick()
				if flag24 then
					if not part then
						return
					end
					if v6 and v7 then
						if not (now < n3) then
							if part then
								part.Transparency = 1
							end
							return
						end
						fn21(v6, v7, 1 - (n3 - now) / tbl16.FlashTime)
						return
					end
				elseif not part then
					return
				end
				part.Transparency = 1
				return
			end
			now = tick()
			if flag24 then
				if not part then
					return
				end
				if v6 and v7 then
					if now < n3 then
						fn21(v6, v7, 1 - (n3 - now) / tbl16.FlashTime)
						return
					end
					if not part then
						return
					end
				end
			elseif not part then
				return
			end
			part.Transparency = 1
		end)
	end
	local function fn26()
		if connection2 then
			connection2:Disconnect()
			connection2 = nil
		end
		fn23()
	end
	local tbl18 = {
		{
			internal = "Killer",
			display = "Killer (K)",
			activeColor = Color3.new(0.70588237047195435, 0.17647059261798859, 0.17647059261798859),
			activeTxt = Color3.new(1, 0.70588237047195435, 0.70588237047195435),
		},
		{
			internal = "Survivors",
			display = "Survivors (J)",
			activeColor = Color3.new(0.098039217293262482, 0.31372550129890442, 0.58823531866073608),
			activeTxt = Color3.new(0.62745100259780884, 0.82352942228317261, 1),
		},
		{
			internal = "Zombie",
			display = "Zombie (L)",
			activeColor = Color3.new(0.47058823704719543, 0.31372550129890442, 0.039215687662363052),
			activeTxt = Color3.new(1, 0.82352942228317261, 0.39215686917304993),
		},
	}
	local function fn27()
		if v and v.Parent then
			return
		end
		local toFTargetSelector = CoreGui:FindFirstChild("ToFTargetSelector")
		if toFTargetSelector then
			toFTargetSelector:Destroy()
		end
		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "ToFTargetSelector"
		screenGui.ResetOnSpawn = false
		screenGui.IgnoreGuiInset = true
		screenGui.Parent = CoreGui
		local frame = Instance.new("Frame")
		frame.Name = "Main"
		frame.Size = UDim2.new(0, 240, 0, 58)
		frame.Position = udim2
		frame.BackgroundColor3 = Color3.new(0.086274512112140656, 0.086274512112140656, 0.086274512112140656)
		frame.BorderSizePixel = 0
		frame.Active = true
		frame.Parent = screenGui
		Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
		local uiStroke = Instance.new("UIStroke", frame)
		uiStroke.Color = Color3.new(0.21568627655506134, 0.21568627655506134, 0.21568627655506134)
		uiStroke.Thickness = 0.8
		local frame2 = Instance.new("Frame")
		frame2.Size = UDim2.new(1, 0, 0, 22)
		frame2.BackgroundColor3 = Color3.new(0.11764705926179886, 0.11764705926179886, 0.11764705926179886)
		frame2.BorderSizePixel = 0
		frame2.Parent = frame
		Instance.new("UICorner", frame2).CornerRadius = UDim.new(0, 10)
		local frame3 = Instance.new("Frame")
		frame3.Size = UDim2.new(1, 0, 0, 10)
		frame3.Position = UDim2.new(0, 0, 1, -10)
		frame3.BackgroundColor3 = Color3.new(0.11764705926179886, 0.11764705926179886, 0.11764705926179886)
		frame3.BorderSizePixel = 0
		frame3.Parent = frame2
		local frame4 = Instance.new("Frame")
		frame4.Size = UDim2.new(1, 0, 0, 1)
		frame4.Position = UDim2.new(0, 0, 1, -1)
		frame4.BackgroundColor3 = Color3.new(0.19607843458652496, 0.19607843458652496, 0.19607843458652496)
		frame4.BorderSizePixel = 0
		frame4.Parent = frame2
		local frame5 = Instance.new("Frame")
		frame5.Size = UDim2.new(1, -30, 1, 0)
		frame5.BackgroundTransparency = 1
		frame5.Parent = frame2
		local textButton = Instance.new("TextButton")
		textButton.Size = UDim2.new(0, 24, 1, 0)
		textButton.Position = UDim2.new(1, -26, 0, 0)
		textButton.BackgroundTransparency = 1
		textButton.Text = "−"
		textButton.TextColor3 = Color3.new(0.47058823704719543, 0.47058823704719543, 0.47058823704719543)
		textButton.Font = Enum.Font.GothamBold
		textButton.TextSize = 14
		textButton.Parent = frame2
		local textLabel = Instance.new("TextLabel")
		textLabel.Size = UDim2.new(1, -30, 1, 0)
		textLabel.Position = UDim2.new(0, 0, 0, 0)
		textLabel.BackgroundTransparency = 1
		textLabel.Text = "TARGET MODE TWIST OF FATE"
		textLabel.TextColor3 = Color3.new(0.47058823704719543, 0.47058823704719543, 0.47058823704719543)
		textLabel.Font = Enum.Font.GothamBold
		textLabel.TextSize = 9
		textLabel.TextXAlignment = Enum.TextXAlignment.Center
		textLabel.Parent = frame2
		local frame6 = Instance.new("Frame")
		frame6.Size = UDim2.new(1, -16, 0, 26)
		frame6.Position = UDim2.new(0, 8, 0, 26)
		frame6.BackgroundTransparency = 1
		frame6.Parent = frame
		local uiListLayout = Instance.new("UIListLayout", frame6)
		uiListLayout.FillDirection = Enum.FillDirection.Horizontal
		uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		uiListLayout.Padding = UDim.new(0, 5)
		local tbl19 = {}
		local flag27 = false
		local function fn28()
			for _, v8 in ipairs(tbl18) do
				local v9 = tbl19[v8.internal]
				if v9 then
					if v8.internal ~= targetMode then
						v9.BackgroundColor3 = Color3.new(0.14901961386203766, 0.14901961386203766, 0.14901961386203766)
						v9.TextColor3 = Color3.new(0.50980395078659058, 0.50980395078659058, 0.50980395078659058)
					else
						v9.BackgroundColor3 = v8.activeColor
						v9.TextColor3 = v8.activeTxt
					end
				end
			end
		end
		local function fn29()
			flag27 = not flag27
			if flag27 then
				textButton.Text = "+"
				frame6.Visible = false
				frame.Size = UDim2.new(0, 240, 0, 22)
				return
			end
			textButton.Text = "−"
			frame6.Visible = true
			frame.Size = UDim2.new(0, 240, 0, 58)
		end
		textButton.MouseButton1Click:Connect(fn29)
		for i, v8 in ipairs(tbl18) do
			local textButton2 = Instance.new("TextButton")
			textButton2.Size = UDim2.new(0, 70, 1, 0)
			textButton2.BorderSizePixel = 0
			textButton2.Font = Enum.Font.GothamBold
			textButton2.TextSize = 11
			textButton2.Text = v8.display
			textButton2.LayoutOrder = i
			textButton2.Parent = frame6
			Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 6)
			textButton2.MouseButton1Click:Connect(function()
				targetMode = v8.internal
				fn28()
			end)
			local inputEnded = textButton2.InputEnded
			local connect = inputEnded.Connect
			local function fn30(arg)
				if arg.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				targetMode = v8.internal
				fn28()
			end
			connect(inputEnded, fn30)
			tbl19[v8.internal] = textButton2
		end
		fn28()
		local flag28, position, position2
		frame5.InputBegan:Connect(function(input)
			if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			position = input.Position
			position2 = frame.Position
			flag28 = true
		end)
		local inputEnded = frame5.InputEnded
		local connect = inputEnded.Connect
		local function fn30(arg)
			if arg.UserInputType ~= Enum.UserInputType.MouseButton1 and arg.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			flag28 = false
		end
		connect(inputEnded, fn30)
		local inputChanged = UserInputService.InputChanged
		local connect2 = inputChanged.Connect
		local function fn31(arg)
			if flag28 then
				if arg.UserInputType ~= Enum.UserInputType.MouseMovement and arg.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				local n8 = arg.Position - position
				local udim22 = UDim2.new(position2.X.Scale, position2.X.Offset + n8.X, position2.Y.Scale, position2.Y.Offset + n8.Y)
				frame.Position = udim22
				udim2 = udim22
			end
		end
		connect2(inputChanged, fn31)
		if connection3 then
			connection3:Disconnect()
		end
		local function fn32(input, gameProcessed)
			local flowJoin5 = false
			if flag20 then
				if gameProcessed or input.UserInputType ~= Enum.UserInputType.Keyboard then
					flowJoin5 = true
				else
					local flowJoin4 = false
					local str = "Killer"
					if input.KeyCode ~= Enum.KeyCode.K then
						str = "Survivors"
						if input.KeyCode ~= Enum.KeyCode.J then
							str = nil
							if input.KeyCode ~= Enum.KeyCode.L then
								if str then
									flowJoin4 = true
								else
									flowJoin5 = true
								end
							else
								str = "Zombie"
								flowJoin4 = true
							end
						else
							flowJoin4 = true
						end
					else
						flowJoin4 = true
					end
					if flowJoin4 then
						if str ~= targetMode then
							targetMode = str
							local v12, activeColor, activeTxt
							for k, v13 in pairs(tbl19) do
								if v13 and v13.Parent then
									local flag29 = k == targetMode
									for _, v14 in ipairs(tbl18) do
										v12 = v14
										if v14.internal == k then
											if flag29 then
												activeColor = v12.activeColor
												if not activeColor then
													activeColor = Color3.new(0.14901961386203766, 0.14901961386203766, 0.14901961386203766)
												end
											else
												activeColor = Color3.new(0.14901961386203766, 0.14901961386203766, 0.14901961386203766)
											end
											v13.BackgroundColor3 = activeColor
											if flag29 then
												activeTxt = v12.activeTxt
												if not activeTxt then
													activeTxt = Color3.new(0.50980395078659058, 0.50980395078659058, 0.50980395078659058)
												end
											else
												activeTxt = Color3.new(0.50980395078659058, 0.50980395078659058, 0.50980395078659058)
											end
											v13.TextColor3 = activeTxt
											break
										end
									end
								end
							end
							notif("Target Mode: " .. targetMode)
							return
						end
						flowJoin5 = true
					end
				end
			else
				flowJoin5 = true
			end
			if flowJoin5 then
				return
			end
		end
		connection3 = UserInputService.InputBegan:Connect(fn32)
		v = screenGui
	end
	local function fn28()
		if connection3 then
			connection3:Disconnect()
			connection3 = nil
		end
		if v then
			v:Destroy()
			v = nil
		end
	end
	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if not gameProcessed and flag20 then
			if input.UserInputType ~= Enum.UserInputType.MouseButton2 then
				if input.UserInputType == Enum.UserInputType.MouseButton1 and flag20 then
					fn24()
					return
				end
			elseif flag20 then
				flag26 = true
				return
			end
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if flag20 and input.UserInputType == Enum.UserInputType.MouseButton2 and flag20 then
			flag26 = false
			fn22()
			return
		end
	end)
	fn9 = function()
		local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		if playerGui then
			local survivorMob = playerGui:FindFirstChild("Survivor-mob")
			if not survivorMob then
				playerGui.ChildAdded:Connect(function(child)
					if child.Name ~= "Survivor-mob" then
						return
					end
					task.wait(0.2)
					fn9()
				end)
				return
			end
			local controls = survivorMob:FindFirstChild("Controls")
			if not controls then
				survivorMob.ChildAdded:Connect(function(child)
					if child.Name ~= "Controls" then
						return
					end
					task.wait(0.2)
					fn9()
				end)
				return
			end
			local guiMob = controls:FindFirstChild("Gui-mob")
			if guiMob then
				guiMob.InputBegan:Connect(function(input)
					if input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType == Enum.UserInputType.MouseButton1 and flag20 or input.UserInputType == Enum.UserInputType.Touch and flag20 then
						flag26 = true
						return
					end
				end)
				guiMob.InputEnded:Connect(function(input)
					if input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType == Enum.UserInputType.MouseButton1 and flag20 or input.UserInputType == Enum.UserInputType.Touch and flag20 then
						fn24()
						flag26 = false
						fn22()
						return
					end
				end)
				return
			end
		end
	end
	task.wait(0.5)
	fn9()
	LocalPlayer.CharacterAdded:Connect(function()
		fn23()
		tbl13 = {}
		tbl17 = {}
		n4 = 0
		flag26 = false
		task.wait(1)
		fn9()
		if flag20 then
			fn26()
			fn25()
			fn27()
		end
	end)
	PlayerGui.ChildRemoved:Connect(function(child)
		if flag20 then
			task.wait(0.5)
			if flag20 and child.Name == "ToFTargetSelector" then
				fn27()
				return
			end
		end
	end)
	if not getgenv().W424_ToFBlockHooked then
		getgenv().W424_ToFBlockHooked = true
		task.spawn(function()
			local v8
			while true do
				local v9 = fn13()
				if v9 and v9 ~= v8 then
					genv.__W424Hooks.on(v9, "FireServer", function(arg, ...)
						if flag25 and not checkcaller() then
							return nil
						end
						return genv.__W424Hooks.fire(arg, ...)
					end)
					v8 = v9
				end
				task.wait(3)
			end
		end)
	end
	local v8 = tbl.Aimbot:AddSection("Silent Aim Features")
	v8:AddToggle({
		Title = "Silent Aim (Hold Aim)",
		Content = "Tahan RMB untuk kunci target, tap LMB untuk tembak",
		Default = false,
		Keybind = true,
		Callback = function(arg)
			flag20 = arg
			if arg then
				fn27()
				fn25()
				notif("Silent Aim (Hold) : ON")
				return
			end
			flag26 = false
			fn22()
			if not flag20 then
				fn28()
				fn26()
			end
			notif("Silent Aim (Hold) : OFF")
		end,
	})
	v8:AddToggle({
		Title = "Block Aim Knocked",
		Content = "Gak bisa aim saat knocked / hooked",
		Default = false,
		Callback = function(arg)
			flag22 = arg
			local blockKnocked
			if arg then
				blockKnocked = "ON"
			else
				blockKnocked = "OFF"
			end
			notif("Block Knocked: " .. blockKnocked)
		end,
	})
	v8:AddToggle({
		Title = "Predict Aim",
		Content = "Prediksi gerakan target (lebih akurat untuk target bergerak)",
		Default = false,
		Callback = function(arg)
			flag21 = arg
			local predictAim
			if arg then
				predictAim = "ON"
			else
				predictAim = "OFF"
			end
			notif("Predict Aim: " .. predictAim)
		end,
	})
	v8:AddToggle({
		Title = "Wallcheck",
		Content = "Skip target yang ketutup tembok",
		Default = false,
		Callback = function(arg)
			flag23 = arg
			local wallcheck
			if arg then
				wallcheck = "ON"
			else
				wallcheck = "OFF"
			end
			notif("Wallcheck: " .. wallcheck)
		end,
	})
	v8:AddToggle({
		Title = "Laser Effect",
		Content = "Garis laser ke target saat aim",
		Default = true,
		Callback = function(arg)
			flag24 = arg
			if not arg then
				fn23()
			end
			local laserEffect
			if arg then
				laserEffect = "ON"
			else
				laserEffect = "OFF"
			end
			notif("Laser Effect: " .. laserEffect)
		end,
	})
	v8:AddToggle({
		Title = "Block Fire (No Bullet)",
		Content = "Blokir peluru keluar (untuk test / anti-detection)",
		Default = false,
		Callback = function(arg)
			flag25 = arg
			local blockFire
			if arg then
				blockFire = "ON"
			else
				blockFire = "OFF"
			end
			notif("Block Fire: " .. blockFire)
		end,
	})
end
BoosterSection = tbl.Settings:AddSection("Booster FPS")
do
	local Lighting_ = game:GetService("Lighting")
	local smoothPlastic = Enum.Material.SmoothPlastic
	local smoothNoOutlines = Enum.SurfaceType.SmoothNoOutlines
	local performance = Enum.RenderFidelity.Performance
	local tbl13 = { "TopSurface", "BottomSurface", "LeftSurface", "RightSurface", "FrontSurface", "BackSurface" }
	local tbl14 = {
		enabled = false,
		session = 0,
		connection = nil,
		saved = setmetatable({}, { __mode = "k" }),
		hiddenSA = {},
	}
	local function fn13(arg)
		local parent = arg.Parent
		if parent then
			while parent ~= workspace do
				if parent:IsA("Model") then
					if parent:FindFirstChildOfClass("Humanoid") then
						return true
					end
					if Players:GetPlayerFromCharacter(parent) then
						return true
					end
				end
				parent = parent.Parent
				if parent then
					continue
				end
				break
			end
		end
		return false
	end
	local function fn14(arg)
		if arg:IsA("BasePart") then
			if not arg:IsA("Terrain") then
				local tbl15 = tbl14.saved[arg]
				if tbl15 then
					if arg.Material ~= smoothPlastic then
						arg.Material = smoothPlastic
					end
					if arg.MaterialVariant ~= "" then
						arg.MaterialVariant = ""
					end
					if arg.CastShadow then
						arg.CastShadow = false
					end
					if arg.Reflectance ~= 0 then
						arg.Reflectance = 0
					end
					for i = 1, 6 do
						if arg[tbl13[i]] ~= smoothNoOutlines then
							arg[tbl13[i]] = smoothNoOutlines
						end
					end
					if tbl15.RenderFidelity and arg.RenderFidelity ~= performance then
						arg.RenderFidelity = performance
						return
					end
				elseif not fn13(arg) then
					tbl15 = {
						Material = arg.Material,
						CastShadow = arg.CastShadow,
						Reflectance = arg.Reflectance,
						MaterialVariant = arg.MaterialVariant,
					}
					for i = 1, 6 do
						tbl15[tbl13[i]] = arg[tbl13[i]]
					end
					if arg:IsA("MeshPart") then
						tbl15.RenderFidelity = arg.RenderFidelity
					end
					tbl14.saved[arg] = tbl15
					if arg.Material ~= smoothPlastic then
						arg.Material = smoothPlastic
					end
					if arg.MaterialVariant ~= "" then
						arg.MaterialVariant = ""
					end
					if arg.CastShadow then
						arg.CastShadow = false
					end
					if arg.Reflectance ~= 0 then
						arg.Reflectance = 0
					end
					for i = 1, 6 do
						if arg[tbl13[i]] ~= smoothNoOutlines then
							arg[tbl13[i]] = smoothNoOutlines
						end
					end
					if tbl15.RenderFidelity and arg.RenderFidelity ~= performance then
						arg.RenderFidelity = performance
						return
					end
				end
			end
		elseif arg:IsA("Decal") or arg:IsA("Texture") then
			if tbl14.saved[arg] then
				if arg.Transparency ~= 1 then
					arg.Transparency = 1
					return
				end
			elseif not fn13(arg) then
				tbl14.saved[arg] = { Transparency = arg.Transparency }
				if arg.Transparency ~= 1 then
					arg.Transparency = 1
					return
				end
			end
		elseif arg:IsA("SurfaceAppearance") and not tbl14.hiddenSA[arg] and not fn13(arg) then
			local parent = arg.Parent
			if parent then
				tbl14.hiddenSA[arg] = parent
				arg.Parent = nil
				return
			end
		end
	end
	local function fn15(arg, arg2)
		if arg:IsA("BasePart") then
			arg.Material = arg2.Material
			arg.MaterialVariant = arg2.MaterialVariant
			arg.CastShadow = arg2.CastShadow
			arg.Reflectance = arg2.Reflectance
			for i = 1, 6 do
				arg[tbl13[i]] = arg2[tbl13[i]]
			end
			if arg2.RenderFidelity then
				arg.RenderFidelity = arg2.RenderFidelity
			end
			return
		end
		arg.Transparency = arg2.Transparency
	end
	local function fn16()
		local n3 = 0
		for k, v in pairs(tbl14.saved) do
			if tbl14.enabled then
				return
			end
			pcall(fn15, k, v)
			tbl14.saved[k] = nil
			n3 += 1
			if n3 % 200 == 0 then
				task.wait()
			end
		end
		for k, v in pairs(tbl14.hiddenSA) do
			if not tbl14.enabled then
				if v and v.Parent then
					pcall(function()
						k.Parent = v
					end)
				end
				tbl14.hiddenSA[k] = nil
				continue
			end
			break
		end
	end
	local function fn17()
		tbl14.session = tbl14.session + 1
		local session = tbl14.session
		tbl14.enabled = true
		if tbl14.connection then
			tbl14.connection:Disconnect()
		end
		tbl14.connection = workspace.DescendantAdded:Connect(function(descendant)
			task.delay(0.15, function()
				if tbl14.enabled and descendant.Parent then
					pcall(fn14, descendant)
					return
				end
			end)
		end)
		task.spawn(function()
			while tbl14.enabled do
				if tbl14.session == session then
					local descendants = workspace:GetDescendants()
					for i = 1, #descendants do
						if tbl14.enabled then
							if tbl14.session ~= session then
								return
							end
							pcall(fn14, descendants[i])
							if i % 150 == 0 then
								task.wait()
							end
							continue
						end
						return
					end
					for i = 1, 30 do
						if tbl14.enabled then
							if tbl14.session ~= session then
								return
							end
							task.wait(1)
							continue
						end
						return
					end
					continue
				end
				break
			end
		end)
	end
	local function fn18()
		tbl14.enabled = false
		tbl14.session = tbl14.session + 1
		if tbl14.connection then
			tbl14.connection:Disconnect()
			tbl14.connection = nil
		end
		task.spawn(fn16)
	end
	BoosterSection:AddToggle({
		Title = "Reduce Map (Potato Mode)",
		Default = false,
		Callback = function(arg)
			if arg then
				fn17()
				return
			end
			fn18()
		end,
	})
	BoosterSection:AddToggle({
		Title = "Low Graphics Mode",
		Content = "Activate this before match",
		Default = false,
		Callback = function(arg)
			LocalPlayer:SetAttribute("lowGraphics", arg)
		end,
	})
	local function fn19(arg)
		Lighting_.GlobalShadows = not arg
	end
	BoosterSection:AddToggle({ Title = "Remove Dynamic Shadow", Default = false, Callback = fn19 })
	BoosterSection:AddToggle({
		Title = "Max FPS",
		Default = true,
		Callback = function(arg)
			if arg then
				setfpscap(9999)
			end
		end,
	})
	local tbl15 = {
		Ambient = Lighting_.Ambient,
		OutdoorAmbient = Lighting_.OutdoorAmbient,
		Brightness = Lighting_.Brightness,
		ClockTime = Lighting_.ClockTime,
		FogStart = Lighting_.FogStart,
		FogEnd = Lighting_.FogEnd,
	}
	local density
	if Lighting_:FindFirstChildOfClass("Atmosphere") then
		density = Lighting_:FindFirstChildOfClass("Atmosphere").Density or 0.3
	else
		density = 0.3
	end
	tbl15.AtmosphereDensity = density
	local connection2, connection3
	local function fn20()
		Lighting_.Ambient = Color3.new(1, 1, 1)
		Lighting_.OutdoorAmbient = Color3.new(1, 1, 1)
		Lighting_.Brightness = 3
		Lighting_.ClockTime = 14
	end
	local function fn21()
		Lighting_.FogStart = 999999
		Lighting_.FogEnd = 999999
		local atmosphere = Lighting_:FindFirstChildOfClass("Atmosphere")
		if atmosphere then
			atmosphere.Density = 0
		end
	end
	BoosterSection:AddToggle({
		Title = "Full Bright",
		Default = false,
		Callback = function(arg)
			if connection2 then
				connection2:Disconnect()
				connection2 = nil
				if arg then
					fn20()
					connection2 = Lighting_.Changed:Connect(function(arg2)
						if arg2 ~= "Ambient" and arg2 ~= "OutdoorAmbient" and arg2 ~= "Brightness" and arg2 ~= "ClockTime" then
							return
						end
						fn20()
					end)
					return
				end
			elseif arg then
				fn20()
				connection2 = Lighting_.Changed:Connect(function(arg2)
					if arg2 ~= "Ambient" and arg2 ~= "OutdoorAmbient" and arg2 ~= "Brightness" and arg2 ~= "ClockTime" then
						return
					end
					fn20()
				end)
				return
			end
			Lighting_.Ambient = tbl15.Ambient
			Lighting_.OutdoorAmbient = tbl15.OutdoorAmbient
			Lighting_.Brightness = tbl15.Brightness
			Lighting_.ClockTime = tbl15.ClockTime
		end,
	})
	BoosterSection:AddToggle({
		Title = "No Fog",
		Default = false,
		Callback = function(arg)
			local atmosphere, atmosphere2
			if connection3 then
				connection3:Disconnect()
				connection3 = nil
				if arg then
					fn21()
					connection3 = Lighting_.Changed:Connect(function(arg2)
						if arg2 ~= "FogStart" and arg2 ~= "FogEnd" then
							return
						end
						fn21()
					end)
					atmosphere = Lighting_:FindFirstChildOfClass("Atmosphere")
					if atmosphere then
						atmosphere.Density = 0
						atmosphere:GetPropertyChangedSignal("Density"):Connect(function()
							if connection3 then
								atmosphere.Density = 0
							end
						end)
					end
				else
					Lighting_.FogStart = tbl15.FogStart
					Lighting_.FogEnd = tbl15.FogEnd
					atmosphere2 = Lighting_:FindFirstChildOfClass("Atmosphere")
					if atmosphere2 then
						atmosphere2.Density = tbl15.AtmosphereDensity
						return
					end
				end
			elseif arg then
				fn21()
				connection3 = Lighting_.Changed:Connect(function(arg2)
					if arg2 ~= "FogStart" and arg2 ~= "FogEnd" then
						return
					end
					fn21()
				end)
				atmosphere = Lighting_:FindFirstChildOfClass("Atmosphere")
				if atmosphere then
					atmosphere.Density = 0
					atmosphere:GetPropertyChangedSignal("Density"):Connect(function()
						if connection3 then
							atmosphere.Density = 0
						end
					end)
				end
			else
				Lighting_.FogStart = tbl15.FogStart
				Lighting_.FogEnd = tbl15.FogEnd
				atmosphere2 = Lighting_:FindFirstChildOfClass("Atmosphere")
				if atmosphere2 then
					atmosphere2.Density = tbl15.AtmosphereDensity
					return
				end
			end
		end,
	})
	Lighting_.ChildAdded:Connect(function(child)
		if child:IsA("Atmosphere") and connection3 then
			task.wait()
			child.Density = 0
			child:GetPropertyChangedSignal("Density"):Connect(function()
				if connection3 then
					child.Density = 0
				end
			end)
			return
		end
	end)
end
PlayerUtilitySection = tbl.Settings:AddSection("Player Utility")
local connection2, thread
local flag20 = false
if _G.HiddenNameConnections then
	for _, hiddenNameConnection in pairs(_G.HiddenNameConnections) do
		if hiddenNameConnection then
			hiddenNameConnection:Disconnect()
		end
	end
end
_G.HiddenNameConnections = {}
do
	local flag21 = false
	local walkSpeed = 20
	local connection3, connection4, connection5, walkSpeed2
	local function fn13(arg)
		if connection3 then
			connection3:Disconnect()
			connection3 = nil
		end
		if connection4 then
			connection4:Disconnect()
			connection4 = nil
		end
		if flag21 and arg then
			local humanoid = arg:FindFirstChildOfClass("Humanoid") or arg:WaitForChild("Humanoid", 10)
			if humanoid then
				if not walkSpeed2 and humanoid.WalkSpeed ~= walkSpeed and humanoid.WalkSpeed > 0 then
					walkSpeed2 = humanoid.WalkSpeed
				end
				task.wait(0.5)
				if flag21 then
					connection3 = humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
						if flag21 then
							local character = LocalPlayer.Character
							if character and not character:GetAttribute("IsCarried") and not character:GetAttribute("IsHooked") and not character:GetAttribute("IsStunned") and not character:GetAttribute("Immobile") and not character:GetAttribute("MovementLocked") and not character:GetAttribute("Crouching") and not character:GetAttribute("Knocked") and not character:GetAttribute("isHealing") and humanoid.WalkSpeed ~= 0 and humanoid.WalkSpeed ~= walkSpeed then
								pcall(function()
									humanoid.WalkSpeed = walkSpeed
								end)
								return
							end
						end
					end)
					connection4 = RunService.Stepped:Connect(function()
						if flag21 and LocalPlayer.Character then
							local character = LocalPlayer.Character
							if not character:GetAttribute("Crouching") and not character:GetAttribute("Knocked") and not character:GetAttribute("isHealing") and not character:GetAttribute("IsCarried") then
								if character:GetAttribute("Sprinting") ~= true then
									character:SetAttribute("Sprinting", true)
								end
								if character:GetAttribute("IsRunning") ~= true then
									character:SetAttribute("IsRunning", true)
								end
								if humanoid and humanoid.WalkSpeed ~= walkSpeed and humanoid.WalkSpeed > 0 then
									pcall(function()
										humanoid.WalkSpeed = walkSpeed
									end)
									return
								end
							end
						end
					end)
					pcall(function()
						humanoid.WalkSpeed = walkSpeed
					end)
					return
				end
			end
		end
	end
	PlayerUtilitySection:AddSlider({
		Title = "Speed Value",
		Default = 20,
		Min = 16,
		Max = 50,
		Callback = function(walkSpeed3)
			walkSpeed = walkSpeed3
			if flag21 and LocalPlayer.Character then
				local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
				if humanoid then
					pcall(function()
						humanoid.WalkSpeed = walkSpeed3
					end)
				end
			end
		end,
	})
	PlayerUtilitySection:AddToggle({
		Title = "Enable Run Speed",
		Default = false,
		Callback = function(arg)
			flag21 = arg
			if connection3 then
				connection3:Disconnect()
				connection3 = nil
			end
			if connection4 then
				connection4:Disconnect()
				connection4 = nil
				if arg then
					fn13(LocalPlayer.Character)
					connection5 = LocalPlayer.CharacterAdded:Connect(function(character)
						if flag21 then
							fn13(character)
						end
					end)
					return
				end
			elseif arg then
				fn13(LocalPlayer.Character)
				connection5 = LocalPlayer.CharacterAdded:Connect(function(character)
					if flag21 then
						fn13(character)
					end
				end)
				return
			end
			if connection5 then
				connection5:Disconnect()
				connection5 = nil
			end
			local character = LocalPlayer.Character
			if character then
				character:SetAttribute("Sprinting", false)
				character:SetAttribute("IsRunning", false)
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				if humanoid then
					pcall(function()
						humanoid.WalkSpeed = walkSpeed2 or 10
					end)
				end
			end
			walkSpeed2 = nil
		end,
	})
end
PlayerUtilitySection:AddToggle({
	Title = "Anti Staff",
	Content = "Automatically kick if any staff/dev join",
	Default = true,
	Callback = function(antiStaffVD)
		_G.AntiStaffVD = antiStaffVD
		local tbl13 = { [3] = "contributors", [254] = "rick", [255] = "dev" }
		Action = function(arg, arg2)
			Players.LocalPlayer:Kick("\n[ANTI-STAFF DETECTION]\n\nStaff: " .. arg .. "\nRole: " .. arg2 .. "\n\nAkun diamankan karena ada staff masuk!")
		end
		CheckForStaff = function(arg)
			if _G.AntiStaffVD and arg ~= Players.LocalPlayer then
				local ok, result = pcall(function()
					return arg:GetRankInGroup(8818124)
				end)
				if ok and tbl13[result] then
					Action(arg.Name, tbl13[result])
					return
				end
			end
		end
		if _G.StaffConnectionVD then
			_G.StaffConnectionVD:Disconnect()
			_G.StaffConnectionVD = nil
			if antiStaffVD then
				for _, player in ipairs(Players:GetPlayers()) do
					task.spawn(CheckForStaff, player)
				end
				_G.StaffConnectionVD = Players.PlayerAdded:Connect(function(player)
					task.wait(1)
					CheckForStaff(player)
				end)
				return
			end
		elseif antiStaffVD then
			for _, player in ipairs(Players:GetPlayers()) do
				task.spawn(CheckForStaff, player)
			end
			_G.StaffConnectionVD = Players.PlayerAdded:Connect(function(player)
				task.wait(1)
				CheckForStaff(player)
			end)
			return
		end
	end,
})
do
	local flag21 = false
	PlayerUtilitySection:AddToggle({
		Title = "Skip Endscreen",
		Content = "Mobile disarankan mengaktifkan ini untuk menghindari crash after match",
		Default = false,
		Callback = function(arg)
			flag21 = arg
		end,
	})
	local function fn13(arg)
		if arg then
			local v
			if arg:IsA("GuiButton") then
				v = arg
			else
				local guiButton = arg:FindFirstChildWhichIsA("GuiButton", true)
				if not guiButton then
					return
				end
				v = guiButton
			end
			if type(firesignal) ~= "function" then
				pcall(function()
					local VirtualInputManager_ = game:GetService("VirtualInputManager")
					local guiInset = game:GetService("GuiService"):GetGuiInset()
					local absolutePosition = v.AbsolutePosition
					local absoluteSize = v.AbsoluteSize
					local n3 = absolutePosition.X + absoluteSize.X / 2 + guiInset.X
					local n4 = absolutePosition.Y + absoluteSize.Y / 2 + guiInset.Y
					VirtualInputManager_:SendMouseButtonEvent(n3, n4, 0, true, game, 0)
					task.wait(0.04)
					VirtualInputManager_:SendMouseButtonEvent(n3, n4, 0, false, game, 0)
				end)
				return
			end
			pcall(function()
				firesignal(v.MouseButton1Click)
			end)
			pcall(function()
				firesignal(v.Activated)
			end)
		end
	end
	task.spawn(function()
		while true do
			if flag21 then
				pcall(function()
					local map = workspace:FindFirstChild("Map")
					if map then
						local endscreen = map:FindFirstChild("endscreen", true)
						if endscreen then
							for _, descendant in ipairs(endscreen:GetDescendants()) do
								if descendant:IsA("LocalScript") then
									descendant.Disabled = true
								end
							end
							endscreen:Destroy()
						end
					end
					local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
					local results, frame, close
					if playerGui then
						results = playerGui:FindFirstChild("Results")
						if results then
							frame = results:FindFirstChild("Frame")
							if frame then
								close = frame:FindFirstChild("Close")
								if close then
									if results:IsA("LayerCollector") then
										if results.Enabled and frame.Visible and close.Visible then
											fn13(close)
											return
										end
									elseif frame.Visible and close.Visible then
										fn13(close)
										return
									end
								end
							end
						end
					else
						playerGui = PlayerGui
						if playerGui then
							results = playerGui:FindFirstChild("Results")
							if results then
								frame = results:FindFirstChild("Frame")
								if frame then
									close = frame:FindFirstChild("Close")
									if close then
										if results:IsA("LayerCollector") then
											if results.Enabled and frame.Visible and close.Visible then
												fn13(close)
												return
											end
										elseif frame.Visible and close.Visible then
											fn13(close)
											return
										end
									end
								end
							end
						end
					end
				end)
			end
			task.wait(0.5)
		end
	end)
end
PlayerUtilitySection:AddToggle({
	Title = "Ping & FPS Counter",
	Default = false,
	Callback = function(showPingFPS)
		_G.ShowPingFPS = showPingFPS
		local CoreGui_2 = game:GetService("CoreGui")
		local RunService_2 = game:GetService("RunService")
		local Stats = game:GetService("Stats")
		game:GetService("UserInputService")
		local screenGui, frame, textLabel, uiCorner, uiPadding, uiStroke, flag21, position, position2, inputBegan, v, connect, fn13, inputChanged, v6, connect2, fn14, inputEnded, v7, connect3, fn15, n6, now, n7, connection3, renderStepped, fn16
		if CoreGui_2:FindFirstChild("SimpleStatsUI") then
			CoreGui_2.SimpleStatsUI:Destroy()
			if showPingFPS then
				screenGui = Instance.new("ScreenGui")
				frame = Instance.new("Frame")
				textLabel = Instance.new("TextLabel")
				screenGui.Name = "SimpleStatsUI"
				screenGui.Parent = CoreGui_2
				screenGui.ResetOnSpawn = false
				frame.Name = "Container"
				frame.Parent = screenGui
				frame.AnchorPoint = Vector2.new(0.5, 0)
				frame.Position = UDim2.new(0.5, 0, 0.014999999664723873, 0)
				frame.Size = UDim2.new(0, 120, 0, 26)
				frame.BackgroundColor3 = Color3.new(0.078431375324726105, 0.078431375324726105, 0.078431375324726105)
				frame.BackgroundTransparency = 0.15
				frame.BorderSizePixel = 0
				frame.Active = true
				uiCorner = Instance.new("UICorner")
				uiCorner.CornerRadius = UDim.new(0, 6)
				uiCorner.Parent = frame
				uiPadding = Instance.new("UIPadding")
				uiPadding.PaddingLeft = UDim.new(0, 10)
				uiPadding.PaddingRight = UDim.new(0, 10)
				uiPadding.Parent = frame
				textLabel.Name = "StatLabel"
				textLabel.Parent = frame
				textLabel.Size = UDim2.new(1, 0, 1, 0)
				textLabel.BackgroundTransparency = 1
				textLabel.Font = Enum.Font.GothamBold
				textLabel.TextSize = 11
				textLabel.RichText = true
				textLabel.TextYAlignment = Enum.TextYAlignment.Center
				textLabel.TextXAlignment = Enum.TextXAlignment.Center
				uiStroke = Instance.new("UIStroke")
				uiStroke.Thickness = 1
				uiStroke.Color = Color3.new(0, 0, 0)
				uiStroke.Transparency = 0.5
				uiStroke.Parent = textLabel
				textLabel.Text = "<font color='#7DFF7D'>-- FPS</font> <font color='#555555'>|</font> <font color='#7DFF7D'>-- ms</font>"
				flag21 = false
				position = nil
				position2 = nil
				inputBegan = frame.InputBegan
				v = inputBegan
				connect = inputBegan.Connect
				fn13 = function(arg)
					if arg.UserInputType ~= Enum.UserInputType.MouseButton1 and arg.UserInputType ~= Enum.UserInputType.Touch then
						return
					end
					flag21 = true
					position = arg.Position
					position2 = frame.Position
				end
				connect(v, fn13)
				inputChanged = frame.InputChanged
				v6 = inputChanged
				connect2 = inputChanged.Connect
				fn14 = function(arg)
					if flag21 then
						if arg.UserInputType ~= Enum.UserInputType.MouseMovement and arg.UserInputType ~= Enum.UserInputType.Touch then
							return
						end
						local n9 = arg.Position - position
						frame.Position = UDim2.new(position2.X.Scale, position2.X.Offset + n9.X, position2.Y.Scale, position2.Y.Offset + n9.Y)
					end
				end
				connect2(v6, fn14)
				inputEnded = frame.InputEnded
				v7 = inputEnded
				connect3 = inputEnded.Connect
				fn15 = function(arg)
					if arg.UserInputType ~= Enum.UserInputType.MouseButton1 and arg.UserInputType ~= Enum.UserInputType.Touch then
						return
					end
					flag21 = false
				end
				connect3(v7, fn15)
				n6 = 0
				now = os.clock()
				n7 = 60
				renderStepped = RunService_2.RenderStepped
				fn16 = function()
					if _G.ShowPingFPS then
						n6 += 1
						local now2 = os.clock()
						if now2 - now >= 1 then
							n7 = math.floor(n6 / (now2 - now))
							n6 = 0
							now = now2
							return
						end
					else
						if connection3 then
							connection3:Disconnect()
						end
						if screenGui then
							screenGui:Destroy()
							return
						end
					end
				end
				connection3 = renderStepped:Connect(fn16)
				task.spawn(function()
					while _G.ShowPingFPS do
						if frame and textLabel then
							local n9 = 0
							pcall(function()
								if Stats:FindFirstChild("Network") then
									local serverStatsItem = Stats.Network:FindFirstChild("ServerStatsItem")
									if serverStatsItem then
										local dataPing = serverStatsItem:FindFirstChild("Data Ping")
										if dataPing then
											n9 = math.floor(dataPing:GetValue())
											return
										end
									end
								end
							end)
							if n9 <= 0 then
								pcall(function()
									n9 = math.floor(Stats.Network:GetPing())
								end)
							end
							local function fn17(arg, arg2)
								if arg2 then
									if not (arg < 100) then
										if not (arg < 200) then
											return 32321647, "#FF4B4B"
										end
										return 32321647, "#FFD93D"
									end
								elseif not (arg >= 50) then
									if not (arg >= 30) then
										return 32321647, "#FF4B4B"
									end
									return 32321647, "#FFD93D"
								end
								return 32321647, "#7DFF7D"
							end
							textLabel.Text = string.format("<font color='%s'>%d FPS</font> <font color='#555555'>|</font> <font color='%s'>%d ms</font>", (select(2, fn17(n7, false, 490945483))), n7, (select(2, fn17(n9, true, 490945483))), n9)
							task.wait(0.5)
							continue
						end
						break
					end
				end)
				return
			end
		elseif showPingFPS then
			screenGui = Instance.new("ScreenGui")
			frame = Instance.new("Frame")
			textLabel = Instance.new("TextLabel")
			screenGui.Name = "SimpleStatsUI"
			screenGui.Parent = CoreGui_2
			screenGui.ResetOnSpawn = false
			frame.Name = "Container"
			frame.Parent = screenGui
			frame.AnchorPoint = Vector2.new(0.5, 0)
			frame.Position = UDim2.new(0.5, 0, 0.014999999664723873, 0)
			frame.Size = UDim2.new(0, 120, 0, 26)
			frame.BackgroundColor3 = Color3.new(0.078431375324726105, 0.078431375324726105, 0.078431375324726105)
			frame.BackgroundTransparency = 0.15
			frame.BorderSizePixel = 0
			frame.Active = true
			uiCorner = Instance.new("UICorner")
			uiCorner.CornerRadius = UDim.new(0, 6)
			uiCorner.Parent = frame
			uiPadding = Instance.new("UIPadding")
			uiPadding.PaddingLeft = UDim.new(0, 10)
			uiPadding.PaddingRight = UDim.new(0, 10)
			uiPadding.Parent = frame
			textLabel.Name = "StatLabel"
			textLabel.Parent = frame
			textLabel.Size = UDim2.new(1, 0, 1, 0)
			textLabel.BackgroundTransparency = 1
			textLabel.Font = Enum.Font.GothamBold
			textLabel.TextSize = 11
			textLabel.RichText = true
			textLabel.TextYAlignment = Enum.TextYAlignment.Center
			textLabel.TextXAlignment = Enum.TextXAlignment.Center
			uiStroke = Instance.new("UIStroke")
			uiStroke.Thickness = 1
			uiStroke.Color = Color3.new(0, 0, 0)
			uiStroke.Transparency = 0.5
			uiStroke.Parent = textLabel
			textLabel.Text = "<font color='#7DFF7D'>-- FPS</font> <font color='#555555'>|</font> <font color='#7DFF7D'>-- ms</font>"
			flag21 = false
			position = nil
			position2 = nil
			inputBegan = frame.InputBegan
			v = inputBegan
			connect = inputBegan.Connect
			fn13 = function(arg)
				if arg.UserInputType ~= Enum.UserInputType.MouseButton1 and arg.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				flag21 = true
				position = arg.Position
				position2 = frame.Position
			end
			connect(v, fn13)
			inputChanged = frame.InputChanged
			v6 = inputChanged
			connect2 = inputChanged.Connect
			fn14 = function(arg)
				if flag21 then
					if arg.UserInputType ~= Enum.UserInputType.MouseMovement and arg.UserInputType ~= Enum.UserInputType.Touch then
						return
					end
					local n9 = arg.Position - position
					frame.Position = UDim2.new(position2.X.Scale, position2.X.Offset + n9.X, position2.Y.Scale, position2.Y.Offset + n9.Y)
				end
			end
			connect2(v6, fn14)
			inputEnded = frame.InputEnded
			v7 = inputEnded
			connect3 = inputEnded.Connect
			fn15 = function(arg)
				if arg.UserInputType ~= Enum.UserInputType.MouseButton1 and arg.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				flag21 = false
			end
			connect3(v7, fn15)
			n6 = 0
			now = os.clock()
			n7 = 60
			renderStepped = RunService_2.RenderStepped
			fn16 = function()
				if _G.ShowPingFPS then
					n6 += 1
					local now2 = os.clock()
					if now2 - now >= 1 then
						n7 = math.floor(n6 / (now2 - now))
						n6 = 0
						now = now2
						return
					end
				else
					if connection3 then
						connection3:Disconnect()
					end
					if screenGui then
						screenGui:Destroy()
						return
					end
				end
			end
			connection3 = renderStepped:Connect(fn16)
			task.spawn(function()
				while _G.ShowPingFPS do
					if frame and textLabel then
						local n9 = 0
						pcall(function()
							if Stats:FindFirstChild("Network") then
								local serverStatsItem = Stats.Network:FindFirstChild("ServerStatsItem")
								if serverStatsItem then
									local dataPing = serverStatsItem:FindFirstChild("Data Ping")
									if dataPing then
										n9 = math.floor(dataPing:GetValue())
										return
									end
								end
							end
						end)
						if n9 <= 0 then
							pcall(function()
								n9 = math.floor(Stats.Network:GetPing())
							end)
						end
						local function fn17(arg, arg2)
							if arg2 then
								if not (arg < 100) then
									if not (arg < 200) then
										return 32321647, "#FF4B4B"
									end
									return 32321647, "#FFD93D"
								end
							elseif not (arg >= 50) then
								if not (arg >= 30) then
									return 32321647, "#FF4B4B"
								end
								return 32321647, "#FFD93D"
							end
							return 32321647, "#7DFF7D"
						end
						textLabel.Text = string.format("<font color='%s'>%d FPS</font> <font color='#555555'>|</font> <font color='%s'>%d ms</font>", (select(2, fn17(n7, false, 490945483))), n7, (select(2, fn17(n9, true, 490945483))), n9)
						task.wait(0.5)
						continue
					end
					break
				end
			end)
			return
		end
	end,
})
do
	local tbl13 = { Names = {}, Fonts = {} }
	if not _G.HiddenNameConnections then
		_G.HiddenNameConnections = {}
	end
	local function fn13(arg)
		if arg ~= "" then
			local str = arg:gsub("^@", "")
			for _, player in ipairs(Players:GetPlayers()) do
				if str ~= player.Name and str ~= player.DisplayName then
					continue
				end
				return true
			end
		end
		return false
	end
	local function fn14(arg)
		local parent = arg.Parent
		local flag21 = parent ~= nil
		if flag21 then
			flag21 = parent.Name:match("^Survivor%d$") ~= nil
			if flag21 then
				flag21 = parent.Parent ~= nil
				if flag21 then
					flag21 = parent.Parent.Name == "Frame"
					if flag21 then
						return arg == parent:FindFirstChildOfClass("TextLabel")
					end
				end
			end
		end
		return flag21
	end
	local function fn15(arg)
		if arg and arg.Parent and _G.HiddenNameEnabled then
			local fullName = arg:GetFullName()
			local text = arg.Text
			if text then
				if not fn13(text) then
					if fullName:find("Spectator.Info.Your.Username", 1, true) then
						if not (#text > 0) then
							if fullName:find("Spectator.Info.Leaderboard", 1, true) then
								if fullName:find("Username", 1, true) then
									if not (#text > 0) then
										if fullName:find("CommandPanel", 1, true) then
											if fullName:find("PlayerOption_", 1, true) then
												if arg.Name ~= "TextLabel" then
													if fn14(arg) and #text > 0 then
														return true
													end
												else
													if #text > 0 then
														return true
													end
													if fn14(arg) and #text > 0 then
														return true
													end
												end
											elseif fn14(arg) and #text > 0 then
												return true
											end
										elseif fn14(arg) and #text > 0 then
											return true
										end
										return false
									end
									return true
								elseif fullName:find("CommandPanel", 1, true) then
									if fullName:find("PlayerOption_", 1, true) then
										if arg.Name ~= "TextLabel" then
											if fn14(arg) and #text > 0 then
												return true
											end
										else
											if #text > 0 then
												return true
											end
											if fn14(arg) and #text > 0 then
												return true
											end
										end
									elseif fn14(arg) and #text > 0 then
										return true
									end
								elseif fn14(arg) and #text > 0 then
									return true
								end
							elseif fullName:find("CommandPanel", 1, true) then
								if fullName:find("PlayerOption_", 1, true) then
									if arg.Name ~= "TextLabel" then
										if fn14(arg) and #text > 0 then
											return true
										end
									else
										if #text > 0 then
											return true
										end
										if fn14(arg) and #text > 0 then
											return true
										end
									end
								elseif fn14(arg) and #text > 0 then
									return true
								end
							elseif fn14(arg) and #text > 0 then
								return true
							end
							return false
						end
						return true
					elseif fullName:find("Spectator.Info.Leaderboard", 1, true) then
						if fullName:find("Username", 1, true) then
							if #text > 0 then
								return true
							end
							if fullName:find("CommandPanel", 1, true) then
								if fullName:find("PlayerOption_", 1, true) then
									if arg.Name ~= "TextLabel" then
										if fn14(arg) and #text > 0 then
											return true
										end
									else
										if #text > 0 then
											return true
										end
										if fn14(arg) and #text > 0 then
											return true
										end
									end
								elseif fn14(arg) and #text > 0 then
									return true
								end
							elseif fn14(arg) and #text > 0 then
								return true
							end
						elseif fullName:find("CommandPanel", 1, true) then
							if fullName:find("PlayerOption_", 1, true) then
								if arg.Name ~= "TextLabel" then
									if fn14(arg) and #text > 0 then
										return true
									end
								else
									if #text > 0 then
										return true
									end
									if fn14(arg) and #text > 0 then
										return true
									end
								end
							elseif fn14(arg) and #text > 0 then
								return true
							end
						elseif fn14(arg) and #text > 0 then
							return true
						end
					elseif fullName:find("CommandPanel", 1, true) then
						if fullName:find("PlayerOption_", 1, true) then
							if arg.Name ~= "TextLabel" then
								if fn14(arg) and #text > 0 then
									return true
								end
							else
								if #text > 0 then
									return true
								end
								if fn14(arg) and #text > 0 then
									return true
								end
							end
						elseif fn14(arg) and #text > 0 then
							return true
						end
					elseif fn14(arg) and #text > 0 then
						return true
					end
					return false
				end
				return true
			elseif fn13("") then
				return true
			end
		end
		return false
	end
	local function fn16()
		local flowJoin8 = false
		local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		if not playerGui then
			playerGui = LocalPlayer.PlayerGui
			if not playerGui then
				flowJoin8 = true
			end
		end
		if playerGui then
			local selectedKiller = LocalPlayer:GetAttribute("SelectedKiller")
			local survivor = playerGui:FindFirstChild("Survivor")
			local frame
			if not survivor then
				survivor = playerGui:FindFirstChild("Survivor-mob")
				if not survivor then
					frame = survivor
				end
			end
			if survivor then
				frame = survivor:FindFirstChild("Frame")
			end
			local flowJoin4 = false
			local flowJoin5 = false
			local flowJoin6 = false
			local flowJoin7 = false
			local flowJoin11 = false
			local v
			if selectedKiller then
				v = playerGui:FindFirstChild(selectedKiller)
				if v then
					if v then
						flowJoin5 = true
					else
						flowJoin4 = true
					end
				else
					v = playerGui:FindFirstChild(selectedKiller .. "-mob")
					if v then
						flowJoin5 = true
					else
						flowJoin4 = true
					end
				end
			else
				if v then
					flowJoin5 = true
				else
					flowJoin4 = true
				end
			end
			local frame2
			if flowJoin4 then
				frame2 = v
				if frame then
					flowJoin6 = true
				else
					flowJoin7 = true
				end
			end
			if flowJoin5 then
				frame2 = v:FindFirstChild("Frame")
				if frame then
					flowJoin6 = true
				else
					flowJoin7 = true
				end
			end
			if flowJoin6 then
				if survivor and survivor.Enabled then
					flowJoin11 = true
				else
					flowJoin7 = true
				end
			end
			if flowJoin7 then
				if frame2 then
					if v and v.Enabled then
						frame = frame2
					else
						if not frame then
							frame = frame2
						end
					end
					flowJoin11 = true
				elseif frame then
					flowJoin11 = true
				else
					flowJoin8 = true
				end
			end
			if flowJoin11 then
				local tbl14 = {}
				for i = 1, 5 do
					local v6 = frame:FindFirstChild("Survivor" .. i)
					if v6 then
						table.insert(tbl14, v6)
					end
				end
				return tbl14
			end
		end
		if flowJoin8 then
			return nil
		end
	end
	local obj2 = setmetatable({}, { __mode = "k" })
	local function fn17(arg)
		pcall(function()
			if not tbl13.Fonts[arg] then
				tbl13.Fonts[arg] = arg.FontFace
			end
			local v = tbl13.Fonts[arg]
			arg.FontFace = Font.new(v.Family, Enum.FontWeight.Bold, v.Style)
		end)
	end
	local function fn18(arg)
		if arg and arg.Parent and _G.HiddenNameEnabled then
			if not obj2[arg] then
				obj2[arg] = true
				table.insert(_G.HiddenNameConnections, arg:GetPropertyChangedSignal("Text"):Connect(function()
					if _G.HiddenNameEnabled and arg and arg.Parent and arg.Text ~= "W424HUB #1" and fn15(arg) then
						if arg.Text ~= "" then
							tbl13.Names[arg] = arg.Text
						end
						arg.Text = "W424HUB #1"
						fn17(arg)
						return
					end
				end))
			end
			if arg.Text ~= "W424HUB #1" and fn15(arg) then
				if not tbl13.Names[arg] then
					tbl13.Names[arg] = arg.Text
				end
				arg.Text = "W424HUB #1"
				fn17(arg)
				return
			end
		end
	end
	local function fn19()
		for k, name in pairs(tbl13.Names) do
			if k and k.Parent then
				pcall(function()
					k.Text = name
				end)
			end
		end
		for k, font in pairs(tbl13.Fonts) do
			if k and k.Parent then
				pcall(function()
					k.FontFace = font
				end)
			end
		end
		tbl13.Names = {}
		tbl13.Fonts = {}
		obj2 = setmetatable({}, { __mode = "k" })
	end
	local function fn20()
		if _G.HiddenNameEnabled then
			local v = fn16()
			if v then
				for _, v6 in ipairs(v) do
					local textLabel = v6:FindFirstChildOfClass("TextLabel")
					if textLabel then
						fn18(textLabel)
					end
				end
			end
			task.spawn(function()
				local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
				if playerGui then
					for _, descendant in ipairs(playerGui:GetDescendants()) do
						if descendant:IsA("TextLabel") then
							fn18(descendant)
						end
					end
				else
					playerGui = LocalPlayer.PlayerGui
					if playerGui then
						for _, descendant in ipairs(playerGui:GetDescendants()) do
							if descendant:IsA("TextLabel") then
								fn18(descendant)
							end
						end
					end
				end
			end)
			return
		end
		fn19()
	end
	local function fn21()
		local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer.PlayerGui
		if not playerGui then
			return
		end
		local selectedKiller = LocalPlayer:GetAttribute("SelectedKiller")
		table.insert(_G.HiddenNameConnections, playerGui.DescendantAdded:Connect(function(descendant)
			if _G.HiddenNameEnabled and descendant:IsA("TextLabel") then
				task.wait(0.05)
				fn18(descendant)
				return
			end
		end))
		local function fn22(arg)
			if arg then
				local v = playerGui:FindFirstChild(arg)
				if v then
					local function fn23()
						if v.Enabled and _G.HiddenNameEnabled then
							task.wait(0.2)
							fn20()
							return
						end
					end
					table.insert(_G.HiddenNameConnections, v:GetPropertyChangedSignal("Enabled"):Connect(fn23))
					return 239680461
				end
			end
			return 239680461
		end
		fn22("Survivor", 456120964)
		fn22("Survivor-mob", 456120964)
		fn22("Spectator", 456120964)
		if selectedKiller then
			fn22(selectedKiller, 456120964)
			fn22(selectedKiller .. "-mob", 456120964)
		end
		table.insert(_G.HiddenNameConnections, playerGui.ChildAdded:Connect(function(child)
			if _G.HiddenNameEnabled then
				if child.Name ~= "Survivor" and child.Name ~= "Spectator" and child.Name ~= "Survivor-mob" then
					if selectedKiller then
						if child.Name ~= selectedKiller and child.Name ~= selectedKiller .. "-mob" then
							return
						end
						task.wait(0.2)
						fn20()
						table.insert(_G.HiddenNameConnections, child:GetPropertyChangedSignal("Enabled"):Connect(function()
							if child.Enabled and _G.HiddenNameEnabled then
								task.wait(0.1)
								fn20()
								return
							end
						end))
					end
					return
				end
				task.wait(0.2)
				fn20()
				table.insert(_G.HiddenNameConnections, child:GetPropertyChangedSignal("Enabled"):Connect(function()
					if child.Enabled and _G.HiddenNameEnabled then
						task.wait(0.1)
						fn20()
						return
					end
				end))
			end
		end))
	end
	PlayerUtilitySection:AddToggle({
		Title = "Protect Name",
		Default = false,
		Callback = function(hiddenNameEnabled)
			_G.HiddenNameEnabled = hiddenNameEnabled
			for _, hiddenNameConnection in ipairs(_G.HiddenNameConnections) do
				pcall(function()
					hiddenNameConnection:Disconnect()
				end)
			end
			_G.HiddenNameConnections = {}
			if hiddenNameEnabled then
				fn20()
				fn21()
				notif("Protect Name: ON")
			else
				fn19()
				notif("Protect Name: OFF")
			end
			if espEnabled then
				startEspLoop()
			end
		end,
	})
end
do
	local tbl13 = { Icons = {}, ZIndex = {} }
	if not _G.HideIconConnections then
		_G.HideIconConnections = {}
	end
	if not _G.HideIconEnabled then
		_G.HideIconEnabled = false
	end
	local thread2
	local tbl14 = {
		HookedImage = "rbxassetid://140200640611209",
		InjuredImage = "rbxassetid://75721369733830",
		DownedImage = "rbxassetid://126382049109724",
		HookedDefault = "rbxassetid://100024173159031",
		InjuredDefault = "rbxassetid://131175707797520",
		DownedDefault = "rbxassetid://99457691981625",
	}
	local obj2 = setmetatable({}, { __mode = "k" })
	local function fn13(arg, arg2)
		if arg and arg:IsA("ImageLabel") then
			arg2[#arg2 + 1] = arg:GetPropertyChangedSignal("ImageTransparency"):Connect(function()
				if _G.HideIconEnabled and arg.Parent and arg.ImageTransparency ~= 1 then
					arg.ImageTransparency = 1
					return
				end
			end)
			if _G.HideIconEnabled and arg.ImageTransparency ~= 1 then
				arg.ImageTransparency = 1
				return
			end
		end
	end
	local function fn14(arg)
		if not obj2[arg] then
			local tbl15 = {}
			obj2[arg] = tbl15
			for _, v in ipairs({
				{ "hooked", tbl14.HookedImage },
				{ "injured", tbl14.InjuredImage },
				{ "downed", tbl14.DownedImage },
			}) do
				local v6 = v[2]
				local v7 = arg:FindFirstChild(v[1])
				if v7 and v7:IsA("ImageLabel") then
					local n4 = #tbl15 + 1
					local function fn15()
						if _G.HideIconEnabled and v7.Parent and v7.Image ~= v6 then
							v7.Image = v6
							return
						end
					end
					tbl15[n4] = v7:GetPropertyChangedSignal("Image"):Connect(fn15)
					if _G.HideIconEnabled and v7.Image ~= v6 then
						v7.Image = v6
					end
				end
			end
			local injured = arg:FindFirstChild("injured")
			if injured and injured:IsA("ImageLabel") then
				local n4 = #tbl15 + 1
				local function fn15()
					if _G.HideIconEnabled and injured.Parent and injured.ImageTransparency ~= 0 then
						injured.ImageTransparency = 0
						return
					end
				end
				tbl15[n4] = injured:GetPropertyChangedSignal("ImageTransparency"):Connect(fn15)
				local n6 = #tbl15 + 1
				local function fn16(child)
					if child.Name ~= "blendA" and child.Name ~= "blendB" then
						return
					end
					fn13(child, tbl15)
				end
				tbl15[n6] = injured.ChildAdded:Connect(fn16)
				for _, child in ipairs(injured:GetChildren()) do
					if child.Name ~= "blendA" and child.Name ~= "blendB" then
						continue
					end
					fn13(child, tbl15)
				end
				if _G.HideIconEnabled and injured.ImageTransparency ~= 0 then
					injured.ImageTransparency = 0
				end
				return
			end
		end
	end
	local function fn15(arg)
		local v = obj2[arg]
		if v then
			for _, v6 in ipairs(v) do
				pcall(function()
					v6:Disconnect()
				end)
			end
			obj2[arg] = nil
			pcall(function()
				local hooked = arg:FindFirstChild("hooked")
				if hooked and hooked:IsA("ImageLabel") and hooked.Image == tbl14.HookedImage then
					hooked.Image = tbl14.HookedDefault
				end
				local injured = arg:FindFirstChild("injured")
				if injured and injured:IsA("ImageLabel") then
					if injured.Image == tbl14.InjuredImage then
						injured.Image = tbl14.InjuredDefault
					end
					if injured.ImageTransparency == 0 then
						injured.ImageTransparency = 1
					end
					for _, child in ipairs(injured:GetChildren()) do
						if child.Name ~= "blendA" and child.Name ~= "blendB" then
							continue
						end
						child.ImageTransparency = 1
					end
				end
				local downed = arg:FindFirstChild("downed")
				if downed and downed:IsA("ImageLabel") and downed.Image == tbl14.DownedImage then
					downed.Image = tbl14.DownedDefault
				end
			end)
		end
	end
	local function fn16()
		local tbl15 = {}
		for k in pairs(obj2) do
			tbl15[#tbl15 + 1] = k
		end
		for _, v in ipairs(tbl15) do
			pcall(fn15, v)
		end
	end
	local function fn17(arg, arg2)
		for _, v in ipairs({ "hooked", "injured", "downed" }) do
			local v6 = arg:FindFirstChild(v)
			if v6 and v6:IsA("ImageLabel") then
				if tbl13.ZIndex[v6] == nil then
					tbl13.ZIndex[v6] = v6.ZIndex
				end
				if v6.ZIndex <= arg2 then
					v6.ZIndex = arg2 + 1
				end
			end
		end
	end
	local function fn18()
		local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer.PlayerGui
		local function fn19(arg)
			if arg then
				local tbl15 = {}
				for i = 1, 5 do
					local v = arg:FindFirstChild("Survivor" .. i, true)
					if v then
						if not v:IsA("Frame") and not v:IsA("ImageButton") and not v:IsA("TextButton") then
							continue
						end
						if not table.find(tbl15, v) then
							table.insert(tbl15, v)
						end
					end
				end
				return 13227152, tbl15
			end
			return 13227152, {}
		end
		local _, v = fn19(playerGui, 260424537)
		if #v == 0 then
			local survivor = playerGui:FindFirstChild("Survivor")
			local frame, v6
			if survivor then
				frame = survivor:FindFirstChild("Frame")
				if frame then
					for i = 1, 5 do
						v6 = frame:FindFirstChild("Survivor" .. i)
						if v6 then
							table.insert(v, v6)
						end
					end
				end
			else
				survivor = playerGui:FindFirstChild("Survivor-mob")
				if survivor then
					frame = survivor:FindFirstChild("Frame")
					if frame then
						for i = 1, 5 do
							v6 = frame:FindFirstChild("Survivor" .. i)
							if v6 then
								table.insert(v, v6)
							end
						end
					end
				else
					survivor = playerGui:FindFirstChild("Survivor-con")
					if survivor then
						frame = survivor:FindFirstChild("Frame")
						if frame then
							for i = 1, 5 do
								v6 = frame:FindFirstChild("Survivor" .. i)
								if v6 then
									table.insert(v, v6)
								end
							end
						end
					end
				end
			end
		end
		if not (#v > 0) then
			return nil
		end
		return v
	end
	local function fn19()
		for _, hideIconConnection in pairs(_G.HideIconConnections) do
			if hideIconConnection then
				local function fn20()
					hideIconConnection:Disconnect()
				end
				pcall(fn20)
			end
		end
		_G.HideIconConnections = {}
		if thread2 then
			pcall(task.cancel, thread2)
			thread2 = nil
		end
		pcall(fn16)
		for k, v in pairs(tbl13.ZIndex) do
			if k and k.Parent then
				local function fn20()
					k.ZIndex = v
				end
				pcall(fn20)
			end
		end
		tbl13.ZIndex = {}
		for k, icon in pairs(tbl13.Icons) do
			if k and k.Parent then
				if k:IsA("ImageLabel") then
					k.Image = icon
				elseif k:IsA("ViewportFrame") then
					k.Visible = icon
					local parent = k.Parent
					if parent then
						local mengHubCustomIcon = parent:FindFirstChild("MengHub_CustomIcon")
						if mengHubCustomIcon then
							mengHubCustomIcon:Destroy()
						end
					end
				end
			end
		end
		tbl13.Icons = {}
	end
	local function fn20()
		fn19()
		local function fn21()
			local v = fn18()
			if v then
				for _, v6 in ipairs(v) do
					if v6 and v6.Parent then
						fn14(v6)
						local viewportFrame = v6:FindFirstChildOfClass("ViewportFrame")
						local viewportFrame2
						if viewportFrame then
							viewportFrame2 = viewportFrame
						else
							viewportFrame2 = v6:FindFirstChild("ViewportFrame", true)
							if not viewportFrame2 then
								continue
							end
						end
						if v6.Visible then
							if tbl13.Icons[viewportFrame2] == nil then
								tbl13.Icons[viewportFrame2] = viewportFrame2.Visible
							end
							viewportFrame2.Visible = false
							local parent = viewportFrame2.Parent
							local mengHubCustomIcon = parent:FindFirstChild("MengHub_CustomIcon")
							if not mengHubCustomIcon then
								mengHubCustomIcon = Instance.new("ImageLabel")
								mengHubCustomIcon.Name = "MengHub_CustomIcon"
								mengHubCustomIcon.Size = viewportFrame2.Size
								mengHubCustomIcon.Position = viewportFrame2.Position
								mengHubCustomIcon.AnchorPoint = viewportFrame2.AnchorPoint
								mengHubCustomIcon.BackgroundTransparency = 1
								mengHubCustomIcon.ScaleType = Enum.ScaleType.Fit
								mengHubCustomIcon.ZIndex = viewportFrame2.ZIndex + 1
								mengHubCustomIcon.Parent = parent
							end
							mengHubCustomIcon.Image = "rbxassetid://94485523806329"
							mengHubCustomIcon.Visible = true
							fn17(parent, mengHubCustomIcon.ZIndex)
							local function fn22()
								local connection3 = viewportFrame2:GetPropertyChangedSignal("Visible"):Connect(function()
									if _G.HideIconEnabled and viewportFrame2.Visible then
										viewportFrame2.Visible = false
										return
									end
								end)
								table.insert(_G.HideIconConnections, connection3)
							end
							pcall(fn22)
						end
					end
				end
			end
		end
		fn21()
		thread2 = task.spawn(function()
			while _G.HideIconEnabled do
				task.wait(0.3)
				if _G.HideIconEnabled then
					fn21()
				end
			end
		end)
	end
	PlayerUtilitySection:AddToggle({
		Title = "Hide Player Icon",
		Default = false,
		Callback = function(hideIconEnabled)
			_G.HideIconEnabled = hideIconEnabled
			if hideIconEnabled then
				fn20()
				return
			end
			fn19()
		end,
	})
	LocalPlayer.CharacterAdded:Connect(function()
		task.wait(0.5)
		if _G.HideIconEnabled then
			fn19()
			task.wait(0.2)
			fn20()
		end
	end)
	if not _G.ProtectCleanupAdded then
		_G.ProtectCleanupAdded = true
		game:GetService("Players").LocalPlayer:GetPropertyChangedSignal("Parent"):Connect(function()
			if LocalPlayer.Parent then
				return
			end
			fn19()
		end)
	end
end
PlayerUtilitySection:AddToggle({
	Title = "Camera Follow Body Movement",
	Default = false,
	Callback = function(arg)
		flag20 = arg
		if arg then
			if thread then
				task.cancel(thread)
			end
			local character = LocalPlayer.Character
			if character then
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				if humanoid then
					humanoid.AutoRotate = false
				end
			end
			thread = task.spawn(function()
				while flag20 do
					local character2 = LocalPlayer.Character
					if character2 then
						local humanoidRootPart = character2:FindFirstChild("HumanoidRootPart")
						local humanoid = character2:FindFirstChildOfClass("Humanoid")
						if humanoidRootPart and humanoid then
							local lookVector = Camera.CFrame.LookVector
							local v = math.atan2(-lookVector.X, -lookVector.Z)
							humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.Position) * CFrame.Angles(0, v, 0)
						end
					end
					task.wait()
				end
			end)
			return
		end
		if thread then
			task.cancel(thread)
			thread = nil
		end
		local character = LocalPlayer.Character
		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoid then
				humanoid.AutoRotate = true
				return
			end
		end
	end,
})
PlayerUtilitySection:AddToggle({
	Title = "Max Zoom 1000",
	Content = "Increase max camera distance (engine limit: 400)",
	Default = false,
	Callback = function(arg)
		if connection2 then
			connection2:Disconnect()
			connection2 = nil
			if arg then
				pcall(function()
					LocalPlayer.CameraMaxZoomDistance = 400
					LocalPlayer.CameraMinZoomDistance = 0.5
				end)
				connection2 = LocalPlayer.CharacterAdded:Connect(function()
					task.wait(0.3)
					pcall(function()
						LocalPlayer.CameraMaxZoomDistance = 400
						LocalPlayer.CameraMinZoomDistance = 0.5
					end)
				end)
				return
			end
		elseif arg then
			pcall(function()
				LocalPlayer.CameraMaxZoomDistance = 400
				LocalPlayer.CameraMinZoomDistance = 0.5
			end)
			connection2 = LocalPlayer.CharacterAdded:Connect(function()
				task.wait(0.3)
				pcall(function()
					LocalPlayer.CameraMaxZoomDistance = 400
					LocalPlayer.CameraMinZoomDistance = 0.5
				end)
			end)
			return
		end
		pcall(function()
			LocalPlayer.CameraMaxZoomDistance = 128
			LocalPlayer.CameraMinZoomDistance = 0.5
		end)
	end,
})
do
	local billboardGui, textLabel, textLabel2, uiGradient, connection3, n3
	if isMobile then
		n3 = 90
	else
		n3 = 140
	end
	local n4
	if isMobile then
		n4 = 20
	else
		n4 = 32
	end
	local n6
	if isMobile then
		n6 = 1.1
	else
		n6 = 1.4
	end
	local function fn13()
		if billboardGui then
			billboardGui:Destroy()
		end
		local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
		if character:FindFirstChild("Head") then
			billboardGui = Instance.new("BillboardGui")
			billboardGui.Name = "CustomHeaderBillboard"
			billboardGui.Adornee = character.Head
			billboardGui.Size = UDim2.new(0, n3, 0, n4)
			billboardGui.StudsOffset = Vector3.new(0, 1.5, 0)
			billboardGui.AlwaysOnTop = true
			billboardGui.LightInfluence = 0
			billboardGui.Parent = character
			textLabel = Instance.new("TextLabel")
			textLabel.Name = "BaseText"
			textLabel.Size = UDim2.new(1, 0, 1, 0)
			textLabel.BackgroundTransparency = 1
			textLabel.TextScaled = true
			textLabel.Font = Enum.Font.GothamBold
			textLabel.TextStrokeTransparency = 0.5
			textLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
			textLabel.TextColor3 = Color3.new(0.15686275064945221, 0.50980395078659058, 0.86274510622024536)
			textLabel.ZIndex = 1
			textLabel.Parent = billboardGui
			textLabel2 = Instance.new("TextLabel")
			textLabel2.Name = "ShineText"
			textLabel2.Size = UDim2.new(1, 0, 1, 0)
			textLabel2.BackgroundTransparency = 1
			textLabel2.TextScaled = true
			textLabel2.Font = Enum.Font.GothamBold
			textLabel2.TextStrokeTransparency = 1
			textLabel2.Text = textLabel.Text
			textLabel2.TextColor3 = Color3.new(1, 1, 1)
			textLabel2.ZIndex = 2
			textLabel2.Parent = billboardGui
			uiGradient = Instance.new("UIGradient")
			uiGradient.Name = "ShineGradient"
			uiGradient.Rotation = 20
			local v = uiGradient
			local numberSequence = NumberSequence.new
			local v6 = NumberSequenceKeypoint.new(0, 1)
			local v7 = NumberSequenceKeypoint.new(0.3, 1)
			local v8 = NumberSequenceKeypoint.new(0.42, 0)
			local v9 = NumberSequenceKeypoint.new(0.58, 0)
			local v10 = NumberSequenceKeypoint.new(0.7, 1)
			local new = NumberSequenceKeypoint.new
			local tbl13 = { v6, v7, v8, v9, v10, new(1, 1) }
			v.Transparency = numberSequence(tbl13)
			uiGradient.Offset = Vector2.new(-1, 0)
			uiGradient.Parent = textLabel2
			if connection3 then
				connection3:Disconnect()
			end
			local function fn14()
				if billboardGui and billboardGui.Parent then
					local head = character:FindFirstChild("Head")
					if head then
						local n8 = math.clamp(12 / (Camera.CFrame.Position - head.Position).Magnitude, 0.6, n6)
						billboardGui.Size = UDim2.new(0, n3 * n8, 0, n4 * n8)
					end
					return
				end
				connection3:Disconnect()
			end
			connection3 = RunService.RenderStepped:Connect(fn14)
		end
	end
	local function fn14()
		if textLabel2 and uiGradient then
			task.spawn(function()
				while textLabel2 do
					if textLabel2.Parent and uiGradient and uiGradient.Parent then
						uiGradient.Offset = Vector2.new(-1, 0)
						local tween = TweenService:Create(uiGradient, TweenInfo.new(4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Offset = Vector2.new(1, 0) })
						tween:Play()
						tween.Completed:Wait()
						task.wait(2)
						continue
					end
					break
				end
			end)
			return
		end
	end
	local function fn15(text)
		if textLabel then
			textLabel.Text = text or ""
		end
		if textLabel2 then
			textLabel2.Text = text or ""
		end
	end
	local function fn16(arg)
		if arg then
			fn13()
			fn14()
			fn15(_G.InputHeader or "W424 HUB #1")
			return
		end
		if connection3 then
			connection3:Disconnect()
			connection3 = nil
		end
		if billboardGui then
			billboardGui:Destroy()
			billboardGui = nil
			textLabel = nil
			textLabel2 = nil
			uiGradient = nil
		end
	end
	TitleHeaderSection = tbl.Settings:AddSection("Header Title")
	TitleHeaderSection:AddInput({
		Title = "Input Header Name",
		Default = "W424",
		Placeholder = "Write ur input here...",
		Callback = function(inputHeader)
			_G.InputHeader = inputHeader
			if textLabel then
				fn15(inputHeader)
			end
		end,
	})
	TitleHeaderSection:AddToggle({
		Title = "Enable Header Name",
		Default = false,
		Callback = function(arg)
			fn16(arg)
		end,
	})
	LocalPlayer.CharacterAdded:Connect(function()
		task.wait(1)
		if getgenv()._G.F_HeaderName ~= true then
			return
		end
		fn16(true)
	end)
end
SelectedConfig = ""
CurrentLoaded = "None"
ConfigFolder = _G.ConfigFolder
do
	local str = ConfigFolder .. "Autoload.txt"
	mainFolderName = ConfigFolder:split("/")[1]
	if not isfolder(mainFolderName) then
		makefolder(mainFolderName)
	end
	if not isfolder(ConfigFolder) then
		makefolder(ConfigFolder)
	end
	local str2
	if isfile(str) then
		str2 = readfile(str) or "None"
	else
		str2 = "None"
	end
	AutoloadConfig = str2
	GetConfigList = function()
		local tbl13 = {}
		if isfolder(ConfigFolder) then
			for _, v in pairs(listfiles(ConfigFolder)) do
				if v:sub(-5) == ".json" then
					local str3 = v:match("([^/\\]+)$"):gsub(".json", "")
					table.insert(tbl13, str3)
				end
			end
		end
		return tbl13
	end
	ConfigSection = tbl.Config:AddSection("Configuration", true)
	ConfigParagraph = ConfigSection:AddParagraph({
		Title = "Config Manager",
		Icon = "settings",
		Content = "Current: " .. CurrentLoaded .. " | Autoload: " .. AutoloadConfig,
	})
	UpdateStatus = function()
		if ConfigParagraph then
			ConfigParagraph:SetContent("Current: " .. (CurrentLoaded:match("([^/\\]+)$") or CurrentLoaded) .. " | Autoload: " .. (AutoloadConfig:match("([^/\\]+)$") or AutoloadConfig))
		end
	end
	task.spawn(function()
		task.wait(1.5)
		if AutoloadConfig ~= "None" then
			if LoadConfigFromFile(AutoloadConfig) then
				CurrentLoaded = AutoloadConfig
				UpdateStatus()
			end
			task.wait(1)
		end
	end)
	ConfigSection:AddInput({
		Title = "Config Name",
		Content = "Enter the name for u config",
		Placeholder = "Write ur input here",
		Callback = function(arg)
			SelectedConfig = arg
		end,
	})
	ConfigDropdown = ConfigSection:AddDropdown({
		Title = "Select Config",
		Content = "Choose from exists configs",
		Options = GetConfigList(),
		Callback = function(arg)
			SelectedConfig = arg
		end,
	})
	ConfigSection:AddButton({
		Title = "Save Config",
		Callback = function()
			if SelectedConfig and SelectedConfig ~= "" then
				notif("Config " .. SelectedConfig .. " saved")
				SaveConfig(SelectedConfig)
				ConfigDropdown:SetValues(GetConfigList())
				return
			end
		end,
		SubTitle = "Load Config",
		SubCallback = function()
			if LoadConfigFromFile(SelectedConfig) then
				CurrentLoaded = SelectedConfig
				UpdateStatus()
				notif("Config " .. SelectedConfig .. " loaded")
				ConfigDropdown:SetValues(GetConfigList())
			end
			task.wait(0.5)
		end,
	})
	local function fn13()
		local str3 = ConfigFolder .. SelectedConfig .. ".json"
		if isfile(str3) then
			delfile(str3)
			ConfigDropdown:SetValues(GetConfigList())
		end
	end
	ConfigSection:AddButton({
		Title = "Delete Config",
		Callback = fn13,
		SubTitle = "Set Autoload",
		SubCallback = function()
			if SelectedConfig ~= "" then
				AutoloadConfig = SelectedConfig
				writefile(str, AutoloadConfig)
				UpdateStatus()
				notif("Berhasil set config menjadi autoload")
				return
			end
			notif("Pilih config terlebih dahulu")
		end,
	})
	local function fn14()
		ConfigDropdown:SetValues(GetConfigList())
	end
	ConfigSection:AddButton({
		Title = "Refresh List",
		Callback = fn14,
		SubTitle = "Clear Autoload",
		SubCallback = function()
			AutoloadConfig = "None"
			if isfile(str) then
				delfile(str)
			end
			UpdateStatus()
			notif("Berhasil menghapus autoload config")
		end,
	})
end
ConfigSection:AddButton({
	Title = "Reset All Elements to Default",
	Callback = function()
		ConfigData = { _version = CURRENT_VERSION }
		if LoadConfigElements then
			LoadConfigElements()
		end
		CurrentLoaded = "None"
		UpdateStatus()
		task.wait(0.5)
	end,
})
ExternalJSONInput = ""
ConfigSection:AddSubSection("Load From External")
do
	local function fn13(arg)
		ExternalJSONInput = arg
	end
	ConfigSection:AddInput({ Title = "External Config JSON", Content = "Paste ur raw JSON config here", Callback = fn13 })
end
ConfigSection:AddButton({
	Title = "Load External JSON",
	Callback = function()
		if ExternalJSONInput ~= "" and ExternalJSONInput ~= nil then
			local ok, result = pcall(function()
				return game:GetService("HttpService"):JSONDecode(ExternalJSONInput)
			end)
			if ok and result then
				ConfigData = result
				if LoadConfigElements then
					LoadConfigElements()
				end
				task.wait(0.5)
				notif("External JSON berhasil di-load!")
				return
			end
			notif("JSON tidak valid!")
			return
		end
		notif("JSON input kosong!")
	end,
})
ConfigSection:AddButton({
	Title = "Copy Config to Clipboard",
	Callback = function()
		if SelectedConfig ~= nil and SelectedConfig ~= "" then
			local str = ConfigFolder .. SelectedConfig .. ".json"
			if isfile(str) then
				local ok, result = pcall(function()
					return readfile(str)
				end)
				if ok and result then
					local ok2, result2 = pcall(function()
						return game:GetService("HttpService"):JSONDecode(result)
					end)
					if ok2 and result2 then
						local json = game:GetService("HttpService"):JSONEncode(result2)
						setclipboard(json)
						notif("Config " .. SelectedConfig .. " berhasil di-copy ke clipboard!")
						return
					end
					notif("Config rusak / tidak bisa di-decode!")
					return
				end
				notif("Gagal membaca config!")
				return
			end
			notif("Config tidak ditemukan!")
			return
		end
		notif("Pilih dan load dulu, dan select kembali config yang ingin di import!")
	end,
})
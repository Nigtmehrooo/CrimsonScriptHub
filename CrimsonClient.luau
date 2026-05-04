-- Gui to Lua
-- Version: 3.2

-- Instances:

local ScreenGui = Instance.new("ScreenGui")
local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")

--Properties:

ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

UIAspectRatioConstraint.Parent = ScreenGui
UIAspectRatioConstraint.AspectRatio = 1.571

-- Scripts:

local function AAWE_fake_script() -- ScreenGui.LocalScript 
	local script = Instance.new('LocalScript', ScreenGui)

	--[[
	    CRIMSON EXECUTOR v2.0
	    Professional Advanced Cheat Client
	    
	    ADMIN IDs: 7984851871
	    - Admins see Admin tab and can control other players
	    - Non-admins can use all features except Admin tab
	    
	    Controls:
	    - RIGHT SHIFT = Toggle Menu
	    - RIGHT CONTROL = Toggle Menu (Alternative)
	    - Red Button = Toggle Menu
	]]
	
	if not game:IsLoaded() then game.Loaded:Wait() end
	
	local TweenService = game:GetService("TweenService")
	local Players = game:GetService("Players")
	local UserInputService = game:GetService("UserInputService")
	local RunService = game:GetService("RunService")
	local Lighting = game:GetService("Lighting")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	
	local Player = Players.LocalPlayer
	local Mouse = Player:GetMouse()
	
	repeat task.wait() until Player.Character
	repeat task.wait() until Player.Character:FindFirstChild("HumanoidRootPart")
	repeat task.wait() until Player.Character:FindFirstChild("Humanoid")
	
	local Character = Player.Character
	local Humanoid = Character:WaitForChild("Humanoid")
	local RootPart = Character:WaitForChild("HumanoidRootPart")
	
	-- ==================== ADMIN CHECK ====================
	local ADMIN_IDS = {7984851871, 5355013127}
	local IS_ADMIN = table.find(ADMIN_IDS, Player.UserId) ~= nil
	
	print("?? CRIMSON EXECUTOR v2.0 - LOADED")
	print(IS_ADMIN and "?? ADMIN MODE: ACTIVE" or "?? USER MODE: ACTIVE")
	
	-- ==================== COLORS ====================
	local PrimaryColor = Color3.fromRGB(255, 0, 0)
	local BackgroundColor = Color3.fromRGB(10, 10, 10)
	local SidebarColor = Color3.fromRGB(15, 15, 15)
	local ElementColor = Color3.fromRGB(20, 20, 20)
	
	-- ==================== GLOBAL SETTINGS ====================
	_G.CrimsonSettings = {
		Combat = {Aimbot = false, AimbotFOV = 100, KillAura = false, KillAuraRange = 20, AutoClicker = false, ClickerCPS = 20, SilentAim = false, SilentAimFOV = 150, SilentAimMissChance = 15, AutoAttackNearest = false, AutoHeal = false, GodMode = false, ShowAimbotFOV = true, ShowSilentAimFOV = true, AimbotTeamCheck = true, AimbotVisibilityCheck = false, SilentAimTeamCheck = true},
		Player = {WalkSpeed = 16, JumpPower = 50, InfiniteJump = false, NoClip = false, Fly = false, FlySpeed = 50, SuperSpeed = false, SuperJump = false, Invisible = false, GodMode = false},
		Visuals = {ESP = false, ESPShowSelf = true, ESPDistance = true, ESPNames = true, ESPHealth = true, ESPHealthBar = true, ESPTeamColor = true, Fullbright = false},
		Teleport = {MouseTeleportTool = false},
		Misc = {AntiAFK = false, BTools = false, AutoFling = false, FlingRange = 15, SpinBot = false, AutoClickAll = false},
		Brainrot = {AutoCollect = false, AutoSell = false, AutoRebirth = false, AutoUpgrade = false, WalkSpeedBoost = false, SuperJump = false, TeleportToCoins = false, AutoEquipBest = false, FarmMode = false, AutoCollectAll = false, AutoBuyPet = false, Noclip = false, Fly = false},
		Admin = {Enabled = IS_ADMIN, TabsDisabled = {}}
	}
	
	-- Ensure all Brainrot settings exist
	for key, value in pairs({AutoCollect = false, AutoSell = false, AutoRebirth = false, AutoUpgrade = false, WalkSpeedBoost = false, SuperJump = false, TeleportToCoins = false, AutoEquipBest = false, FarmMode = false, AutoCollectAll = false, AutoBuyPet = false, Noclip = false, Fly = false}) do
		if _G.CrimsonSettings.Brainrot[key] == nil then
			_G.CrimsonSettings.Brainrot[key] = value
		end
	end
	
	_G.ESPObjects = {}
	_G.RemoteConfig = {Enabled = true, TabsDisabled = {}}
	_G.DisabledTabs = {} -- Speichert welche Tabs disabled sind
	
	-- Funktion um Tab zu deaktivieren/aktivieren
	_G.SetTabDisabled = function(tabName, disabled)
	    _G.DisabledTabs[tabName] = disabled
	    -- Update UI wenn vorhanden
	    if _G.UpdateTabDisabledState then
	        _G.UpdateTabDisabledState(tabName, disabled)
	    end
	end
	
	-- ==================== NOTIFICATION SYSTEM ====================
	local NotificationGui = Instance.new("ScreenGui")
	NotificationGui.Name = "AdminNotifications"
	NotificationGui.ResetOnSpawn = false
	NotificationGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	NotificationGui.IgnoreGuiInset = true
	NotificationGui.Parent = game:GetService("CoreGui")
	
	local NotificationContainer = Instance.new("Frame")
	NotificationContainer.Size = UDim2.new(0, 400, 0, 0)
	NotificationContainer.Position = UDim2.new(0.5, -200, 0, 20)
	NotificationContainer.BackgroundTransparency = 1
	NotificationContainer.ZIndex = 10000
	NotificationContainer.Parent = NotificationGui
	
	local NotificationLayout = Instance.new("UIListLayout")
	NotificationLayout.Padding = UDim.new(0, 10)
	NotificationLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	NotificationLayout.Parent = NotificationContainer
	
	_G.AdminNotify = function(title, message, duration)
		local Notification = Instance.new("Frame")
		Notification.Size = UDim2.new(1, 0, 0, 0)
		Notification.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
		Notification.BorderSizePixel = 0
		Notification.ZIndex = 10001
		Notification.Parent = NotificationContainer
	
		local NotifCorner = Instance.new("UICorner")
		NotifCorner.CornerRadius = UDim.new(0, 12)
		NotifCorner.Parent = Notification
	
		local NotifStroke = Instance.new("UIStroke")
		NotifStroke.Color = PrimaryColor
		NotifStroke.Thickness = 2
		NotifStroke.Parent = Notification
	
		local NotifTitle = Instance.new("TextLabel")
		NotifTitle.Size = UDim2.new(1, -20, 0, 25)
		NotifTitle.Position = UDim2.new(0, 10, 0, 10)
		NotifTitle.BackgroundTransparency = 1
		NotifTitle.Text = "?? " .. title
		NotifTitle.TextColor3 = PrimaryColor
		NotifTitle.TextSize = 16
		NotifTitle.Font = Enum.Font.GothamBold
		NotifTitle.TextXAlignment = Enum.TextXAlignment.Left
		NotifTitle.ZIndex = 10002
		NotifTitle.Parent = Notification
	
		local NotifMessage = Instance.new("TextLabel")
		NotifMessage.Size = UDim2.new(1, -20, 0, 0)
		NotifMessage.Position = UDim2.new(0, 10, 0, 35)
		NotifMessage.BackgroundTransparency = 1
		NotifMessage.Text = message
		NotifMessage.TextColor3 = Color3.fromRGB(200, 200, 200)
		NotifMessage.TextSize = 14
		NotifMessage.Font = Enum.Font.GothamMedium
		NotifMessage.TextXAlignment = Enum.TextXAlignment.Left
		NotifMessage.TextYAlignment = Enum.TextYAlignment.Top
		NotifMessage.TextWrapped = true
		NotifMessage.ZIndex = 10002
		NotifMessage.Parent = Notification
	
		NotifMessage.Size = UDim2.new(1, -20, 0, NotifMessage.TextBounds.Y)
		local totalHeight = 50 + NotifMessage.TextBounds.Y
	
		TweenService:Create(Notification, TweenInfo.new(0.3), {Size = UDim2.new(1, 0, 0, totalHeight)}):Play()
		task.delay(duration or 5, function()
			TweenService:Create(Notification, TweenInfo.new(0.3), {Size = UDim2.new(1, 0, 0, 0)}):Play()
			task.wait(0.3)
			Notification:Destroy()
		end)
	end
	
	-- ==================== BROADCAST SYSTEM ====================
	task.spawn(function()
		for i = 1, 10 do
			local BroadcastRemote = ReplicatedStorage:FindFirstChild("CrimsonBroadcast")
			if BroadcastRemote then
				BroadcastRemote.OnClientEvent:Connect(function(command, data)
					if command == "Broadcast" then
						_G.AdminNotify("?? Broadcast", data, 10)
					elseif command == "Warning" then
						_G.AdminNotify("?? WARNING", data, 15)
					elseif command == "DisableTab" then
						_G.RemoteConfig.TabsDisabled[data] = true
						_G.AdminNotify("Tab Disabled", data .. " tab has been disabled.", 5)
					elseif command == "EnableTab" then
						_G.RemoteConfig.TabsDisabled[data] = false
						_G.AdminNotify("Tab Enabled", data .. " tab has been enabled.", 5)
					end
				end)
				print("?? Broadcast System connected!")
				break
			end
			task.wait(0.5)
		end
	end)
	
	_G.SendBroadcast = function(command, message)
		if IS_ADMIN then
			local remote = ReplicatedStorage:FindFirstChild("CrimsonBroadcast")
			if remote then
				remote:FireServer(command, message)
				print("?? Broadcast sent: " .. command)
			end
		end
	end
	
	print("?? CRIMSON EXECUTOR v2.0 - READY ?")
	
	-- ==================== UI SETUP ====================
	local PlayerGui = Player:WaitForChild("PlayerGui")
	
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = "CrimsonExecutor"
	ScreenGui.ResetOnSpawn = false
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenGui.IgnoreGuiInset = true
	ScreenGui.Parent = PlayerGui
	
	local Blur = Instance.new("BlurEffect")
	Blur.Size = 0
	Blur.Parent = Lighting
	
	-- Toggle Button
	local ToggleBtn = Instance.new("TextButton")
	ToggleBtn.Name = "ToggleButton"
	ToggleBtn.Size = UDim2.new(0, 70, 0, 70)
	ToggleBtn.Position = UDim2.new(0, 30, 0, 100)
	ToggleBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	ToggleBtn.BorderSizePixel = 0
	ToggleBtn.Text = ""
	ToggleBtn.ZIndex = 10000
	ToggleBtn.Active = true
	ToggleBtn.Draggable = true
	ToggleBtn.Parent = ScreenGui
	
	local ToggleBtnCorner = Instance.new("UICorner")
	ToggleBtnCorner.CornerRadius = UDim.new(1, 0)
	ToggleBtnCorner.Parent = ToggleBtn
	
	local ToggleBtnStroke = Instance.new("UIStroke")
	ToggleBtnStroke.Color = PrimaryColor
	ToggleBtnStroke.Thickness = 5
	ToggleBtnStroke.Parent = ToggleBtn
	
	local ToggleBtnGlow = Instance.new("ImageLabel")
	ToggleBtnGlow.Size = UDim2.new(1, 40, 1, 40)
	ToggleBtnGlow.Position = UDim2.new(0.5, 0, 0.5, 0)
	ToggleBtnGlow.AnchorPoint = Vector2.new(0.5, 0.5)
	ToggleBtnGlow.BackgroundTransparency = 1
	ToggleBtnGlow.Image = "rbxassetid://5028857084"
	ToggleBtnGlow.ImageColor3 = PrimaryColor
	ToggleBtnGlow.ImageTransparency = 0.5
	ToggleBtnGlow.ZIndex = 9999
	ToggleBtnGlow.Parent = ToggleBtn
	
	local ToggleBtnIcon = Instance.new("TextLabel")
	ToggleBtnIcon.Size = UDim2.new(1, 0, 1, 0)
	ToggleBtnIcon.BackgroundTransparency = 1
	ToggleBtnIcon.Text = "CR"
	ToggleBtnIcon.TextColor3 = PrimaryColor
	ToggleBtnIcon.TextSize = 24
	ToggleBtnIcon.Font = Enum.Font.GothamBold
	ToggleBtnIcon.ZIndex = 10001
	ToggleBtnIcon.Parent = ToggleBtn
	
	-- Main Frame
	local MainFrame = Instance.new("Frame")
	MainFrame.Name = "MainContainer"
	MainFrame.Size = UDim2.new(0, 950, 0, 650)
	MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	MainFrame.BackgroundColor3 = BackgroundColor
	MainFrame.BorderSizePixel = 0
	MainFrame.Visible = false
	MainFrame.ZIndex = 100
	MainFrame.Parent = ScreenGui
	
	local MainFrameCorner = Instance.new("UICorner")
	MainFrameCorner.CornerRadius = UDim.new(0, 16)
	MainFrameCorner.Parent = MainFrame
	
	local MainFrameStroke = Instance.new("UIStroke")
	MainFrameStroke.Color = PrimaryColor
	MainFrameStroke.Thickness = 2
	MainFrameStroke.Parent = MainFrame
	
	-- Top Bar
	local TopBar = Instance.new("Frame")
	TopBar.Name = "TopBar"
	TopBar.Size = UDim2.new(1, 0, 0, 60)
	TopBar.BackgroundColor3 = SidebarColor
	TopBar.BorderSizePixel = 0
	TopBar.ZIndex = 101
	TopBar.Parent = MainFrame
	
	local TopBarCorner = Instance.new("UICorner")
	TopBarCorner.CornerRadius = UDim.new(0, 16)
	TopBarCorner.Parent = TopBar
	
	local TopBarFix = Instance.new("Frame")
	TopBarFix.Size = UDim2.new(1, 0, 0, 16)
	TopBarFix.Position = UDim2.new(0, 0, 1, -16)
	TopBarFix.BackgroundColor3 = SidebarColor
	TopBarFix.BorderSizePixel = 0
	TopBarFix.ZIndex = 101
	TopBarFix.Parent = TopBar
	
	local Logo = Instance.new("TextLabel")
	Logo.Size = UDim2.new(0, 250, 0, 40)
	Logo.Position = UDim2.new(0, 20, 0.5, 0)
	Logo.AnchorPoint = Vector2.new(0, 0.5)
	Logo.BackgroundTransparency = 1
	Logo.Text = "CRIMSON"
	Logo.TextColor3 = PrimaryColor
	Logo.TextSize = 32
	Logo.Font = Enum.Font.GothamBold
	Logo.TextXAlignment = Enum.TextXAlignment.Left
	Logo.ZIndex = 102
	Logo.Parent = TopBar
	
	local Version = Instance.new("TextLabel")
	Version.Size = UDim2.new(0, 120, 0, 20)
	Version.Position = UDim2.new(0, 180, 0.5, 0)
	Version.AnchorPoint = Vector2.new(0, 0.5)
	Version.BackgroundTransparency = 1
	Version.Text = IS_ADMIN and "v2.0 Admin" or "v2.0"
	Version.TextColor3 = IS_ADMIN and Color3.fromRGB(255, 215, 0) or Color3.fromRGB(100, 100, 100)
	Version.TextSize = 14
	Version.Font = Enum.Font.GothamMedium
	Version.TextXAlignment = Enum.TextXAlignment.Left
	Version.ZIndex = 102
	Version.Parent = TopBar
	
	local StatusDot = Instance.new("Frame")
	StatusDot.Size = UDim2.new(0, 10, 0, 10)
	StatusDot.Position = UDim2.new(1, -140, 0.5, 0)
	StatusDot.AnchorPoint = Vector2.new(0, 0.5)
	StatusDot.BackgroundColor3 = PrimaryColor
	StatusDot.BorderSizePixel = 0
	StatusDot.ZIndex = 102
	StatusDot.Parent = TopBar
	
	local StatusDotCorner = Instance.new("UICorner")
	StatusDotCorner.CornerRadius = UDim.new(1, 0)
	StatusDotCorner.Parent = StatusDot
	
	local StatusText = Instance.new("TextLabel")
	StatusText.Size = UDim2.new(0, 100, 0, 20)
	StatusText.Position = UDim2.new(1, -125, 0.5, 0)
	StatusText.AnchorPoint = Vector2.new(0, 0.5)
	StatusText.BackgroundTransparency = 1
	StatusText.Text = "ONLINE"
	StatusText.TextColor3 = PrimaryColor
	StatusText.TextSize = 12
	StatusText.Font = Enum.Font.GothamBold
	StatusText.TextXAlignment = Enum.TextXAlignment.Left
	StatusText.ZIndex = 102
	StatusText.Parent = TopBar
	
	local CloseBtn = Instance.new("TextButton")
	CloseBtn.Size = UDim2.new(0, 45, 0, 45)
	CloseBtn.Position = UDim2.new(1, -52, 0.5, 0)
	CloseBtn.AnchorPoint = Vector2.new(0, 0.5)
	CloseBtn.BackgroundColor3 = ElementColor
	CloseBtn.BorderSizePixel = 0
	CloseBtn.Text = ""
	CloseBtn.ZIndex = 102
	CloseBtn.Parent = TopBar
	
	local CloseBtnCorner = Instance.new("UICorner")
	CloseBtnCorner.CornerRadius = UDim.new(0, 10)
	CloseBtnCorner.Parent = CloseBtn
	
	local CloseBtnIcon = Instance.new("TextLabel")
	CloseBtnIcon.Size = UDim2.new(1, 0, 1, 0)
	CloseBtnIcon.BackgroundTransparency = 1
	CloseBtnIcon.Text = "×"
	CloseBtnIcon.TextColor3 = Color3.fromRGB(200, 200, 200)
	CloseBtnIcon.TextSize = 28
	CloseBtnIcon.Font = Enum.Font.GothamBold
	CloseBtnIcon.ZIndex = 103
	CloseBtnIcon.Parent = CloseBtn
	
	-- Sidebar
	local Sidebar = Instance.new("Frame")
	Sidebar.Name = "Sidebar"
	Sidebar.Size = UDim2.new(0, 200, 1, -60)
	Sidebar.Position = UDim2.new(0, 0, 0, 60)
	Sidebar.BackgroundColor3 = SidebarColor
	Sidebar.BorderSizePixel = 0
	Sidebar.ZIndex = 101
	Sidebar.Parent = MainFrame
	
	local SidebarBorder = Instance.new("Frame")
	SidebarBorder.Size = UDim2.new(0, 2, 1, 0)
	SidebarBorder.Position = UDim2.new(1, -2, 0, 0)
	SidebarBorder.BackgroundColor3 = PrimaryColor
	SidebarBorder.BorderSizePixel = 0
	SidebarBorder.ZIndex = 102
	SidebarBorder.Parent = Sidebar
	
	local ContentContainer = Instance.new("Frame")
	ContentContainer.Name = "ContentContainer"
	ContentContainer.Size = UDim2.new(1, -200, 1, -60)
	ContentContainer.Position = UDim2.new(0, 200, 0, 60)
	ContentContainer.BackgroundColor3 = BackgroundColor
	ContentContainer.BorderSizePixel = 0
	ContentContainer.ZIndex = 101
	ContentContainer.Parent = MainFrame
	
	-- Welcome Screen
	local WelcomeScreen = Instance.new("Frame")
	WelcomeScreen.Name = "WelcomeScreen"
	WelcomeScreen.Size = UDim2.new(1, 0, 1, 0)
	WelcomeScreen.BackgroundTransparency = 1
	WelcomeScreen.Visible = true
	WelcomeScreen.ZIndex = 102
	WelcomeScreen.Parent = ContentContainer
	
	local ProfileContainer = Instance.new("Frame")
	ProfileContainer.Size = UDim2.new(0, 200, 0, 200)
	ProfileContainer.Position = UDim2.new(0.5, 0, 0.35, 0)
	ProfileContainer.AnchorPoint = Vector2.new(0.5, 0.5)
	ProfileContainer.BackgroundTransparency = 1
	ProfileContainer.ZIndex = 103
	ProfileContainer.Parent = WelcomeScreen
	
	local ProfileGlow = Instance.new("ImageLabel")
	ProfileGlow.Size = UDim2.new(1, 70, 1, 70)
	ProfileGlow.Position = UDim2.new(0.5, 0, 0.5, 0)
	ProfileGlow.AnchorPoint = Vector2.new(0.5, 0.5)
	ProfileGlow.BackgroundTransparency = 1
	ProfileGlow.Image = "rbxassetid://5028857084"
	ProfileGlow.ImageColor3 = PrimaryColor
	ProfileGlow.ImageTransparency = 0.3
	ProfileGlow.ZIndex = 103
	ProfileGlow.Parent = ProfileContainer
	
	local ProfileFrame = Instance.new("Frame")
	ProfileFrame.Size = UDim2.new(0, 200, 0, 200)
	ProfileFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	ProfileFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	ProfileFrame.BackgroundColor3 = ElementColor
	ProfileFrame.BorderSizePixel = 0
	ProfileFrame.ZIndex = 104
	ProfileFrame.Parent = ProfileContainer
	
	local ProfileFrameCorner = Instance.new("UICorner")
	ProfileFrameCorner.CornerRadius = UDim.new(1, 0)
	ProfileFrameCorner.Parent = ProfileFrame
	
	local ProfileStroke = Instance.new("UIStroke")
	ProfileStroke.Color = PrimaryColor
	ProfileStroke.Thickness = 5
	ProfileStroke.Parent = ProfileFrame
	
	local ProfileImage = Instance.new("ImageLabel")
	ProfileImage.Size = UDim2.new(1, -10, 1, -10)
	ProfileImage.Position = UDim2.new(0.5, 0, 0.5, 0)
	ProfileImage.AnchorPoint = Vector2.new(0.5, 0.5)
	ProfileImage.BackgroundTransparency = 1
	ProfileImage.ZIndex = 106
	ProfileImage.Parent = ProfileFrame
	
	local ProfileImageCorner = Instance.new("UICorner")
	ProfileImageCorner.CornerRadius = UDim.new(1, 0)
	ProfileImageCorner.Parent = ProfileImage
	
	task.spawn(function()
		local success, result = pcall(function()
			return Players:GetUserThumbnailAsync(Player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
		end)
		if success then ProfileImage.Image = result end
	end)
	
	local WelcomeText = Instance.new("TextLabel")
	WelcomeText.Size = UDim2.new(1, -100, 0, 90)
	WelcomeText.Position = UDim2.new(0.5, 0, 0.65, 0)
	WelcomeText.AnchorPoint = Vector2.new(0.5, 0.5)
	WelcomeText.BackgroundTransparency = 1
	WelcomeText.Text = "Hello, " .. Player.DisplayName .. "!"
	WelcomeText.TextColor3 = Color3.fromRGB(255, 255, 255)
	WelcomeText.TextSize = 48
	WelcomeText.Font = Enum.Font.GothamBold
	WelcomeText.ZIndex = 103
	WelcomeText.Parent = WelcomeScreen
	
	local SubWelcome = Instance.new("TextLabel")
	SubWelcome.Size = UDim2.new(1, -100, 0, 40)
	SubWelcome.Position = UDim2.new(0.5, 0, 0.78, 0)
	SubWelcome.AnchorPoint = Vector2.new(0.5, 0.5)
	SubWelcome.BackgroundTransparency = 1
	SubWelcome.Text = IS_ADMIN and "Welcome Admin - Full Control Enabled" or "Select a category from the sidebar to begin"
	SubWelcome.TextColor3 = IS_ADMIN and Color3.fromRGB(255, 215, 0) or Color3.fromRGB(150, 150, 150)
	SubWelcome.TextSize = 18
	SubWelcome.Font = Enum.Font.GothamMedium
	SubWelcome.ZIndex = 103
	SubWelcome.Parent = WelcomeScreen
	
	-- Disabled Screen (wird angezeigt wenn Tab disabled ist)
	local DisabledScreen = Instance.new("Frame")
	DisabledScreen.Name = "DisabledScreen"
	DisabledScreen.Size = UDim2.new(1, 0, 1, 0)
	DisabledScreen.BackgroundTransparency = 1
	DisabledScreen.Visible = false
	DisabledScreen.ZIndex = 200
	DisabledScreen.Parent = ContentContainer
	
	local DisabledIcon = Instance.new("TextLabel")
	DisabledIcon.Size = UDim2.new(0, 120, 0, 120)
	DisabledIcon.Position = UDim2.new(0.5, 0, 0.35, 0)
	DisabledIcon.AnchorPoint = Vector2.new(0.5, 0.5)
	DisabledIcon.BackgroundTransparency = 1
	DisabledIcon.Text = "??"
	DisabledIcon.TextSize = 80
	DisabledIcon.ZIndex = 201
	DisabledIcon.Parent = DisabledScreen
	
	local DisabledTitle = Instance.new("TextLabel")
	DisabledTitle.Size = UDim2.new(1, -100, 0, 60)
	DisabledTitle.Position = UDim2.new(0.5, 0, 0.55, 0)
	DisabledTitle.AnchorPoint = Vector2.new(0.5, 0.5)
	DisabledTitle.BackgroundTransparency = 1
	DisabledTitle.Text = "TAB DISABLED"
	DisabledTitle.TextColor3 = Color3.fromRGB(255, 0, 0)
	DisabledTitle.TextSize = 36
	DisabledTitle.Font = Enum.Font.GothamBold
	DisabledTitle.ZIndex = 201
	DisabledTitle.Parent = DisabledScreen
	
	local DisabledMessage = Instance.new("TextLabel")
	DisabledMessage.Size = UDim2.new(1, -100, 0, 80)
	DisabledMessage.Position = UDim2.new(0.5, 0, 0.68, 0)
	DisabledMessage.AnchorPoint = Vector2.new(0.5, 0.5)
	DisabledMessage.BackgroundTransparency = 1
	DisabledMessage.Text = "Der Tab wurde aus bestimmten Gründen\ntemporär deaktiviert."
	DisabledMessage.TextColor3 = Color3.fromRGB(180, 180, 180)
	DisabledMessage.TextSize = 18
	DisabledMessage.Font = Enum.Font.GothamMedium
	DisabledMessage.TextWrapped = true
	DisabledMessage.ZIndex = 201
	DisabledMessage.Parent = DisabledScreen
	
	local DisabledTabName = Instance.new("TextLabel")
	DisabledTabName.Size = UDim2.new(1, -100, 0, 40)
	DisabledTabName.Position = UDim2.new(0.5, 0, 0.82, 0)
	DisabledTabName.AnchorPoint = Vector2.new(0.5, 0.5)
	DisabledTabName.BackgroundTransparency = 1
	DisabledTabName.Text = ""
	DisabledTabName.TextColor3 = Color3.fromRGB(100, 100, 100)
	DisabledTabName.TextSize = 14
	DisabledTabName.Font = Enum.Font.GothamMedium
	DisabledTabName.ZIndex = 201
	DisabledTabName.Parent = DisabledScreen
	
	print("? UI Created!")
	
	-- ==================== TAB SYSTEM ====================
	local Icons = {
		Combat = "rbxassetid://7733955511",
		Player = "rbxassetid://7743871002",
		Visuals = "rbxassetid://7734053426",
		Teleport = "rbxassetid://7734068321",
		Misc = "rbxassetid://7734056813",
		Brainrot = "rbxassetid://7743875353",
		Settings = "rbxassetid://7734056813",
		Admin = "rbxassetid://7733920644"
	}
	
	local Tabs = {
		{Name = "Combat", Icon = Icons.Combat},
		{Name = "Player", Icon = Icons.Player},
		{Name = "Visuals", Icon = Icons.Visuals},
		{Name = "Teleport", Icon = Icons.Teleport},
		{Name = "Misc", Icon = Icons.Misc},
		{Name = "Brainrot", Icon = Icons.Brainrot},
		{Name = "Settings", Icon = Icons.Settings}
	}
	
	-- Admin Tab nur für Admins
	if IS_ADMIN then
		table.insert(Tabs, {Name = "Admin", Icon = Icons.Admin})
	end
	
	local TabButtons = {}
	local TabContents = {}
	
	local SidebarScroll = Instance.new("ScrollingFrame")
	SidebarScroll.Size = UDim2.new(1, 0, 1, 0)
	SidebarScroll.BackgroundTransparency = 1
	SidebarScroll.BorderSizePixel = 0
	SidebarScroll.ScrollBarThickness = 4
	SidebarScroll.ScrollBarImageColor3 = PrimaryColor
	SidebarScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	SidebarScroll.ZIndex = 102
	SidebarScroll.Parent = Sidebar
	
	local SidebarLayout = Instance.new("UIListLayout")
	SidebarLayout.Padding = UDim.new(0, 10)
	SidebarLayout.SortOrder = Enum.SortOrder.LayoutOrder
	SidebarLayout.Parent = SidebarScroll
	
	local SidebarPadding = Instance.new("UIPadding")
	SidebarPadding.PaddingTop = UDim.new(0, 18)
	SidebarPadding.PaddingLeft = UDim.new(0, 18)
	SidebarPadding.PaddingRight = UDim.new(0, 18)
	SidebarPadding.PaddingBottom = UDim.new(0, 18)
	SidebarPadding.Parent = SidebarScroll
	
	-- ==================== UI CREATION FUNCTIONS ====================
	local function CreateSection(parent, title)
		local Section = Instance.new("Frame")
		Section.Size = UDim2.new(1, -40, 0, 48)
		Section.BackgroundTransparency = 1
		Section.ZIndex = 103
		Section.Parent = parent
	
		local Line = Instance.new("Frame")
		Line.Size = UDim2.new(0, 4, 1, -10)
		Line.Position = UDim2.new(0, 0, 0, 5)
		Line.BackgroundColor3 = PrimaryColor
		Line.BorderSizePixel = 0
		Line.ZIndex = 104
		Line.Parent = Section
	
		local LineCorner = Instance.new("UICorner")
		LineCorner.CornerRadius = UDim.new(1, 0)
		LineCorner.Parent = Line
	
		local Title = Instance.new("TextLabel")
		Title.Size = UDim2.new(1, -18, 1, 0)
		Title.Position = UDim2.new(0, 18, 0, 0)
		Title.BackgroundTransparency = 1
		Title.Text = title
		Title.TextColor3 = Color3.fromRGB(255, 255, 255)
		Title.TextSize = 20
		Title.Font = Enum.Font.GothamBold
		Title.TextXAlignment = Enum.TextXAlignment.Left
		Title.ZIndex = 104
		Title.Parent = Section
	
		return Section
	end
	
	local function CreateToggle(parent, text, default, callback)
		local Toggle = Instance.new("Frame")
		Toggle.Size = UDim2.new(1, -40, 0, 52)
		Toggle.BackgroundColor3 = ElementColor
		Toggle.BorderSizePixel = 0
		Toggle.ZIndex = 103
		Toggle.Parent = parent
	
		local ToggleCorner = Instance.new("UICorner")
		ToggleCorner.CornerRadius = UDim.new(0, 11)
		ToggleCorner.Parent = Toggle
	
		local ToggleStroke = Instance.new("UIStroke")
		ToggleStroke.Color = Color3.fromRGB(30, 30, 30)
		ToggleStroke.Thickness = 1
		ToggleStroke.Parent = Toggle
	
		local Label = Instance.new("TextLabel")
		Label.Size = UDim2.new(1, -85, 1, 0)
		Label.Position = UDim2.new(0, 16, 0, 0)
		Label.BackgroundTransparency = 1
		Label.Text = text
		Label.TextColor3 = Color3.fromRGB(230, 230, 230)
		Label.TextSize = 15
		Label.Font = Enum.Font.GothamSemibold
		Label.TextXAlignment = Enum.TextXAlignment.Left
		Label.ZIndex = 104
		Label.Parent = Toggle
	
		local Switch = Instance.new("TextButton")
		Switch.Size = UDim2.new(0, 58, 0, 30)
		Switch.Position = UDim2.new(1, -68, 0.5, 0)
		Switch.AnchorPoint = Vector2.new(0, 0.5)
		Switch.BackgroundColor3 = default and PrimaryColor or Color3.fromRGB(40, 40, 40)
		Switch.BorderSizePixel = 0
		Switch.Text = ""
		Switch.ZIndex = 104
		Switch.Parent = Toggle
	
		local SwitchCorner = Instance.new("UICorner")
		SwitchCorner.CornerRadius = UDim.new(1, 0)
		SwitchCorner.Parent = Switch
	
		local Knob = Instance.new("Frame")
		Knob.Size = UDim2.new(0, 26, 0, 26)
		Knob.Position = default and UDim2.new(1, -28, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
		Knob.AnchorPoint = Vector2.new(0, 0.5)
		Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Knob.BorderSizePixel = 0
		Knob.ZIndex = 105
		Knob.Parent = Switch
	
		local KnobCorner = Instance.new("UICorner")
		KnobCorner.CornerRadius = UDim.new(1, 0)
		KnobCorner.Parent = Knob
	
		local enabled = default
	
		Switch.MouseButton1Click:Connect(function()
			enabled = not enabled
			TweenService:Create(Switch, TweenInfo.new(0.2), {BackgroundColor3 = enabled and PrimaryColor or Color3.fromRGB(40, 40, 40)}):Play()
			TweenService:Create(Knob, TweenInfo.new(0.2), {Position = enabled and UDim2.new(1, -28, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)}):Play()
			pcall(callback, enabled)
		end)
	
		Toggle.MouseEnter:Connect(function()
			TweenService:Create(Toggle, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(25, 25, 25)}):Play()
			TweenService:Create(ToggleStroke, TweenInfo.new(0.2), {Color = PrimaryColor}):Play()
		end)
	
		Toggle.MouseLeave:Connect(function()
			TweenService:Create(Toggle, TweenInfo.new(0.2), {BackgroundColor3 = ElementColor}):Play()
			TweenService:Create(ToggleStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(30, 30, 30)}):Play()
		end)
	
		return Toggle
	end
	
	local function CreateSlider(parent, text, min, max, default, callback)
		local Slider = Instance.new("Frame")
		Slider.Size = UDim2.new(1, -40, 0, 75)
		Slider.BackgroundColor3 = ElementColor
		Slider.BorderSizePixel = 0
		Slider.ZIndex = 103
		Slider.Parent = parent
	
		local SliderCorner = Instance.new("UICorner")
		SliderCorner.CornerRadius = UDim.new(0, 11)
		SliderCorner.Parent = Slider
	
		local SliderStroke = Instance.new("UIStroke")
		SliderStroke.Color = Color3.fromRGB(30, 30, 30)
		SliderStroke.Thickness = 1
		SliderStroke.Parent = Slider
	
		local Label = Instance.new("TextLabel")
		Label.Size = UDim2.new(0.6, 0, 0, 28)
		Label.Position = UDim2.new(0, 16, 0, 12)
		Label.BackgroundTransparency = 1
		Label.Text = text
		Label.TextColor3 = Color3.fromRGB(230, 230, 230)
		Label.TextSize = 15
		Label.Font = Enum.Font.GothamSemibold
		Label.TextXAlignment = Enum.TextXAlignment.Left
		Label.ZIndex = 104
		Label.Parent = Slider
	
		local Value = Instance.new("TextLabel")
		Value.Size = UDim2.new(0.4, -16, 0, 28)
		Value.Position = UDim2.new(0.6, 0, 0, 12)
		Value.BackgroundTransparency = 1
		Value.Text = tostring(default)
		Value.TextColor3 = PrimaryColor
		Value.TextSize = 15
		Value.Font = Enum.Font.GothamBold
		Value.TextXAlignment = Enum.TextXAlignment.Right
		Value.ZIndex = 104
		Value.Parent = Slider
	
		local Track = Instance.new("Frame")
		Track.Size = UDim2.new(1, -32, 0, 7)
		Track.Position = UDim2.new(0, 16, 1, -22)
		Track.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
		Track.BorderSizePixel = 0
		Track.ZIndex = 104
		Track.Parent = Slider
	
		local TrackCorner = Instance.new("UICorner")
		TrackCorner.CornerRadius = UDim.new(1, 0)
		TrackCorner.Parent = Track
	
		local Fill = Instance.new("Frame")
		Fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
		Fill.BackgroundColor3 = PrimaryColor
		Fill.BorderSizePixel = 0
		Fill.ZIndex = 105
		Fill.Parent = Track
	
		local FillCorner = Instance.new("UICorner")
		FillCorner.CornerRadius = UDim.new(1, 0)
		FillCorner.Parent = Fill
	
		local Knob = Instance.new("Frame")
		Knob.Size = UDim2.new(0, 18, 0, 18)
		Knob.Position = UDim2.new((default - min) / (max - min), 0, 0.5, 0)
		Knob.AnchorPoint = Vector2.new(0.5, 0.5)
		Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Knob.BorderSizePixel = 0
		Knob.ZIndex = 106
		Knob.Parent = Track
	
		local KnobCorner = Instance.new("UICorner")
		KnobCorner.CornerRadius = UDim.new(1, 0)
		KnobCorner.Parent = Knob
	
		local KnobStroke = Instance.new("UIStroke")
		KnobStroke.Color = PrimaryColor
		KnobStroke.Thickness = 2
		KnobStroke.Parent = Knob
	
		local Button = Instance.new("TextButton")
		Button.Size = UDim2.new(1, 0, 1, 0)
		Button.BackgroundTransparency = 1
		Button.Text = ""
		Button.ZIndex = 107
		Button.Parent = Track
	
		local dragging = false
	
		local function update(input)
			local pos = math.clamp((input.Position.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
			local val = math.floor(min + (max - min) * pos)
			Fill.Size = UDim2.new(pos, 0, 1, 0)
			Knob.Position = UDim2.new(pos, 0, 0.5, 0)
			Value.Text = tostring(val)
			pcall(callback, val)
		end
	
		Button.MouseButton1Down:Connect(function()
			dragging = true
			TweenService:Create(Knob, TweenInfo.new(0.1), {Size = UDim2.new(0, 22, 0, 22)}):Play()
		end)
	
		UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = false
				TweenService:Create(Knob, TweenInfo.new(0.1), {Size = UDim2.new(0, 18, 0, 18)}):Play()
			end
		end)
	
		Button.MouseButton1Down:Connect(function(x, y) update({Position = Vector2.new(x, y)}) end)
		Button.MouseMoved:Connect(function(x, y) if dragging then update({Position = Vector2.new(x, y)}) end end)
	
		Slider.MouseEnter:Connect(function()
			TweenService:Create(Slider, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(25, 25, 25)}):Play()
			TweenService:Create(SliderStroke, TweenInfo.new(0.2), {Color = PrimaryColor}):Play()
		end)
	
		Slider.MouseLeave:Connect(function()
			TweenService:Create(Slider, TweenInfo.new(0.2), {BackgroundColor3 = ElementColor}):Play()
			TweenService:Create(SliderStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(30, 30, 30)}):Play()
		end)
	
		return Slider
	end
	
	local function CreateButton(parent, text, callback)
		local Button = Instance.new("TextButton")
		Button.Size = UDim2.new(1, -40, 0, 48)
		Button.BackgroundColor3 = ElementColor
		Button.BorderSizePixel = 0
		Button.Text = ""
		Button.ZIndex = 103
		Button.Parent = parent
	
		local ButtonCorner = Instance.new("UICorner")
		ButtonCorner.CornerRadius = UDim.new(0, 11)
		ButtonCorner.Parent = Button
	
		local ButtonStroke = Instance.new("UIStroke")
		ButtonStroke.Color = Color3.fromRGB(30, 30, 30)
		ButtonStroke.Thickness = 1
		ButtonStroke.Parent = Button
	
		local Label = Instance.new("TextLabel")
		Label.Size = UDim2.new(1, -55, 1, 0)
		Label.Position = UDim2.new(0, 16, 0, 0)
		Label.BackgroundTransparency = 1
		Label.Text = text
		Label.TextColor3 = Color3.fromRGB(230, 230, 230)
		Label.TextSize = 15
		Label.Font = Enum.Font.GothamSemibold
		Label.TextXAlignment = Enum.TextXAlignment.Left
		Label.ZIndex = 104
		Label.Parent = Button
	
		local Icon = Instance.new("TextLabel")
		Icon.Size = UDim2.new(0, 28, 0, 28)
		Icon.Position = UDim2.new(1, -38, 0.5, 0)
		Icon.AnchorPoint = Vector2.new(0, 0.5)
		Icon.BackgroundTransparency = 1
		Icon.Text = "?"
		Icon.TextColor3 = PrimaryColor
		Icon.TextSize = 14
		Icon.Font = Enum.Font.GothamBold
		Icon.ZIndex = 104
		Icon.Parent = Button
	
		Button.MouseButton1Click:Connect(function()
			TweenService:Create(Button, TweenInfo.new(0.1), {BackgroundColor3 = PrimaryColor}):Play()
			TweenService:Create(Label, TweenInfo.new(0.1), {TextColor3 = Color3.fromRGB(0, 0, 0)}):Play()
			task.wait(0.1)
			TweenService:Create(Button, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(25, 25, 25)}):Play()
			TweenService:Create(Label, TweenInfo.new(0.1), {TextColor3 = Color3.fromRGB(230, 230, 230)}):Play()
			pcall(callback)
		end)
	
		Button.MouseEnter:Connect(function()
			TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(25, 25, 25)}):Play()
			TweenService:Create(ButtonStroke, TweenInfo.new(0.2), {Color = PrimaryColor}):Play()
		end)
	
		Button.MouseLeave:Connect(function()
			TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = ElementColor}):Play()
			TweenService:Create(ButtonStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(30, 30, 30)}):Play()
		end)
	
		return Button
	end
	
	print("? UI Functions Created!")
	
	-- ==================== FOV CIRCLES FOR AIMBOT & SILENT AIM ====================
	local AimbotFOVCircle = Drawing.new("Circle")
	AimbotFOVCircle.Radius = _G.CrimsonSettings.Combat.AimbotFOV
	AimbotFOVCircle.Filled = false
	AimbotFOVCircle.Color = Color3.fromRGB(255, 0, 0)
	AimbotFOVCircle.Thickness = 2
	AimbotFOVCircle.NumSides = 64
	AimbotFOVCircle.Visible = false
	
	local SilentAimFOVCircle = Drawing.new("Circle")
	SilentAimFOVCircle.Radius = _G.CrimsonSettings.Combat.SilentAimFOV
	SilentAimFOVCircle.Filled = false
	SilentAimFOVCircle.Color = Color3.fromRGB(255, 255, 255)
	SilentAimFOVCircle.Thickness = 2
	SilentAimFOVCircle.NumSides = 64
	SilentAimFOVCircle.Visible = false
	
	-- Update FOV Circles
	task.spawn(function()
		while task.wait(0.03) do
			local camera = workspace.CurrentCamera
			if camera then
				local viewportSize = camera.ViewportSize
				local centerX = viewportSize.X / 2
				local centerY = viewportSize.Y / 2
	
				-- Aimbot FOV Circle
				if _G.CrimsonSettings.Combat.Aimbot and _G.CrimsonSettings.Combat.ShowAimbotFOV then
					AimbotFOVCircle.Position = Vector2.new(centerX, centerY)
					AimbotFOVCircle.Radius = _G.CrimsonSettings.Combat.AimbotFOV
					AimbotFOVCircle.Visible = true
				else
					AimbotFOVCircle.Visible = false
				end
	
				-- Silent Aim FOV Circle
				if _G.CrimsonSettings.Combat.SilentAim and _G.CrimsonSettings.Combat.ShowSilentAimFOV then
					SilentAimFOVCircle.Position = Vector2.new(centerX, centerY)
					SilentAimFOVCircle.Radius = _G.CrimsonSettings.Combat.SilentAimFOV
					SilentAimFOVCircle.Visible = true
				else
					SilentAimFOVCircle.Visible = false
				end
			end
		end
	end)
	
	-- ==================== AIMBOT & SILENT AIM LOGIC ====================
	local function GetClosestPlayerToCursor(fov, teamCheck, visibilityCheck)
		local closestPlayer = nil
		local closestDistance = fov
		local camera = workspace.CurrentCamera
	
		for _, plr in pairs(Players:GetPlayers()) do
			if plr == Player then continue end
			if teamCheck and plr.Team == Player.Team then continue end
	
			local character = plr.Character
			if not character then continue end
	
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if not humanoid or humanoid.Health <= 0 then continue end
	
			local head = character:FindFirstChild("Head")
			if not head then continue end
	
			local screenPos, onScreen = camera:WorldToViewportPoint(head.Position)
			if not onScreen then continue end
	
			local mousePos = UserInputService:GetMouseLocation()
			local distance = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(mousePos.X, mousePos.Y)).Magnitude
	
			if distance < closestDistance then
				if visibilityCheck then
					local rayParams = RaycastParams.new()
					rayParams.FilterDescendantsInstances = {Character}
					rayParams.FilterType = Enum.RaycastFilterType.Exclude
	
					local origin = camera.CFrame.Position
					local direction = (head.Position - origin).Unit * 1000
					local result = workspace:Raycast(origin, direction, rayParams)
	
					if result and result.Instance:IsDescendantOf(character) then
						closestPlayer = plr
						closestDistance = distance
					end
				else
					closestPlayer = plr
					closestDistance = distance
				end
			end
		end
	
		return closestPlayer
	end
	
	-- Aimbot Loop
	task.spawn(function()
		while task.wait(0.01) do
			if _G.CrimsonSettings.Combat.Aimbot then
				local target = GetClosestPlayerToCursor(
					_G.CrimsonSettings.Combat.AimbotFOV,
					_G.CrimsonSettings.Combat.AimbotTeamCheck,
					_G.CrimsonSettings.Combat.AimbotVisibilityCheck
				)
	
				if target and target.Character and target.Character:FindFirstChild("Head") then
					local camera = workspace.CurrentCamera
					local headPos = target.Character.Head.Position
					camera.CFrame = CFrame.new(camera.CFrame.Position, headPos)
				end
			end
		end
	end)
	
	-- Silent Aim Hook
	local oldNamecall
	oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
		local method = getnamecallmethod()
		local args = {...}
	
		if method == "FireServer" or method == "InvokeServer" then
			if _G.CrimsonSettings.Combat.SilentAim then
				-- Miss Chance für Anti-Cheat
				local missChance = _G.CrimsonSettings.Combat.SilentAimMissChance
				local shouldMiss = math.random(1, 100) <= missChance
	
				if not shouldMiss then
					local target = GetClosestPlayerToCursor(
						_G.CrimsonSettings.Combat.SilentAimFOV,
						_G.CrimsonSettings.Combat.SilentAimTeamCheck,
						false
					)
	
					if target and target.Character and target.Character:FindFirstChild("Head") then
						for i, arg in pairs(args) do
							if typeof(arg) == "Vector3" or typeof(arg) == "CFrame" then
								args[i] = target.Character.Head.Position
								break
							end
						end
					end
				end
			end
		end
	
		return oldNamecall(self, ...)
	end)
	
	-- ==================== ESP SYSTEM (HIGHLIGHT/GLOW) ====================
	local function CreateESP(plr)
		if _G.ESPObjects[plr] then return end
	
		local function createESPForCharacter(char)
			if not char then return end
	
			-- Erstelle Highlight für Glow-Effekt durch Wände
			local highlight = Instance.new("Highlight")
			highlight.Name = "ESP_Highlight"
			highlight.FillColor = PrimaryColor
			highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
			highlight.FillTransparency = 0.5
			highlight.OutlineTransparency = 0
			highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			highlight.Parent = char
	
			-- Erstelle BillboardGui für Name und Distance
			local hrp = char:FindFirstChild("HumanoidRootPart")
			local espGui = nil
	
			if hrp then
				espGui = Instance.new("BillboardGui")
				espGui.Name = "ESP_" .. plr.Name
				espGui.Adornee = hrp
				espGui.Size = UDim2.new(4, 0, 5, 0)
				espGui.StudsOffset = Vector3.new(0, 3, 0)
				espGui.AlwaysOnTop = true
				espGui.Parent = hrp
	
				local nameLabel = Instance.new("TextLabel")
				nameLabel.Size = UDim2.new(1, 0, 0, 20)
				nameLabel.Position = UDim2.new(0, 0, 0, -25)
				nameLabel.BackgroundTransparency = 1
				nameLabel.Text = plr.DisplayName
				nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
				nameLabel.TextSize = 14
				nameLabel.Font = Enum.Font.GothamBold
				nameLabel.TextStrokeTransparency = 0.5
				nameLabel.Parent = espGui
	
				local distLabel = Instance.new("TextLabel")
				distLabel.Size = UDim2.new(1, 0, 0, 20)
				distLabel.Position = UDim2.new(0, 0, 1, 10)
				distLabel.BackgroundTransparency = 1
				distLabel.Text = "0m"
				distLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
				distLabel.TextSize = 12
				distLabel.Font = Enum.Font.GothamMedium
				distLabel.TextStrokeTransparency = 0.5
				distLabel.Parent = espGui
	
				_G.ESPObjects[plr] = {Highlight = highlight, Gui = espGui, Name = nameLabel, Distance = distLabel}
			else
				_G.ESPObjects[plr] = {Highlight = highlight}
			end
	
			-- Update Loop
			task.spawn(function()
				while highlight and highlight.Parent do
					task.wait(0.1)
					if not _G.CrimsonSettings.Visuals.ESP then
						highlight.Enabled = false
						if espGui then espGui.Enabled = false end
						continue
					end
					if plr == Player and not _G.CrimsonSettings.Visuals.ESPShowSelf then
						highlight.Enabled = false
						if espGui then espGui.Enabled = false end
						continue
					end
	
					highlight.Enabled = true
					if espGui then espGui.Enabled = true end
	
					-- Team Color
					if _G.CrimsonSettings.Visuals.ESPTeamColor and plr.Team then
						highlight.FillColor = plr.Team.TeamColor.Color
					else
						-- Farbe basierend auf Gesundheit
						local hum = char:FindFirstChild("Humanoid")
						if hum and _G.CrimsonSettings.Visuals.ESPHealth then
							local healthPercent = hum.Health / hum.MaxHealth
							if healthPercent > 0.5 then
								highlight.FillColor = Color3.fromRGB(0, 255, 0)
							elseif healthPercent > 0.25 then
								highlight.FillColor = Color3.fromRGB(255, 255, 0)
							else
								highlight.FillColor = Color3.fromRGB(255, 0, 0)
							end
						end
					end
	
					-- Name Update
					if nameLabel then
						nameLabel.Visible = _G.CrimsonSettings.Visuals.ESPNames
					end
	
					-- Distance Update
					if espGui and _G.CrimsonSettings.Visuals.ESPDistance and hrp and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
						local dist = math.floor((hrp.Position - Player.Character.HumanoidRootPart.Position).Magnitude)
						distLabel.Text = dist .. "m"
						distLabel.Visible = true
					elseif distLabel then
						distLabel.Visible = false
					end
	
					-- Health Text Update
					local hum = char:FindFirstChild("Humanoid")
					if hum and _G.CrimsonSettings.Visuals.ESPHealth then
						local healthPercent = math.floor((hum.Health / hum.MaxHealth) * 100)
						if nameLabel then
							nameLabel.Text = plr.DisplayName .. " [" .. healthPercent .. "%]"
						end
					end
				end
			end)
		end
	
		if plr.Character then createESPForCharacter(plr.Character) end
		plr.CharacterAdded:Connect(function(char) task.wait(1) createESPForCharacter(char) end)
	end
	
	local function RemoveESP(plr)
		if _G.ESPObjects[plr] then
			if _G.ESPObjects[plr].Highlight then _G.ESPObjects[plr].Highlight:Destroy() end
			if _G.ESPObjects[plr].Gui then _G.ESPObjects[plr].Gui:Destroy() end
			_G.ESPObjects[plr] = nil
		end
	end
	
	Players.PlayerAdded:Connect(CreateESP)
	Players.PlayerRemoving:Connect(RemoveESP)
	for _, plr in pairs(Players:GetPlayers()) do CreateESP(plr) end
	
	-- ==================== FLY SYSTEM ====================
	local flyBody, flyGyro = nil, nil
	
	local function StartFly()
		if not RootPart then return end
		flyBody = Instance.new("BodyVelocity")
		flyBody.MaxForce = Vector3.new(9e9, 9e9, 9e9)
		flyBody.Velocity = Vector3.new(0, 0, 0)
		flyBody.Parent = RootPart
	
		flyGyro = Instance.new("BodyGyro")
		flyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
		flyGyro.P = 9e4
		flyGyro.Parent = RootPart
	
		_G.FlyConnection = RunService.Heartbeat:Connect(function()
			if not _G.CrimsonSettings.Player.Fly then
				if flyBody then flyBody:Destroy() flyBody = nil end
				if flyGyro then flyGyro:Destroy() flyGyro = nil end
				if _G.FlyConnection then _G.FlyConnection:Disconnect() end
				return
			end
			if not RootPart then return end
			local cam = workspace.CurrentCamera
			flyGyro.CFrame = cam.CFrame
			local velocity = Vector3.new(0, 0, 0)
			local speed = _G.CrimsonSettings.Player.FlySpeed
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then velocity = velocity + (cam.CFrame.LookVector * speed) end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then velocity = velocity - (cam.CFrame.LookVector * speed) end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then velocity = velocity - (cam.CFrame.RightVector * speed) end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then velocity = velocity + (cam.CFrame.RightVector * speed) end
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then velocity = velocity + Vector3.new(0, speed, 0) end
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then velocity = velocity - Vector3.new(0, speed, 0) end
			flyBody.Velocity = velocity
		end)
	end
	
	local function StopFly()
		_G.CrimsonSettings.Player.Fly = false
		if flyBody then flyBody:Destroy() flyBody = nil end
		if flyGyro then flyGyro:Destroy() flyGyro = nil end
		if _G.FlyConnection then _G.FlyConnection:Disconnect() end
	end
	
	-- ==================== BTOOLS ====================
	local function EnableBTools()
		local backpack = Player:FindFirstChild("Backpack")
		if not backpack then return end
	
		local moveTool = Instance.new("Tool")
		moveTool.Name = "Move"
		moveTool.RequiresHandle = false
		moveTool.Parent = backpack
		moveTool.Activated:Connect(function() if Mouse.Target then Mouse.Target.CFrame = CFrame.new(Mouse.Hit.Position) end end)
	
		local deleteTool = Instance.new("Tool")
		deleteTool.Name = "Delete"
		deleteTool.RequiresHandle = false
		deleteTool.Parent = backpack
		deleteTool.Activated:Connect(function() if Mouse.Target then Mouse.Target:Destroy() end end)
	
		local copyTool = Instance.new("Tool")
		copyTool.Name = "Copy"
		copyTool.RequiresHandle = false
		copyTool.Parent = backpack
		copyTool.Activated:Connect(function() if Mouse.Target then local clone = Mouse.Target:Clone() clone.Parent = Mouse.Target.Parent end end)
	
		print("BTools enabled!")
	end
	
	-- ==================== STEAL A BRAINROT CHEATS ====================
	task.spawn(function()
		while task.wait(0.1) do
			if _G.CrimsonSettings.Brainrot.AutoCollect then
				for _, obj in pairs(workspace:GetDescendants()) do
					if obj:IsA("Part") and (obj.Name:lower():find("coin") or obj.Name:lower():find("brainrot") or obj.Name:lower():find("orb")) then
						if obj:FindFirstChild("ClickDetector") and RootPart then
							local distance = (obj.Position - RootPart.Position).Magnitude
							if distance < 50 then
								pcall(function() fireclickdetector(obj.ClickDetector) end)
							end
						end
					end
				end
			end
	
			-- Auto Collect All (größerer Range)
			if _G.CrimsonSettings.Brainrot.AutoCollectAll then
				for _, obj in pairs(workspace:GetDescendants()) do
					if obj:IsA("Part") and (obj.Name:lower():find("coin") or obj.Name:lower():find("brainrot") or obj.Name:lower():find("orb") or obj.Name:lower():find("gem") or obj.Name:lower():find("cash")) then
						if obj:FindFirstChild("ClickDetector") and RootPart then
							local distance = (obj.Position - RootPart.Position).Magnitude
							if distance < 100 then
								pcall(function() fireclickdetector(obj.ClickDetector) end)
							end
						end
					end
				end
			end
		end
	end)
	
	task.spawn(function()
		while task.wait(5) do
			if _G.CrimsonSettings.Brainrot.AutoSell then
				for _, obj in pairs(workspace:GetDescendants()) do
					if obj:IsA("Part") and obj.Name:lower():find("sell") then
						if obj:FindFirstChild("ClickDetector") then
							pcall(function() fireclickdetector(obj.ClickDetector) end)
						end
					end
				end
			end
		end
	end)
	
	task.spawn(function()
		while task.wait(10) do
			if _G.CrimsonSettings.Brainrot.AutoRebirth then
				for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
					if remote:IsA("RemoteEvent") and remote.Name:lower():find("rebirth") then
						pcall(function() remote:FireServer() end)
					end
				end
			end
	
			-- Auto Buy Best Pet
			if _G.CrimsonSettings.Brainrot.AutoBuyPet then
				for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
					if remote:IsA("RemoteEvent") and (remote.Name:lower():find("buy") or remote.Name:lower():find("pet")) then
						pcall(function() remote:FireServer("buy") end)
					end
				end
			end
	
			-- Auto Equip Best
			if _G.CrimsonSettings.Brainrot.AutoEquipBest then
				for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
					if remote:IsA("RemoteEvent") and (remote.Name:lower():find("equip") or remote.Name:lower():find("best")) then
						pcall(function() remote:FireServer("equip") end)
					end
				end
			end
		end
	end)
	
	task.spawn(function()
		while task.wait(0.5) do
			if _G.CrimsonSettings.Brainrot.TeleportToCoins then
				local closestCoin, closestDist = nil, math.huge
				for _, obj in pairs(workspace:GetDescendants()) do
					if obj:IsA("Part") and (obj.Name:lower():find("coin") or obj.Name:lower():find("brainrot")) then
						if RootPart then
							local distance = (obj.Position - RootPart.Position).Magnitude
							if distance < closestDist and distance > 5 then
								closestCoin = obj
								closestDist = distance
							end
						end
					end
				end
				if closestCoin and RootPart then
					RootPart.CFrame = CFrame.new(closestCoin.Position + Vector3.new(0, 3, 0))
				end
			end
	
			-- Noclip für Brainrot
			if _G.CrimsonSettings.Brainrot.Noclip and Character then
				for _, part in pairs(Character:GetDescendants()) do
					if part:IsA("BasePart") and part.CanCollide then
						part.CanCollide = false
					end
				end
			end
		end
	end)
	
	print("? ESP & Systems Created!")
	
	-- ==================== CREATE TABS ====================
	for i, tab in ipairs(Tabs) do
		local TabButton = Instance.new("TextButton")
		TabButton.Name = tab.Name .. "Tab"
		TabButton.Size = UDim2.new(1, 0, 0, 52)
		TabButton.BackgroundColor3 = ElementColor
		TabButton.BorderSizePixel = 0
		TabButton.Text = ""
		TabButton.ZIndex = 103
		TabButton.Parent = SidebarScroll
	
		local TabCorner = Instance.new("UICorner")
		TabCorner.CornerRadius = UDim.new(0, 11)
		TabCorner.Parent = TabButton
	
		local TabStroke = Instance.new("UIStroke")
		TabStroke.Color = Color3.fromRGB(30, 30, 30)
		TabStroke.Thickness = 1
		TabStroke.Parent = TabButton
	
		local TabIcon = Instance.new("ImageLabel")
		TabIcon.Size = UDim2.new(0, 24, 0, 24)
		TabIcon.Position = UDim2.new(0, 14, 0.5, 0)
		TabIcon.AnchorPoint = Vector2.new(0, 0.5)
		TabIcon.BackgroundTransparency = 1
		TabIcon.Image = tab.Icon
		TabIcon.ImageColor3 = Color3.fromRGB(255, 255, 255)
		TabIcon.ZIndex = 104
		TabIcon.Parent = TabButton
	
		local TabLabel = Instance.new("TextLabel")
		TabLabel.Size = UDim2.new(1, -58, 1, 0)
		TabLabel.Position = UDim2.new(0, 48, 0, 0)
		TabLabel.BackgroundTransparency = 1
		TabLabel.Text = tab.Name
		TabLabel.TextColor3 = Color3.fromRGB(190, 190, 190)
		TabLabel.TextSize = 15
		TabLabel.Font = Enum.Font.GothamSemibold
		TabLabel.TextXAlignment = Enum.TextXAlignment.Left
		TabLabel.ZIndex = 104
		TabLabel.Parent = TabButton
	
		local TabContent = Instance.new("ScrollingFrame")
		TabContent.Name = tab.Name .. "Content"
		TabContent.Size = UDim2.new(1, 0, 1, 0)
		TabContent.BackgroundTransparency = 1
		TabContent.BorderSizePixel = 0
		TabContent.ScrollBarThickness = 5
		TabContent.ScrollBarImageColor3 = PrimaryColor
		TabContent.Visible = false
		TabContent.CanvasSize = UDim2.new(0, 0, 0, 0)
		TabContent.ZIndex = 102
		TabContent.Parent = ContentContainer
	
		local ContentLayout = Instance.new("UIListLayout")
		ContentLayout.Padding = UDim.new(0, 13)
		ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
		ContentLayout.Parent = TabContent
	
		local ContentPadding = Instance.new("UIPadding")
		ContentPadding.PaddingTop = UDim.new(0, 22)
		ContentPadding.PaddingLeft = UDim.new(0, 22)
		ContentPadding.PaddingRight = UDim.new(0, 22)
		ContentPadding.PaddingBottom = UDim.new(0, 22)
		ContentPadding.Parent = TabContent
	
		ContentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			TabContent.CanvasSize = UDim2.new(0, 0, 0, ContentLayout.AbsoluteContentSize.Y + 44)
		end)
	
		-- Disabled Overlay auf Tab Button
		local DisabledOverlay = Instance.new("Frame")
		DisabledOverlay.Name = "DisabledOverlay"
		DisabledOverlay.Size = UDim2.new(1, 0, 1, 0)
		DisabledOverlay.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
		DisabledOverlay.BackgroundTransparency = 0.3
		DisabledOverlay.BorderSizePixel = 0
		DisabledOverlay.Visible = false
		DisabledOverlay.ZIndex = 110
		DisabledOverlay.Parent = TabButton
	
		local DisabledOverlayCorner = Instance.new("UICorner")
		DisabledOverlayCorner.CornerRadius = UDim.new(0, 11)
		DisabledOverlayCorner.Parent = DisabledOverlay
	
		local DisabledOverlayText = Instance.new("TextLabel")
		DisabledOverlayText.Size = UDim2.new(1, 0, 1, 0)
		DisabledOverlayText.BackgroundTransparency = 1
		DisabledOverlayText.Text = "DISABLED"
		DisabledOverlayText.TextColor3 = Color3.fromRGB(255, 0, 0)
		DisabledOverlayText.TextSize = 14
		DisabledOverlayText.Font = Enum.Font.GothamBold
		DisabledOverlayText.ZIndex = 111
		DisabledOverlayText.Parent = DisabledOverlay
	
		TabButtons[tab.Name] = {Button = TabButton, Icon = TabIcon, Label = TabLabel, Stroke = TabStroke, DisabledOverlay = DisabledOverlay}
		TabContents[tab.Name] = TabContent
	
		-- Funktion um Disabled-Status zu aktualisieren
		_G.UpdateTabDisabledState = function(tabName, disabled)
			if TabButtons[tabName] then
				TabButtons[tabName].DisabledOverlay.Visible = disabled
				if disabled then
					TabButtons[tabName].Button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
				end
			end
		end
	
		TabButton.MouseButton1Click:Connect(function()
			-- Prüfe ob Tab disabled ist
			if _G.DisabledTabs[tab.Name] then
				-- Zeige Disabled Screen
				for name, data in pairs(TabContents) do data.Visible = false end
				WelcomeScreen.Visible = false
				DisabledScreen.Visible = false
				DisabledTabName.Text = "Tab: " .. tab.Name
				DisabledScreen.Visible = true
				return
			end
	
			for name, data in pairs(TabContents) do data.Visible = false end
			WelcomeScreen.Visible = false
			DisabledScreen.Visible = false
	
			for name, btnData in pairs(TabButtons) do
				TweenService:Create(btnData.Button, TweenInfo.new(0.2), {BackgroundColor3 = ElementColor}):Play()
				TweenService:Create(btnData.Label, TweenInfo.new(0.2), {TextColor3 = Color3.fromRGB(190, 190, 190)}):Play()
				TweenService:Create(btnData.Stroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(30, 30, 30)}):Play()
				TweenService:Create(btnData.Icon, TweenInfo.new(0.2), {ImageColor3 = Color3.fromRGB(255, 255, 255)}):Play()
			end
	
			TabContent.Visible = true
			TweenService:Create(TabButton, TweenInfo.new(0.2), {BackgroundColor3 = PrimaryColor}):Play()
			TweenService:Create(TabLabel, TweenInfo.new(0.2), {TextColor3 = Color3.fromRGB(0, 0, 0)}):Play()
			TweenService:Create(TabIcon, TweenInfo.new(0.2), {ImageColor3 = Color3.fromRGB(0, 0, 0)}):Play()
			TweenService:Create(TabStroke, TweenInfo.new(0.2), {Color = PrimaryColor}):Play()
		end)
	
		TabButton.MouseEnter:Connect(function()
			if not TabContent.Visible then
				TweenService:Create(TabButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(28, 28, 28)}):Play()
				TweenService:Create(TabStroke, TweenInfo.new(0.2), {Color = PrimaryColor}):Play()
			end
		end)
	
		TabButton.MouseLeave:Connect(function()
			if not TabContent.Visible then
				TweenService:Create(TabButton, TweenInfo.new(0.2), {BackgroundColor3 = ElementColor}):Play()
				TweenService:Create(TabStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(30, 30, 30)}):Play()
			end
		end)
	end
	
	print("? Tabs Created!")
	
	-- ==================== FILL TABS ====================
	-- COMBAT
	CreateSection(TabContents["Combat"], "Aimbot")
	CreateToggle(TabContents["Combat"], "Aimbot", false, function(enabled)
		_G.CrimsonSettings.Combat.Aimbot = enabled
	end)
	CreateSlider(TabContents["Combat"], "Aimbot FOV", 50, 500, 100, function(value)
		_G.CrimsonSettings.Combat.AimbotFOV = value
	end)
	CreateToggle(TabContents["Combat"], "Show Aimbot FOV Circle (Red)", true, function(enabled)
		_G.CrimsonSettings.Combat.ShowAimbotFOV = enabled
	end)
	CreateToggle(TabContents["Combat"], "Aimbot Team Check", true, function(enabled)
		_G.CrimsonSettings.Combat.AimbotTeamCheck = enabled
	end)
	CreateToggle(TabContents["Combat"], "Aimbot Visibility Check", false, function(enabled)
		_G.CrimsonSettings.Combat.AimbotVisibilityCheck = enabled
	end)
	CreateSection(TabContents["Combat"], "Silent Aim")
	CreateToggle(TabContents["Combat"], "Silent Aim", false, function(enabled)
		_G.CrimsonSettings.Combat.SilentAim = enabled
	end)
	CreateSlider(TabContents["Combat"], "Silent Aim FOV", 50, 500, 150, function(value)
		_G.CrimsonSettings.Combat.SilentAimFOV = value
	end)
	CreateToggle(TabContents["Combat"], "Show Silent Aim FOV Circle (White)", true, function(enabled)
		_G.CrimsonSettings.Combat.ShowSilentAimFOV = enabled
	end)
	CreateSlider(TabContents["Combat"], "Miss Chance (%)", 0, 50, 15, function(value)
		_G.CrimsonSettings.Combat.SilentAimMissChance = value
	end)
	CreateToggle(TabContents["Combat"], "Silent Aim Team Check", true, function(enabled)
		_G.CrimsonSettings.Combat.SilentAimTeamCheck = enabled
	end)
	CreateSection(TabContents["Combat"], "Melee Combat")
	CreateToggle(TabContents["Combat"], "Kill Aura", false, function(enabled)
		_G.CrimsonSettings.Combat.KillAura = enabled
	end)
	CreateSlider(TabContents["Combat"], "Kill Aura Range", 5, 50, 20, function(value)
		_G.CrimsonSettings.Combat.KillAuraRange = value
	end)
	CreateToggle(TabContents["Combat"], "Auto Attack Nearest", false, function(enabled)
		_G.CrimsonSettings.Combat.AutoAttackNearest = enabled
	end)
	CreateSection(TabContents["Combat"], "Automation")
	CreateToggle(TabContents["Combat"], "Auto Clicker", false, function(enabled)
		_G.CrimsonSettings.Combat.AutoClicker = enabled
		if enabled then
			_G.AutoClickerLoop = RunService.Heartbeat:Connect(function()
				if _G.CrimsonSettings.Combat.AutoClicker then
					mouse1click()
					task.wait(1 / _G.CrimsonSettings.Combat.ClickerCPS)
				end
			end)
		else
			if _G.AutoClickerLoop then _G.AutoClickerLoop:Disconnect() end
		end
	end)
	CreateSlider(TabContents["Combat"], "Clicker CPS", 5, 50, 20, function(value)
		_G.CrimsonSettings.Combat.ClickerCPS = value
	end)
	CreateSection(TabContents["Combat"], "Defense")
	CreateToggle(TabContents["Combat"], "Auto Heal", false, function(enabled)
		_G.CrimsonSettings.Combat.AutoHeal = enabled
	end)
	CreateToggle(TabContents["Combat"], "God Mode (Anti-Kill)", false, function(enabled)
		_G.CrimsonSettings.Combat.GodMode = enabled
	end)
	
	-- PLAYER
	CreateSection(TabContents["Player"], "Movement Controls")
	CreateSlider(TabContents["Player"], "Walk Speed", 16, 500, 16, function(value)
		_G.CrimsonSettings.Player.WalkSpeed = value
		if Humanoid then Humanoid.WalkSpeed = value end
	end)
	CreateSlider(TabContents["Player"], "Jump Power", 50, 500, 50, function(value)
		_G.CrimsonSettings.Player.JumpPower = value
		if Humanoid then Humanoid.JumpPower = value end
	end)
	CreateSection(TabContents["Player"], "Special Abilities")
	CreateToggle(TabContents["Player"], "Infinite Jump", false, function(enabled)
		_G.CrimsonSettings.Player.InfiniteJump = enabled
		if enabled then
			_G.InfiniteJumpConnection = UserInputService.JumpRequest:Connect(function()
				if Humanoid then Humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end
			end)
		else
			if _G.InfiniteJumpConnection then _G.InfiniteJumpConnection:Disconnect() end
		end
	end)
	CreateToggle(TabContents["Player"], "No Clip", false, function(enabled)
		_G.CrimsonSettings.Player.NoClip = enabled
	end)
	CreateToggle(TabContents["Player"], "Fly Mode (WASD + Space/Shift)", false, function(enabled)
		_G.CrimsonSettings.Player.Fly = enabled
		if enabled then StartFly() else StopFly() end
	end)
	CreateSlider(TabContents["Player"], "Fly Speed", 10, 200, 50, function(value)
		_G.CrimsonSettings.Player.FlySpeed = value
	end)
	CreateToggle(TabContents["Player"], "Super Speed (200)", false, function(enabled)
		_G.CrimsonSettings.Player.SuperSpeed = enabled
		if enabled and Humanoid then Humanoid.WalkSpeed = 200 else if Humanoid then Humanoid.WalkSpeed = 16 end end
	end)
	CreateToggle(TabContents["Player"], "Super Jump (200)", false, function(enabled)
		_G.CrimsonSettings.Player.SuperJump = enabled
		if enabled and Humanoid then Humanoid.JumpPower = 200 else if Humanoid then Humanoid.JumpPower = 50 end end
	end)
	CreateSection(TabContents["Player"], "Character")
	CreateToggle(TabContents["Player"], "Invisible", false, function(enabled)
		_G.CrimsonSettings.Player.Invisible = enabled
		if enabled and Character then
			for _, part in pairs(Character:GetDescendants()) do
				if part:IsA("BasePart") then
					part.Transparency = 1
				elseif part:IsA("Decal") then
					part.Transparency = 1
				end
			end
		elseif Character then
			for _, part in pairs(Character:GetDescendants()) do
				if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
					part.Transparency = 0
				elseif part:IsA("Decal") then
					part.Transparency = 0
				end
			end
		end
	end)
	CreateToggle(TabContents["Player"], "God Mode", false, function(enabled)
		_G.CrimsonSettings.Player.GodMode = enabled
		if enabled and Humanoid then
			Humanoid.MaxHealth = math.huge
			Humanoid.Health = math.huge
		end
	end)
	CreateButton(TabContents["Player"], "Reset Character", function()
		if Character then Character:BreakJoints() end
	end)
	CreateButton(TabContents["Player"], "Full Heal", function()
		if Humanoid then
			Humanoid.Health = Humanoid.MaxHealth
			_G.AdminNotify("Heal", "Fully healed!", 2)
		end
	end)
	
	-- VISUALS
	CreateSection(TabContents["Visuals"], "Player ESP (Glow through Walls)")
	CreateToggle(TabContents["Visuals"], "Enable ESP (Glow)", false, function(enabled)
		_G.CrimsonSettings.Visuals.ESP = enabled
	end)
	CreateToggle(TabContents["Visuals"], "Show Self (Glow)", true, function(enabled)
		_G.CrimsonSettings.Visuals.ESPShowSelf = enabled
	end)
	CreateSection(TabContents["Visuals"], "ESP Display Options")
	CreateToggle(TabContents["Visuals"], "Show Name", true, function(enabled)
		_G.CrimsonSettings.Visuals.ESPNames = enabled
	end)
	CreateToggle(TabContents["Visuals"], "Show Distance", true, function(enabled)
		_G.CrimsonSettings.Visuals.ESPDistance = enabled
	end)
	CreateToggle(TabContents["Visuals"], "Show Health", true, function(enabled)
		_G.CrimsonSettings.Visuals.ESPHealth = enabled
	end)
	CreateToggle(TabContents["Visuals"], "Show Health Bar", true, function(enabled)
		_G.CrimsonSettings.Visuals.ESPHealthBar = enabled
	end)
	CreateToggle(TabContents["Visuals"], "Show Team Color", true, function(enabled)
		_G.CrimsonSettings.Visuals.ESPTeamColor = enabled
	end)
	CreateSection(TabContents["Visuals"], "Rendering")
	CreateToggle(TabContents["Visuals"], "Fullbright", false, function(enabled)
		_G.CrimsonSettings.Visuals.Fullbright = enabled
		if enabled then
			Lighting.Brightness = 3
			Lighting.GlobalShadows = false
			Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
		else
			Lighting.Brightness = 1
			Lighting.GlobalShadows = true
			Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
		end
	end)
	CreateSlider(TabContents["Visuals"], "Field of View", 70, 120, 70, function(value)
		if workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView = value end
	end)
	CreateToggle(TabContents["Visuals"], "Remove Fog", false, function(enabled)
		if enabled then
			Lighting.FogEnd = 100000
			Lighting.FogStart = 0
		else
			Lighting.FogEnd = 1000
			Lighting.FogStart = 0
		end
	end)
	CreateToggle(TabContents["Visuals"], "No Skyboxes (Blue Sky)", false, function(enabled)
		if enabled then
			Lighting.Sky.SkyboxBk = "rbxassetid://1234567890"
			Lighting.Sky.SkyboxDn = "rbxassetid://1234567890"
			Lighting.Sky.SkyboxFt = "rbxassetid://1234567890"
			Lighting.Sky.SkyboxLf = "rbxassetid://1234567890"
			Lighting.Sky.SkyboxRt = "rbxassetid://1234567890"
			Lighting.Sky.SkyboxUp = "rbxassetid://1234567890"
		end
	end)
	
	-- TELEPORT
	CreateSection(TabContents["Teleport"], "Mouse Teleport Tool")
	CreateToggle(TabContents["Teleport"], "Enable Mouse Teleport Tool", false, function(enabled)
		_G.CrimsonSettings.Teleport.MouseTeleportTool = enabled
		if enabled then
			-- Erstelle Teleport Tool
			local backpack = Player:FindFirstChild("Backpack")
			if not backpack then return end
	
			local teleportTool = Instance.new("Tool")
			teleportTool.Name = "MouseTeleport"
			teleportTool.RequiresHandle = false
			teleportTool.Parent = backpack
	
			teleportTool.Equipped:Connect(function()
				_G.AdminNotify("Teleport Tool", "Click anywhere to teleport!", 3)
			end)
	
			teleportTool.Activated:Connect(function()
				if Mouse.Hit and RootPart then
					RootPart.CFrame = CFrame.new(Mouse.Hit.Position + Vector3.new(0, 3, 0))
				end
			end)
	
			_G.TeleportTool = teleportTool
			_G.AdminNotify("Teleport Tool", "Tool added to backpack! Equip and click to teleport.", 4)
		else
			-- Entferne Tool
			if _G.TeleportTool then
				_G.TeleportTool:Destroy()
				_G.TeleportTool = nil
			end
		end
	end)
	
	CreateSection(TabContents["Teleport"], "Player Teleport")
	CreateButton(TabContents["Teleport"], "Teleport to Random Player", function()
		local players = Players:GetPlayers()
		local target = nil
		for _, plr in pairs(players) do
			if plr ~= Player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
				target = plr
				break
			end
		end
		if target and RootPart then
			RootPart.CFrame = target.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
			_G.AdminNotify("Teleport", "Teleported to " .. target.Name, 2)
		else
			_G.AdminNotify("Error", "No players found!", 2)
		end
	end)
	
	CreateButton(TabContents["Teleport"], "Teleport to Highest Point", function()
		if RootPart then
			RootPart.CFrame = CFrame.new(RootPart.Position + Vector3.new(0, 500, 0))
			_G.AdminNotify("Teleport", "Teleported to highest point!", 2)
		end
	end)
	
	-- MISC
	CreateSection(TabContents["Misc"], "Trolling")
	CreateToggle(TabContents["Misc"], "Auto Fling Nearby Players", false, function(enabled)
		_G.CrimsonSettings.Misc.AutoFling = enabled
		if enabled then
			_G.FlingConnection = RunService.Heartbeat:Connect(function()
				if not _G.CrimsonSettings.Misc.AutoFling then return end
				for _, plr in pairs(Players:GetPlayers()) do
					if plr ~= Player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
						local theirHRP = plr.Character.HumanoidRootPart
						local distance = (theirHRP.Position - RootPart.Position).Magnitude
						if distance < 15 then
							local flingDirection = (theirHRP.Position - RootPart.Position).Unit
							theirHRP.AssemblyLinearVelocity = flingDirection * 500 + Vector3.new(0, 200, 0)
						end
					end
				end
			end)
		else
			if _G.FlingConnection then _G.FlingConnection:Disconnect() end
		end
	end)
	CreateToggle(TabContents["Misc"], "Spin Bot", false, function(enabled)
		_G.CrimsonSettings.Misc.SpinBot = enabled
		if enabled then
			_G.SpinBotConnection = RunService.Heartbeat:Connect(function()
				if RootPart and _G.CrimsonSettings.Misc.SpinBot then
					RootPart.CFrame = RootPart.CFrame * CFrame.Angles(0, math.rad(50), 0)
				end
			end)
		else
			if _G.SpinBotConnection then _G.SpinBotConnection:Disconnect() end
		end
	end)
	CreateSection(TabContents["Misc"], "Utilities")
	CreateToggle(TabContents["Misc"], "Anti-AFK", false, function(enabled)
		_G.CrimsonSettings.Misc.AntiAFK = enabled
		if enabled then
			local VirtualUser = game:GetService("VirtualUser")
			_G.AntiAFKConnection = Player.Idled:Connect(function()
				VirtualUser:CaptureController()
				VirtualUser:ClickButton2(Vector2.new())
			end)
		else
			if _G.AntiAFKConnection then _G.AntiAFKConnection:Disconnect() end
		end
	end)
	CreateToggle(TabContents["Misc"], "Enable BTools", false, function(enabled)
		_G.CrimsonSettings.Misc.BTools = enabled
		if enabled then EnableBTools() end
	end)
	CreateToggle(TabContents["Misc"], "Auto Click (Click All)", false, function(enabled)
		_G.CrimsonSettings.Misc.AutoClickAll = enabled
	end)
	CreateSection(TabContents["Misc"], "Server")
	CreateButton(TabContents["Misc"], "Rejoin Server", function()
		game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, Player)
	end)
	CreateButton(TabContents["Misc"], "Server Hop (Random Server)", function()
		game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, Player)
	end)
	CreateButton(TabContents["Misc"], "Copy Game ID", function()
		setclipboard(tostring(game.PlaceId))
		_G.AdminNotify("Copied", "Game ID copied to clipboard!", 2)
	end)
	CreateButton(TabContents["Misc"], "Copy Server ID", function()
		setclipboard(tostring(game.JobId))
		_G.AdminNotify("Copied", "Server ID copied to clipboard!", 2)
	end)
	
	-- BRAINROT
	CreateSection(TabContents["Brainrot"], "Auto Collection")
	CreateToggle(TabContents["Brainrot"], "Auto Collect Coins/Brainrot/Orbs", false, function(enabled)
		_G.CrimsonSettings.Brainrot.AutoCollect = enabled
	end)
	CreateToggle(TabContents["Brainrot"], "Auto Sell", false, function(enabled)
		_G.CrimsonSettings.Brainrot.AutoSell = enabled
	end)
	CreateToggle(TabContents["Brainrot"], "Teleport to Nearest Coin", false, function(enabled)
		_G.CrimsonSettings.Brainrot.TeleportToCoins = enabled
	end)
	CreateToggle(TabContents["Brainrot"], "Auto Collect All Items (50m Range)", false, function(enabled)
		_G.CrimsonSettings.Brainrot.AutoCollectAll = enabled
	end)
	CreateSection(TabContents["Brainrot"], "Progression")
	CreateToggle(TabContents["Brainrot"], "Auto Rebirth", false, function(enabled)
		_G.CrimsonSettings.Brainrot.AutoRebirth = enabled
	end)
	CreateToggle(TabContents["Brainrot"], "Auto Upgrade", false, function(enabled)
		_G.CrimsonSettings.Brainrot.AutoUpgrade = enabled
	end)
	CreateToggle(TabContents["Brainrot"], "Auto Buy Best Pet", false, function(enabled)
		_G.CrimsonSettings.Brainrot.AutoBuyPet = enabled
	end)
	CreateToggle(TabContents["Brainrot"], "Auto Equip Best Brainrot", false, function(enabled)
		_G.CrimsonSettings.Brainrot.AutoEquipBest = enabled
	end)
	CreateSection(TabContents["Brainrot"], "Movement Boosts")
	CreateToggle(TabContents["Brainrot"], "Walk Speed Boost (100)", false, function(enabled)
		_G.CrimsonSettings.Brainrot.WalkSpeedBoost = enabled
		if enabled and Humanoid then Humanoid.WalkSpeed = 100 else if Humanoid then Humanoid.WalkSpeed = 16 end end
	end)
	CreateToggle(TabContents["Brainrot"], "Super Jump (150)", false, function(enabled)
		_G.CrimsonSettings.Brainrot.SuperJump = enabled
		if enabled and Humanoid then Humanoid.JumpPower = 150 else if Humanoid then Humanoid.JumpPower = 50 end end
	end)
	CreateToggle(TabContents["Brainrot"], "Noclip (Walk through walls)", false, function(enabled)
		_G.CrimsonSettings.Brainrot.Noclip = enabled
	end)
	CreateToggle(TabContents["Brainrot"], "Fly Mode", false, function(enabled)
		_G.CrimsonSettings.Brainrot.Fly = enabled
		if enabled then StartFly() else StopFly() end
	end)
	CreateSection(TabContents["Brainrot"], "Farm Mode")
	CreateToggle(TabContents["Brainrot"], "Farm Mode (Auto everything)", false, function(enabled)
		_G.CrimsonSettings.Brainrot.FarmMode = enabled
		if enabled then
			_G.CrimsonSettings.Brainrot.AutoCollect = true
			_G.CrimsonSettings.Brainrot.AutoSell = true
			_G.CrimsonSettings.Brainrot.AutoRebirth = true
			_G.AdminNotify("Farm Mode", "All auto features enabled!", 3)
		else
			_G.CrimsonSettings.Brainrot.AutoCollect = false
			_G.CrimsonSettings.Brainrot.AutoSell = false
			_G.CrimsonSettings.Brainrot.AutoRebirth = false
			_G.AdminNotify("Farm Mode", "All auto features disabled!", 3)
		end
	end)
	CreateSection(TabContents["Brainrot"], "Instant Actions")
	CreateButton(TabContents["Brainrot"], "Collect All Nearby Items", function()
		local count = 0
		for _, obj in pairs(workspace:GetDescendants()) do
			if obj:IsA("Part") and (obj.Name:lower():find("coin") or obj.Name:lower():find("brainrot") or obj.Name:lower():find("orb") or obj.Name:lower():find("gem")) then
				if obj:FindFirstChild("ClickDetector") and RootPart then
					local distance = (obj.Position - RootPart.Position).Magnitude
					if distance < 100 then
						pcall(function() fireclickdetector(obj.ClickDetector) end)
						count = count + 1
					end
				end
			end
		end
		_G.AdminNotify("Collect", "Collected " .. count .. " items!", 2)
	end)
	CreateButton(TabContents["Brainrot"], "Instant Rebirth", function()
		for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
			if remote:IsA("RemoteEvent") and remote.Name:lower():find("rebirth") then
				pcall(function() remote:FireServer() end)
			end
		end
		_G.AdminNotify("Rebirth", "Rebirth triggered!", 2)
	end)
	CreateButton(TabContents["Brainrot"], "Teleport to Sell Area", function()
		for _, obj in pairs(workspace:GetDescendants()) do
			if obj:IsA("Part") and (obj.Name:lower():find("sell") or obj.Name:lower():find("cash")) then
				if RootPart then
					RootPart.CFrame = obj.CFrame + Vector3.new(0, 5, 0)
					_G.AdminNotify("Teleport", "Teleported to sell area!", 2)
					break
				end
			end
		end
	end)
	
	-- SETTINGS
	CreateSection(TabContents["Settings"], "Interface")
	CreateSlider(TabContents["Settings"], "UI Scale", 70, 130, 100, function(value)
		local scale = value / 100
		MainFrame.Size = UDim2.new(0, 950 * scale, 0, 650 * scale)
	end)
	CreateButton(TabContents["Settings"], "Reset Position", function()
		MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
		_G.AdminNotify("UI", "Position reset!", 2)
	end)
	CreateSection(TabContents["Settings"], "Danger Zone")
	CreateButton(TabContents["Settings"], "Destroy GUI", function()
		ScreenGui:Destroy()
		if Blur then Blur:Destroy() end
		for _, esp in pairs(_G.ESPObjects) do if esp.Gui then esp.Gui:Destroy() end end
		if NotificationGui then NotificationGui:Destroy() end
	end)
	
	print("? Tab Content Filled!")
	
	-- ADMIN PANEL (Nur für Admins)
	if IS_ADMIN then
		CreateSection(TabContents["Admin"], "Tab Management")
	
		for _, tab in ipairs({"Combat", "Player", "Visuals", "Teleport", "Misc", "Brainrot"}) do
			CreateToggle(TabContents["Admin"], "Enable " .. tab .. " Tab", true, function(enabled)
				_G.CrimsonSettings.Admin.TabsDisabled[tab] = not enabled
				-- Setze Tab auf disabled/enabled
				if _G.SetTabDisabled then
					_G.SetTabDisabled(tab, not enabled)
				end
				if not enabled then
					_G.AdminNotify("Tab Disabled", tab .. " tab has been disabled globally", 3)
				else
					_G.AdminNotify("Tab Enabled", tab .. " tab has been enabled globally", 3)
				end
			end)
		end
	
		CreateSection(TabContents["Admin"], "Broadcast Messages")
	
		CreateButton(TabContents["Admin"], "Send Test Broadcast", function()
			_G.AdminNotify("Admin Broadcast", "This is a test notification!", 5)
			if _G.SendBroadcast then _G.SendBroadcast("Broadcast", "Test broadcast from admin!") end
		end)
	
		CreateButton(TabContents["Admin"], "Send Warning to All", function()
			_G.AdminNotify("Warning", "Please follow the rules!", 7)
			if _G.SendBroadcast then _G.SendBroadcast("Warning", "WARNING: Please follow the rules!") end
		end)
	
		CreateButton(TabContents["Admin"], "Send Update Message", function()
			_G.AdminNotify("Update", "New version available!", 10)
			if _G.SendBroadcast then _G.SendBroadcast("Broadcast", "UPDATE: New version available!") end
		end)
	
		CreateSection(TabContents["Admin"], "Statistics")
	
		local statsText = Instance.new("TextLabel")
		statsText.Size = UDim2.new(1, -40, 0, 150)
		statsText.BackgroundColor3 = ElementColor
		statsText.BorderSizePixel = 0
		statsText.Text = string.format([[Total Players: %d
	Your UserID: %d
	Admin Level: OWNER
	Game PlaceID: %d
	Version: 2.0 Admin
	
	Full Control Active]], #Players:GetPlayers(), Player.UserId, game.PlaceId)
		statsText.TextColor3 = Color3.fromRGB(200, 200, 200)
		statsText.TextSize = 14
		statsText.Font = Enum.Font.GothamMedium
		statsText.TextXAlignment = Enum.TextXAlignment.Left
		statsText.TextYAlignment = Enum.TextYAlignment.Top
		statsText.ZIndex = 103
		statsText.Parent = TabContents["Admin"]
	
		local statsCorner = Instance.new("UICorner")
		statsCorner.CornerRadius = UDim.new(0, 11)
		statsCorner.Parent = statsText
	
		local statsPadding = Instance.new("UIPadding")
		statsPadding.PaddingTop = UDim.new(0, 15)
		statsPadding.PaddingLeft = UDim.new(0, 15)
		statsPadding.Parent = statsText
	end
	
	print("? Admin Panel Created!")
	
	-- ==================== MENU TOGGLE ====================
	local MenuOpen = false
	
	local function OpenMenu()
		if MenuOpen then return end
		MenuOpen = true
		MainFrame.Visible = true
		MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
		MainFrame.Size = UDim2.new(0, 950, 0, 650)
		MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	
		TweenService:Create(Blur, TweenInfo.new(0.5), {Size = 15}):Play()
		TweenService:Create(ToggleBtnGlow, TweenInfo.new(0.3), {ImageTransparency = 0.7}):Play()
		print("Menu opened!")
	end
	
	local function CloseMenu()
		if not MenuOpen then return end
		MenuOpen = false
	
		TweenService:Create(Blur, TweenInfo.new(0.3), {Size = 0}):Play()
		TweenService:Create(ToggleBtnGlow, TweenInfo.new(0.3), {ImageTransparency = 0.5}):Play()
	
		MainFrame.Visible = false
		WelcomeScreen.Visible = true
		DisabledScreen.Visible = false
		for _, data in pairs(TabContents) do data.Visible = false end
		for name, btnData in pairs(TabButtons) do
			TweenService:Create(btnData.Button, TweenInfo.new(0.2), {BackgroundColor3 = ElementColor}):Play()
			TweenService:Create(btnData.Label, TweenInfo.new(0.2), {TextColor3 = Color3.fromRGB(190, 190, 190)}):Play()
			TweenService:Create(btnData.Stroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(30, 30, 30)}):Play()
			TweenService:Create(btnData.Icon, TweenInfo.new(0.2), {ImageColor3 = Color3.fromRGB(255, 255, 255)}):Play()
		end
		print("Menu closed!")
	end
	
	ToggleBtn.MouseButton1Click:Connect(function()
		if MenuOpen then CloseMenu() else OpenMenu() end
	end)
	
	CloseBtn.MouseButton1Click:Connect(CloseMenu)
	
	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed then return end
		if input.KeyCode == Enum.KeyCode.RightShift or input.KeyCode == Enum.KeyCode.RightControl then
			if MenuOpen then CloseMenu() else OpenMenu() end
		end
	end)
	
	-- Draggable
	local Dragging = false
	local DragInput, DragStart, StartPos
	
	TopBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			Dragging = true
			DragStart = input.Position
			StartPos = MainFrame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then Dragging = false end
			end)
		end
	end)
	
	TopBar.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement then DragInput = input end
	end)
	
	UserInputService.InputChanged:Connect(function(input)
		if input == DragInput and Dragging then
			local Delta = input.Position - DragStart
			MainFrame.Position = UDim2.new(StartPos.X.Scale, StartPos.X.Offset + Delta.X, StartPos.Y.Scale, StartPos.Y.Offset + Delta.Y)
		end
	end)
	
	-- Hover Effects
	ToggleBtn.MouseEnter:Connect(function()
		TweenService:Create(ToggleBtn, TweenInfo.new(0.3), {Size = UDim2.new(0, 80, 0, 80)}):Play()
		TweenService:Create(ToggleBtnGlow, TweenInfo.new(0.3), {ImageTransparency = 0.2}):Play()
	end)
	
	ToggleBtn.MouseLeave:Connect(function()
		TweenService:Create(ToggleBtn, TweenInfo.new(0.3), {Size = UDim2.new(0, 70, 0, 70)}):Play()
		if not MenuOpen then TweenService:Create(ToggleBtnGlow, TweenInfo.new(0.3), {ImageTransparency = 0.5}):Play() end
	end)
	
	CloseBtn.MouseEnter:Connect(function()
		TweenService:Create(CloseBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(255, 60, 60)}):Play()
		TweenService:Create(CloseBtnIcon, TweenInfo.new(0.2), {Rotation = 90}):Play()
	end)
	
	CloseBtn.MouseLeave:Connect(function()
		TweenService:Create(CloseBtn, TweenInfo.new(0.2), {BackgroundColor3 = ElementColor}):Play()
		TweenService:Create(CloseBtnIcon, TweenInfo.new(0.2), {Rotation = 0}):Play()
	end)
	
	print("? Menu Toggle Created!")
	
	-- ==================== RUNTIME LOOPS ====================
	RunService.Stepped:Connect(function()
		if _G.CrimsonSettings.Player.NoClip and Character then
			for _, part in pairs(Character:GetDescendants()) do
				if part:IsA("BasePart") and part.CanCollide then part.CanCollide = false end
			end
		end
	
		-- Kill Aura
		if _G.CrimsonSettings.Combat.KillAura and Character and RootPart then
			local range = _G.CrimsonSettings.Combat.KillAuraRange
			for _, plr in pairs(Players:GetPlayers()) do
				if plr ~= Player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
					local theirHRP = plr.Character.HumanoidRootPart
					local theirHum = plr.Character:FindFirstChild("Humanoid")
					local distance = (theirHRP.Position - RootPart.Position).Magnitude
					if distance < range and theirHum and theirHum.Health > 0 then
						-- Attack
						pcall(function()
							local args = {[1] = theirHRP}
							for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
								if remote:IsA("RemoteEvent") and (remote.Name:lower():find("attack") or remote.Name:lower():find("damage") or remote.Name:lower():find("hit")) then
									remote:FireServer(unpack(args))
								end
							end
						end)
					end
				end
			end
		end
	
		-- Auto Attack Nearest
		if _G.CrimsonSettings.Combat.AutoAttackNearest and Character and RootPart then
			local nearestPlr, nearestDist = nil, math.huge
			for _, plr in pairs(Players:GetPlayers()) do
				if plr ~= Player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
					local theirHRP = plr.Character.HumanoidRootPart
					local distance = (theirHRP.Position - RootPart.Position).Magnitude
					if distance < nearestDist then
						nearestPlr = plr
						nearestDist = distance
					end
				end
			end
			if nearestPlr and nearestDist < 30 then
				pcall(function()
					local args = {[1] = nearestPlr.Character.HumanoidRootPart}
					for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
						if remote:IsA("RemoteEvent") and (remote.Name:lower():find("attack") or remote.Name:lower():find("damage")) then
							remote:FireServer(unpack(args))
						end
					end
				end)
			end
		end
	
		-- Auto Heal
		if _G.CrimsonSettings.Combat.AutoHeal and Humanoid then
			if Humanoid.Health < Humanoid.MaxHealth * 0.5 then
				Humanoid.Health = Humanoid.MaxHealth
			end
		end
	
		-- God Mode
		if _G.CrimsonSettings.Combat.GodMode and Humanoid then
			if Humanoid.Health < Humanoid.MaxHealth then
				Humanoid.Health = Humanoid.MaxHealth
			end
		end
	
		-- Auto Click All (Misc)
		if _G.CrimsonSettings.Misc.AutoClickAll then
			for _, obj in pairs(workspace:GetDescendants()) do
				if obj:IsA("Part") and obj:FindFirstChild("ClickDetector") and RootPart then
					local distance = (obj.Position - RootPart.Position).Magnitude
					if distance < 20 then
						pcall(function() fireclickdetector(obj.ClickDetector) end)
					end
				end
			end
		end
	end)
	
	RunService.Heartbeat:Connect(function()
		if Humanoid then
			if _G.CrimsonSettings.Player.WalkSpeed ~= 16 then Humanoid.WalkSpeed = _G.CrimsonSettings.Player.WalkSpeed end
			if _G.CrimsonSettings.Player.JumpPower ~= 50 then Humanoid.JumpPower = _G.CrimsonSettings.Player.JumpPower end
		end
	end)
	
	Player.CharacterAdded:Connect(function(char)
		Character = char
		Humanoid = char:WaitForChild("Humanoid")
		RootPart = char:WaitForChild("HumanoidRootPart")
		task.wait(1)
		CreateESP(Player)
	end)
	
	-- ==================== ANIMATIONS ====================
	task.spawn(function()
		while task.wait(2) do
			if not MenuOpen then
				TweenService:Create(ToggleBtnGlow, TweenInfo.new(1, Enum.EasingStyle.Sine), {ImageTransparency = 0.2}):Play()
				task.wait(1)
				TweenService:Create(ToggleBtnGlow, TweenInfo.new(1, Enum.EasingStyle.Sine), {ImageTransparency = 0.5}):Play()
			end
		end
	end)
	
	task.spawn(function()
		while task.wait(0.05) do
			if ProfileGlow and ProfileGlow.Parent then ProfileGlow.Rotation = ProfileGlow.Rotation + 1 end
		end
	end)
	
	task.spawn(function()
		while task.wait(1.5) do
			if StatusDot and StatusDot.Parent then
				TweenService:Create(StatusDot, TweenInfo.new(0.75), {BackgroundColor3 = Color3.fromRGB(200, 0, 0)}):Play()
				task.wait(0.75)
				TweenService:Create(StatusDot, TweenInfo.new(0.75), {BackgroundColor3 = PrimaryColor}):Play()
			end
		end
	end)
	
	-- ==================== STARTUP ====================
	task.wait(2)
	if IS_ADMIN then
		_G.AdminNotify("Admin Panel", "Welcome! Full control panel is active.", 5)
	else
		_G.AdminNotify("Welcome", "CRIMSON EXECUTOR v2.0 loaded!\n\nPress RIGHT SHIFT or click the red button to open.", 5)
	end
	
	print("?? ==========================================")
	print("?? CRIMSON EXECUTOR v2.0 - LOADED ?")
	print(IS_ADMIN and "?? ADMIN MODE: ACTIVE ??" or "?? USER MODE: ACTIVE ?")
	print("?? Press RIGHT SHIFT, RIGHT CONTROL or click red button")
	print("?? ==========================================")
end
coroutine.wrap(AAWE_fake_script)()

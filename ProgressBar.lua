-- LocalScript inside StarterPlayerScripts
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create HUD ScreenGui
local hud = Instance.new("ScreenGui")
hud.Name = "XP_HUD"
hud.ResetOnSpawn = false
hud.Parent = playerGui

-- Background frame (container for XP bar)
local bg = Instance.new("Frame")
bg.Size = UDim2.new(0.4, 0, 0.07, 0) -- 40% width, 7% height
bg.Position = UDim2.new(0.3, 0, 0.92, 0) -- bottom center
bg.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
bg.BorderSizePixel = 0
bg.Parent = hud

-- Rounded corners
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = bg

-- XP progress bar background
local xpBg = Instance.new("Frame")
xpBg.Size = UDim2.new(1, -10, 0.5, 0)
xpBg.Position = UDim2.new(0.5, 0, 0.5, 0)
xpBg.AnchorPoint = Vector2.new(0.5, 0.5)
xpBg.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
xpBg.BorderSizePixel = 0
xpBg.Parent = bg

local xpCorner = Instance.new("UICorner")
xpCorner.CornerRadius = UDim.new(0, 10)
xpCorner.Parent = xpBg

-- XP fill bar
local xpFill = Instance.new("Frame")
xpFill.Size = UDim2.new(0, 0, 1, 0) -- starts empty
xpFill.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
xpFill.BorderSizePixel = 0
xpFill.Parent = xpBg

local fillCorner = Instance.new("UICorner")
fillCorner.CornerRadius = UDim.new(0, 10)
fillCorner.Parent = xpFill

-- Level label (left side)
local levelLabel = Instance.new("TextLabel")
levelLabel.Size = UDim2.new(0.25, 0, 0.5, 0)
levelLabel.Position = UDim2.new(0.02, 0, 0.1, 0)
levelLabel.BackgroundTransparency = 1
levelLabel.TextScaled = true
levelLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
levelLabel.TextXAlignment = Enum.TextXAlignment.Left
levelLabel.Text = "Level: 1"
levelLabel.Parent = bg

-- XP label (centered on bar)
local xpLabel = Instance.new("TextLabel")
xpLabel.Size = UDim2.new(1, 0, 1, 0)
xpLabel.BackgroundTransparency = 1
xpLabel.TextScaled = true
xpLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
xpLabel.Text = "XP: 0/500"
xpLabel.Parent = xpBg

-- Update function
local function updateHUD()
	local leaderstats = player:FindFirstChild("leaderstats")
	if not leaderstats then return end

	local xp = leaderstats:WaitForChild("XP")
	local level = leaderstats:WaitForChild("Level")

	local function refresh()
		local needed = level.Value * 500
		local percent = math.clamp(xp.Value / needed, 0, 1)
		xpFill.Size = UDim2.new(percent, 0, 1, 0)
		levelLabel.Text = "Level: " .. level.Value
		xpLabel.Text = "XP: " .. xp.Value .. "/" .. needed
	end

	xp:GetPropertyChangedSignal("Value"):Connect(refresh)
	level:GetPropertyChangedSignal("Value"):Connect(refresh)

	-- Initial set
	refresh()
end

-- Wait for leaderstats to exist then update
player:WaitForChild("leaderstats")
updateHUD()

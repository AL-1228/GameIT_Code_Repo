-- Script inside AchievementBoard > SurfaceGui
local surfaceGui = script.Parent
local Players = game:GetService("Players")
local BadgeService = game:GetService("BadgeService")

-- Badge IDs
local badgeIds = {
	Peak = 3359101564293165,            -- Hard
	["Kinda Mid"] = 2736776558926977,  -- Medium
	Hatchling = 906396605245063        -- Easy
}

-- Ordered badges with medals (hardest first)
local badgeOrder = {
	{ Name = "Peak", Medal = "??" },
	{ Name = "Kinda Mid", Medal = "??" },
	{ Name = "Hatchling", Medal = "??" }
}

-- Clear old GUI
local function clearGui()
	for _, child in ipairs(surfaceGui:GetChildren()) do
		if child:IsA("TextLabel") then
			child:Destroy()
		end
	end
end

-- Update achievements
local function updateAchievements()
	clearGui()

	local player = Players:GetPlayers()[1] -- shows first player (since Script can't use LocalPlayer)
	if not player then return end

	-- Title
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0.15, 0)
	title.Position = UDim2.new(0, 0, 0, 0)
	title.BackgroundTransparency = 1
	title.TextScaled = true
	title.TextColor3 = Color3.fromRGB(255, 215, 0)
	title.Font = Enum.Font.SourceSansBold
	title.Text = "?? Achievements ??"
	title.Parent = surfaceGui

	-- Player name
	local nameLabel = Instance.new("TextLabel")
	nameLabel.Size = UDim2.new(1, 0, 0.1, 0)
	nameLabel.Position = UDim2.new(0, 0, 0.15, 0)
	nameLabel.BackgroundTransparency = 1
	nameLabel.TextScaled = true
	nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	nameLabel.Font = Enum.Font.SourceSansBold
	nameLabel.Text = player.Name
	nameLabel.Parent = surfaceGui

	-- Badge rows
	local y = 0.25
	for _, badgeData in ipairs(badgeOrder) do
		local badgeName = badgeData.Name
		local medal = badgeData.Medal
		local badgeId = badgeIds[badgeName]
		local hasBadge = false

		local success, result = pcall(function()
			return BadgeService:UserHasBadgeAsync(player.UserId, badgeId)
		end)
		if success and result then hasBadge = true end

		local row = Instance.new("TextLabel")
		row.Size = UDim2.new(1, 0, 0.08, 0)
		row.Position = UDim2.new(0, 0, y, 0)
		row.BackgroundTransparency = 1
		row.TextScaled = true
		row.TextColor3 = Color3.fromRGB(255, 255, 255)
		row.Font = Enum.Font.SourceSans
		row.Text = medal .. " " .. badgeName .. ": " .. (hasBadge and "?" or "-")
		row.Parent = surfaceGui

		y += 0.08
	end
end

-- Run once, refresh every 10s
updateAchievements()
while true do
	task.wait(10)
	updateAchievements()
end

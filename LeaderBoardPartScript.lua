-- Script inside SurfaceGui (parented to a Part in Workspace)

local surfaceGui = script.Parent
local players = game:GetService("Players")

-- Clear old stuff
for _, child in ipairs(surfaceGui:GetChildren()) do
	if child:IsA("TextLabel") then
		child:Destroy()
	end
end

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0.15, 0)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundTransparency = 1
title.TextScaled = true
title.TextColor3 = Color3.fromRGB(255, 215, 0)
title.Font = Enum.Font.SourceSansBold
title.Text = "?? Java Learning Leaderboard"
title.Parent = surfaceGui

-- Function to update leaderboard
local function updateBoard()
	-- Clear old rows
	for _, child in ipairs(surfaceGui:GetChildren()) do
		if child:IsA("TextLabel") and child ~= title then
			child:Destroy()
		end
	end

	-- Collect players with stats
	local stats = {}
	for _, plr in ipairs(players:GetPlayers()) do
		local ls = plr:FindFirstChild("leaderstats")
		if ls then
			local level = ls:FindFirstChild("Level")
			local xp = ls:FindFirstChild("XP")
			if level and xp then
				table.insert(stats, {
					Name = plr.Name,
					Level = level.Value,
					XP = xp.Value
				})
			end
		end
	end

	-- Sort by Level first, then XP
	table.sort(stats, function(a, b)
		if a.Level == b.Level then
			return a.XP > b.XP
		end
		return a.Level > b.Level
	end)

	-- Display top 10
	for i, data in ipairs(stats) do
		if i > 10 then break end

		local row = Instance.new("TextLabel")
		row.Size = UDim2.new(1, 0, 0.07, 0)
		row.Position = UDim2.new(0, 0, 0.15 + (i * 0.07), 0)
		row.BackgroundTransparency = 1
		row.TextScaled = true
		row.TextColor3 = Color3.fromRGB(255, 255, 255)
		row.Font = Enum.Font.SourceSansBold
		row.Text = i .. ". " .. data.Name .. " | Level: " .. data.Level .. " | XP: " .. data.XP
		row.Parent = surfaceGui
	end
end

-- Update on events
players.PlayerAdded:Connect(updateBoard)
players.PlayerRemoving:Connect(updateBoard)

-- Also refresh every 5 seconds
while true do
	updateBoard()
	wait(5)
end
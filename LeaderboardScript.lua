-- ServerScriptService > LeaderboardScript.lua
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

-- Find the leaderboard SurfaceGui
local board = workspace:WaitForChild("LeaderboardBoard") -- <-- rename to your Part
local surfaceGui = board:WaitForChild("SurfaceGui")
local label = surfaceGui:WaitForChild("LeaderboardLabel")

-- Function to build leaderboard text
local function updateLeaderboard()
	local playerData = {}

	-- Collect data
	for _, player in pairs(Players:GetPlayers()) do
		local stats = player:FindFirstChild("leaderstats")
		if stats then
			local level = stats:FindFirstChild("Level")
			local xp = stats:FindFirstChild("XP")
			if level and xp then
				table.insert(playerData, {
					Name = player.Name,
					Level = level.Value,
					XP = xp.Value
				})
			end
		end
	end

	-- Sort by Level, then XP
	table.sort(playerData, function(a, b)
		if a.Level == b.Level then
			return a.XP > b.XP
		end
		return a.Level > b.Level
	end)

	-- Build leaderboard text
	local text = "?? Leaderboard ??\n\n"
	for i, entry in ipairs(playerData) do
		if i > 10 then break end -- only top 10
		text = text .. i .. ". " .. entry.Name .. " | Lvl " .. entry.Level .. " | XP " .. entry.XP .. "\n"
	end

	-- Update GUI
	label.Text = text
end

-- Update every 5 seconds
while true do
	updateLeaderboard()
	wait(5)
end


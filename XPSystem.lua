-- ServerScriptService > XPSystem.lua

local players = game:GetService("Players")

local function setupPlayer(player)
	if player:GetAttribute("Setup") then
		return
	end

	player:SetAttribute("Setup", true)

	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player

	local XP = Instance.new("IntValue")
	XP.Name = "XP"
	XP.Value = 0
	XP.Parent = leaderstats

	local Level = Instance.new("IntValue")
	Level.Name = "Level"
	Level.Value = 1
	Level.Parent = leaderstats
end


game.Players.PlayerAdded:Connect(setupPlayer)

for _, v in players:GetPlayers() do
	setupPlayer(v)
end
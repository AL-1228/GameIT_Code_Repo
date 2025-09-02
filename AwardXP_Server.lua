-- ServerScriptService > AwardXP_Server
local rs = game:GetService("ReplicatedStorage")
local awardXP = Instance.new("RemoteEvent", rs)
awardXP.Name = "AwardXP"

awardXP.OnServerEvent:Connect(function(player, amount)
	local stats = player:FindFirstChild("leaderstats")
	if stats then
		local xp = stats:FindFirstChild("XP")
		local level = stats:FindFirstChild("Level")
		if xp and level then
			xp.Value += amount
			if xp.Value >= level.Value * 500 then
				level.Value += 1
				xp.Value = 0
			end
		end
	end
end)
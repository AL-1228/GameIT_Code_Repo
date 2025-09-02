-- ServerScriptService > BadgeSystem.lua
local BadgeService = game:GetService("BadgeService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Replace these with your actual badge IDs
local badgeIds = {
	EasyBadge   = 906396605245063, -- Hatchling Programmer
	MediumBadge = 2736776558926977, -- Kinda Mid
	HardBadge   = 3359101564293165  -- Peak
}

-- Create RemoteEvent if not already present
local awardBadgeEvent = ReplicatedStorage:FindFirstChild("AwardBadge")
if not awardBadgeEvent then
	awardBadgeEvent = Instance.new("RemoteEvent")
	awardBadgeEvent.Name = "AwardBadge"
	awardBadgeEvent.Parent = ReplicatedStorage
end

-- Safe award function
local function awardBadge(player, badgeId)
	local success, hasBadge = pcall(function()
		return BadgeService:UserHasBadgeAsync(player.UserId, badgeId)
	end)
	if success and not hasBadge then
		pcall(function()
			BadgeService:AwardBadge(player.UserId, badgeId)
		end)
	end
end

-- Listen for quiz results
awardBadgeEvent.OnServerEvent:Connect(function(player, mode, score)
	if mode == "Easy" and score >= 8 then
		awardBadge(player, badgeIds.EasyBadge)
	elseif mode == "Medium" and score >= 8 then
		awardBadge(player, badgeIds.MediumBadge)
	elseif mode == "Hard" and score >= 8 then
		awardBadge(player, badgeIds.HardBadge)
	end
end)
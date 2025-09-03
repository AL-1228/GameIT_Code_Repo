local prompt = script.Parent:WaitForChild("ProximityPrompt")

prompt.Triggered:Connect(function(player)
	local gui = player:WaitForChild("PlayerGui"):WaitForChild("OperatorsAndExpressions")

	-- Instead of directly enabling, we toggle via attribute
	if not gui:GetAttribute("TriggerOpen") then
		gui:SetAttribute("TriggerOpen", true)
		-- reset back so we can trigger again next time
		task.wait(0.1)
		gui:SetAttribute("TriggerOpen", false)
	end
end)
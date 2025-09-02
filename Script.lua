-- LocalScript inside the SubmitButton GUI
local SubmitButton = script.Parent

local textBox = script.Parent.Parent:FindFirstChild("CodeInput")
local feedback = script.Parent.Parent:FindFirstChild("FeedbackLabel")
local player = game.Players.LocalPlayer

SubmitButton.MouseButton1Click:Connect(function()
	local input = textBox.Text

	-- Simulate Java print statement validation using Lua string.match
	if string.match(input, "System%.out%.println%(.*%)%s*;") then
		feedback.Text = "? Correct Java print syntax!"
		feedback.TextColor3 = Color3.fromRGB(0, 200, 0)

		-- Award XP to the player (via RemoteEvent)
		local awardXP = game:GetService("ReplicatedStorage"):FindFirstChild("AwardXP")
		if awardXP then
			awardXP:FireServer(100) -- give 100 XP
		end
	else
		feedback.Text = "? Incorrect. Try: System.out.println(\"Hello World\");"
		feedback.TextColor3 = Color3.fromRGB(200, 0, 0)
	end
end)

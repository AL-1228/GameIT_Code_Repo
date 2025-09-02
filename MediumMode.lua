-- LocalScript inside SubmitButton (Medium Mode)
local SubmitButton = script.Parent
local parentGui = script.Parent.Parent
local textBox = parentGui:FindFirstChild("CodeInput")
local feedback = parentGui:FindFirstChild("FeedbackLabel")
local hintLabel = parentGui:FindFirstChild("HintLabel")
local player = game.Players.LocalPlayer

-- Ensure question/hint text never gets cut
if feedback then
	feedback.TextWrapped = true
	feedback.AutomaticSize = Enum.AutomaticSize.Y
	feedback.TextScaled = false
	feedback.TextTruncate = Enum.TextTruncate.None
	feedback.TextXAlignment = Enum.TextXAlignment.Left
	feedback.TextYAlignment = Enum.TextYAlignment.Top
end
if hintLabel then
	hintLabel.TextWrapped = true
	hintLabel.AutomaticSize = Enum.AutomaticSize.Y
	hintLabel.TextScaled = false
end

-- Create Start Button (center)
local startButton = Instance.new("TextButton")
startButton.Size = UDim2.new(0, 200, 0, 50)
startButton.Position = UDim2.new(0.5, -100, 0.5, -25)
startButton.Text = "Start"
startButton.Font = Enum.Font.SourceSansBold
startButton.TextSize = 28
startButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
startButton.TextColor3 = Color3.fromRGB(255, 255, 255)
startButton.AutoButtonColor = true
startButton.Parent = parentGui

-- Countdown Label
local countdownLabel = Instance.new("TextLabel")
countdownLabel.Size = UDim2.new(1, 0, 1, 0)
countdownLabel.Position = UDim2.new(0, 0, 0, 0)
countdownLabel.BackgroundTransparency = 1
countdownLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
countdownLabel.Font = Enum.Font.SourceSansBold
countdownLabel.TextSize = 72
countdownLabel.TextStrokeTransparency = 0.5
countdownLabel.TextXAlignment = Enum.TextXAlignment.Center
countdownLabel.TextYAlignment = Enum.TextYAlignment.Center
countdownLabel.Visible = false
countdownLabel.Parent = parentGui

-- Questions
local questions = {
	{question = "Topic Exception Handling:\n_____ {\n    int result = 10 / 0;\n} _____ (ArithmeticException e) {\n    System.out.println(\"Cannot divide by zero.\");\n}", answer = "try, catch", xp = 100},
	{question = "Topic Control Structures:\nThe _____________ loop is best used when you want to iterate through all elements in an array or collection without using an index.", answer = "enhanced, for", xp = 100},
	{question = "Topic Control Structures:\nThe following code prints: 0 2 4 6 8\nfor (int i = 0; i < 10; i++) {\n    if (i % 2 == 0) {\n        System.out.print(i + \" \");\n    }\n}\nCondition [i % 2 == 0] checks if a number is ____________.", answer = "even", xp = 100},
	{question = "Topic Arrays and Collections:\nTo create an array of 5 integers in Java:\nint[] numbers = new int[___]", answer = "5", xp = 100},
	{question = "Topic Methods and Scope:\npublic static void greet(String name) takes _____ parameter(s) and returns _____.", answer = "1, void", xp = 100},
	{question = "Topic Arrays and Collections:\nThe ArrayList class is part of the __________ package in Java.", answer = "java.util", xp = 100},
	{question = "Topic Methods and Scope:\nIf a variable is declared inside a method, it can only be accessed __________ that method.", answer = "inside", xp = 100},
	{question = "Topic Methods and Scope:\nTo return a value from a method, use the __________ keyword followed by the value.", answer = "return", xp = 100},
	{question = "Topic Arrays and Collections:\nint[] nums = {1, 2, 3};\nSystem.out.println(nums[1]);\nWill print the value _____, which is at index _____.", answer = "2, 1", xp = 100},
	{question = "Topic Control Structures:\nTo check if a condition is not true in an if statement, use the _____ operator.", answer = "!", xp = 100}
}

-- Shuffle questions before starting
local function shuffle(tbl)
	for i = #tbl, 2, -1 do
		local j = math.random(i)
		tbl[i], tbl[j] = tbl[j], tbl[i]
	end
end

local currentQuestion = 1
local correctAnswers = 0

-- Load a question
local function loadQuestion()
	local q = questions[currentQuestion]
	if q then
		feedback.Text = tostring(currentQuestion) .. ". " .. q.question
		feedback.TextColor3 = Color3.fromRGB(0, 0, 0)
		textBox.Text = ""
		textBox.Visible = true
		SubmitButton.Visible = true
		if hintLabel then
			hintLabel.Visible = true
			hintLabel.Text = "💡 Make sure to separate the answers with commas"
		end
	else
		feedback.Text = "🎉 Quiz finished!\nCorrect Answers: " .. correctAnswers .. " / " .. #questions
		
		-- After finishing quiz
		local rs = game:GetService("ReplicatedStorage")
		local badgeEvent = rs:FindFirstChild("AwardBadge")
		if badgeEvent then
			badgeEvent:FireServer("Medium", correctAnswers)
		end
		
		feedback.TextColor3 = Color3.fromRGB(0, 0, 200)
		textBox.Visible = false
		SubmitButton.Visible = false
		if hintLabel then
			hintLabel.Visible = false
		end
		task.wait(3)
		startButton.Visible = true -- 🔄 reset to start
		feedback.Text = "Click Start to play again!"
	end
end

-- Countdown
local function startCountdown()
	countdownLabel.Visible = true
	for i = 3, 1, -1 do
		countdownLabel.Text = tostring(i)
		task.wait(1)
	end
	countdownLabel.Visible = false
	loadQuestion()
end

-- Submit logic
SubmitButton.MouseButton1Click:Connect(function()
	local input = string.lower(textBox.Text):gsub("^%s*(.-)%s*$", "%1")
	local q = questions[currentQuestion]

	if q and input == string.lower(q.answer) then
		correctAnswers += 1
		feedback.Text = "✅ Correct!"
		feedback.TextColor3 = Color3.fromRGB(0, 200, 0)
		local awardXP = game:GetService("ReplicatedStorage"):FindFirstChild("AwardXP")
		if awardXP then
			awardXP:FireServer(q.xp)
		end
	else
		feedback.Text = "❌ Incorrect. The correct answer is: " .. (q and q.answer or "?")
		feedback.TextColor3 = Color3.fromRGB(200, 0, 0)
	end

	currentQuestion += 1
	task.wait(1.5)
	loadQuestion()
end)

-- Start flow
startButton.MouseButton1Click:Connect(function()
	-- reset stats
	currentQuestion = 1
	correctAnswers = 0
	textBox.Visible = true
	SubmitButton.Visible = true

	-- reshuffle for a new game
	shuffle(questions)

	startButton.Visible = false
	startCountdown()
end)

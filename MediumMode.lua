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

local UserInputService = game:GetService("UserInputService")

-- Create overlay editor (transparent background so questions stay visible)
local codeEditorGui = Instance.new("ScreenGui")
codeEditorGui.Name = "MobileCodeEditor"
codeEditorGui.ResetOnSpawn = false
codeEditorGui.IgnoreGuiInset = true
codeEditorGui.Enabled = false -- hidden until opened
codeEditorGui.Parent = player:WaitForChild("PlayerGui")

-- Big multiline textbox
local editorBox = Instance.new("TextBox")
editorBox.Size = UDim2.new(0.95, 0, 0.5, 0)
editorBox.Position = UDim2.new(0.025, 0, 0.25, 0)
editorBox.MultiLine = true
editorBox.ClearTextOnFocus = false
editorBox.TextWrapped = false
editorBox.TextScaled = false
editorBox.TextSize = 20
editorBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255) -- white only under text
editorBox.TextColor3 = Color3.fromRGB(0, 0, 0)
editorBox.Font = Enum.Font.Code
editorBox.Parent = codeEditorGui

-- Floating Done button
local doneBtn = Instance.new("TextButton")
doneBtn.Size = UDim2.new(0.25, 0, 0.08, 0)
doneBtn.Position = UDim2.new(0.375, 0, 0.78, 0)
doneBtn.Text = "✅ Done"
doneBtn.TextScaled = true
doneBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
doneBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
doneBtn.Font = Enum.Font.SourceSansBold
doneBtn.Parent = codeEditorGui

-- Mobile hook
if UserInputService.TouchEnabled then
	textBox.Focused:Connect(function()
		-- Open overlay editor instead of small input
		textBox:ReleaseFocus()
		editorBox.Text = textBox.Text
		codeEditorGui.Enabled = true
		editorBox:CaptureFocus()
	end)

	doneBtn.MouseButton1Click:Connect(function()
		-- Copy back to original textbox
		textBox.Text = editorBox.Text
		codeEditorGui.Enabled = false
	end)
end


-- Questions (30 total, randomized later)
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
	{question = "Topic Control Structures:\nTo check if a condition is not true in an if statement, use the _____ operator.", answer = "!", xp = 100},

	-- New questions added below (11-30)
	{question = "Topic Variables:\nThe default value of an int variable in Java is _____.", answer = "0", xp = 100},
	{question = "Topic Variables:\nWhich keyword is used to declare a constant variable in Java? _____", answer = "final", xp = 100},
	{question = "Topic Data Types:\nThe data type used to store true/false values is _____.", answer = "boolean", xp = 100},
	{question = "Topic Data Types:\nThe wrapper class for int in Java is _____.", answer = "Integer", xp = 100},
	{question = "Topic Operators:\nThe operator '==' checks for _____ equality.", answer = "value", xp = 100},
	{question = "Topic Operators:\nWhich operator is used for string concatenation in Java? _____", answer = "+", xp = 100},
	{question = "Topic Strings:\nString str = \"Hello\";\nstr.length();\nThe result will be _____.", answer = "5", xp = 100},
	{question = "Topic Strings:\nString str = \"Java\";\nstr.toUpperCase();\nThe result will be _____.", answer = "JAVA", xp = 100},
	{question = "Topic Loops:\nA loop that never ends is called an _____ loop.", answer = "infinite", xp = 100},
	{question = "Topic Loops:\nWhich loop is guaranteed to execute at least once? _____", answer = "do while", xp = 100},
	{question = "Topic OOP:\nIn OOP, the process of hiding internal details and showing only functionality is called _____.", answer = "abstraction", xp = 100},
	{question = "Topic OOP:\nWhen a subclass provides a specific implementation of a method already defined in its superclass, it is called _____.", answer = "overriding", xp = 100},
	{question = "Topic OOP:\nUsing the same method name with different parameters in a class is called _____.", answer = "overloading", xp = 100},
	{question = "Topic OOP:\nThe 'extends' keyword is used for _____.", answer = "inheritance", xp = 100},
	{question = "Topic OOP:\nAn object is an instance of a _____.", answer = "class", xp = 100},
	{question = "Topic Exceptions:\nWhich keyword is used to manually throw an exception in Java? _____", answer = "throw", xp = 100},
	{question = "Topic Exceptions:\nWhich keyword is used to define a block of code that will always execute? _____", answer = "finally", xp = 100},
	{question = "Topic Exceptions:\nThe parent class of all exceptions in Java is _____.", answer = "Throwable", xp = 100},
	{question = "Topic Keywords:\nWhich keyword is used to create a new object in Java? _____", answer = "new", xp = 100},
	{question = "Topic Keywords:\nWhich keyword is used to prevent a class from being inherited? _____", answer = "final", xp = 100}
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
		feedback.Text = "🎉 Quiz finished!\nCorrect Answers: " .. correctAnswers .. " / 10"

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

	-- only take 10 questions out of 30
	local selected = {}
	for i = 1, 10 do
		table.insert(selected, questions[i])
	end
	questions = selected

	startButton.Visible = false
	startCountdown()
end)

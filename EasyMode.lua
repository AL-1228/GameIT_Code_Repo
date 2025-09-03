-- LocalScript (Easy Mode) — badge-safe version
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

-- ✅ Always wait for the RemoteEvents
local AwardXP = ReplicatedStorage:WaitForChild("AwardXP", 10) -- optional if you use XP
local AwardBadge = ReplicatedStorage:WaitForChild("AwardBadge", 10)

local screenGui = script.Parent.Parent -- Adjust if needed

-- Elements
local feedback = screenGui:FindFirstChild("FeedbackLabel")
local hintLabel = screenGui:FindFirstChild("HintLabel")

-- Choice buttons container
local choicesFrame = Instance.new("Frame")
choicesFrame.Size = UDim2.new(0.6, 0, 0.4, 0)
choicesFrame.Position = UDim2.new(0.2, 0, 0.55, 0)
choicesFrame.BackgroundTransparency = 1
choicesFrame.Parent = screenGui

-- Question Pool
local questionPool = {
	{question = "Which of the following correctly prints “Hello, World” with a newline in Java?\nA. print(\"Hello, World\")\nB. System.out.println(\"Hello, World\");\nC. System.out.println(\"Hello, World\"):\nD. System.out.print(\"Hello, World\");", answer = "B", xp = 50},
	{question = "What symbol is used for single-line comments in Java?\nA. ##\nB. ??\nC. //\nD. **", answer = "C", xp = 50},
	{question = "What is the starting line for creating a Java Program?\nA. public static main()\nB. public static void main (String{} args)\nC. public static void main (String[] args)\nD. public void main()", answer = "C", xp = 50},
	{question = "Which of these is a correct way to declare a double variable?\nA. double price = 0.00;\nB. double = price 1.00;\nC. double price = \"0.00\";\nD. price double = 1.00;", answer = "A", xp = 50},
	{question = "What variable can store whole numbers?\nA. double\nB. boolean\nC. float\nD. int", answer = "D", xp = 50},
	{question = "Which operator is used for “not equal”?\nA. ==\nB. /=\nC. !=\nD. \\=", answer = "C", xp = 50},
	{question = "What does “System.out.print()” do?\nA. Prints without a new line.\nB. Prints with a new line.\nC. Prints values.\nD. Hide prints.", answer = "A", xp = 50},
	{question = "Which of the following is not a valid Java primitive variable type?\nA. int\nB. number\nC. float\nD. boolean", answer = "B", xp = 50},
	{question = "Which method returns the number of characters in a string?\nA. size()\nB. count()\nC. length()\nD. getSize()", answer = "C", xp = 50},
	{question = "What type of value is stored by char?\nA. A sentence\nB. A number\nC. A word\nD. A single character", answer = "D", xp = 50},

	{question = "Which keyword is used to define a constant variable in Java?\nA. final\nB. const\nC. static\nD. constant", answer = "A", xp = 50},
	{question = "Which loop always executes at least once?\nA. for\nB. while\nC. do-while\nD. foreach", answer = "C", xp = 50},
	{question = "Which data type is used for true/false values?\nA. int\nB. double\nC. char\nD. boolean", answer = "D", xp = 50},
	{question = "Which operator is used for equality comparison?\nA. =\nB. ==\nC. equals\nD. !=", answer = "B", xp = 50},
	{question = "Which keyword is used to inherit a class in Java?\nA. super\nB. extends\nC. implements\nD. inherits", answer = "B", xp = 50},
	{question = "What is the default value of int variables in Java?\nA. 0\nB. null\nC. undefined\nD. -1", answer = "A", xp = 50},
	{question = "Which collection does not allow duplicates?\nA. List\nB. Set\nC. Map\nD. ArrayList", answer = "B", xp = 50},
	{question = "Which method is the entry point of a Java program?\nA. start()\nB. run()\nC. main()\nD. init()", answer = "C", xp = 50},
	{question = "Which keyword is used to create objects?\nA. this\nB. super\nC. class\nD. new", answer = "D", xp = 50},
	{question = "Which keyword is used to prevent inheritance?\nA. private\nB. final\nC. static\nD. sealed", answer = "B", xp = 50},
	{question = "Which loop is best when the number of iterations is known?\nA. while\nB. do-while\nC. for\nD. foreach", answer = "C", xp = 50},
	{question = "Which exception is thrown when dividing by zero?\nA. IOException\nB. ArithmeticException\nC. NullPointerException\nD. IndexOutOfBoundsException", answer = "B", xp = 50},
	{question = "Which access modifier makes variables visible only within the same class?\nA. public\nB. private\nC. protected\nD. default", answer = "B", xp = 50},
	{question = "What is the size of int in Java?\nA. 8 bits\nB. 16 bits\nC. 32 bits\nD. 64 bits", answer = "C", xp = 50},
	{question = "Which operator is used for logical AND?\nA. &&\nB. &\nC. AND\nD. %%", answer = "A", xp = 50},
	{question = "Which keyword is used to handle exceptions?\nA. try\nB. catch\nC. throw\nD. All of the above", answer = "D", xp = 50},
	{question = "Which method converts string to integer?\nA. Integer.valueOf()\nB. parseInt()\nC. toInt()\nD. strToInt()", answer = "B", xp = 50},
	{question = "Which package is imported by default in Java?\nA. java.io\nB. java.lang\nC. java.util\nD. java.net", answer = "B", xp = 50},
	{question = "Which keyword is used to define an interface?\nA. class\nB. interface\nC. abstract\nD. type", answer = "B", xp = 50},
	{question = "Which keyword is used to call parent class methods?\nA. parent\nB. base\nC. super\nD. this", answer = "C", xp = 50} 
}

-- Shuffle helper
local function shuffle(tbl)
	for i = #tbl, 2, -1 do
		local j = math.random(i)
		tbl[i], tbl[j] = tbl[j], tbl[i]
	end
end

-- Active round state
local questions = {}      -- 10 picked from pool
local currentQuestion = 1
local correctCount = 0
local finishedFired = false -- 🔒 ensure we only fire AwardBadge once

-- Create choice buttons A-D
local function createChoiceButton(letter)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.45, 0, 0.2, 0)
	btn.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
	btn.TextColor3 = Color3.fromRGB(0, 0, 0)
	btn.TextScaled = true
	btn.Text = letter
	btn.Parent = choicesFrame
	return btn
end

local buttons = {
	A = createChoiceButton("A"),
	B = createChoiceButton("B"),
	C = createChoiceButton("C"),
	D = createChoiceButton("D")
}

-- Position buttons
buttons.A.Position = UDim2.new(0, 0, 0, 0)
buttons.B.Position = UDim2.new(0.55, 0, 0, 0)
buttons.C.Position = UDim2.new(0, 0, 0.3, 0)
buttons.D.Position = UDim2.new(0.55, 0, 0.3, 0)

-- Countdown label
local countdownLabel = Instance.new("TextLabel")
countdownLabel.Size = UDim2.new(1, 0, 1, 0)
countdownLabel.BackgroundTransparency = 1
countdownLabel.TextScaled = true
countdownLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
countdownLabel.Text = ""
countdownLabel.Visible = false
countdownLabel.Parent = screenGui

-- Start button
local startButton = Instance.new("TextButton")
startButton.Size = UDim2.new(0.25, 0, 0.1, 0)
startButton.Position = UDim2.new(0.375, 0, 0.45, 0)
startButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
startButton.TextScaled = true
startButton.Text = "Start"
startButton.TextColor3 = Color3.fromRGB(255, 255, 255)
startButton.Parent = screenGui

-- Hide choices until start
for _, btn in pairs(buttons) do
	btn.Visible = false
end

-- Load question
local function loadQuestion()
	local q = questions[currentQuestion]
	if q then
		feedback.Text = tostring(currentQuestion) .. ". " .. q.question
		feedback.TextColor3 = Color3.fromRGB(0, 0, 0)
		if hintLabel then
			hintLabel.Visible = true
			hintLabel.Text = "💡 Click the correct choice (A, B, C, or D)"
		end
		for _, btn in pairs(buttons) do
			btn.Visible = true
		end
	else
		-- ✅ Finished all questions – award badges ONCE
		for _, btn in pairs(buttons) do btn.Visible = false end
		if hintLabel then hintLabel.Visible = false end

		feedback.Text = "🎉 Quiz finished! You got " .. correctCount .. "/" .. #questions .. " correct."

		if not finishedFired then
			finishedFired = true
			if AwardBadge then
				print("[Easy] AwardBadge FireServer with score:", correctCount)
				AwardBadge:FireServer("Easy", correctCount)
			else
				warn("[Easy] AwardBadge RemoteEvent not found.")
			end
		end

		task.delay(2, function()
			startButton.Visible = true
			feedback.Text = "Click Start to try again!"
		end)
	end
end

-- Answer handling
local function handleAnswer(choice)
	local q = questions[currentQuestion]
	if q and choice == q.answer then
		feedback.Text = "✅ Correct!"
		feedback.TextColor3 = Color3.fromRGB(0, 200, 0)
		correctCount += 1

		if AwardXP then
			AwardXP:FireServer(q.xp)
		end
	else
		feedback.Text = "❌ Incorrect. The correct answer is " .. (q and q.answer or "?")
		feedback.TextColor3 = Color3.fromRGB(200, 0, 0)
	end

	currentQuestion += 1
	task.wait(1.2)
	loadQuestion()
end

-- Connect buttons
for letter, btn in pairs(buttons) do
	btn.MouseButton1Click:Connect(function()
		handleAnswer(letter)
	end)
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

-- Start
startButton.MouseButton1Click:Connect(function()
	-- pick 10 fresh questions from pool
	shuffle(questionPool)
	questions = {}
	for i = 1, math.min(10, #questionPool) do
		questions[i] = questionPool[i]
	end

	-- reset round state
	currentQuestion = 1
	correctCount = 0
	finishedFired = false

	startButton.Visible = false
	startCountdown()
end)
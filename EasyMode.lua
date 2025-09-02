-- LocalScript (Easy Mode)
local player = game.Players.LocalPlayer
local screenGui = script.Parent.Parent -- Adjust if needed

-- Elements
local feedback = screenGui:FindFirstChild("FeedbackLabel")
local hintLabel = screenGui:FindFirstChild("HintLabel")

-- Create choice buttons container
local choicesFrame = Instance.new("Frame")
choicesFrame.Size = UDim2.new(0.6, 0, 0.4, 0)
choicesFrame.Position = UDim2.new(0.2, 0, 0.55, 0)
choicesFrame.BackgroundTransparency = 1
choicesFrame.Parent = screenGui

-- Easy mode multiple-choice questions
local questions = {
	{
		question = "1. Which of the following correctly prints “Hello, World” with a newline in Java?\nA. print(\"Hello, World\")\nB. System.out.println(\"Hello, World\");\nC. System.out.println(\"Hello, World\"):\nD. System.out.print(\"Hello, World\");",
		answer = "B",
		xp = 50
	},
	{
		question = "2. What symbol is used for single-line comments in Java?\nA. ##\nB. ??\nC. //\nD. **",
		answer = "C",
		xp = 50
	},
	{
		question = "3. What is the starting line for creating a Java Program?\nA. public static main()\nB. public static void main (String{} args)\nC. public static void main (String[] args)\nD. public void main()",
		answer = "C",
		xp = 50
	},
	{
		question = "4. Which of these is a correct way to declare a double variable?\nA. double price = 0.00;\nB. double = price 1.00;\nC. double price = \"0.00\";\nD. price double = 1.00;",
		answer = "A",
		xp = 50
	},
	{
		question = "5. What variable can store whole numbers?\nA. double\nB. boolean\nC. float\nD. int",
		answer = "D",
		xp = 50
	},
	{
		question = "6. Which operator is used for “not equal”?\nA. ==\nB. /=\nC. !=\nD. \\=",
		answer = "C",
		xp = 50
	},
	{
		question = "7. What does “System.out.print()” do?\nA. Prints without a new line.\nB. Prints with a new line.\nC. Prints values.\nD. Hide prints.",
		answer = "A",
		xp = 50
	},
	{
		question = "8. Which of the following is not a valid Java primitive variable type?\nA. int\nB. number\nC. float\nD. boolean",
		answer = "B",
		xp = 50
	},
	{
		question = "9. Which method returns the number of characters in a string?\nA. size()\nB. count()\nC. length()\nD. getSize()",
		answer = "C",
		xp = 50
	},
	{
		question = "10. What type of value is stored by char?\nA. A sentence\nB. A number\nC. A word\nD. A single character",
		answer = "D",
		xp = 50
	}
}

local currentQuestion = 1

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

-- Position buttons in 2x2 grid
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
startButton.Size = UDim2.new(0.25, 0, 0.1, 0) -- same as Medium Mode size
startButton.Position = UDim2.new(0.375, 0, 0.45, 0) -- same as Medium Mode position
startButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0) -- green
startButton.TextScaled = true
startButton.Text = "Start"
startButton.TextColor3 = Color3.fromRGB(255, 255, 255)
startButton.Parent = screenGui


-- Hide choice buttons until game starts
for _, btn in pairs(buttons) do
	btn.Visible = false
end

-- Function to load question
local function loadQuestion()
	local q = questions[currentQuestion]
	if q then
		feedback.Text = q.question
		feedback.TextColor3 = Color3.fromRGB(0, 0, 0)
		if hintLabel then
			hintLabel.Text = "?? Click the correct choice (A, B, C, or D)"
		end
		for _, btn in pairs(buttons) do
			btn.Visible = true
		end
	else
		feedback.Text = "?? All questions completed!"
		for _, btn in pairs(buttons) do
			btn.Visible = false
		end
		if hintLabel then
			hintLabel.Visible = false
		end
	end
end

-- Function when answer is clicked
local function handleAnswer(choice)
	local q = questions[currentQuestion]
	if q and choice == q.answer then
		feedback.Text = "? Correct!"
		feedback.TextColor3 = Color3.fromRGB(0, 200, 0)

		-- Award XP
		local awardXP = game:GetService("ReplicatedStorage"):FindFirstChild("AwardXP")
		if awardXP then
			awardXP:FireServer(q.xp)
		end
	else
		feedback.Text = "? Incorrect. The correct answer is " .. (q and q.answer or "?")
		feedback.TextColor3 = Color3.fromRGB(200, 0, 0)
	end

	currentQuestion += 1
	wait(1.5)
	loadQuestion()
end

-- Connect buttons to answer handling
for letter, btn in pairs(buttons) do
	btn.MouseButton1Click:Connect(function()
		handleAnswer(letter)
	end)
end

-- Countdown before first question
local function startCountdown()
	countdownLabel.Visible = true
	for i = 3, 1, -1 do
		countdownLabel.Text = tostring(i)
		wait(1)
	end
	countdownLabel.Visible = false
	loadQuestion()
end

-- Start button click
startButton.MouseButton1Click:Connect(function()
	startButton.Visible = false
	startCountdown()
end)

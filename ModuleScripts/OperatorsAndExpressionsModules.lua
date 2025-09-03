local slides = {
	"rbxassetid://127219359985870", -- Slide 1
	"rbxassetid://138163079684543", -- Slide 2
	"rbxassetid://129043305897275", -- Slide 3
	"rbxassetid://124174161819570", -- Slide 4
	"rbxassetid://83409759987260", -- Slide 5
	"rbxassetid://107816370012841", -- Slide 6
	"rbxassetid://77872320908367", -- Slide 7
	"rbxassetid://136783336987770", -- Slide 8
	
}


local currentSlide = 1
local gui = script.Parent
local frame = gui:WaitForChild("Frame")
local slideLabel = frame:WaitForChild("ImageLabel")
local nextButton = frame:WaitForChild("NextButton")
local prevButton = frame:WaitForChild("PrevButton")
local closeButton = frame:WaitForChild("CloseButton")

-- Inside your GUI setup
frame.AnchorPoint = Vector2.new(0.5, 0.5) -- anchor to center
frame.Position = UDim2.new(0.5, 0, 0.5, 0) -- middle of screen
frame.Size = UDim2.new(0.8, 0, 0.8, 0) -- 80% of screen height/width

-- Next Button (bottom-right corner inside frame)
nextButton.AnchorPoint = Vector2.new(1, 1)
nextButton.Position = UDim2.new(0.99, 0, 0.99, 0)
nextButton.Size = UDim2.new(0.15, 0, 0.1, 0)

-- Prev Button (bottom-left)
prevButton.AnchorPoint = Vector2.new(0, 1)
prevButton.Position = UDim2.new(0.01, 0, 0.99, 0)
prevButton.Size = UDim2.new(0.15, 0, 0.1, 0)

-- Close Button (top-right)
closeButton.AnchorPoint = Vector2.new(1, 0)
closeButton.Position = UDim2.new(0.99, 0, 0.01, 0)
closeButton.Size = UDim2.new(0.12, 0, 0.08, 0)

-- Slide Image
slideLabel.AnchorPoint = Vector2.new(0.5, 0.5)
slideLabel.Position = UDim2.new(0.5, 0, 0.45, 0)
slideLabel.Size = UDim2.new(0.8, 0, 0.9, 0)


-- Track state
local isOpen = false

-- Show slide
local function showSlide()
	slideLabel.Image = slides[currentSlide]
end

-- Open PPT
local function openPPT()
	isOpen = true
	gui.Enabled = true
	currentSlide = 1
	showSlide()
end

-- Close PPT
local function closePPT()
	isOpen = false
	gui.Enabled = false
end

-- Button actions
nextButton.MouseButton1Click:Connect(function()
	if currentSlide < #slides then
		currentSlide += 1
		showSlide()
	end
end)

prevButton.MouseButton1Click:Connect(function()
	if currentSlide > 1 then
		currentSlide -= 1
		showSlide()
	end
end)

closeButton.MouseButton1Click:Connect(function()
	closePPT()
end)

-- Expose open/close functions for ProximityPrompt
gui:GetAttributeChangedSignal("TriggerOpen"):Connect(function()
	if not isOpen then
		openPPT()
	end
end)
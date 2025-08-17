local open = false

-- Function to show a celebratory UI message
local function showCelebrateMessage(player)
	local playerGui = player:WaitForChild("PlayerGui")

	-- Create a temporary GUI
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "CelebrateGui"
	screenGui.Parent = playerGui

	local textLabel = Instance.new("TextLabel")
	textLabel.Size = UDim2.new(1, 0, 0.2, 0)
	textLabel.Position = UDim2.new(0, 0, 0.4, 0)
	textLabel.BackgroundTransparency = 0.3
	textLabel.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
	textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	textLabel.Font = Enum.Font.SourceSansBold
	textLabel.TextScaled = true
	textLabel.Text = "🎉 You opened the chest! Well done! 🎉"
	textLabel.Parent = screenGui

	-- Remove the message after 3 seconds
	task.delay(3, function()
		screenGui:Destroy()
	end)
end

-- Function to handle chest clicking
local function Click(player)
	if not open then 
		open = true
		script.Parent.Base.Handle.Motor6D.DesiredAngle = 1
		showCelebrateMessage(player) -- 🎉 show message when opened
	else
		open = false
		script.Parent.Base.Handle.Motor6D.DesiredAngle = 0
	end
end

script.Parent.ClickDetector.MouseClick:Connect(Click)

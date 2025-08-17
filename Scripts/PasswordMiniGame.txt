-- LocalScript in StarterPlayerScripts to handle showing the minigame GUI
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local event = ReplicatedStorage:WaitForChild("ShowPasswordMinigame")
local completeEvent = ReplicatedStorage:WaitForChild("PasswordMinigameCompleted")

-- Helper function to add UICorner to a GUI object
local function addCorner(guiObject, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = radius or UDim.new(0, 10)
    corner.Parent = guiObject
end

-- Create the minigame GUI (if not already present)
local function createMinigameGui()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "PasswordMinigameGui"
    screenGui.ResetOnSpawn = false

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 350, 0, 200)
    frame.Position = UDim2.new(0.5, -175, 0.5, -100)
    frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    frame.BorderSizePixel = 0
    frame.Parent = screenGui
    addCorner(frame, UDim.new(0, 16))

    local title = Instance.new("TextLabel")
    title.Text = "Enter a Password"
    title.Font = Enum.Font.SourceSansBold
    title.TextSize = 28
    title.Size = UDim2.new(1, 0, 0, 40)
    title.BackgroundTransparency = 1
    title.TextColor3 = Color3.fromRGB(255,255,255)
    title.Parent = frame
    addCorner(title, UDim.new(0, 10))

    local input = Instance.new("TextBox")
    input.PlaceholderText = "Type password here..."
    input.Size = UDim2.new(0.8, 0, 0, 40)
    input.Position = UDim2.new(0.1, 0, 0, 60)
    input.Font = Enum.Font.SourceSans
    input.TextSize = 22
    input.Text = ""
    input.ClearTextOnFocus = false
    input.Parent = frame
    addCorner(input, UDim.new(0, 10))

    local checkBtn = Instance.new("TextButton")
    checkBtn.Text = "Check Strength"
    checkBtn.Size = UDim2.new(0.8, 0, 0, 36)
    checkBtn.Position = UDim2.new(0.1, 0, 0, 110)
    checkBtn.Font = Enum.Font.SourceSansBold
    checkBtn.TextSize = 22
    checkBtn.BackgroundColor3 = Color3.fromRGB(60, 120, 60)
    checkBtn.TextColor3 = Color3.fromRGB(255,255,255)
    checkBtn.Parent = frame
    addCorner(checkBtn, UDim.new(0, 10))

    local result = Instance.new("TextLabel")
    result.Text = ""
    result.Size = UDim2.new(1, 0, 0, 30)
    result.Position = UDim2.new(0, 0, 1, -30)
    result.BackgroundTransparency = 1
    result.TextColor3 = Color3.fromRGB(255,255,0)
    result.Font = Enum.Font.SourceSans
    result.TextSize = 20
    result.Parent = frame
    addCorner(result, UDim.new(0, 8))

    local closeBtn = Instance.new("TextButton")
    closeBtn.Text = "X"
    closeBtn.Size = UDim2.new(0, 32, 0, 32)
    closeBtn.Position = UDim2.new(1, -36, 0, 4)
    closeBtn.BackgroundColor3 = Color3.fromRGB(120, 40, 40)
    closeBtn.TextColor3 = Color3.fromRGB(255,255,255)
    closeBtn.Font = Enum.Font.SourceSansBold
    closeBtn.TextSize = 20
    closeBtn.Parent = frame
    addCorner(closeBtn, UDim.new(0, 12))

    closeBtn.MouseButton1Click:Connect(function()
        screenGui:Destroy()
    end)

    checkBtn.MouseButton1Click:Connect(function()
        local pwd = input.Text or ""
        local strong = false
        local msg = ""

        if #pwd < 8 then
            msg = "Password too short (min 8 chars)"
        else
            local hasUpper = string.match(pwd, "%u")
            local hasLower = string.match(pwd, "%l")
            local hasDigit = string.match(pwd, "%d")
            local hasSymbol = string.match(pwd, "%W")
            if hasUpper and hasLower and hasDigit and hasSymbol then
                strong = true
            else
                msg = "Use upper, lower, number, symbol"
            end
        end

        if strong then
            msg = "Strong password!"
            result.TextColor3 = Color3.fromRGB(0,255,0)
            result.Text = msg
            -- Show congratulation screen
            local congrats = Instance.new("TextLabel")
            congrats.Text = "Well Done! You've cracked the safe!"
            congrats.Size = UDim2.new(0.7, 0, 0.3, 0) -- Make it smaller
            congrats.Position = UDim2.new(0.15, 0, 0.35, 0)
            congrats.BackgroundTransparency = 0.3
            congrats.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
            congrats.TextColor3 = Color3.fromRGB(255,255,255)
            congrats.Font = Enum.Font.SourceSansBold
            congrats.TextSize = 22 -- Smaller text size
            congrats.Parent = screenGui
            addCorner(congrats, UDim.new(0, 16))
            frame.Visible = false
            -- Fire event to server to award points
            completeEvent:FireServer()
            task.spawn(function()
                task.wait(2)
                if screenGui.Parent then
                    screenGui:Destroy()
                end
            end)
        else
            result.TextColor3 = Color3.fromRGB(255,255,0)
            result.Text = msg
        end
    end)

    return screenGui
end

event.OnClientEvent:Connect(function()
    -- Prevent multiple GUIs
    if player.PlayerGui:FindFirstChild("PasswordMinigameGui") then
        return
    end
    local gui = createMinigameGui()
    gui.Parent = player.PlayerGui
end)


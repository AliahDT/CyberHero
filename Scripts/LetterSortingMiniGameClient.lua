local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local showEvent = ReplicatedStorage:WaitForChild("ShowLetterSortingMinigame")
local submitEvent = ReplicatedStorage:WaitForChild("LetterSortingSubmit")

-- Helper function to add UICorner to a GUI object
local function addCorner(guiObject, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = radius or UDim.new(0, 10)
    corner.Parent = guiObject
end

-- Letters pool (updated with realistic scenarios)
local realLetters = {
    "Bank Account Statement",
    "Job Interview Invitation",
    "Family Reunion Details",
    "Medical Appointment Reminder",
    "School Tuition Invoice"
}
local fakeLetters = {
    "You've Won a Free iPhone! Click Here",
    "Urgent: Your Account is Suspended",
    "Claim Your Lottery Prize Now",
    "Unusual Login Attempt Detected",
    "Congratulations! You are our lucky winner"
}

-- Number of rounds per session
local NUM_ROUNDS = 5

-- State
local currentLetterType = nil -- "Real" or "Fake"
local currentLetterText = ""
local roundsLeft = 0
local gui = nil
local frame = nil
local letterLabel = nil
local infoLabel = nil
local connectionA = nil
local connectionB = nil

-- Helper to create the minigame GUI
local function createMinigameGui()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "LetterSortingMinigameGui"
    screenGui.ResetOnSpawn = false

    frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 400, 0, 180)
    frame.Position = UDim2.new(0.5, -200, 0.5, -90)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 60)
    frame.BorderSizePixel = 0
    frame.Parent = screenGui
    addCorner(frame, UDim.new(0, 16))

    local title = Instance.new("TextLabel")
    title.Text = "Letter Sorting"
    title.Font = Enum.Font.SourceSansBold
    title.TextSize = 28
    title.Size = UDim2.new(1, 0, 0, 40)
    title.BackgroundTransparency = 1
    title.TextColor3 = Color3.fromRGB(255,255,255)
    title.Parent = frame
    addCorner(title, UDim.new(0, 10))

    letterLabel = Instance.new("TextLabel")
    letterLabel.Text = ""
    letterLabel.Font = Enum.Font.SourceSans
    letterLabel.TextSize = 24
    letterLabel.Size = UDim2.new(1, -40, 0, 60)
    letterLabel.Position = UDim2.new(0, 20, 0, 50)
    letterLabel.BackgroundTransparency = 0.1
    letterLabel.BackgroundColor3 = Color3.fromRGB(50, 50, 90)
    letterLabel.TextColor3 = Color3.fromRGB(255,255,0)
    letterLabel.Parent = frame
    addCorner(letterLabel, UDim.new(0, 12))

    infoLabel = Instance.new("TextLabel")
    infoLabel.Text = "Press E on BinA for Real, BinB for Fake"
    infoLabel.Font = Enum.Font.SourceSans
    infoLabel.TextSize = 18
    infoLabel.Size = UDim2.new(1, -20, 0, 30)
    infoLabel.Position = UDim2.new(0, 10, 1, -40)
    infoLabel.BackgroundTransparency = 1
    infoLabel.TextColor3 = Color3.fromRGB(200,200,200)
    infoLabel.Parent = frame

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
        if gui then
            gui:Destroy()
            gui = nil
        end
        disconnectBinConnections()
    end)

    return screenGui
end

function disconnectBinConnections()
    if connectionA then
        connectionA:Disconnect()
        connectionA = nil
    end
    if connectionB then
        connectionB:Disconnect()
        connectionB = nil
    end
end

function showNextLetter()
    if roundsLeft <= 0 then
        letterLabel.Text = "Done! Thanks for sorting!"
        infoLabel.Text = ""
        disconnectBinConnections()
        task.wait(1.5)
        if gui then
            gui:Destroy()
            gui = nil
        end
        return
    end

    -- Randomly pick real or fake
    if math.random() < 0.5 then
        currentLetterType = "Real"
        currentLetterText = realLetters[math.random(1, #realLetters)]
    else
        currentLetterType = "Fake"
        currentLetterText = fakeLetters[math.random(1, #fakeLetters)]
    end

    letterLabel.Text = currentLetterText
    infoLabel.Text = "Press E on BinA for Real, BinB for Fake"
    roundsLeft = roundsLeft - 1
end

function onBinPromptTriggered(binName)
    -- Only allow input if GUI is up and letter is shown
    if not gui or not letterLabel or letterLabel.Text == "" then return end

    local correct = false
    if currentLetterType == "Real" and binName == "BinA" then
        correct = true
    elseif currentLetterType == "Fake" and binName == "BinB" then
        correct = true
    end

    if correct then
        infoLabel.Text = "Correct! +10 Points"
        submitEvent:FireServer()
    else
        infoLabel.Text = "Wrong bin!"
    end

    -- Show next letter after short delay
    task.spawn(function()
        task.wait(0.7)
        showNextLetter()
    end)
end

function connectBinPrompts()
    disconnectBinConnections()
    local workspace = game:GetService("Workspace")
    local binA = workspace:FindFirstChild("BinA")
    local binB = workspace:FindFirstChild("BinB")
    if binA and binA:FindFirstChild("BinPrompt") then
        connectionA = binA.BinPrompt.Triggered:Connect(function()
            onBinPromptTriggered("BinA")
        end)
    end
    if binB and binB:FindFirstChild("BinPrompt") then
        connectionB = binB.BinPrompt.Triggered:Connect(function()
            onBinPromptTriggered("BinB")
        end)
    end
end

showEvent.OnClientEvent:Connect(function()
    if gui then return end -- Prevent multiple GUIs
    roundsLeft = NUM_ROUNDS
    gui = createMinigameGui()
    gui.Parent = player.PlayerGui
    connectBinPrompts()
    showNextLetter()
end)


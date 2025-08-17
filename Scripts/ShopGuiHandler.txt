local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local openShopEvent = ReplicatedStorage:WaitForChild("OpenShopGui")
local purchaseEvent = ReplicatedStorage:WaitForChild("PurchaseItem")

local shopGui = Instance.new("ScreenGui")
shopGui.Name = "ShopGui"
shopGui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 340, 0, 260)
frame.Position = UDim2.new(0.5, -170, 0.5, -130)
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 60) -- Dark background for readability
frame.BorderSizePixel = 0
frame.Parent = shopGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 18)
frameCorner.Parent = frame

local frameStroke = Instance.new("UIStroke")
frameStroke.Color = Color3.fromRGB(80, 120, 255) -- Blue border
frameStroke.Thickness = 3
frameStroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundTransparency = 1
title.Text = "EFFECT SHOP"
title.Font = Enum.Font.FredokaOne
title.TextSize = 32
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Parent = frame

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 40, 0, 40)
closeButton.Position = UDim2.new(1, -45, 0, 5)
closeButton.Text = "X"
closeButton.Font = Enum.Font.FredokaOne
closeButton.TextSize = 28
closeButton.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
closeButton.TextColor3 = Color3.fromRGB(255,255,255)
closeButton.Parent = frame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 12)
closeCorner.Parent = closeButton

closeButton.MouseButton1Click:Connect(function()
    shopGui.Parent = nil
end)

-- Define effect items
local items = {
    {Name = "Speed Boost", Cost = 20, Color = Color3.fromRGB(80, 200, 255), Description = "Run much faster!"},
    {Name = "Flight", Cost = 50, Color = Color3.fromRGB(255, 200, 80), Description = "Fly around the map!"},
    {Name = "Super Jump", Cost = 30, Color = Color3.fromRGB(120, 255, 120), Description = "Jump super high!"},
}

for i, item in items do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 260, 0, 40)
    button.Position = UDim2.new(0, 40, 0, 60 + (i-1)*55)
    button.Text = item.Name .. " - " .. item.Cost .. " Points"
    button.Font = Enum.Font.FredokaOne
    button.TextSize = 22
    button.BackgroundColor3 = item.Color
    button.TextColor3 = Color3.fromRGB(30,30,30)
    button.Parent = frame

    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 10)
    buttonCorner.Parent = button

    local buttonStroke = Instance.new("UIStroke")
    buttonStroke.Color = Color3.fromRGB(255,255,255)
    buttonStroke.Thickness = 2
    buttonStroke.Parent = button

    -- Tooltip for description
    button.MouseEnter:Connect(function()
        title.Text = item.Name .. ": " .. item.Description
    end)
    button.MouseLeave:Connect(function()
        title.Text = "EFFECT SHOP"
    end)

    button.MouseButton1Click:Connect(function()
        purchaseEvent:FireServer(item.Name, item.Cost)
    end)
end

openShopEvent.OnClientEvent:Connect(function()
    shopGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
end)


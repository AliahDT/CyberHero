local part = script.Parent

-- Ensure ClickDetector exists
local clickDetector = part:FindFirstChildOfClass("ClickDetector")
if not clickDetector then
    clickDetector = Instance.new("ClickDetector")
    clickDetector.Parent = part
end

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local openShopEvent = ReplicatedStorage:FindFirstChild("OpenShopGui")

clickDetector.MouseClick:Connect(function(player)
    if openShopEvent then
        openShopEvent:FireClient(player)
    end
end)


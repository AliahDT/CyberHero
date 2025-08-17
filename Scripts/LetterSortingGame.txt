local part = script.Parent

-- Create ProximityPrompt for starting the minigame
local prompt = Instance.new("ProximityPrompt")
prompt.Name = "LetterSortingPrompt"
prompt.ActionText = "Sort Letters"
prompt.ObjectText = "Mail Table"
prompt.KeyboardKeyCode = Enum.KeyCode.E
prompt.HoldDuration = 0
prompt.MaxActivationDistance = 10
prompt.Parent = part

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local event = ReplicatedStorage:FindFirstChild("ShowLetterSortingMinigame")
if not event then
    event = Instance.new("RemoteEvent")
    event.Name = "ShowLetterSortingMinigame"
    event.Parent = ReplicatedStorage
end

prompt.Triggered:Connect(function(player)
    event:FireClient(player)
end)


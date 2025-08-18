local part = script.Parent

-- Create ProximityPrompt if not already present
local prompt = Instance.new("ProximityPrompt")
prompt.Name = "PasswordMinigamePrompt"
prompt.ActionText = "Try Password Minigame"
prompt.ObjectText = "Password Safe"
prompt.KeyboardKeyCode = Enum.KeyCode.E
prompt.HoldDuration = 0
prompt.MaxActivationDistance = 10
prompt.Parent = part

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local event = ReplicatedStorage:FindFirstChild("ShowPasswordMinigame")
if not event then
    event = Instance.new("RemoteEvent")
    event.Name = "ShowPasswordMinigame"
    event.Parent = ReplicatedStorage
end

prompt.Triggered:Connect(function(player)
    event:FireClient(player)
end)


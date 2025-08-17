-- Script to add ProximityPrompts to BinA and BinB for sorting
local bin = script.Parent
local binName = bin.Name

local prompt = Instance.new("ProximityPrompt")
prompt.Name = "BinPrompt"
prompt.ActionText = "Sort Here"
prompt.ObjectText = binName
prompt.KeyboardKeyCode = Enum.KeyCode.E
prompt.HoldDuration = 0
prompt.MaxActivationDistance = 10
prompt.RequiresLineOfSight = false
prompt.Parent = bin
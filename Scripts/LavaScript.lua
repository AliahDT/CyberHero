function onTouch(part) 
local human = part.Parent:findFirstChild("Humanoid") 
if (human == nil) then return end
human.Health = 0 -- then kill the humanoid
end 
script.Parent.Touched:connect(onTouch)

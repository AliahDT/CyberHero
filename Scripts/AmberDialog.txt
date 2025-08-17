local TextLabel = script.Parent:WaitForChild("Frame"):WaitForChild("TextLabel")
script.Value.Value.Enabled = false

function SoundEffect()
	local Sound = Instance.new("Sound",workspace)
	Sound.Name = "TextSound"
	Sound.SoundId = "http://www.roblox.com/asset/?id=3333976425"
	Sound.PlaybackSpeed = 1
	Sound.Volume = 1
	Sound:Play()
	coroutine.resume(coroutine.create(function()
		wait(1)
		Sound:Destroy()
	end))
end

function setText(word)
	local Text = word
	for i = 1, #Text do
		TextLabel.Text = string.sub(Text, 1, i)
		SoundEffect()
		wait(0.04)
	end
end

setText("Hello! I’m Amber, the messenger.")
wait(3)
setText("You’ll be given letters one by one.")
wait(3)
setText("Sort real and safe messages into Bin A, and fake or scam ones into Bin B.")
wait(3)
setText("This will help you learn the difference between genuine messages and spam.")
wait(3)

script.Value.Value.Enabled = true
script.Destroyer:FireServer()
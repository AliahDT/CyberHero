answers={"Online shopping scam"}	--answer here	--dont mind caps
openduration=5

sp=script.Parent
open=false

game.Players.PlayerAdded:connect(function(plr)
	plr.Chatted:connect(function(msg)
		if msg~=nil and not open then
			for i=1,#answers do
				if msg:lower()==answers[i]:lower() then
					sp.Transparency=.5
					sp.CanCollide=false
					open=true
					wait(openduration)
					open=false
					sp.Transparency=0
					sp.CanCollide=true
				end
			end
		end
	end)
end)

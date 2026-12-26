
-----------------------SERVICES-----------------------
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

-----------------------VARIABLES-----------------------
local LocalPlayer = Players.LocalPlayer
local DeathTweenInfo = TweenInfo.new(1)
local DeathTweenProperty = {Color = Color3.fromRGB(255, 30, 34), Transparency = 1}

local function DeathAnimationHandler (character: Model)
	local Humanoid = character:WaitForChild("Humanoid")

	Humanoid.BreakJointsOnDeath = false

	Humanoid.Died:Connect(function()
		for i, part: Instance in character:GetDescendants() do
			if (not part:IsA("Part") and not part:IsA("MeshPart")) then continue end

			TweenService:Create(part,DeathTweenInfo, DeathTweenProperty):Play()
			task.wait()
		end
	end)
	
end


Players.PlayerAdded:Connect(function(player: Player)
	player.CharacterAdded:Connect(function(character: Model)
		print("sus please")
		DeathAnimationHandler(character)
	end)
end)

LocalPlayer.CharacterAdded:Connect(function(character: Model)
	DeathAnimationHandler(character)
end)
if (LocalPlayer.Character ~= nil) then
	print("adding")
	DeathAnimationHandler(LocalPlayer.Character)
end
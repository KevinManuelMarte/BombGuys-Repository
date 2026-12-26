
-----------------------SERVICES-----------------------
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-----------------------VARIABLES-----------------------
local LocalPlayer = Players.LocalPlayer
local TeamIndicatorBillboard = ReplicatedStorage.Client.Assets.TeamIndicatorBillboard

local function AddTeamIndicatorOnPlayer (player: Player)
	local Character = player.Character
	
	if (not Character) then
		return
	end
	
	local Head = Character:WaitForChild("HumanoidRootPart") :: Part
	local TeamIndicatorClone = TeamIndicatorBillboard:Clone()

	TeamIndicatorClone.Parent = Head
	TeamIndicatorClone.Enabled = true
end

task.wait(2)

AddTeamIndicatorOnPlayer(LocalPlayer)

LocalPlayer.CharacterAdded:Connect(function()
	AddTeamIndicatorOnPlayer(LocalPlayer)
end)

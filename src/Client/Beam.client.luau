local BeamToPlayArea = game.ReplicatedStorage:WaitForChild("NewPlayerToPlayBeam")
local AppearBeamToPlayArea: RemoteEvent = game.ReplicatedStorage.Shared:WaitForChild("RemoteEvents"):WaitForChild("AppearBeamToPlayArea")
local LocalPlayer = game.Players.LocalPlayer

AppearBeamToPlayArea.OnClientEvent:Connect(function()

	if (not LocalPlayer.Character) then return end
	if (LocalPlayer:FindFirstChild(BeamToPlayArea.Name)) then return end 

	local NewBeam = BeamToPlayArea:Clone()
	NewBeam.Parent = LocalPlayer.Character.HumanoidRootPart

	NewBeam.CFrame = CFrame.new()
	NewBeam.WorldCFrame = LocalPlayer.Character.HumanoidRootPart.CFrame
	

	NewBeam.Beam.Attachment0 = NewBeam
	NewBeam.Beam.Attachment1 = workspace.PLAY_AREA_ATTACHMENT
	--BeamToPlayArea.Beam.Attachment1 = workspace.PlayAreaBeam

end)


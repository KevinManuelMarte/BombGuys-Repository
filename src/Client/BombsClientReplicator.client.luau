------------------------SERVICES--------------------------
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local Players = game:GetService("Players")

-----------------------MODULES-----------------------------
local MiscUtility = require(ReplicatedStorage.Shared.ModuleScripts.MiscUtility)
local Enumerations = require(ReplicatedStorage.Shared.ModuleScripts.Enumerations)

-----------------------REMOTE EVENTS-----------------------
local CreateBombClientSide: RemoteEvent = ReplicatedStorage.Shared.RemoteEvents.CreateBombClientside
local BombExplodeClientSide: RemoteEvent = ReplicatedStorage.Shared.RemoteEvents.BombExplodeClientSide
local BombAnimating: RemoteEvent = ReplicatedStorage.Shared.RemoteEvents.BombAnimating

------------------------VwwwARIABLES--------------------------
local DefaultBomb = ReplicatedStorage.Shared.Assets.Bombs.DefaultBomb
local ExplosionEffect = ReplicatedStorage.Shared.Assets.ImageEffects.ExplosionEffect
local GameBombs = workspace.Game.Bombs
BombExplodeClientSide.OnClientEvent:Connect(function(Position: Vector3, SuperBomb: boolean)
	

	--local ExplosionEffect = ExplosionEffect:Clone()
	--ExplosionEffect.CFrame = CFrame.new(Position) + Vector3.new(0, 3, 0)
	--ExplosionEffect.Parent = workspace
	
	--local TweenSize = UDim2.new(15, 0, 15, 0)
	--local ImageColor = Color3.fromRGB(255, 255, 255)
	
	--if (SuperBomb) then
	--	TweenSize = UDim2.new(20, 0, 20, 0)
	--	ImageColor = Color3.fromRGB(255, 0, 34)
	--end
	
	--ExplosionEffect.BillboardGui.ImageLabel.ImageColor3 = ImageColor
	--local tween = TweenService:Create(ExplosionEffect.BillboardGui, TweenInfo.new(0.15), {Size = UDim2.new(15, 0, 15, 0)})
	
	--tween.Completed:Connect(function()
	--	task.wait(0.4)
	--	local tween = TweenService:Create(ExplosionEffect.BillboardGui, TweenInfo.new(0.15), {Size = UDim2.new(0, 0, 0, 0)})

	--	tween:Play()

	--	tween.Completed:Connect(function()
	--		ExplosionEffect:Destroy()
	--	end)
	--end)
	
	--tween:Play()
end)

BombAnimating.OnClientEvent:Connect(function(BombID)
	local Bomb = GameBombs:FindFirstChild(BombID)
	if not Bomb then return end 
	
	local FinishedAnimating: boolean = false

	for i, part in Bomb:GetDescendants() do
		if not part:IsA("UnionOperation") and not part:IsA("Part") and not part:IsA("MeshPart")  then
			continue
		end

		local tween = TweenService:Create(part, TweenInfo.new(0.95), {
			Color = Color3.fromRGB(255, 0, 0)
		})

		tween:Play()
	end
	task.spawn(function()
		for i = 0, 1, 1 do
			FinishedAnimating = false

			local EndingTweenEvent: BindableEvent = MiscUtility:tweenScale(1, 0.6, TweenInfo.new(0.25), Bomb)

			EndingTweenEvent.Event:Connect(function()
				local EndingTween: BindableEvent = MiscUtility:tweenScale(0.6, 1, TweenInfo.new(0.25), Bomb)

				EndingTweenEvent:Destroy()

				EndingTween.Event:Connect(function()
					FinishedAnimating = true
					EndingTween:Destroy()
				end)
			end)

			while not FinishedAnimating do
				task.wait()
			end
		end
	end)
end)
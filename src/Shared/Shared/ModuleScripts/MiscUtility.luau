local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local BadgeService = game:GetService("BadgeService")

local module = {}

local TweeningTexts = {}

function module:TweenScaleUITextLabel (Text: TextLabel, endScale: UDim2, tweenInfo: TweenInfo)
	if (table.find(TweeningTexts, Text)) then return end
	table.insert(TweeningTexts, Text)
	local OriginalSize = UDim2.fromScale(Text.Size.X.Scale, Text.Size.Y.Scale)
	
	local NewTween = TweenService:Create(Text, tweenInfo, {Size = endScale})
	NewTween.Completed:Connect(function()
		local tween = TweenService:Create(Text, tweenInfo, {Size = OriginalSize})
		
		tween.Completed:Connect(function()
			table.remove(TweeningTexts, table.find(TweeningTexts, Text))
		end)
		
		tween:Play()
	end)
	NewTween:Play()
end
--Returns a bindable event that fires the moment the tween is completed
function module:tweenScale(startScale : number, endScale : number, tweenInfo : TweenInfo, model : Model): BindableEvent
	local elapsed = 0
	local scale = 0
	local tweenConnection

	local Bindable = Instance.new("BindableEvent")
	
	local function onStep(deltaTime : number)
		elapsed = math.min(elapsed + deltaTime, tweenInfo.Time)

		local alpha = TweenService:GetValue(elapsed / tweenInfo.Time, tweenInfo.EasingStyle, tweenInfo.EasingDirection)
		
		scale = startScale + alpha * (endScale - startScale)

		model:ScaleTo(scale)

		if elapsed == tweenInfo.Time then
			Bindable:Fire()
			tweenConnection:Disconnect()
		end
		
	end

	tweenConnection = RunService.Heartbeat:Connect(onStep)
	
	return Bindable
end

function module:TransformVectorToFake4x4Grid (Position: Vector3): Vector3
	local PosX = math.floor((Position.X)/4) * 4 
	local PosZ = math.floor((Position.Z)/4) * 4 
	
	return Vector3.new(PosX, Position.Y, PosZ)
end

function module:IsPointInPart2D (Point: Vector3, Box: BasePart): boolean
	-- Calculate box bounds
	local halfX = Box.Size.X / 2
	local halfZ = Box.Size.Z / 2

	local minX = Box.Position.X - halfX
	local maxX = Box.Position.X + halfX

	local minZ = Box.Position.Z - halfZ
	local maxZ = Box.Position.Z + halfZ

	-- Check Point inside bounds
	return (
		Point.X >= minX and Point.X <= maxX and
			Point.Z >= minZ and Point.Z <= maxZ
	)
end


function module:awardBadge(player: Player, badgeId: number)
	task.defer(function()
		-- Fetch badge information
		local success, badgeInfo = pcall(BadgeService.GetBadgeInfoAsync, BadgeService, badgeId)
		if success then
			-- Confirm that badge can be awarded
			if badgeInfo.IsEnabled then
				-- Award badge
				local awarded, errorMessage = pcall(BadgeService.AwardBadgeAsync, BadgeService, player.UserId, badgeId)
				if not awarded then
					warn("Error while awarding badge:", errorMessage)
				end
			end
		else
			warn("Error while fetching badge info!")
		end
	end)
end

function module:Animate2DTextPositionTransition (Label: TextLabel,
	InitialOffset: UDim2, 
	FinalPosition: UDim2, 
	InitialTransparency: number, 
	FinalTransparency: number, 
	Color: Color3,
	Text: string)
	
	local OGPosition: UDim2 = Label.Position
	local NewLabel = Label:Clone()
	NewLabel.TextColor3 = Color
	NewLabel.Text = Text
	NewLabel.TextTransparency = InitialTransparency
	--NewLabel.Position = UDim2.new(OGPosition.X.Scale, InitialOffset.X.Offset,OGPosition.Y.Scale, InitialOffset.Y.Offset)
	NewLabel.TextXAlignment = Enum.TextXAlignment.Right
	NewLabel.Parent = Label.Parent
	local TransitionTween = TweenService:Create(NewLabel, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = FinalTransparency, Position = FinalPosition})
	
	TransitionTween.Completed:Connect(function()
		NewLabel:Destroy()
	end)
	
	TransitionTween:Play()
	
end

function module:GetSpiralPositions(minX, maxX, minZ, maxZ, YPos: number): {Vector3}
	local positions = {}

	while minX <= maxX and minZ <= maxZ do
		-- Top row (left → right)
		for x = minX, maxX do
			table.insert(positions, Vector3.new(x, YPos, minZ))
		end
		minZ += 1

		-- Right column (top → bottom)
		for z = minZ, maxZ do
			table.insert(positions, Vector3.new(maxX, YPos, z))
		end
		maxX -= 1

		if minZ <= maxZ then
			-- Bottom row (right → left)
			for x = maxX, minX, -1 do
				table.insert(positions, Vector3.new(x, YPos, maxZ))
			end
			maxZ -= 1
		end

		if minX <= maxX then
			-- Left column (bottom → top)
			for z = maxZ, minZ, -1 do
				table.insert(positions, Vector3.new(minX, YPos, z))
			end
			minX += 1
		end
	end

	return positions
end

return module

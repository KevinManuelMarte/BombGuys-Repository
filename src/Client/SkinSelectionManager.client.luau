----------------------SERVICES---------------------
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")

----------------------EVENTS------------------------
local UserSelectingSkin: RemoteFunction = ReplicatedStorage.Shared.RemoteEvents.UserSelectingSkin
local GetSelectedSkin: RemoteFunction = ReplicatedStorage.Shared.RemoteEvents.GetSelectedSkin

----------------------VARIABLES---------------------
local SkinPassesFolder = workspace.SkinsPasses
local PlaneSkinPassesFolder = workspace.PlaneSkinsPasses

local ClickSound = SoundService.SoundEffects.Lobby_Sounds.ClickSound

local BombSkinsButtons: {TextButton} = {}
local PlaneSkinsButtons: {TextButton} = {}

local SelectedBombSkin: string = GetSelectedSkin:InvokeServer("Bomb")
local SelectedPlaneSkin: string = GetSelectedSkin:InvokeServer("Plane")
local function MarkEverSkinAsDequipped (Type: "Bomb" | "Plane")
	if (Type == "Plane") then
		for i, SkinButton in PlaneSkinsButtons do
			SkinButton.Text = "UNEQUIPPED"
			SkinButton.BackgroundColor3 = Color3.fromRGB(255, 55, 58)
		end
	elseif (Type == "Bomb") then
		for i, SkinButton in BombSkinsButtons do
			SkinButton.Text = "UNEQUIPPED"
			SkinButton.BackgroundColor3 = Color3.fromRGB(255, 55, 58)
		end
	end
end
local function doThing (SkinSection: Instance, BuySkinButton: TextButton, Type: "Bomb" | "Plane")
	
	ClickSound:Play()
	
	local SkinName = string.upper(SkinSection.Name)
	local succesful = UserSelectingSkin:InvokeServer(Type, SkinName)
	
	SelectedBombSkin = GetSelectedSkin:InvokeServer("Bomb")
	SelectedPlaneSkin = GetSelectedSkin:InvokeServer("Plane")
	
	if (succesful == true) then
		MarkEverSkinAsDequipped(Type)
		BuySkinButton.Text = "EQUIPPED"
		BuySkinButton.BackgroundColor3 = Color3.fromRGB(87, 255, 26)
		
	else

		if (Type == "Bomb") then
			workspace.SkinsPasses.Default.SkinPartUI.SkinBuyingUI.Container.BuyButton.Text = "EQUIPPED"
			workspace.SkinsPasses.Default.SkinPartUI.SkinBuyingUI.Container.BuyButton.BackgroundColor3 = Color3.fromRGB(87, 255, 26)
			local succesful = UserSelectingSkin:InvokeServer(Type, "DEFAULT")			
		elseif (Type == "Plane") then
			workspace.PlaneSkinsPasses.PlaneDefault.SkinPartUI.SkinBuyingUI.Container.BuyButton.Text = "EQUIPPED"
			workspace.PlaneSkinsPasses.PlaneDefault.SkinPartUI.SkinBuyingUI.Container.BuyButton.BackgroundColor3 = Color3.fromRGB(87, 255, 26)
			local succesful = UserSelectingSkin:InvokeServer(Type, "PLANEDEFAULT")
		end
		BuySkinButton.Text = "UNEQUIPPED"
		BuySkinButton.BackgroundColor3 = Color3.fromRGB(255, 55, 58)
	end
	

	
	
end


for i, BombSkinSection  in SkinPassesFolder:GetChildren() do
	local SkinPartUI: Part = BombSkinSection:WaitForChild("SkinPartUI")
	local SkinBuyingUI: SurfaceGui = SkinPartUI:WaitForChild("SkinBuyingUI")
	local UIContainer: Frame = SkinBuyingUI:WaitForChild("Container")
	local BuySkinButton: TextButton = UIContainer:WaitForChild("BuyButton")
	local InteractionPrompt = SkinPartUI:FindFirstChildWhichIsA("ProximityPrompt")
	
	BuySkinButton.Activated:Connect(function()
		doThing(BombSkinSection, BuySkinButton, "Bomb")
	end)
	
	InteractionPrompt.PromptButtonHoldEnded:Connect(function()
		doThing(BombSkinSection, BuySkinButton, "Bomb")
	end)
	

	
	if (SelectedBombSkin == string.upper(BombSkinSection.Name)) then
		BuySkinButton.Text = "EQUIPPED"
		BuySkinButton.BackgroundColor3 = Color3.fromRGB(87, 255, 26)
	end
	
	table.insert(BombSkinsButtons, BuySkinButton)
end

for i, PlaneSkinSection in PlaneSkinPassesFolder:GetChildren() do
	local SkinPartUI: Part = PlaneSkinSection:WaitForChild("SkinPartUI")
	local SkinBuyingUI: SurfaceGui = SkinPartUI:WaitForChild("SkinBuyingUI")
	local UIContainer: Frame = SkinBuyingUI:WaitForChild("Container")
	local BuySkinButton: TextButton = UIContainer:WaitForChild("BuyButton")
	local InteractionPrompt = SkinPartUI:FindFirstChildWhichIsA("ProximityPrompt")
	
	BuySkinButton.Activated:Connect(function()

		doThing(PlaneSkinSection, BuySkinButton, "Plane")
	end)
	
	InteractionPrompt.PromptButtonHoldEnded:Connect(function()
		doThing(PlaneSkinSection, BuySkinButton, "Plane")
	end)
	

	if (SelectedPlaneSkin == string.upper(PlaneSkinSection.Name)) then
		BuySkinButton.Text = "EQUIPPED"
		BuySkinButton.BackgroundColor3 = Color3.fromRGB(87, 255, 26)
	end
	
	table.insert(PlaneSkinsButtons, BuySkinButton)
end
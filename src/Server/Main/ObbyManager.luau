-------------SERVICES
local PlayersService = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-------------EVENTS
local UpdateCoinsUI = ReplicatedStorage.Shared.RemoteEvents.UpdatePlayerCoinsUI
local PlayerDataIncrease = ServerStorage.BindableEvents.PlayerDataIncrease
local PlayerDataGetter = ServerStorage.BindableEvents.PlayerDataGetter

-------------MODULES

-------------VARIABLES
local Obby = workspace.OBBY
local Obby_KillParts = Obby.KillParts
local Obby_CollectionCoins = Obby.CoinsCollection

-------------FUNCTIONS

--Used for coins in the obby to check if there is any player near them to collect thme
local function ObbyCoin_CheckForPlayersNear (Coin: MeshPart)         
    const CoinPosition: Vector3 = Coin.Position

    for i, player in PlayersService:GetPlayers() do
        local character: Model? = player.Character
        if (not character) then continue end
        
        local humanoidRootPart: Part? = character:FindFirstChild("HumanoidRootPart") :: Part
        if (not humanoidRootPart) then continue end
        
        local distance: number = (humanoidRootPart.Position - CoinPosition).Magnitude
        if (distance > 10) then return end


        PlayerDataIncrease:Fire(player, "Coins", 30)
        UpdateCoinsUI:FireClient(player, PlayerDataGetter:Invoke(player, "Coins"))
        
        Coin:SetAttribute("Collected", true)
        Coin.Transparency = 0.8

        
        task.delay(60, function()
            Coin:SetAttribute("Collected", false)
            Coin.Transparency = 0
        end)

    end
end 

local function InitObbyKillParts() 
    for i, part in Obby_KillParts:GetChildren() do
        if (not part:IsA("MeshPart") and not part:IsA("Part")) then continue end
        
        part.Touched:Connect(function(part: Part)
            if (not part.Parent) then return end
            local player = game.Players:GetPlayerFromCharacter(part.Parent)
            if (not player) then return end
            
            player.Character.Humanoid.Health = 0
        end)
    end
end

local function InitObbyCollectionCoins()
    for i, Coin in Obby_CollectionCoins:GetChildren() do
        print(Coin:IsA("MeshPart"))
        if (Coin:IsA("MeshPart") == false) then continue end
        
        task.spawn(function()
            while task.wait() do
                print("coin")
                if (Coin:GetAttribute("Collected") == true) then continue end
                ObbyCoin_CheckForPlayersNear(Coin)
            end
        end)
    end
end

---------------MODULE
local ObbyManager = {}

--Start the obby kill parts and coins collection systems
function ObbyManager:Init() 
    InitObbyKillParts()
        InitObbyCollectionCoins()
end

return ObbyManager


local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GroupsService = game:GetService("GroupService")

local PromptJoinCommunity: RemoteEvent = ReplicatedStorage.Shared.RemoteEvents.PromptJoinCommunity

PromptJoinCommunity.OnClientEvent:Connect(function(GroupID: number)


	GroupsService:PromptJoinAsync(GroupID)
end)

print("XD")
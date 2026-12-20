-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AdCampaignEligibility.fetchAdCampaignEligibility
-- Decompile time: 0.92 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local CreatorAgentChat = require(DataHydration.CreatorAgentChat)

require(script.Parent.AdCampaignEligibilityStoreTypes)

return function(a1) -- Line: 11; upvalues: CreatorAgentChat (val), HttpClient (val); types: a1: number
    return HttpClient.asPromise(
        (CreatorAgentChat.getCreatorAgentChatStore(false)).adCampaignEligibility({universeId = a1})
    )
end
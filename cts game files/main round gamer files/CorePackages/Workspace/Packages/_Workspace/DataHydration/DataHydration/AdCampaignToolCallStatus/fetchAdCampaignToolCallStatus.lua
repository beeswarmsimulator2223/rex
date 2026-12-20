-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AdCampaignToolCallStatus.fetchAdCampaignToolCallStatus
-- Decompile time: 1.03 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)

require(script.Parent.AdCampaignToolCallStatusStoreTypes)

return function(a1, a2)
    -- Line: 10
    -- upvalues: CreatorAgentChat (val), HttpClient (val)
    -- types: a1: string, a2: number
    return HttpClient.asPromise(
        (CreatorAgentChat.getCreatorAgentChatStore(false)).adCampaignToolCallStatus({toolCallId = a1})
    )
end
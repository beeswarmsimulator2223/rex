-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.decodeAdCampaignCreateResult
-- Decompile time: 1.26 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local t = require(Parent.t)

require(script.Parent.Types.store)

local FFlagBuildAgentAdCampaignCard = require(script.Parent.FFlagBuildAgentAdCampaignCard)
local u27 = t.interface({
    campaignId = t.string,
    status = t.string,
    toolCallId = t.optional(t.string),
})

return function(a1) -- Line: 15; upvalues: u27 (val), FFlagBuildAgentAdCampaignCard (val)
    local v1, v2 = u27(a1)

    if not v1 then
        return nil, "Invalid ad campaign create response: " .. tostring(v2)
    end

    if a1.campaignId == "" then
        return nil, "Invalid ad campaign create response: campaignId must be non-empty"
    end

    if not FFlagBuildAgentAdCampaignCard then
        return a1, nil
    end

    if a1.status ~= "" and a1.toolCallId ~= "" then
        return a1, nil
    end

    return nil, "Invalid ad campaign create response: status and toolCallId must be non-empty"
end
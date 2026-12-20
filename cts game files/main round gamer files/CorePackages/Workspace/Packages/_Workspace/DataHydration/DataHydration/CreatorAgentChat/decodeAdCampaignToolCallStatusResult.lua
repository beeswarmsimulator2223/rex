-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.decodeAdCampaignToolCallStatusResult
-- Decompile time: 1.57 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local t = require(Parent.t)

require(script.Parent.Types.store)

local u34 = t.interface({
    status = t.union(t.literal("none"), t.literal("processing"), t.literal("created"), t.literal("failed")),
    campaignId = t.optional(t.string),
})

return function(a1) -- Line: 13; upvalues: u34 (val)
    local v1, v2 = u34(a1)

    if not v1 then
        return nil, "Invalid ad campaign tool-call status response: " .. tostring(v2)
    end

    if a1.status ~= "" and a1.campaignId ~= "" then
        return a1, nil
    end

    return nil, "Invalid ad campaign tool-call status response: status and campaignId must be non-empty"
end
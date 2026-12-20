-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.decodeAdCampaignCheckFundsResult
-- Decompile time: 1.00 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local t = require(Parent.t)

require(script.Parent.Types.store)

local u29 = t.interface({
    canFund = t.boolean,
    fundingSource = t.union(t.literal("ad_credit"), t.literal("robux"), t.literal("none")),
})

return function(a1) -- Line: 13; upvalues: u29 (val)
    local v1, v2 = u29(a1)

    if not v1 then
        return nil, "Invalid ad campaign check funds response: " .. tostring(v2)
    end

    return a1, nil
end
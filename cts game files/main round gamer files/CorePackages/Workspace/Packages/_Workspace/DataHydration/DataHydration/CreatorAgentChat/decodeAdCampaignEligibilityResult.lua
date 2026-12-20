-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.decodeAdCampaignEligibilityResult
-- Decompile time: 1.87 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local t = require(Parent.t)

require(script.Parent.Types.store)

local u41 = t.interface({
    userEligible = t.boolean,
    universeEligible = t.boolean,
    freeCreditsRemaining = t.integer,
    cardType = t.union(t.literal("promote_free"), t.literal("promote_paid"), t.literal("none")),
    ineligibleReasons = t.array(t.string),
    offer = t.optional(
        t.interface({displayAmountRobux = t.integer, durationDays = t.integer})
    ),
})

return function(a1) -- Line: 20; upvalues: u41 (val)
    local v1, v2 = u41(a1)

    if not v1 then
        return nil, "Invalid ad campaign eligibility response: " .. tostring(v2)
    end

    if a1.freeCreditsRemaining < 0 then
        return nil, "Invalid ad campaign eligibility response: freeCreditsRemaining must be non-negative"
    end

    if a1.offer ~= nil then
        if a1.offer.displayAmountRobux < 0 then
            return nil, "Invalid ad campaign eligibility response: offer.displayAmountRobux must be non-negative"
        end

        if a1.offer.durationDays <= 0 then
            return nil, "Invalid ad campaign eligibility response: offer.durationDays must be positive"
        end
    end

    return a1, nil
end
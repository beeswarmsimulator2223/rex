-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.BuyRobuxInExperience.BuyRobuxInExperience
-- Decompile time: 0.69 ms

local BuyRobuxRouting = require(script.Parent.BuyRobuxRouting)
return {
    openBuyRobux = function(a1, a2, a3) -- Line: 12; upvalues: BuyRobuxRouting (val); types: a2: function, a3: string
        BuyRobuxRouting.logBuyRobuxRoutingCallsite(a3)

        local v1 = BuyRobuxRouting.resolveAndLogDestination(a1)

        if v1.kind == "web" then
            a2(v1.url)
            return
        end

        a2(BuyRobuxRouting.fallbackWebUrl(a1))
    end,
    ["jest.config"] = script["jest.config"],
}
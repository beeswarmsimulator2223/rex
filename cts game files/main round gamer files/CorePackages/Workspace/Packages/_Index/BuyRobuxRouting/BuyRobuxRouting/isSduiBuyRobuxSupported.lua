-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.BuyRobuxRouting.BuyRobuxRouting.isSduiBuyRobuxSupported
-- Decompile time: 0.55 ms

local BuyRobuxRouting = script:FindFirstAncestor("BuyRobuxRouting")
local Parent = BuyRobuxRouting.Parent
local SharedFlags = require(Parent.SharedFlags)
local EngineFeatures = require(BuyRobuxRouting.EngineFeatures)

return function() -- Line: 11; upvalues: SharedFlags (val), EngineFeatures (val)
    return SharedFlags.FFlagSduiBuyRobuxHydration
        and EngineFeatures.isRobloxSubscriptionReadSupported()
            and EngineFeatures.isFirstTimePurchaseConsentStorageSupported()
end
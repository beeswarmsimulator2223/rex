-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.NetworkRequests.getUserSubscriptionDetails
-- Decompile time: 1.24 ms

local Parent = (script:FindFirstAncestor("CancelSubscriptionApp")).Parent
local Promise = require(Parent.Promise)
local MarketplaceService = game:GetService("MarketplaceService")

return function(a1, a2) -- Line: 6; upvalues: Promise (val), MarketplaceService (val)
    return Promise.new(function(a1, a2_2) -- Line: 7; upvalues: MarketplaceService (upval), a2 (val)
        local success, err = pcall(function() -- Line: 8; upvalues: MarketplaceService (upval), a2 (upval)
            return MarketplaceService:GetUserSubscriptionDetailsInternalAsync(a2)
        end)

        if success then
            a1(err)
            return
        end

        a2_2(err)
    end)
end
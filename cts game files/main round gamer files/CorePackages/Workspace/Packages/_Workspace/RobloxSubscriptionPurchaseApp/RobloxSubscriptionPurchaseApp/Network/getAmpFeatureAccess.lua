-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Network.getAmpFeatureAccess
-- Decompile time: 3.07 ms

local Parent = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Parent
local Promise = require(Parent.Promise)
local Url = require(Parent.Http).Url
local HttpRequest = require(script.Parent.HttpRequest)
local u23 = game:DefineFastString("RobloxPlusAmpFeatureName", "IsRobloxPlusSubscribed")
local u29 = game:DefineFastString("RobloxPlusAmpNamespace", "subscriptions/PlusSubscription")

return function() -- Line: 12; upvalues: Url (val), u23 (val), u29 (val), HttpRequest (val), Promise (val)
    local v1 = Url.APIS_URL
        .. "access-management/v1/feature-access?"
            .. Url:makeQueryString({featureNames = u23, namespace = u29})
    return ((HttpRequest.new():get(v1)):andThen(function(a1) -- Line: 23
        local features = a1 and a1.features

        if type(features) == "table" and #features > 0 then
            return features[1].access
        end

        return nil
    end)):catch(function() -- Line: 30; upvalues: Promise (upval)
        return Promise.resolve(nil)
    end)
end
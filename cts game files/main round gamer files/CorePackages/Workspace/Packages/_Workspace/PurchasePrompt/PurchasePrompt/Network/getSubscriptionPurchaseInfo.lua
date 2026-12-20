-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.getSubscriptionPurchaseInfo
-- Decompile time: 0.88 ms

local Parent = script.Parent.Parent
local Promise = require(Parent.Promise)
local parseSubscriptionError = require(Parent.Utils.parseSubscriptionError)

return function(a1, a2) -- Line: 5; upvalues: Promise (val), parseSubscriptionError (val)
    return (a1.getSubscriptionPurchaseInfo(a2)):catch(function(a1)
        -- Line: 6
        -- upvalues: Promise (upval), parseSubscriptionError (upval)
        return Promise.reject(parseSubscriptionError(a1))
    end)
end
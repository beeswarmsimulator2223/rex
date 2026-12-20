-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.performSubscriptionPurchase
-- Decompile time: 0.77 ms

local Parent = script.Parent.Parent
local Promise = require(Parent.Promise)
local parseSubscriptionError = require(Parent.Utils.parseSubscriptionError)

return function(a1, a2, a3) -- Line: 5; upvalues: Promise (val), parseSubscriptionError (val)
    return (a1.performSubscriptionPurchase(a2, a3)):catch(function(a1)
        -- Line: 6
        -- upvalues: Promise (upval), parseSubscriptionError (upval)
        return Promise.reject(parseSubscriptionError(a1))
    end)
end
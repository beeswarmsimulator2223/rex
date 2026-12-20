-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.checkUserPurchaseSettings
-- Decompile time: 5.74 ms

local Parent = script.Parent.Parent
local PurchaseError = require(Parent.Enums.PurchaseError)
local Promise = require(Parent.Promise)

return function(a1) -- Line: 7; upvalues: Promise (val), PurchaseError (val)
    return ((a1.checkUserPurchaseSettings()):andThen(function(a1) -- Line: 10; upvalues: Promise (upval)
        return Promise.resolve(a1)
    end)):catch(function(a1) -- Line: 13; upvalues: Promise (upval), PurchaseError (upval)
        return Promise.reject(PurchaseError.UnknownFailure)
    end)
end
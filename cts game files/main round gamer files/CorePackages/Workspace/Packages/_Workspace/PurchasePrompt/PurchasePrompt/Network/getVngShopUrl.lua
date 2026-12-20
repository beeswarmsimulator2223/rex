-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.getVngShopUrl
-- Decompile time: 1.23 ms

local Parent = script.Parent.Parent
local PurchaseError = require(Parent.Enums.PurchaseError)
local Promise = require(Parent.Promise)

return function(a1) -- Line: 5; upvalues: Promise (val), PurchaseError (val)
    return ((a1.getVngShopUrl()):andThen(function(a1) -- Line: 8; upvalues: Promise (upval)
        return Promise.resolve(a1)
    end)):catch(function(a1) -- Line: 11; upvalues: Promise (upval), PurchaseError (upval)
        return Promise.reject(PurchaseError.UnknownFailure)
    end)
end
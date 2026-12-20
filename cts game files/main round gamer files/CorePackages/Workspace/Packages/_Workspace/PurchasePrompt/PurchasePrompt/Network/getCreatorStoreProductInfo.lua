-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.getCreatorStoreProductInfo
-- Decompile time: 1.38 ms

local Parent = script.Parent.Parent
local PurchaseError = require(Parent.Enums.PurchaseError)
local Promise = require(Parent.Promise)

return function(a1, a2, a3) -- Line: 6; upvalues: Promise (val), PurchaseError (val); types: a2: number, a3: string
    return ((a1.getCreatorStoreProductInfo(a2, a3)):andThen(function(a1) -- Line: 9; upvalues: Promise (upval)
        return Promise.resolve(a1)
    end)):catch(function(a1) -- Line: 12; upvalues: Promise (upval), PurchaseError (upval)
        return Promise.reject(PurchaseError.UnknownFailure)
    end)
end
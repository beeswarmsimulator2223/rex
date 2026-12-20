-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.getResellers
-- Decompile time: 0.76 ms

local Parent = script.Parent.Parent
local PurchaseError = require(Parent.Enums.PurchaseError)
local Promise = require(Parent.Promise)

return function(a1, a2, a3) -- Line: 6; upvalues: Promise (val), PurchaseError (val); types: a2: string, a3: number?
    return ((a1.getResellers(a2, a3)):andThen(function(a1) -- Line: 9; upvalues: Promise (upval)
        return Promise.resolve(a1)
    end)):catch(function(a1) -- Line: 12; upvalues: Promise (upval), PurchaseError (upval)
        return Promise.reject(PurchaseError.UnknownFailure)
    end)
end
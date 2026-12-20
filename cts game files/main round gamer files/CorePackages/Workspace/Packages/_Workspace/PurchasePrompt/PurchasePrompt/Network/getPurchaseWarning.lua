-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.getPurchaseWarning
-- Decompile time: 1.39 ms

local Parent = script.Parent.Parent
local PurchaseError = require(Parent.Enums.PurchaseError)
local Promise = require(Parent.Promise)

return function(a1, a2, a3, a4)
    -- Line: 5
    -- upvalues: Promise (val), PurchaseError (val)
    -- types: a2: string?, a3: number?, a4: boolean
    return ((a1.getPurchaseWarning(a2, a3, a4)):andThen(function(a1) -- Line: 8; upvalues: Promise (upval)
        return Promise.resolve(a1)
    end)):catch(function(a1) -- Line: 11; upvalues: Promise (upval), PurchaseError (upval)
        return Promise.reject(PurchaseError.UnknownFailure)
    end)
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.getBalanceInfo
-- Decompile time: 1.82 ms

local Parent = script.Parent.Parent
local PurchaseError = require(Parent.Enums.PurchaseError)
local Promise = require(Parent.Promise)
local FFlagAddPurchaseOptionForProvidingBalance = require(Parent.Parent.SharedFlags).FFlagAddPurchaseOptionForProvidingBalance

return function(a1, a2, a3, a4, a5)
    -- Line: 10
    -- upvalues: FFlagAddPurchaseOptionForProvidingBalance (val), Promise (val), PurchaseError (val)
    -- types: a4: boolean?, a5: number?
    if FFlagAddPurchaseOptionForProvidingBalance and a5 ~= nil then
        return Promise.resolve({hasFailed = false, robux = a5})
    end

    return ((a1.getBalanceInfo()):andThen(function(a1) -- Line: 22; upvalues: a2 (val), a3 (val), Promise (upval)
        if a2.isStudio() and not a3 then
            a1.robux = 2147483647
        end

        a1.hasFailed = false

        return Promise.resolve(a1)
    end)):catch(function(a1) -- Line: 33; upvalues: a4 (val), Promise (upval), PurchaseError (upval)
        if a4 then
            return Promise.resolve({robux = 0, hasFailed = true})
        end

        return Promise.reject(PurchaseError.UnknownFailure)
    end)
end
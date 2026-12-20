-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.NetworkRequests.getBalanceAfterPurchaseWebview
-- Decompile time: 1.20 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local Promise = require(Parent.Promise)
local getBalanceRequest = require(CurrencyTransfers.NetworkRequests.getBalanceRequest)

return function(a1, a2) -- Line: 17; upvalues: getBalanceRequest (val), Promise (val); types: a1: table?
    local refetchDelaySeconds = if not a1 then
        0.45
    else
        if a1.refetchDelaySeconds == nil then 0.45 else a1.refetchDelaySeconds
    return (getBalanceRequest(nil, a2)):andThen(function(a1)
        -- Line: 22
        -- upvalues: refetchDelaySeconds (val), Promise (upval), getBalanceRequest (upval), a2 (val)
        -- types: a1: number
        if refetchDelaySeconds <= 0 then
            return a1
        end

        return (Promise.delay(refetchDelaySeconds)):andThen(function()
            -- Line: 26
            -- upvalues: getBalanceRequest (upval), a2 (upval), a1 (val)
            return ((getBalanceRequest(nil, a2)):andThen(function(a1_2)
                -- Line: 28
                -- upvalues: a1 (upval)
                -- types: a1_2: number
                return (math.max(a1, a1_2))
            end)):catch(function() -- Line: 31; upvalues: a1 (upval)
                return a1
            end)
        end)
    end)
end
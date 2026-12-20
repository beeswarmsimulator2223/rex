-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.AccountInfoReducer
-- Decompile time: 3.79 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local AccountInfoReceived = require(PurchasePrompt.Actions.AccountInfoReceived)
local BalanceInfoRecieved = require(PurchasePrompt.Actions.BalanceInfoRecieved)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AccountInfoReceived.name] = function(a1, a2) -- Line: 11
    return {
        balance = a1.balance,
        membershipType = if not a2.accountInfo.isPremium then 0 else 4,
    }
end

v1[BalanceInfoRecieved.name] = function(a1, a2) -- Line: 23
    local balanceInfo = a2.balanceInfo
    return {
        balance = balanceInfo.robux,
        hasFailed = balanceInfo.hasFailed,
        membershipType = a1.membershipType,
    }
end

return (createReducer(
    {},
    v1
))
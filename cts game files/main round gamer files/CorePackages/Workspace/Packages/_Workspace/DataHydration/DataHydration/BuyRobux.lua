-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.BuyRobux
-- Decompile time: 1.17 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)

require(script.BuyRobuxStoreTypes)

local createBuyRobuxStore = require(script.createBuyRobuxStore)

return {
    createBuyRobuxStore = createBuyRobuxStore,
    getOneTimeProductStore = Signals.createComputed(function() -- Line: 15; upvalues: createBuyRobuxStore (val)
        return createBuyRobuxStore()
    end),
    getSubscriptionProductStore = Signals.createComputed(function() -- Line: 19; upvalues: createBuyRobuxStore (val)
        return createBuyRobuxStore()
    end),
    getPendingTransferStore = Signals.createComputed(function() -- Line: 23; upvalues: createBuyRobuxStore (val)
        return createBuyRobuxStore()
    end),
    getBonusItemStore = Signals.createComputed(function() -- Line: 27; upvalues: createBuyRobuxStore (val)
        return createBuyRobuxStore()
    end),
}
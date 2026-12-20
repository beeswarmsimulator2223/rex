-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GameSubscription.createGameSubscriptionStore
-- Decompile time: 1.17 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local createDataCache = require(DataHydration.createDataCache)

require(DataHydration.DataHydrationTypes)
require(script.Parent.GameSubscriptionStoreTypes)

return function() -- Line: 12; upvalues: createDataCache (val)
    local v1 = createDataCache()
    return {
        getGameSubscriptionInfo = v1.getItem,
        updateGameSubscriptionInfo = v1.updateItem,
        updateGameSubscriptionInfos = v1.updateItems,
        clear = v1.clear,
        dispose = v1.dispose,
    }
end
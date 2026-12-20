-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.BuyRobux.createBuyRobuxStore
-- Decompile time: 0.59 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local createDataCache = require(DataHydration.createDataCache)

require(DataHydration.DataHydrationTypes)
require(script.Parent.BuyRobuxStoreTypes)

return function() -- Line: 12; upvalues: createDataCache (val)
    local v1 = createDataCache()
    return {
        getInfo = v1.getItem,
        updateInfos = v1.replaceItems,
        clear = v1.clear,
        dispose = v1.dispose,
    }
end
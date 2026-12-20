-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.ConnectionsPlayed.createConnectionsPlayedStore
-- Decompile time: 0.92 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local createDataCache = require(DataHydration.createDataCache)

require(DataHydration.DataHydrationTypes)
require(script.Parent.ConnectionsPlayedStoreTypes)

return function() -- Line: 11; upvalues: createDataCache (val)
    local v1 = createDataCache()
    return {
        getConnectionsPlayed = v1.getItem,
        updateItems = v1.updateItems,
        clear = v1.clear,
    }
end
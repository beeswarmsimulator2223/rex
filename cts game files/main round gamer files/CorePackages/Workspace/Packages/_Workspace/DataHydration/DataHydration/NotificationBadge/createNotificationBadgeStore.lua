-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.NotificationBadge.createNotificationBadgeStore
-- Decompile time: 1.62 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local createDataCache = require(DataHydration.createDataCache)

require(DataHydration.DataHydrationTypes)
require(script.Parent.NotificationBadgeStoreTypes)

local createDataResolver = require(DataHydration.createDataResolver)

return function() -- Line: 10; upvalues: createDataCache (val), createDataResolver (val), Promise (val)
    local v1 = createDataCache()
    local v2 = createDataResolver({
        cache = v1,
        fetchFn = function(a1) -- Line: 15; upvalues: Promise (upval); types: a1: table
            return Promise.resolve({})
        end,
    })

    return {
        getNotificationBadge = v2.getCachedItem,
        getNotificationBadges = v2.getCachedItems,
        updateNotificationBadge = v1.updateItem,
        updateNotificationBadges = v1.updateItems,
        clear = v2.clear,
        dispose = v2.dispose,
    }
end
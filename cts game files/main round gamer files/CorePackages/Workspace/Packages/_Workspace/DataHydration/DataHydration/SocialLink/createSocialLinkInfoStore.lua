-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.SocialLink.createSocialLinkInfoStore
-- Decompile time: 1.66 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local createDataCache = require(DataHydration.createDataCache)

require(DataHydration.DataHydrationTypes)
require(script.Parent.SocialLinkInfoStoreTypes)

local createDataResolver = require(DataHydration.createDataResolver)

return function() -- Line: 10; upvalues: createDataCache (val), createDataResolver (val), Promise (val)
    local v1 = createDataCache()
    local v2 = createDataResolver({
        cache = v1,
        fetchFn = function(a1) -- Line: 14; upvalues: Promise (upval); types: a1: table
            return Promise.resolve({})
        end,
    })

    return {
        getSocialLinkInfo = v2.getCachedItem,
        getSocialLinkInfos = v2.getCachedItems,
        updateSocialLinkInfo = v1.updateItem,
        updateSocialLinkInfos = v1.updateItems,
        clear = v1.clear,
        dispose = v1.dispose,
    }
end
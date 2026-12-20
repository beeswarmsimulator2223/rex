-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Song.createSongInfoStore
-- Decompile time: 0.61 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local createDataCache = require(DataHydration.createDataCache)

require(DataHydration.DataHydrationTypes)

return function() -- Line: 14; upvalues: createDataCache (val)
    local v1 = createDataCache()
    return {getSongInfo = v1.getItem, updateSongs = v1.updateItems}
end
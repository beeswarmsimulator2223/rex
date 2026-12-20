-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Profile.hydratePresenceFromProfileMetadata
-- Decompile time: 1.02 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local PresenceStore = require(DataHydration.Presence.PresenceStore)
local normalizePresenceRawData = require(DataHydration.Presence.normalizePresenceRawData)

return function(a1, a2)
    -- Line: 19
    -- upvalues: normalizePresenceRawData (val), PresenceStore (val)
    -- types: a1: string, a2: table?
    local presence = a2 and a2.presence

    if presence == nil then
        return
    end

    local v1 = normalizePresenceRawData(presence, a1)

    if v1 == nil then
        return
    end

    PresenceStore.get().UpdateUserPresence(
        a1,
        v1,
        {isRealtimeUnknown = true}
    )
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Utils.buildTTIStatArgs
-- Decompile time: 1.69 ms

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
require(TimeToInteractiveTracker.Stores.types)

local mergeTTIEventMetadata = require(TimeToInteractiveTracker.Utils.mergeTTIEventMetadata)
local getMemoryMb = require(TimeToInteractiveTracker.Utils.getMemoryMb)
local FFlagTTITrackerMemoryTracking = require(TimeToInteractiveTracker.Utils.FFlagTTITrackerMemoryTracking)

return function(a1, a2)
    -- Line: 12
    -- upvalues: FFlagTTITrackerMemoryTracking (val), getMemoryMb (val), mergeTTIEventMetadata (val)
    -- types: a2: number
    local v1 = (a2 - a1.startTime) * 1000
    local v2 = if not FFlagTTITrackerMemoryTracking then nil else getMemoryMb()

    return {
        statName = a1.statName,
        deltaMs = v1,
        metaData = mergeTTIEventMetadata(
            a1.metaData,
            {startTime = a1.startTime, endTime = a2, deltaMs = v1}
        ),
        samplingRateOverride = a1.samplingRateOverride,
        milestones = a1.milestones,
        playSessionId = a1.playSessionId,
        universeId = a1.universeId,
        totalMemoryMB = if not v2 then nil else v2.totalMemoryMB,
        luaHeapMB = if not v2 then nil else v2.luaHeapMB,
    }
end
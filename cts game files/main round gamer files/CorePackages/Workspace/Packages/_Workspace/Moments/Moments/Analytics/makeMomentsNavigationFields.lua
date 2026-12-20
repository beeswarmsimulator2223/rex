-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.makeMomentsNavigationFields
-- Decompile time: 1.34 ms

local Moments = script:FindFirstAncestor("Moments")
local Constants = require(Moments.Constants)

require(Moments.Enums.NavigationDestinationType)

return function(a1) -- Line: 34; upvalues: Constants (val); types: a1: table
    local v1 = {
        client_event_timestamp_ms = a1.clientEventTimestampMs,
        feedItemId = a1.feedItemId,
        viewId = a1.viewId,
        durationSeconds = tostring(a1.durationSeconds),
        destinationType = a1.destinationType,
    }

    if a1.includeRecommendationDetail then
        v1.impressionType = tostring(1)
        v1.sourceSurface = Constants.SOURCE_SURFACE
        v1.itemPosition = tostring(a1.itemPosition)
        v1.tracingId = a1.tracingId or ""
    end

    return v1
end
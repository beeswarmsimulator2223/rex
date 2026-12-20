-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Analytics.reportMusicSearchCounts
-- Decompile time: 1.17 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local FFlagMomentsCreationMusicSearchCountTelemetry = require(MomentsCommon.Flags.FFlagMomentsCreationMusicSearchCountTelemetry)
local u13 = {
    eventName = "MomentsCreationMusicSearchRawCount",
    links = "",
    description = "Music-search result count BEFORE the creation-flow ISRC/RecordingCode filter (post creator-filter). Aggregated to p50/p95/p99; compare against MomentsCreationMusicSearchFilteredCount to see the filter drop. Dimensioned by queryPresent.",
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {2026, 8, 27},
}
local u20 = {
    eventName = "MomentsCreationMusicSearchFilteredCount",
    links = "",
    description = "Music-search result count AFTER the creation-flow ISRC/RecordingCode filter (tracks shown to the user). Aggregated to p50/p95/p99; compare against MomentsCreationMusicSearchRawCount to see the filter drop. Dimensioned by queryPresent.",
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {2026, 8, 27},
}

local function defaultEmit(a1, a2, a3) -- Line: 60; upvalues: LoggingProtocol (val); types: a2: number, a3: table
    LoggingProtocol.default:logRobloxTelemetryStat(a1, a2, a3)
end

return function(a1, a2, a3, a4)
    -- Line: 72
    -- upvalues: FFlagMomentsCreationMusicSearchCountTelemetry (val), defaultEmit (val), u13 (val), u20 (val)
    -- types: a1: number, a2: number, a3: table, a4: function?
    if not FFlagMomentsCreationMusicSearchCountTelemetry then
        return
    end

    local v1 = {queryPresent = tostring(a3.queryPresent)}
    local v2 = a4 or defaultEmit

    pcall(v2, u13, a1, v1)
    pcall(v2, u20, a2, v1)
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IntervalPerformanceTracker.IntervalPerformanceTracker.createScrollIntervalPerformanceTracker
-- Decompile time: 3.20 ms

local Parent = script:FindFirstAncestor("IntervalPerformanceTracker").Parent
local ScrollIntervalTracker = require(Parent.ScrollIntervalTracker)
local IntervalPerformanceTracker = require(script.Parent.IntervalPerformanceTracker)
local u19 = game:DefineFastFlag("IntervalPerformanceTrackerPerIntervalSampleRate", false)
local FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels = require(Parent.SharedFlags).FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels

game:DefineFastInt("ScrollIntervalPerformanceTrackerSampleRate", 1000)

local u30 = {
    "duration",
    "averageFPS",
    "framesCount",
    "longestFrameTime",
    "frameTimeAvgMs",
    "frameTimeStdDevMs",
    "frameTimeDistributionMs",
    "frameBuckets",
    "rawFrameTimesMs",
    "rawScrollPositionSamplesCsv",
}

return function(a1, a2, a3, a4)
    -- Line: 72
    -- upvalues: u30 (val), FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (val)
    -- upvalues: IntervalPerformanceTracker (val), u19 (val), ScrollIntervalTracker (val)
    -- types: a1: string, a2: userdata, a4: table?
    local metricsToTrack = if not a4 then
        u30
    else
        if not a4.metricsToTrack then u30 else a4.metricsToTrack
    local countersEnabled = if not a4 then
        true
    else
        if a4.countersEnabled == nil then true else a4.countersEnabled
    local eventStreamEnabled = if not a4 then
        true
    else
        if a4.eventStreamEnabled == nil then true else a4.eventStreamEnabled
    local scrollOptions = if not a4 then nil else a4.scrollOptions

    if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels and countersEnabled then
        local v1 = table.clone(
            scrollOptions or {}
        )
        v1.trackMotion = true
        scrollOptions = v1
    end

    local trackScrollType = if not a4 then
        true
    else
        if a4.trackScrollType == nil then true else a4.trackScrollType
    local extraFields = if not a4 then nil else a4.extraFields
    local u45 = false

    local function buildExtraFields() -- Line: 96; upvalues: u45 (ref), trackScrollType (val), extraFields (val)
        if not trackScrollType then
            return extraFields
        end

        local v1 = {}

        if extraFields then
            for i, j in extraFields do
                v1[i] = j
            end
        end

        v1.scroll_type = if not u45 then "cold" else "warm"

        return v1
    end

    return (ScrollIntervalTracker.createScrollIntervalTracker(
        function(a1_2)
            -- Line: 113
            -- upvalues: IntervalPerformanceTracker (upval), a1 (val), metricsToTrack (val), countersEnabled (val)
            -- upvalues: eventStreamEnabled (val), u45 (ref), trackScrollType (val), extraFields (val), a2 (val)
            -- upvalues: u19 (upval)
            local v1
            local v2 = IntervalPerformanceTracker
            local v3 = if not u45 then "cold" else "warm"

            if trackScrollType then
                local v4 = {}

                if extraFields then
                    for i, j in extraFields do
                        v4[i] = j
                    end
                end

                v4.scroll_type = v3
                v1 = v4
            else
                v1 = extraFields
            end

            v2:startTracking(a1, nil, metricsToTrack, countersEnabled, eventStreamEnabled, v1, a2, if not u19 then nil else game:GetFastInt("ScrollIntervalPerformanceTrackerSampleRate"))

            u45 = true

            return true
        end,
        function(a1_2, a2) -- Line: 130; upvalues: IntervalPerformanceTracker (upval), a1 (val)
            IntervalPerformanceTracker:stopAndLogTracking(a1, a2)
        end,
        a2,
        a3,
        scrollOptions
    ))
end
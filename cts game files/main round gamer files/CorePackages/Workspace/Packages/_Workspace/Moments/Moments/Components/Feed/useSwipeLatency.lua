-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.useSwipeLatency
-- Decompile time: 4.20 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local MomentsCommon = require(Parent.MomentsCommon)

require(script.Parent.FeedTypes)

local swipeLatencyMachine = require(script.Parent.swipeLatencyMachine)
local Analytics = MomentsCommon.Analytics
local u26 = {video = "video", screenshot = "screenshot", unknown = "unknown"}
local u32 = game:DefineFastInt("MomentsSwipeLatencyCapMs", 15000)

local function fireSwipeLatency(a1, a2, a3)
    -- Line: 55
    -- upvalues: Analytics (val), u26 (val)
    -- types: a1: number, a2: number
    Analytics.fireAnalyticsEvent(
        Analytics.EventNames.MomentsSwipeLatency,
        {
            mediaWaitMs = tostring(a1),
            totalLatencyMs = tostring(a2),
            captureType = u26[a3.captureType] or "unknown",
        }
    )
end

return function(a1)
    -- Line: 63
    -- upvalues: React (val), fireSwipeLatency (val), swipeLatencyMachine (val), u32 (val), Signals (val)
    -- types: a1: table
    local getIsSettled = a1.getIsSettled
    local getHasPresentedFrame = a1.getHasPresentedFrame
    local getTargetHasPresentedFrame = a1.getTargetHasPresentedFrame
    local getCaptureType = a1.getCaptureType
    local u11 = React.useRef(a1.onMeasurement or fireSwipeLatency)
    local onMeasurement_2 = a1.onMeasurement or fireSwipeLatency
    u11.current = onMeasurement_2
    local u22 = React.useMemo(
        function() -- Line: 77; upvalues: a1 (val), swipeLatencyMachine (upval), u32 (upval), u11 (val)
            local now = a1.now
                or function() -- Line: 78
                    return os.clock() * 1000
                end
            local v1 = swipeLatencyMachine
            local v2 = {now = now}
            local capMs = a1.capMs or u32
            v2.capMs = capMs

            function v2.onMeasurement(a1, a2, a3) -- Line: 84; upvalues: u11 (upval)
                u11.current(a1, a2, a3)
            end

            return v1(v2)
        end,
        {}
    )
    local v1 = {u22, getIsSettled, getTargetHasPresentedFrame, getCaptureType}
    local v2 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 90
            -- upvalues: u22 (val), getIsSettled (val), getTargetHasPresentedFrame (val), getCaptureType (val)
            -- types: a1: number, a2: number
            u22.start(
                getIsSettled(false),
                getTargetHasPresentedFrame(a3),
                {captureType = getCaptureType(a3)}
            )
        end,
        v1
    )
    local v3 = {getIsSettled, getHasPresentedFrame, u22}

    React.useEffect(
        function() -- Line: 97; upvalues: Signals (upval), u22 (val), getIsSettled (val), getHasPresentedFrame (val)
            return (Signals.createEffect(function(a1)
                -- Line: 98
                -- upvalues: u22 (upval), getIsSettled (upval), getHasPresentedFrame (upval)
                u22.update(getIsSettled(a1), getHasPresentedFrame(a1))
            end))
        end,
        v3
    )

    return v2
end
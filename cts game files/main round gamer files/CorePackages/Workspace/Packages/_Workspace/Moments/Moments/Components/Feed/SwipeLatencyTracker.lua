-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.SwipeLatencyTracker
-- Decompile time: 4.97 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local MomentsCommon = require(Parent.MomentsCommon)

require(script.Parent.FeedTypes)

local useSwipeLatency = require(script.Parent.useSwipeLatency)
require(Moments.Components.VerticalPager)

local MediaPreloadProvider = MomentsCommon.Media.MediaPreloadProvider

return function(a1)
    -- Line: 45
    -- upvalues: MediaPreloadProvider (val), React (val), useSwipeLatency (val)
    -- types: a1: table
    local pager = a1.pager
    local u4 = MediaPreloadProvider.useMediaControllerProvider()
    local v1 = {u4}
    local u10 = React.useMemo(
        function() -- Line: 51; upvalues: u4 (val)
            return function(a1, a2) -- Line: 52; upvalues: u4 (upval)
                if u4 == nil then
                    return nil
                end

                if a2 ~= nil and a2.kind == "moment" then
                    local momentId = a2.moment.momentId
                    return u4.getControllerMap(a1)[momentId]
                end

                return nil
            end
        end,
        v1
    )
    local v2 = {u10}
    local u16 = React.useMemo(
        function() -- Line: 75; upvalues: u10 (val)
            return function(a1, a2) -- Line: 76; upvalues: u10 (upval)
                local v1 = u10(a1, a2)

                if v1 == nil then
                    return false
                end

                local v2 = false

                if a2 ~= nil then
                    v2 = false

                    if a2.kind == "moment" then
                        v2 = a2.moment.metadata.captureType == Enum.CaptureType.Video
                    end
                end

                if v2 then
                    return 0 < (v1.getPosition(a1))
                end

                return v1.getState(a1).readiness == "Ready"
            end
        end,
        v2
    )
    local v3 = {pager, u16}
    v1 = React.useMemo(
        function() -- Line: 91; upvalues: u16 (val), pager (val)
            return function(a1) -- Line: 92; upvalues: u16 (upval), pager (upval)
                return u16(a1, pager.getCurrentItem(a1))
            end
        end,
        v3
    )
    local v4 = {u16}
    v2 = React.useCallback(
        function(a1) -- Line: 97; upvalues: u16 (val)
            return u16(false, a1)
        end,
        v4
    )
    v3 = React.useCallback(
        function(a1) -- Line: 101
            if a1 ~= nil and a1.kind == "moment" then
                local captureType = a1.moment.metadata.captureType

                if captureType == Enum.CaptureType.Video then
                    return "video"
                end

                if captureType == Enum.CaptureType.Screenshot then
                    return "screenshot"
                end

                return "unknown"
            end

            return "unknown"
        end,
        {}
    )
    local useMemo_4 = React.useMemo
    local v5 = {a1.controllerRef}
    local u43 = useSwipeLatency({
        getIsSettled = useMemo_4(
            function() -- Line: 118; upvalues: a1 (val)
                return function(a1_2) -- Line: 119; upvalues: a1 (upval)
                    local current = a1.controllerRef.current

                    if current == nil then
                        return true
                    end

                    return current.getScrollState(a1_2) == "Idle"
                end
            end,
            v5
        ),
        getHasPresentedFrame = v1,
        getTargetHasPresentedFrame = v2,
        getCaptureType = v3,
    })
    local useEffect = React.useEffect
    local v6 = {a1.onTargetCommittedRef, u43}

    useEffect(
        function() -- Line: 135; upvalues: a1 (val), u43 (val)
            a1.onTargetCommittedRef.current = u43
            return function() -- Line: 137; upvalues: a1 (upval), u43 (upval)
                if a1.onTargetCommittedRef.current == u43 then
                    a1.onTargetCommittedRef.current = nil
                end
            end
        end,
        v6
    )

    return nil
end
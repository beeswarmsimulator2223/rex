-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppPageShell.AppPageShell.createPageScrollStore
-- Decompile time: 5.74 ms

local AppPageShell = script:FindFirstAncestor("AppPageShell")
local Parent = AppPageShell.Parent
local Signals = require(Parent.Signals)
local SignalsExperimental = require(Parent.SignalsExperimental)
local IntervalPerformanceTracker = require(Parent.IntervalPerformanceTracker)
local isEndReached = require(AppPageShell.isEndReached)
local FFlagAppPageShellScrollTelemetry = (require(Parent.SharedFlags)).FFlagAppPageShellScrollTelemetry

return function(a1)
    -- Line: 46
    -- upvalues: Signals (val), isEndReached (val), IntervalPerformanceTracker (val)
    -- upvalues: FFlagAppPageShellScrollTelemetry (val), SignalsExperimental (val)
    -- types: a1: string?
    local u4, u5 = Signals.createSignal(nil)
    local u9, u10 = Signals.createSignal(0)
    local u14, u15 = Signals.createSignal(0)
    local u19, u20 = Signals.createSignal(0)
    local u24, v1 = Signals.createSignal(nil)
    local v2 = Signals.createComputed(function(a1)
        -- Line: 55
        -- upvalues: isEndReached (upval), u9 (val), u14 (val), u19 (val), u24 (val)
        return isEndReached(u9(a1), u14(a1), u19(a1), u24(a1))
    end)
    local u30 = nil

    local function rebindTracker(a1_2)
        -- Line: 66
        -- upvalues: u30 (ref), a1 (val), IntervalPerformanceTracker (upval)
        -- types: a1_2: userdata?
        if u30 then
            u30.cleanup()

            u30 = nil
        end

        if a1 and a1_2 then
            u30 = IntervalPerformanceTracker.createScrollIntervalPerformanceTracker(
                a1,
                a1_2,
                nil,
                {scrollOptions = {debugName = a1}}
            )
        end
    end

    local function writeExtents(a1) -- Line: 97; upvalues: u15 (val), u20 (val); types: a1: userdata
        u15(a1.AbsoluteWindowSize.Y)
        u20(a1.AbsoluteCanvasSize.Y)
    end

    return {
        getScrollingFrame = u4,
        setScrollingFrame = function(a1)
            -- Line: 109
            -- upvalues: FFlagAppPageShellScrollTelemetry (upval), u4 (val), rebindTracker (val), u5 (val)
            -- upvalues: SignalsExperimental (upval), u10 (val), u30 (ref), u15 (val), u20 (val)
            -- types: a1: userdata?
            if FFlagAppPageShellScrollTelemetry and a1 ~= u4(false) then
                rebindTracker(a1)
            end

            u5(a1)

            if a1 ~= nil then
                SignalsExperimental.batch(function()
                    -- Line: 116
                    -- upvalues: a1 (val), u10 (upval), FFlagAppPageShellScrollTelemetry (upval), u30 (upval)
                    -- upvalues: u15 (upval), u20 (upval)
                    local Y = a1.CanvasPosition.Y
                    u10(Y)

                    if FFlagAppPageShellScrollTelemetry and u30 then
                        u30.onScrollTick()
                    end

                    u15(a1.AbsoluteWindowSize.Y)
                    u20(a1.AbsoluteCanvasSize.Y)
                end)
            end
        end,
        getCanvasPosition = u9,
        getViewportHeight = u14,
        getContentHeight = u19,
        setCanvasPosition = function(a1)
            -- Line: 81
            -- upvalues: u10 (val), FFlagAppPageShellScrollTelemetry (upval), u30 (ref)
            -- types: a1: number
            u10(a1)

            if FFlagAppPageShellScrollTelemetry and u30 then
                u30.onScrollTick()
            end
        end,
        setViewportHeight = u15,
        setContentHeight = u20,
        setCanvasPositionFromScrollingFrame = function(a1)
            -- Line: 87
            -- upvalues: u10 (val), FFlagAppPageShellScrollTelemetry (upval), u30 (ref)
            -- types: a1: userdata
            u10(a1.CanvasPosition.Y)

            if FFlagAppPageShellScrollTelemetry and u30 then
                u30.onScrollTick()
            end
        end,
        setViewportHeightFromScrollingFrame = function(a1) -- Line: 90; upvalues: u15 (val); types: a1: userdata
            u15(a1.AbsoluteWindowSize.Y)
        end,
        setContentHeightFromScrollingFrame = function(a1) -- Line: 93; upvalues: u20 (val); types: a1: userdata
            u20(a1.AbsoluteCanvasSize.Y)
        end,
        setExtentsFromScrollingFrame = function(a1) -- Line: 101; upvalues: SignalsExperimental (upval), u15 (val), u20 (val); types: a1: userdata
            SignalsExperimental.batch(function() -- Line: 102; upvalues: a1 (val), u15 (upval), u20 (upval)
                u15(a1.AbsoluteWindowSize.Y)
                u20(a1.AbsoluteCanvasSize.Y)
            end)
        end,
        getIsEndReached = v2,
        setEndReachedThreshold = v1,
    }
end
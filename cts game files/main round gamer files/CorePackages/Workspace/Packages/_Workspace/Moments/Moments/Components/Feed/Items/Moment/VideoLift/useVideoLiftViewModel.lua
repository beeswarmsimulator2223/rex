-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.VideoLift.useVideoLiftViewModel
-- Decompile time: 10.26 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local getCommentsSheetStore = require(Moments.Components.Comments.Sheet.getCommentsSheetStore)
local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)
local MomentContext = require(script.Parent.Parent.MomentContext)
local computeVideoLiftLayout = require(script.Parent.computeVideoLiftLayout)
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens
local getSmartFillScaleType = MomentsCommon.Utils.getSmartFillScaleType
local FFlagMomentsSmartVideoFill = MomentsCommon.Flags.FFlagMomentsSmartVideoFill
local u60 = UDim2.fromScale(1, 1)
local u64 = UDim2.fromScale(0.5, 0.5)

local function scaleLayout(a1, a2) -- Line: 36; types: a2: number
    return {
        scale = 1 + (a1.scale - 1) * a2,
        offsetY = a1.offsetY * a2,
        cornerRadius = a1.cornerRadius * a2,
    }
end

local function useSettlingLayout(a1, a2)
    -- Line: 46
    -- upvalues: React (val), RunService (val), TweenService (val), Signals (val)
    -- types: a2: number
    local u7, u8 = React.useBinding(a1(false))
    local v1 = {a1, a2, u7, u8}

    React.useLayoutEffect(
        function()
            -- Line: 52
            -- upvalues: u7 (val), a2 (val), u8 (val), RunService (upval), TweenService (upval), Signals (upval)
            -- upvalues: a1 (val)
            local u0 = nil

            local function stopSettling() -- Line: 54; upvalues: u0 (ref)
                if u0 ~= nil then
                    u0:Disconnect()

                    u0 = nil
                end
            end

            local function settle()
                -- Line: 61
                -- upvalues: u7 (upval), u0 (ref), a2 (upval), u8 (upval), RunService (upval), TweenService (upval)
                local u3 = u7:getValue()

                if u3 ~= nil and u0 == nil then
                    if a2 <= 0 then
                        u8(nil)
                        return
                    end

                    local u10 = 0
                    u0 = RunService.Heartbeat:Connect(function(a1)
                        -- Line: 72
                        -- upvalues: u10 (ref), a2 (upval), u0 (upval), u8 (upval), TweenService (upval), u3 (val)
                        -- types: a1: number
                        u10 = u10 + a1
                        local v1 = u10 / a2

                        if v1 >= 1 then
                            if u0 ~= nil then
                                u0:Disconnect()

                                u0 = nil
                            end

                            u8(nil)

                            return
                        end

                        local Value = TweenService:GetValue(v1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                        local v2 = u8
                        local v3 = 1 - Value

                        v2({
                            scale = 1 + (u3.scale - 1) * v3,
                            offsetY = u3.offsetY * v3,
                            cornerRadius = u3.cornerRadius * v3,
                        })
                    end)
                end
            end

            local u6 = Signals.createEffect(function(a1_2)
                -- Line: 85
                -- upvalues: a1 (upval), settle (val), u0 (ref), u8 (upval)
                local v1 = a1(a1_2)

                if v1 == nil then
                    settle()
                    return
                end

                if u0 ~= nil then
                    u0:Disconnect()

                    u0 = nil
                end

                u8(v1)
            end)

            return function() -- Line: 94; upvalues: u0 (ref), u6 (val)
                if u0 ~= nil then
                    u0:Disconnect()

                    u0 = nil
                end

                u6()
            end
        end,
        v1
    )

    return u7
end

return function(a1)
    -- Line: 103
    -- upvalues: useTokens (val), usePreferences (val), MomentContext (val), React (val), Signals (val)
    -- upvalues: getCommentsSheetStore (val), computeVideoLiftLayout (val), FFlagMomentsSmartVideoFill (val)
    -- upvalues: getSmartFillScaleType (val), GetMomentsPreferencesStore (val), useSettlingLayout (val), u60 (val)
    -- upvalues: u64 (val)
    -- types: a1: string?
    local v1 = useTokens()
    local Small = v1.Padding.Small
    local Medium = v1.Radius.Medium
    local Time_200 = if not usePreferences().reducedMotion then v1.Time.Time_200 else 0
    local controller = MomentContext.useMoment().controller
    local u21 = React.useMemo(
        function() -- Line: 110; upvalues: Signals (upval)
            local v1, u4 = Signals.createSignal(0)
            local v2, u9 = Signals.createSignal(Vector2.zero)

            return {
                getTop = v1,
                getSize = v2,
                onChanged = function(a1) -- Line: 116; upvalues: u4 (val), u9 (val); types: a1: userdata
                    u4(a1.AbsolutePosition.Y)
                    u9(a1.AbsoluteSize)
                end,
            }
        end,
        {}
    )
    local v2 = {a1 or false, controller or false, u21, Small, Medium}
    local u39 = useSettlingLayout(
        React.useMemo(
            function()
                -- Line: 123
                -- upvalues: Signals (upval), getCommentsSheetStore (upval), a1 (val), computeVideoLiftLayout (upval)
                -- upvalues: u21 (val), controller (val), FFlagMomentsSmartVideoFill (upval)
                -- upvalues: getSmartFillScaleType (upval), GetMomentsPreferencesStore (upval), Small (val)
                -- upvalues: Medium (val)
                return Signals.createComputed(function(a1_2)
                    -- Line: 124
                    -- upvalues: getCommentsSheetStore (upval), a1 (upval), computeVideoLiftLayout (upval), u21 (upval)
                    -- upvalues: controller (upval), FFlagMomentsSmartVideoFill (upval), getSmartFillScaleType (upval)
                    -- upvalues: GetMomentsPreferencesStore (upval), Small (upval), Medium (upval)
                    local v1 = getCommentsSheetStore(false)

                    if a1 ~= nil then
                        local v2 = v1.getFeedItemId(a1_2)

                        if v2 == a1 then
                            v2 = v1.getVideoLift(a1_2)

                            if v2 == nil then
                                return nil
                            end

                            local v3 = computeVideoLiftLayout
                            local v4 = {
                                lift = v2,
                                itemTop = u21.getTop(a1_2),
                                itemSize = u21.getSize(a1_2),
                            }
                            v4.resolution = if controller == nil then
                                nil
                            else
                                controller.getState(a1_2).resolution
                            local v5 = if not FFlagMomentsSmartVideoFill then
                                GetMomentsPreferencesStore(false).getMediaScaleType(a1_2)
                            else
                                getSmartFillScaleType(GetMomentsPreferencesStore(false).getMediaScaleType(a1_2), u21.getSize(a1_2), if controller == nil then nil else controller.getState(a1_2).resolution)
                            v4.scaleType = v5
                            v4.padding = Small
                            v4.cornerRadius = Medium

                            return v3(v4)
                        end
                    end

                    return nil
                end)
            end,
            v2
        ),
        Time_200
    )

    return React.useMemo(
        function() -- Line: 155; upvalues: u39 (val), u60 (upval), u64 (upval), u21 (val)
            return {
                size = u39:map(function(a1) -- Line: 157; upvalues: u60 (upval)
                    if a1 ~= nil then
                        return (UDim2.fromScale(a1.scale, a1.scale))
                    end

                    return u60
                end),
                position = u39:map(function(a1) -- Line: 160; upvalues: u64 (upval)
                    if a1 ~= nil then
                        return (UDim2.new(0.5, 0, 0.5, a1.offsetY))
                    end

                    return u64
                end),
                mediaSurface = {
                    cornerRadius = u39:map(function(a1) -- Line: 164
                        return UDim.new(0, if a1 == nil then 0 else a1.cornerRadius)
                    end),
                },
                onItemRectChanged = u21.onChanged,
            }
        end,
        {u39, u21}
    )
end
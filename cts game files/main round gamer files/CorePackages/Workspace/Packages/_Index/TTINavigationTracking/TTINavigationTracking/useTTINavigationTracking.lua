-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TTINavigationTracking.TTINavigationTracking.useTTINavigationTracking
-- Decompile time: 11.43 ms

local Parent = script:FindFirstAncestor("TTINavigationTracking").Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local useNavigation = require(Parent.Navigation).useNavigation
local RobloxAppNavigation = require(Parent.RobloxAppNavigation)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableOnScreenAPIIntegration = SharedFlags.FFlagEnableOnScreenAPIIntegration
local FFlagLuaAppNavTTIMeasurementV2 = SharedFlags.FFlagLuaAppNavTTIMeasurementV2
local useOnScreenNavigationListener = if not FFlagEnableOnScreenAPIIntegration then
    nil
else
    RobloxAppNavigation.useOnScreenNavigationListener
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local Milestone = TimeToInteractiveTracker.Milestone
local u33 = TimeToInteractiveTracker.Hooks or nil
local u35 = TimeToInteractiveTracker.trackMilestone or nil

return function(a1)
    -- Line: 49
    -- upvalues: u33 (val), useNavigation (val), FFlagLuaAppNavTTIMeasurementV2 (val), TimeToInteractiveTracker (val)
    -- upvalues: u35 (val), Milestone (val), FFlagEnableOnScreenAPIIntegration (val)
    -- upvalues: useOnScreenNavigationListener (val), React (val), RoactNavigation (val)
    -- types: a1: string
    u33.useTTIRenderAndMountedTracking(a1)

    local u6 = useNavigation()

    local function endNavigation()
        -- Line: 54
        -- upvalues: FFlagLuaAppNavTTIMeasurementV2 (upval), TimeToInteractiveTracker (upval), a1 (val)
        if not FFlagLuaAppNavTTIMeasurementV2 then
            TimeToInteractiveTracker.trackEnd(a1)
            return
        end

        TimeToInteractiveTracker.discardOlderNavigationStarts(a1)
        TimeToInteractiveTracker.trackEndAtNextFrame(a1)
    end

    local function onWillFocus()
        -- Line: 67
        -- upvalues: TimeToInteractiveTracker (upval), a1 (val), u35 (upval), Milestone (upval)
        local v1 = (TimeToInteractiveTracker.getEvents(false))[a1]

        if v1 and v1.startTime then
            u35(a1, Milestone.RenderStarted)
        end
    end

    local function onDidFocus()
        -- Line: 73
        -- upvalues: TimeToInteractiveTracker (upval), a1 (val), u35 (upval), Milestone (upval)
        -- upvalues: FFlagLuaAppNavTTIMeasurementV2 (upval)
        local v1 = (TimeToInteractiveTracker.getEvents(false))[a1]

        if v1 and v1.startTime then
            u35(a1, Milestone.SurfaceMounted)

            if not FFlagLuaAppNavTTIMeasurementV2 then
                TimeToInteractiveTracker.trackEnd(a1)
                return
            end

            TimeToInteractiveTracker.discardOlderNavigationStarts(a1)
            TimeToInteractiveTracker.trackEndAtNextFrame(a1)
        end
    end

    if FFlagEnableOnScreenAPIIntegration then
        useOnScreenNavigationListener(
            function()
                -- Line: 86
                -- upvalues: u6 (val), TimeToInteractiveTracker (upval), a1 (val), u35 (upval), Milestone (upval)
                -- upvalues: FFlagLuaAppNavTTIMeasurementV2 (upval)
                if u6.isFocused() then
                    return
                end

                local v1 = (TimeToInteractiveTracker.getEvents(false))[a1]

                if v1 and v1.startTime then
                    u35(a1, Milestone.RenderStarted)
                end

                v1 = (TimeToInteractiveTracker.getEvents(false))[a1]

                if v1 then
                    if not v1.startTime then
                        return
                    end

                    u35(a1, Milestone.SurfaceMounted)

                    if FFlagLuaAppNavTTIMeasurementV2 then
                        TimeToInteractiveTracker.discardOlderNavigationStarts(a1)
                        TimeToInteractiveTracker.trackEndAtNextFrame(a1)

                        return
                    end

                    TimeToInteractiveTracker.trackEnd(a1)
                end
            end,
            nil
        )
    end

    React.useEffect(
        function()
            -- Line: 95
            -- upvalues: FFlagLuaAppNavTTIMeasurementV2 (upval), TimeToInteractiveTracker (upval), a1 (val), u6 (val)
            -- upvalues: RoactNavigation (upval), onWillFocus (val), onDidFocus (val)
            if not FFlagLuaAppNavTTIMeasurementV2 then
                TimeToInteractiveTracker.trackEnd(a1)
            else
                TimeToInteractiveTracker.discardOlderNavigationStarts(a1)
                TimeToInteractiveTracker.trackEndAtNextFrame(a1)
            end

            local u19 = u6.addListener(RoactNavigation.Events.WillFocus, onWillFocus)
            local u26 = u6.addListener(RoactNavigation.Events.DidFocus, onDidFocus)

            return function() -- Line: 101; upvalues: u19 (val), u26 (val)
                u19.remove()
                u26.remove()
            end
        end,
        {}
    )
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Impressions.Impressions.ImpressionsTrackerWithoutNavigation
-- Decompile time: 4.33 ms

local Parent = script:FindFirstAncestor("Impressions").Parent
local React = require(Parent.React)
local Signal = (require(Parent.AppCommonLib)).Signal
local ImpressionsDetector = require(script.Parent.ImpressionsDetector)
local ImpressionDetectorWithoutNavigation = require(script.Parent.ImpressionDetectorWithoutNavigation)
local ImpressionsVisualizer = require(script.Parent.ImpressionsVisualizer)
local SharedFlags = require(Parent.SharedFlags)
local u36 = game:DefineFastFlag("LuaAppFixImpressionsHookDependencies", false)
local FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions = SharedFlags.FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions
local FFlagLuaAppSduiGameDwell = SharedFlags.FFlagLuaAppSduiGameDwell

return function(a1)
    -- Line: 42
    -- upvalues: React (val), Signal (val), ImpressionsVisualizer (val), u36 (val), ImpressionsDetector (val)
    -- upvalues: ImpressionDetectorWithoutNavigation (val), FFlagLuaAppSduiGameDwell (val)
    -- upvalues: FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions (val)
    -- types: a1: table
    local u4 = React.useRef({})
    local u10 = React.useRef(Signal.new())
    local u16 = React.useRef(nil)

    if u16.current == nil then
        u16.current = ImpressionsVisualizer.new(a1.impressionsTag)
    end

    assert(u16.current, "impressionsVisualizer should always be truthy; check needed for lint")

    local u30, u31 = React.useState({})
    local u36_2, u37 = React.useState(a1.dataUpdatedTimestamp)
    local u41 = React.useRef(a1.impressionsTag)
    local viewPortBounds = a1.viewPortBounds
    local useEffect = React.useEffect
    local v1 = {a1.impressionsTag, if not u36 then nil else a1.dataUpdatedTimestamp}

    useEffect(
        function() -- Line: 57; upvalues: u41 (val), a1 (val), u37 (val), u4 (val), u16 (ref), u10 (val)
            if u41.current ~= a1.impressionsTag then
                u41.current = a1.impressionsTag
                u37(a1.dataUpdatedTimestamp)

                u4.current = {}
                u16.current:onClearAllImpressions()
                u16.current:setImpressionsTag(a1.impressionsTag)
                u10.current:fire()
            end
        end,
        v1
    )

    local useEffect_2 = React.useEffect
    v1 = {a1.scrollViewPositionChangedSignal}

    useEffect_2(
        function() -- Line: 71; upvalues: u10 (val), a1 (val)
            u10.current:fire()

            local u14 = nil

            if a1.scrollViewPositionChangedSignal then
                u14 = a1.scrollViewPositionChangedSignal:connect(function() -- Line: 75; upvalues: u10 (upval)
                    u10.current:fire()
                end)
            end

            return function() -- Line: 80; upvalues: u14 (ref)
                if u14 ~= nil then
                    u14:disconnect()
                end
            end
        end,
        v1
    )

    local useEffect_3 = React.useEffect
    v1 = {
        a1.routeName,
        a1.pageContext,
        a1.dataUpdatedTimestamp,
        u36_2,
        viewPortBounds,
    }

    useEffect_3(
        function() -- Line: 88; upvalues: a1 (val), u10 (val), u36_2 (val), u37 (val), u4 (val), u16 (ref)
            if a1.pageContext and a1.routeName == a1.pageContext then
                u10.current:fire()

                if a1.dataUpdatedTimestamp ~= u36_2 then
                    u37(a1.dataUpdatedTimestamp)

                    u4.current = {}
                    u16.current:onClearAllImpressions()
                end
            end
        end,
        v1
    )

    local useEffect_4 = React.useEffect
    v1 = {}
    local sendImpressions = if not u36 then nil else a1.sendImpressions
    v1[1] = u30
    v1[2] = sendImpressions

    useEffect_4(
        function() -- Line: 111; upvalues: u30 (val), a1 (val), u16 (ref), u31 (val)
            if u30 ~= nil and #u30 > 0 then
                a1.sendImpressions(u30)
                u16.current:onSendImpressions(u30)
                u31({})
            end
        end,
        v1
    )

    React.useEffect(
        function() -- Line: 122; upvalues: u16 (ref)
            return function() -- Line: 123; upvalues: u16 (upval)
                u16.current:destroy()
            end
        end,
        {}
    )

    return (React.createElement(
        if not a1.pageContext then ImpressionDetectorWithoutNavigation else ImpressionsDetector,
        {
            parentRef = a1.parentRef,
            visibilityObserver = if not FFlagLuaAppSduiGameDwell then nil else a1.visibilityObserver,
            viewPortBounds = viewPortBounds,
            viewPortFillBounds = if not FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions then
                nil
            else
                a1.viewPortFillBounds,
            onRequestImpressionsSignal = u10.current,
            filterImpressionFunc = React.useCallback(
                function(a1) -- Line: 128; upvalues: u4 (val)
                    if u4.current[a1] ~= nil then
                        return false
                    end

                    u4.current[a1] = true

                    return true
                end,
                {}
            ),
            onImpressionsDetected = React.useCallback(
                function(a1) -- Line: 137; upvalues: u31 (val)
                    if a1 and #a1 ~= 0 then
                        u31(a1)
                    end
                end,
                {}
            ),
            impressionsTag = a1.impressionsTag,
        }
    ))
end
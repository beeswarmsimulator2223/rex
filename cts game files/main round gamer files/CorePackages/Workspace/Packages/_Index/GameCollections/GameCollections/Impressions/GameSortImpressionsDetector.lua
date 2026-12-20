-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.Impressions.GameSortImpressionsDetector
-- Decompile time: 4.47 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local React = require(Parent.React)
local Signal = (require(Parent.AppCommonLib)).Signal
local useRouteName = require(Parent.Navigation).useRouteName
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local Cryo = require(Parent.Cryo)
local Impressions = require(Parent.Impressions)
local ScreenSizeImpressionsDetector = Impressions.ScreenSizeImpressionsDetector
local ImpressionsVisualizer = Impressions.ImpressionsVisualizer

return function(a1)
    -- Line: 23
    -- upvalues: React (val), Signal (val), ImpressionsVisualizer (val), useRouteName (val), useSelector (val)
    -- upvalues: Cryo (val), ScreenSizeImpressionsDetector (val)
    -- types: a1: table
    local u4 = React.useRef({})
    local u10 = React.useRef(Signal.new())
    local u16 = React.useRef(nil)

    if u16.current == nil then
        u16.current = ImpressionsVisualizer.new(a1.impressionsTag)
    end

    assert(u16.current, "impressionsVisualizer should always be truthy; check needed for lint")

    local u30, u31 = React.useState({})
    local u36, u37 = React.useState(a1.dataUpdatedTimestamp)
    local u39 = useRouteName()
    local v1 = useSelector(function(a1) -- Line: 36
        return a1.ScreenSize
    end)
    local u46 = React.useRef(a1.impressionsTag)
    local useEffect = React.useEffect
    local v2 = {a1.impressionsTag}

    useEffect(
        function() -- Line: 42; upvalues: u46 (val), a1 (val), u37 (val), u4 (val), u16 (ref)
            if u46.current ~= a1.impressionsTag then
                u46.current = a1.impressionsTag
                u37(a1.dataUpdatedTimestamp)

                u4.current = {}
                u16.current:onClearAllImpressions()
                u16.current:setImpressionsTag(a1.impressionsTag)
            end
        end,
        v2
    )

    local useEffect_2 = React.useEffect
    v2 = {a1.scrollViewPositionChangedSignal}

    useEffect_2(
        function() -- Line: 52; upvalues: u10 (val), a1 (val)
            u10.current:fire()

            local u14 = nil

            if a1.scrollViewPositionChangedSignal then
                u14 = a1.scrollViewPositionChangedSignal:connect(function() -- Line: 59; upvalues: u10 (upval)
                    u10.current:fire()
                end)
            end

            return function() -- Line: 64; upvalues: u14 (ref)
                if u14 ~= nil then
                    u14:disconnect()
                end
            end
        end,
        v2
    )

    local useEffect_3 = React.useEffect
    v2 = {u39, a1.pageContext, a1.dataUpdatedTimestamp, u36, v1}

    useEffect_3(
        function()
            -- Line: 71
            -- upvalues: a1 (val), Cryo (upval), u39 (val), u10 (val), u36 (val), u37 (val), u4 (val), u16 (ref)
            if if type(a1.pageContext) ~= "table" then
                u39 == a1.pageContext
            else
                Cryo.List.find(a1.pageContext, u39) ~= nil then
                u10.current:fire()

                if a1.dataUpdatedTimestamp ~= u36 then
                    u37(a1.dataUpdatedTimestamp)

                    u4.current = {}
                    u16.current:onClearAllImpressions()
                end
            end
        end,
        v2
    )

    v2 = {u30}
    React.useEffect(
        function() -- Line: 90; upvalues: u30 (val), a1 (val), u16 (ref), u31 (val)
            if u30 ~= nil and #u30 > 0 then
                a1.sendGameImpressions(u30)
                u16.current:onSendImpressions(u30)
                u31({})
            end
        end,
        v2
    )

    React.useEffect(
        function() -- Line: 98; upvalues: u16 (ref)
            return function() -- Line: 99; upvalues: u16 (upval)
                u16.current:destroy()
            end
        end,
        {}
    )

    return (React.createElement(
        ScreenSizeImpressionsDetector,
        {
            onRequestImpressionsSignal = u10.current,
            parentRef = a1.parentRef,
            filterImpressionFunc = React.useCallback(
                function(a1) -- Line: 104; upvalues: u4 (val)
                    if u4.current[a1] ~= nil then
                        return false
                    end

                    u4.current[a1] = true

                    return true
                end,
                {}
            ),
            onImpressionsDetected = React.useCallback(
                function(a1) -- Line: 113; upvalues: u31 (val)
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
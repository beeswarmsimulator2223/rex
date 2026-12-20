-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.useSliderPointerDrag
-- Decompile time: 4.10 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local InputMode = require(Foundation.Utility.Input.InputMode)
local getInputMode = require(Foundation.Utility.Input.getInputMode)
local UserInputService = (require(Foundation.Utility.Wrappers.Services)).UserInputService
local calculateSliderFraction = require(script.Parent.calculateSliderFraction)
local getGuiInputPosition = require(script.Parent.getGuiInputPosition)

require(script.Parent.useSliderThumbs)

local function getNearestThumbIndex(a1, a2) -- Line: 43; types: a1: number, a2: table
    local v1
    local v2 = 1
    local v3 = math.abs(a2[1] - a1)
    local v4 = #a2
    local v5, v6 = a2, a1

    for i = 2, v4 do
        v1 = math.abs(v5[i] - v6)

        if v1 < v3 - 1e-09 then
            v2 = i
            v3 = v1
        end
    end

    return v2
end

return function(a1)
    -- Line: 56
    -- upvalues: React (val), calculateSliderFraction (val), getGuiInputPosition (val), getInputMode (val)
    -- upvalues: UserInputService (val), InputMode (val), getNearestThumbIndex (val)
    -- types: a1: table
    local v1, u5 = React.useState(nil)
    local u9 = React.useRef(nil)
    local useCallback = React.useCallback
    local v2 = {a1.setActiveIndex, a1.onDragStarted}
    local u16 = useCallback(
        function(a1_2) -- Line: 60; upvalues: u5 (val), a1 (val); types: a1_2: number
            u5(a1_2)
            a1.setActiveIndex(a1_2)

            if a1.onDragStarted then
                a1.onDragStarted()
            end
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v3 = {a1.onDragEnded}
    local u22 = useCallback_2(
        function() -- Line: 68; upvalues: u5 (val), a1 (val)
            u5(nil)

            if a1.onDragEnded then
                a1.onDragEnded()
            end
        end,
        v3
    )
    local useCallback_3 = React.useCallback
    local v4 = {a1.isVertical, a1.rootRef}
    local u29 = useCallback_3(
        function(a1_2)
            -- Line: 75
            -- upvalues: a1 (val), calculateSliderFraction (upval), getGuiInputPosition (upval)
            -- types: a1_2: userdata
            local current = a1.rootRef.current

            if not current then
                return nil
            end

            return calculateSliderFraction(getGuiInputPosition(a1_2, current), current, a1.isVertical)
        end,
        v4
    )
    local useCallback_4 = React.useCallback
    local v5 = {
        u29,
        a1.thumbs,
        a1.getThumbTrackFraction,
        u16,
        a1.seekThumbToTrackFraction,
    }
    v3 = useCallback_4(
        function(a1_2, a2)
            -- Line: 84
            -- upvalues: u29 (val), getInputMode (upval), UserInputService (upval), InputMode (upval), a1 (val)
            -- upvalues: getNearestThumbIndex (upval), u9 (val), u16 (val)
            -- types: a1_2: userdata, a2: userdata
            local v1 = u29(a2)

            if not ((getInputMode(UserInputService:GetLastInputType())) == InputMode.Directional)
                and v1 ~= nil then
                local v2 = {}

                for i in a1.thumbs do
                    v2[i] = (a1.getThumbTrackFraction(i))
                end

                local v3 = getNearestThumbIndex(v1, v2)
                u9.current = v3

                u16(v3)
                a1.seekThumbToTrackFraction(v3, v1)
            end
        end,
        v5
    )
    local useCallback_5 = React.useCallback
    local v6 = {u29, a1.seekThumbToTrackFraction}
    local v7 = {u22}

    return {
        draggedIndex = v1,
        onThumbDragStarted = u16,
        onThumbDragEnded = u22,
        onTrackDragStarted = v3,
        onTrackDrag = useCallback_5(
            function(a1_2, a2)
                -- Line: 111
                -- upvalues: u9 (val), u29 (val), a1 (val)
                -- types: a1_2: userdata, a2: userdata
                local current = u9.current
                local v1 = u29(a2)

                if current ~= nil and v1 ~= nil then
                    a1.seekThumbToTrackFraction(current, v1)
                end
            end,
            v6
        ),
        onTrackDragEnded = React.useCallback(
            function() -- Line: 120; upvalues: u9 (val), u22 (val)
                if u9.current == nil then
                    return
                end

                u9.current = nil
                u22()
            end,
            v7
        ),
    }
end
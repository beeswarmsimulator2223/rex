-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Components.TextOverlayDisplay
-- Decompile time: 8.52 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useCallback = React.useCallback
local useMemo = React.useMemo
local View = Foundation.View
local TextOverlay = require(MomentsCommon.Components.TextOverlay)
local clampOverlayPosition = require(MomentsCommon.Utils.clampOverlayPosition)
local getCropSize = require(MomentsCommon.Utils.getCropSize)
local getFitSize = require(MomentsCommon.Utils.getFitSize)
local getScale = require(MomentsCommon.Utils.getScale)

require(Parent.MomentsTypes)

local function getAbsoluteSize(a1, a2) -- Line: 51; types: a1: Vector2, a2: userdata
    return Vector2.new(a2.X * a1.X.Scale + a1.X.Offset, a2.Y * a1.Y.Scale + a1.Y.Offset)
end

local function getVisibleBounds(a1, a2) -- Line: 55; types: a1: userdata, a2: userdata
    return (Vector2.new(math.max((a1.X - a2.X) / 2, 0), (math.max((a1.Y - a2.Y) / 2, 0)))),
        Vector2.new(math.min(a1.X, a2.X), (math.min(a1.Y, a2.Y)))
end

local function arePositionsEqual(a1, a2) -- Line: 60; types: a1: Vector2, a2: Vector2
    local v1 = false

    if (math.abs(a1.X.Scale - a2.X.Scale)) < 0.0001 then
        v1 = false

        if (math.abs(a1.X.Offset - a2.X.Offset)) < 0.0001 then
            v1 = false

            if (math.abs(a1.Y.Scale - a2.Y.Scale)) < 0.0001 then
                v1 = (math.abs(a1.Y.Offset - a2.Y.Offset)) < 0.0001
            end
        end
    end

    return v1
end

return function(a1)
    -- Line: 67
    -- upvalues: React (val), useMemo (val), getFitSize (val), getCropSize (val), getScale (val), getAbsoluteSize (val)
    -- upvalues: getVisibleBounds (val), useCallback (val), clampOverlayPosition (val), Dash (val)
    -- upvalues: arePositionsEqual (val), TextOverlay (val), View (val)
    -- types: a1: table
    local u24
    local u4 = React.useRef(nil)
    local u8 = React.useRef(nil)
    local u12 = React.useRef(nil)
    local u19, u20 = React.useState(Vector2.new(0, 0))

    if not a1.textOverlayEdits then
        u24 = nil
    else
        u24 = a1.textOverlayEdits[1]

        if not u24 then
            u24 = nil
        end
    end

    local v1 = {a1.scaleType, a1.itemResolution, a1.itemSize}
    local u33, u34 = useMemo(
        function() -- Line: 75; upvalues: a1 (val), getFitSize (upval), getCropSize (upval), getScale (upval)
            if not a1.itemResolution then
                return (UDim2.fromScale(1, 1)), 1
            end

            local v1 = getFitSize(a1.itemSize, a1.itemResolution)
            local v2 = getCropSize(a1.itemSize, a1.itemResolution)
            local v3 = getScale(a1.itemSize, a1.itemResolution, a1.scaleType)

            if a1.scaleType == Enum.ScaleType.Fit then
                return v1, v3
            end

            return v2, v3
        end,
        v1
    )
    local v2 = {u33, a1.itemSize}
    local u40 = useMemo(
        function() -- Line: 91; upvalues: getAbsoluteSize (upval), u33 (val), a1 (val)
            return getAbsoluteSize(u33, a1.itemSize)
        end,
        v2
    )
    local v3 = {u40, a1.itemSize}
    local u46, u47 = useMemo(
        function() -- Line: 94; upvalues: getVisibleBounds (upval), u40 (val), a1 (val)
            return getVisibleBounds(u40, a1.itemSize)
        end,
        v3
    )
    local v4 = {u24, a1.clampToBoundsEnabled, u40, u19, u46, u47}
    local u60 = useCallback(
        function(a1_2)
            -- Line: 99
            -- upvalues: u24 (val), a1 (val), clampOverlayPosition (upval), u40 (val), u19 (val), u46 (val), u47 (val)
            -- upvalues: Dash (upval)
            -- types: a1_2: Vector2
            if not u24 then
                return nil
            end

            local v1 = a1_2

            if a1.clampToBoundsEnabled == true then
                v1 = clampOverlayPosition(a1_2, u40, u19, u46, u47)
            end

            return Dash.joinDeep(
                u24,
                {position = v1}
            )
        end,
        v4
    )
    local v5 = {a1.onTextOverlayDragEnd, u60}
    local u68 = useCallback(
        function() -- Line: 117; upvalues: u12 (val), a1 (val), u60 (val)
            if u12.current and a1.onTextOverlayDragEnd then
                local v1 = u60(u12.current.Position)

                if not v1 then
                    return
                end

                a1.onTextOverlayDragEnd({v1})
            end
        end,
        v5
    )
    local v6 = {a1.clampToBoundsEnabled}
    local u75 = useCallback(
        function(a1_2) -- Line: 130; upvalues: a1 (val), u20 (val); types: a1_2: userdata
            if a1.clampToBoundsEnabled ~= true then
                return
            end

            local AbsoluteSize = a1_2.AbsoluteSize
            u20(function(a1) -- Line: 136; upvalues: AbsoluteSize (val)
                if a1 == AbsoluteSize then
                    return a1
                end

                return AbsoluteSize
            end)
        end,
        v6
    )
    local useEffect = React.useEffect
    local v7 = {a1.clampToBoundsEnabled, a1.onTextOverlayDragEnd, u24, u40, u19, u46, u47}

    useEffect(
        function()
            -- Line: 146
            -- upvalues: a1 (val), u24 (val), u40 (val), u19 (val), clampOverlayPosition (upval), u46 (val), u47 (val)
            -- upvalues: arePositionsEqual (upval), Dash (upval)
            if a1.clampToBoundsEnabled == true
                and a1.onTextOverlayDragEnd
                and u24
                and not (u40.X <= 0)
                and not (u40.Y <= 0)
                and not (u19.X <= 0)
                and not (u19.Y <= 0) then
                local v1 = clampOverlayPosition(u24.position, u40, u19, u46, u47)

                if arePositionsEqual(v1, u24.position) then
                    return
                end

                a1.onTextOverlayDragEnd({
                    Dash.joinDeep(
                        u24,
                        {position = v1}
                    ),
                })
            end
        end,
        v7
    )

    v7 = {
        a1.clampToBoundsEnabled,
        a1.draggable,
        a1.editable,
        a1.onTextOverlayActivated,
        a1.onTextOverlayDragBegin,
        a1.onTextOverlayDragContinue,
        a1.onTextOverlayRotationChanged,
        a1.onTextOverlayScaleChanged,
        a1.selected,
        a1.unboundedDragEnabled,
        a1.visualScale,
        u34,
        u75,
        u68,
    }
    v5 = useCallback(
        function(a1_2)
            -- Line: 188
            -- upvalues: a1 (val), u34 (val), React (upval), TextOverlay (upval), u8 (val), u4 (val), u12 (val)
            -- upvalues: u75 (val), u68 (val)
            if not a1_2 then
                return nil
            end

            local v1 = a1.clampToBoundsEnabled == true
            local visualScale = a1.visualScale
            local v2 = if visualScale ~= nil then
                if typeof(visualScale) ~= "number" then
                    visualScale:map(function(a1) -- Line: 201; upvalues: u34 (upval); types: a1: number
                        return u34 * a1
                    end)
                else
                    u34 * visualScale
            else
                u34
            local createElement = React.createElement
            local v3 = TextOverlay
            local v4 = {additionalScale = v2}
            v4.boundingUI = if a1.unboundedDragEnabled ~= true then
                if not v1 then u4.current else u8.current
            else
                nil
            v4.containerRef = u12
            v4.draggable = a1.draggable
            v4.editable = a1.editable
            v4.onActivated = a1.onTextOverlayActivated
            v4.onAbsoluteSizeChanged = if not v1 then nil else u75
            v4.onDragBegin = a1.onTextOverlayDragBegin
            v4.onDragContinue = a1.onTextOverlayDragContinue
            v4.onDragEnd = u68
            v4.onRotationChanged = a1.onTextOverlayRotationChanged
            v4.onScaleChanged = a1.onTextOverlayScaleChanged
            v4.referenceUI = if v1 then
                u4.current
            else
                if a1.unboundedDragEnabled ~= true then nil else u4.current
            v4.selected = a1.selected
            v4.textOverlayEdit = a1_2

            return createElement(v3, v4)
        end,
        v7
    )

    if a1.textOverlayEdits and #a1.textOverlayEdits ~= 0 then
        return React.createElement(
            View,
            {
                tag = "position-center-center anchor-center-center",
                ref = u4,
                Size = u33,
                ZIndex = a1.zIndex or 1,
            },
            {
                VisibleBounds = if a1.clampToBoundsEnabled ~= true then
                    nil
                else
                    React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            AnchorPoint = Vector2.zero,
                            Position = UDim2.fromOffset(u46.X, u46.Y),
                            ref = u8,
                            Size = UDim2.fromOffset(u47.X, u47.Y),
                        }
                    ),
                TextOverlay = v5(u24),
            }
        )
    end

    return nil
end
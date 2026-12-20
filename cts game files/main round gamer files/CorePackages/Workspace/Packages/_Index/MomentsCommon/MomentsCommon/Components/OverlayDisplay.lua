-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Components.OverlayDisplay
-- Decompile time: 8.60 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useCallback = React.useCallback
local useMemo = React.useMemo
local View = Foundation.View
local clampOverlayPosition = require(MomentsCommon.Utils.clampOverlayPosition)
local getCropSize = require(MomentsCommon.Utils.getCropSize)
local getFitSize = require(MomentsCommon.Utils.getFitSize)
local getScale = require(MomentsCommon.Utils.getScale)

local function getAbsoluteSize(a1, a2) -- Line: 59; types: a1: Vector2, a2: userdata
    return Vector2.new(a2.X * a1.X.Scale + a1.X.Offset, a2.Y * a1.Y.Scale + a1.Y.Offset)
end

local function getVisibleBounds(a1, a2) -- Line: 63; types: a1: userdata, a2: userdata
    return (Vector2.new(math.max((a1.X - a2.X) / 2, 0), (math.max((a1.Y - a2.Y) / 2, 0)))),
        Vector2.new(math.min(a1.X, a2.X), (math.min(a1.Y, a2.Y)))
end

local function arePositionsEqual(a1, a2) -- Line: 68; types: a1: Vector2, a2: Vector2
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
    -- Line: 75
    -- upvalues: React (val), useMemo (val), getFitSize (val), getCropSize (val), getScale (val), getAbsoluteSize (val)
    -- upvalues: getVisibleBounds (val), useCallback (val), clampOverlayPosition (val), Dash (val)
    -- upvalues: arePositionsEqual (val), View (val)
    -- types: a1: table
    local u24
    local u4 = React.useRef(nil)
    local u8 = React.useRef(nil)
    local u12 = React.useRef(nil)
    local u19, u20 = React.useState(Vector2.new(0, 0))

    if not a1.overlayEdits then
        u24 = nil
    else
        u24 = a1.overlayEdits[1]

        if not u24 then
            u24 = nil
        end
    end

    local v1 = {a1.scaleType, a1.itemResolution, a1.itemSize}
    local u33, u34 = useMemo(
        function() -- Line: 83; upvalues: a1 (val), getFitSize (upval), getCropSize (upval), getScale (upval)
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
        function() -- Line: 99; upvalues: getAbsoluteSize (upval), u33 (val), a1 (val)
            return getAbsoluteSize(u33, a1.itemSize)
        end,
        v2
    )
    local v3 = {u40, a1.itemSize}
    local u46, u47 = useMemo(
        function() -- Line: 102; upvalues: getVisibleBounds (upval), u40 (val), a1 (val)
            return getVisibleBounds(u40, a1.itemSize)
        end,
        v3
    )
    local v4 = {u24, a1.clampToBoundsEnabled, u40, u19, u46, u47}
    local u60 = useCallback(
        function(a1_2)
            -- Line: 107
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
    local v5 = {a1.onOverlayDragEnd, u60}
    local u68 = useCallback(
        function() -- Line: 125; upvalues: u12 (val), a1 (val), u60 (val)
            if u12.current and a1.onOverlayDragEnd then
                local v1 = u60(u12.current.Position)

                if not v1 then
                    return
                end

                a1.onOverlayDragEnd({v1})
            end
        end,
        v5
    )
    local v6 = {a1.clampToBoundsEnabled}
    local u75 = useCallback(
        function(a1_2) -- Line: 138; upvalues: a1 (val), u20 (val); types: a1_2: userdata
            if a1.clampToBoundsEnabled ~= true then
                return
            end

            local AbsoluteSize = a1_2.AbsoluteSize
            u20(function(a1) -- Line: 144; upvalues: AbsoluteSize (val)
                if a1 == AbsoluteSize then
                    return a1
                end

                return AbsoluteSize
            end)
        end,
        v6
    )
    local useEffect = React.useEffect
    local v7 = {a1.clampToBoundsEnabled, a1.onOverlayDragEnd, u24, u40, u19, u46, u47}

    useEffect(
        function()
            -- Line: 154
            -- upvalues: a1 (val), u24 (val), u40 (val), u19 (val), clampOverlayPosition (upval), u46 (val), u47 (val)
            -- upvalues: arePositionsEqual (upval), Dash (upval)
            if a1.clampToBoundsEnabled == true
                and a1.onOverlayDragEnd
                and u24
                and not (u40.X <= 0)
                and not (u40.Y <= 0)
                and not (u19.X <= 0)
                and not (u19.Y <= 0) then
                local v1 = clampOverlayPosition(u24.position, u40, u19, u46, u47)

                if arePositionsEqual(v1, u24.position) then
                    return
                end

                a1.onOverlayDragEnd({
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
        a1.onOverlayActivated,
        a1.onOverlayDragBegin,
        a1.onOverlayDragContinue,
        a1.onOverlayRotationChanged,
        a1.onOverlayScaleChanged,
        a1.overlayComponent,
        a1.unboundedDragEnabled,
        a1.selected,
        a1.visualScale,
        u34,
        u75,
        u68,
    }
    v5 = useCallback(
        function(a1_2)
            -- Line: 196
            -- upvalues: a1 (val), u34 (val), React (upval), u8 (val), u4 (val), u12 (val), u75 (val), u68 (val)
            -- types: a1_2: table?
            if not a1_2 then
                return nil
            end

            local v1 = a1.clampToBoundsEnabled == true
            local visualScale = a1.visualScale
            local v2 = if visualScale ~= nil then
                if typeof(visualScale) ~= "number" then
                    visualScale:map(function(a1) -- Line: 209; upvalues: u34 (upval); types: a1: number
                        return u34 * a1
                    end)
                else
                    u34 * visualScale
            else
                u34
            local createElement = React.createElement
            local overlayComponent = a1.overlayComponent
            local v3 = {additionalScale = v2}
            v3.boundingUI = if a1.unboundedDragEnabled ~= true then
                if not v1 then u4.current else u8.current
            else
                nil
            v3.containerRef = u12
            v3.draggable = a1.draggable
            v3.editable = a1.editable
            v3.onActivated = a1.onOverlayActivated
            v3.onAbsoluteSizeChanged = if not v1 then nil else u75
            v3.onDragBegin = a1.onOverlayDragBegin
            v3.onDragContinue = a1.onOverlayDragContinue
            v3.onDragEnd = u68
            v3.onRotationChanged = a1.onOverlayRotationChanged
            v3.onScaleChanged = a1.onOverlayScaleChanged
            v3.overlayEdit = a1_2
            v3.referenceUI = if v1 then
                u4.current
            else
                if a1.unboundedDragEnabled ~= true then nil else u4.current
            v3.selected = a1.selected

            return createElement(overlayComponent, v3)
        end,
        v7
    )

    if a1.overlayEdits and #a1.overlayEdits ~= 0 then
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
                Overlay = v5(u24),
            }
        )
    end

    return nil
end
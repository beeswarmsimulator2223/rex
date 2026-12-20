-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Components.TextOverlayDisplay
-- Decompile time: 3.53 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useCallback = React.useCallback
local useMemo = React.useMemo
local View = Foundation.View
local TextOverlay = require(MomentsCommon.Components.TextOverlay)
local getCropSize = require(MomentsCommon.Utils.getCropSize)
local getFitSize = require(MomentsCommon.Utils.getFitSize)
local getScale = require(MomentsCommon.Utils.getScale)

require(MomentsCommon.Types)

return function(a1)
    -- Line: 33
    -- upvalues: React (val), useMemo (val), getFitSize (val), getCropSize (val), getScale (val), useCallback (val)
    -- upvalues: Dash (val), TextOverlay (val), View (val)
    -- types: a1: table
    local u12
    local u4 = React.useRef(nil)
    local u8 = React.useRef(nil)

    if not a1.textOverlayEdits then
        u12 = nil
    else
        u12 = a1.textOverlayEdits[1]

        if not u12 then
            u12 = nil
        end
    end

    local v1 = {a1.scaleType, a1.itemResolution, a1.itemSize}
    local v2, u22 = useMemo(
        function() -- Line: 39; upvalues: a1 (val), getFitSize (upval), getCropSize (upval), getScale (upval)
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
    local v3 = {a1.onTextOverlayDragEnd, u12}
    local u31 = useCallback(
        function() -- Line: 55; upvalues: u8 (val), a1 (val), Dash (upval), u12 (val)
            if u8.current and a1.onTextOverlayDragEnd then
                a1.onTextOverlayDragEnd({
                    (Dash.joinDeep(
                        u12,
                        {position = u8.current.Position}
                    )),
                })
            end
        end,
        v3
    )
    local v4 = {a1.draggable, a1.onTextOverlayActivated, u22}
    local v5 = useCallback(
        function(a1_2)
            -- Line: 65
            -- upvalues: React (upval), TextOverlay (upval), u22 (val), u4 (val), u8 (val), a1 (val), u31 (val)
            return React.createElement(
                TextOverlay,
                {
                    additionalScale = u22,
                    boundingUI = u4.current,
                    containerRef = u8,
                    draggable = a1.draggable,
                    onActivated = a1.onTextOverlayActivated,
                    onDragEnd = u31,
                    textOverlayEdit = a1_2,
                }
            )
        end,
        v4
    )

    if a1.textOverlayEdits and #a1.textOverlayEdits ~= 0 then
        return React.createElement(
            View,
            {
                tag = "anchor-center-center position-center-center",
                ref = u4,
                Size = v2,
                ZIndex = a1.zIndex or 1,
            },
            {TextOverlay = v5(u12)}
        )
    end

    return nil
end
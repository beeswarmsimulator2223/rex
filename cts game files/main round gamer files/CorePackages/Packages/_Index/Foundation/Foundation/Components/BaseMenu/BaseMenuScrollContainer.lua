-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.BaseMenu.BaseMenuScrollContainer
-- Decompile time: 3.50 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ScrollView = require(Foundation.Components.ScrollView)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local withCommonProps = require(Foundation.Utility.withCommonProps)

local function computeAutomaticSize(a1) -- Line: 36; types: a1: table
    if a1.autoSize then
        if a1.isOverMaxHeight then
            return Enum.AutomaticSize.X
        end

        return Enum.AutomaticSize.XY
    end

    if a1.isOverMaxHeight then
        return Enum.AutomaticSize.None
    end

    return Enum.AutomaticSize.Y
end

local function computeSize(a1) -- Line: 42; types: a1: table
    local v1 = if not a1.isOverMaxHeight then
        UDim.new()
    else
        if not a1.maxHeight then UDim.new() else UDim.new(0, a1.maxHeight)

    if a1.autoSize then
        return (UDim2.new(UDim.new(), v1))
    end

    return (UDim2.new(a1.width or UDim.new(), v1))
end

return function(a1)
    -- Line: 60
    -- upvalues: React (val), computeAutomaticSize (val), ScrollView (val), withCommonProps (val), computeSize (val)
    -- upvalues: View (val)
    -- types: a1: table
    local v1 = React.useBinding(true)
    local v2 = React.useBinding(nil)
    local v3 = a1.autoSize or v1
    local v4 = a1.width or v2
    local maxHeight = a1.maxHeight
    local u20, u21 = React.useBinding(UDim2.fromScale(0, 1))
    local v5 = {maxHeight}
    local v6 = React.useMemo(
        function() -- Line: 69; upvalues: React (upval), u20 (val), maxHeight (val)
            return React.joinBindings({canvasSize = u20, maxHeight = maxHeight}):map(function(a1)
                -- Line: 71
                -- types: a1: table
                local v1 = false

                if a1.maxHeight ~= nil then
                    v1 = a1.maxHeight < a1.canvasSize.Y.Offset
                end

                return v1
            end)
        end,
        v5
    )
    local v7 = {u21}
    local v8 = React.useCallback(
        function(a1) -- Line: 76; upvalues: u21 (val); types: a1: userdata
            return u21(UDim2.fromOffset(a1.AbsoluteSize.X, a1.AbsoluteSize.Y))
        end,
        v7
    )
    v5 = React.joinBindings({autoSize = v3, isOverMaxHeight = v6}):map(computeAutomaticSize)

    return React.createElement(
        ScrollView,
        withCommonProps(
            a1.scrollViewProps,
            {
                ref = a1.scrollViewProps.ref,
                sizeConstraint = a1.scrollViewProps.sizeConstraint,
                tag = a1.scrollViewProps.tag,
                scrollingFrameRef = a1.scrollViewProps.scrollingFrameRef,
                scroll = {
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    AutomaticSize = v5,
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    CanvasSize = u20,
                },
                AutomaticSize = v5,
                Size = React.joinBindings({autoSize = v3, width = v4, isOverMaxHeight = v6, maxHeight = maxHeight}):map(computeSize),
            }
        ),
        React.createElement(
            View,
            {tag = "col size-full-0 auto-y", onAbsoluteSizeChanged = v8},
            a1.children
        )
    )
end
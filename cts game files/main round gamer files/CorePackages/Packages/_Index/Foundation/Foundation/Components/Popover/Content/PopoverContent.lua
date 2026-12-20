-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Popover.Content.PopoverContent
-- Decompile time: 10.21 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Constants = require(Foundation.Constants)
local Dash = require(Parent.Dash)
local Flags = require(Foundation.Utility.Flags)
local PopoverContext = require(script.Parent.Parent.PopoverContext)
local View = require(Foundation.Components.View)
local isPointInGuiObjectBounds = require(Foundation.Utility.isPointInGuiObjectBounds)
local useFloating = require(script.Parent.Parent.useFloating)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local usePointerPosition = require(Foundation.Utility.usePointerPosition)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)
local PopoverAlign = require(Foundation.Enums.PopoverAlign)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local Radius = require(Foundation.Enums.Radius)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local ElevationLayer = require(Foundation.Enums.ElevationLayer)

require(Foundation.Components.Types)

local useElevation = require(Foundation.Providers.Elevation.useElevation)
local ElevationOwnerScope = (require(Foundation.Providers.Elevation.ElevationProvider)).ElevationOwnerScope
local u95 = {
    hasArrow = true,
    side = PopoverSide.Bottom,
    align = PopoverAlign.Center,
    selection = Constants.MODAL.DISABLE_SELECTION,
    selectionGroup = Constants.MODAL.TRAP_FOCUS,
    radius = Radius.Medium,
}
local u103 = {
    [Radius.Small] = "radius-small",
    [Radius.Medium] = "radius-medium",
    [Radius.Circle] = "radius-circle",
}

return React.forwardRef(function(a1, a2)
    -- Line: 80
    -- upvalues: withDefaults (val), u95 (val), React (val), PopoverContext (val), useOverlay (val), useTokens (val)
    -- upvalues: useElevation (val), ElevationLayer (val), usePointerPosition (val), useFloating (val)
    -- upvalues: isPointInGuiObjectBounds (val), Flags (val), View (val), StateLayerAffordance (val), u103 (val)
    -- upvalues: Dash (val), ElevationOwnerScope (val), ReactRoblox (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6
    local u5 = withDefaults(a1, u95)
    local u9 = React.useContext(PopoverContext)
    local u14 = typeof(u9.anchor) == "Instance"
    local hasArrow = if not u14 then false else u5.hasArrow
    local v7 = useOverlay()
    local v8 = useTokens()
    local v9 = useElevation(
        ElevationLayer.Popover,
        {stackAboveOwner = true}
    )
    local Size_200 = v8.Size.Size_200
    local v10 = Size_200 * 1.4142135623730951 / 2
    local backgroundStyle = u5.backgroundStyle or v8.Color.Surface.Surface_100
    local u40, v11 = React.useState(nil)
    local v12, u46 = React.useState(nil)
    local u49 = usePointerPosition(v12)
    local v13 = {u40}

    React.useImperativeHandle(
        a2,
        function() -- Line: 99; upvalues: u40 (val)
            return u40
        end,
        v13
    )

    v1, v2, v3, v13, v4, v5 = useFloating(u9.isOpen, u9.anchor, u40, v7, u5.side, u5.align, if not hasArrow then 0 else v10)
    local u94 = React.useRef(nil)
    local useCallback = React.useCallback
    local v14 = {u5.onPressedOutside, u9.anchor}
    local v15 = useCallback(
        function(a1)
            -- Line: 116
            -- upvalues: u94 (val), u46 (val), u5 (val), u9 (val), u14 (val), u49 (val)
            -- upvalues: isPointInGuiObjectBounds (upval)
            -- types: a1: userdata?
            if u94.current then
                u94.current:Disconnect()
            end

            u46(a1)

            if a1 ~= nil and u5.onPressedOutside then
                u94.current = (a1:GetPropertyChangedSignal("GuiState")):Connect(function()
                    -- Line: 123
                    -- upvalues: a1 (val), u9 (upval), u14 (upval), u49 (upval), isPointInGuiObjectBounds (upval)
                    -- upvalues: u5 (upval)
                    if a1.GuiState == Enum.GuiState.Press then
                        if u9.anchor and u14 then
                            local anchor = u9.anchor
                            local v1 = u49:getValue()

                            if isPointInGuiObjectBounds(anchor, v1)
                                or anchor.GuiState ~= Enum.GuiState.Idle then
                                return
                            end
                        end

                        u5.onPressedOutside()
                    end
                end)
            end
        end,
        v14
    )

    React.useEffect(
        function() -- Line: 146; upvalues: u94 (val)
            return function() -- Line: 147; upvalues: u94 (upval)
                if u94.current then
                    u94.current:Disconnect()
                end
            end
        end,
        {}
    )

    local v16 = nil

    if Flags.FoundationPopoverContentAnchorFix then
        v16 = React.joinBindings({v1, v5, v3}):map(function(a1) -- Line: 160; types: a1: table
            local v1 = a1[1]
            local v2 = a1[2]
            local v3 = a1[3]

            return UDim2.fromOffset(v1.X - v2.X * v3.X.Offset, v1.Y - v2.Y * v3.Y.Offset)
        end)
    end

    if not u9.isOpen then
        v6 = nil
    else
        local createElement = React.createElement
        local v17 = {tag = "size-full", ZIndex = v9.zIndex, Visible = v2}
        v17.testId = ("%*--container"):format(u9.testId)
        local v18 = {
            Backdrop = if not u5.onPressedOutside or not u9.isOpen then
                nil
            else
                React.createElement(
                    View,
                    {
                        ZIndex = 1,
                        tag = "position-center-center anchor-center-center",
                        stateLayer = {affordance = StateLayerAffordance.None},
                        Size = UDim2.fromScale(2, 2),
                        ref = v15,
                        testId = ("%*--backdrop"):format(u9.testId),
                    }
                ),
            Shadow = React.createElement(
                View,
                {
                    ZIndex = 2,
                    AnchorPoint = v5,
                    Size = v3,
                    Position = v1:map(function(a1) -- Line: 194; types: a1: userdata
                        return UDim2.fromOffset(a1.X, a1.Y)
                    end),
                    tag = ("shadow-overlay-300 %*"):format(u103[u5.radius]),
                    testId = ("%*--shadow"):format(u9.testId),
                }
            ),
        }
        v18.Arrow = if not hasArrow then
            nil
        else
            React.createElement(
                View,
                {
                    Rotation = 45,
                    ZIndex = 3,
                    tag = "anchor-center-center",
                    Size = UDim2.fromOffset(Size_200, Size_200),
                    Position = v13:map(function(a1) -- Line: 204; types: a1: userdata
                        return UDim2.fromOffset(a1.X, a1.Y)
                    end),
                    backgroundStyle = backgroundStyle,
                    testId = ("%*--arrow"):format(u9.testId),
                }
            )
        local createElement_5 = React.createElement
        local v19 = {
            ZIndex = 4,
            AnchorPoint = if not Flags.FoundationPopoverContentAnchorFix then v5 else Vector2.zero,
        }
        v19.Position = if not Flags.FoundationPopoverContentAnchorFix then
            v1:map(function(a1) -- Line: 218; types: a1: userdata
                return UDim2.fromOffset(a1.X, a1.Y)
            end)
        else
            v16
        v19.selection = u5.selection
        v19.selectionGroup = u5.selectionGroup
        v19.sizeConstraint = {MaxSize = v4}
        v19.stateLayer = {affordance = StateLayerAffordance.None}
        v19.onActivated = if u5.onPressedOutside then
            Dash.noop
        else
            if not u5.DO_NOT_USE_hasContentInputSink then nil else Dash.noop
        v19.backgroundStyle = backgroundStyle
        v19.tag = ("auto-xy %*"):format(u103[u5.radius])
        v19.ref = v11
        v19.testId = ("%*--content"):format(u9.testId)
        v18.Content = createElement_5(
            View,
            v19,
            React.createElement(
                ElevationOwnerScope,
                {owner = v9},
                u5.children
            )
        )
        v6 = createElement(View, v17, v18)
    end

    if v7 == nil then
        return v6
    end

    return ReactRoblox.createPortal(v6, v7)
end)
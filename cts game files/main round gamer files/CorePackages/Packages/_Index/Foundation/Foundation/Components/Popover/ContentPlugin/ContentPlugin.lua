-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Popover.ContentPlugin.ContentPlugin
-- Decompile time: 25.28 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local ElevationLayer = require(Foundation.Enums.ElevationLayer)
local PluginPopoverParentContext = require(Foundation.Providers.StudioPanels.PluginPopoverParentContext)
local PopoverAlign = require(Foundation.Enums.PopoverAlign)
local PopoverArrow = require(script.Parent.Parent.PopoverArrow)

require(script.Parent.Parent.Content)

local PopoverContext = require(script.Parent.Parent.PopoverContext)
local PopoverShadow = require(script.Parent.Parent.PopoverShadow)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local getPanelPosition = require(script.Parent.getPanelPosition)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local usePanel = require(Foundation.Providers.StudioPanels.usePanel)
local usePanelsContext = require(Foundation.Providers.StudioPanels.usePanelsContext)
local useStyleSheet = require(Foundation.Providers.Style.StyleSheetContext).useStyleSheet
local Constants = require(Foundation.Constants)
local Flags = require(Foundation.Utility.Flags)
local Logger = require(Foundation.Utility.Logger)
local Radius = require(Foundation.Enums.Radius)

require(Foundation.Utility.Plugin.StudioUri)

local View = require(Foundation.Components.View)
local elevation = require(Foundation.Providers.Elevation.elevation)
local positioning = require(script.Parent.Parent.positioning)
local useArrowPosition = require(script.Parent.useArrowPosition)
local useElevation = require(Foundation.Providers.Elevation.useElevation)

require(Foundation.Components.Popover.useFloating)

local usePluginAnchor = require(script.Parent.usePluginAnchor)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)
local isPointInGuiObjectBounds = require(Foundation.Utility.isPointInGuiObjectBounds)
local ElevationOwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope

require(Foundation.Providers.StudioPanels.Types)

local PLUGIN_SHADOW_SIZE = if not Flags.FoundationPluginShadowSize then
    Constants.SHADOW_SIZE
else
    Constants.PLUGIN_SHADOW_SIZE
local u161 = {
    hasArrow = true,
    side = PopoverSide.Bottom,
    align = PopoverAlign.Center,
    radius = Radius.Medium,
}
local u168 = {
    [Radius.Small] = "radius-small",
    [Radius.Medium] = "radius-medium",
    [Radius.Circle] = "radius-circle",
}

return React.forwardRef(function(a1, a2)
    -- Line: 67
    -- upvalues: withDefaults (val), u161 (val), usePanelsContext (val), React (val), PluginPopoverParentContext (val)
    -- upvalues: PopoverContext (val), useStyleSheet (val), useTokens (val), useElevation (val), ElevationLayer (val)
    -- upvalues: elevation (val), Flags (val), useOverlay (val), PopoverSide (val), PopoverAlign (val)
    -- upvalues: usePluginAnchor (val), getPanelPosition (val), PLUGIN_SHADOW_SIZE (val), Logger (val)
    -- upvalues: positioning (val), usePanel (val), isPointInGuiObjectBounds (val), useArrowPosition (val)
    -- upvalues: ReactRoblox (val), View (val), PopoverShadow (val), u168 (val), PopoverArrow (val)
    -- upvalues: ElevationOwnerScope (val)
    local u789, u87, v1, v2, v3, v4, v5
    local u5 = withDefaults(a1, u161)
    local u7 = usePanelsContext()
    local v6 = React.useContext(PluginPopoverParentContext)
    local id = v6.id
    local u16 = React.useContext(PopoverContext)
    local v7 = useStyleSheet()
    local v8 = useTokens()
    local v9 = useElevation(
        ElevationLayer.Popover,
        {stackAboveOwner = true}
    )
    local v10 = elevation.getRelativeIndex(v9)
    local u33, u34 = React.useState(nil)
    local u41 = if not Flags.FoundationPopoverPluginSettleRenders then nil else React.useRef(nil)
    local v11 = if not Flags.FoundationPopoverPluginSettleRenders then
        nil
    else
        React.useCallback(
            function(a1) -- Line: 89; upvalues: u41 (val), u34 (val); types: a1: userdata?
                u41.current = a1
                u34(a1)
            end,
            {}
        )
    local v12 = {u33}

    React.useImperativeHandle(
        a2,
        function() -- Line: 94; upvalues: u33 (val)
            return u33
        end,
        v12
    )

    local u64 = useOverlay()
    local u69 = React.useMemo(
        function() -- Line: 103
            local Frame = Instance.new("Frame")
            Frame.Name = "PopoverPluginContainer"
            Frame.BackgroundTransparency = 1
            Frame.BorderSizePixel = 0
            Frame.ClipsDescendants = false
            Frame.Position = UDim2.fromOffset(-10000, -10000)

            return Frame
        end,
        {}
    )
    local v13 = {u69}

    React.useEffect(
        function() -- Line: 112; upvalues: u69 (val)
            return function() -- Line: 113; upvalues: u69 (upval)
                u69:Destroy()
            end
        end,
        v13
    )

    local v14, u81 = React.useBinding(UDim2.new())
    v13, u87 = React.useBinding(UDim2.new())
    local u91, u92 = React.useState(nil)
    local Size_200 = v8.Size.Size_200
    local u98 = Size_200 * 1.4142135623730951 / 2
    local backgroundStyle = u5.backgroundStyle or v8.Color.Surface.Surface_100
    local side = if not u5.side then PopoverSide.Bottom else u5.side
    local align = if not u5.align then PopoverAlign.Center else u5.align
    local offset = if type(side) ~= "table" then 0 else side.offset
    local offset_2 = if type(align) ~= "table" then 0 else align.offset
    local position = if type(side) ~= "table" then side else side.position
    local position_2 = if type(align) ~= "table" then align else align.position
    local v15 = 0

    if position_2 == PopoverAlign.Center then
        v15 = 0.5
    elseif position_2 == PopoverAlign.End then
        v15 = 1
    end

    local v16 = usePluginAnchor(u16.anchor, u16.anchorUri)
    local hasArrow = if not v16.isVirtual then u5.hasArrow else false
    local isOpen = u16.isOpen

    if isOpen then
        isOpen = v16.isReady

        if isOpen then
            isOpen = v6.ready
        end
    end

    local u204 = isOpen

    if u204 then
        u204 = u64 ~= nil
    end

    local u219 = u204

    if u219 then
        u219 = u91 == nil
    end

    local u245 = false

    if Flags.FoundationPopoverPluginSettleRenders then
        v1, v2 = React.useState(false)

        if u5.keepMounted and u204 and not v1 then
            v2(true)
        end

        v3 = false

        if u5.keepMounted == true then
            v3 = v1 and not u204
        end

        u245 = v3
    end

    if not Flags.FoundationPopoverPluginSettleRenders then
        v3 = {isOpen}
        React.useEffect(
            function() -- Line: 165; upvalues: isOpen (val), u92 (val)
                if not isOpen then
                    u92(nil)
                end
            end,
            v3
        )
    else
        v3 = {isOpen}
        React.useLayoutEffect(
            function() -- Line: 159; upvalues: isOpen (val), u92 (val)
                if not isOpen then
                    u92(nil)
                end
            end,
            v3
        )
    end

    local useCallback_2 = React.useCallback
    v3 = {if not Flags.FoundationPopoverRecomputeContentSize then u219 else nil}
    v1 = useCallback_2(
        function(a1) -- Line: 172; upvalues: Flags (upval), u219 (val), u92 (val); types: a1: userdata
            if not Flags.FoundationPopoverRecomputeContentSize and not u219 then
                return
            end

            local AbsoluteSize = a1.AbsoluteSize

            if 0 < AbsoluteSize.X and 0 < AbsoluteSize.Y then
                u92(AbsoluteSize)
            end
        end,
        v3
    )

    if not Flags.FoundationPopoverPluginSettleRenders then
        local useMemo_2 = React.useMemo
        v4 = {side, u5.align, hasArrow, u98}
        v2 = useMemo_2(
            function()
                -- Line: 196
                -- upvalues: getPanelPosition (upval), side (val), u5 (val), PopoverAlign (upval)
                -- upvalues: PLUGIN_SHADOW_SIZE (upval), hasArrow (val), u98 (val)
                return getPanelPosition(side, u5.align or PopoverAlign.Start, nil, PLUGIN_SHADOW_SIZE, if not hasArrow then 0 else u98)
            end,
            v4
        )
    else
        v4 = {position, offset, position_2, offset_2, hasArrow, u98}
        v2 = React.useMemo(
            function()
                -- Line: 185
                -- upvalues: getPanelPosition (upval), position (val), offset (val), position_2 (val), offset_2 (val)
                -- upvalues: PLUGIN_SHADOW_SIZE (upval), hasArrow (val), u98 (val)
                return getPanelPosition(
                    {position = position, offset = offset},
                    {position = position_2, offset = offset_2},
                    nil,
                    PLUGIN_SHADOW_SIZE,
                    if not hasArrow then 0 else u98
                )
            end,
            v4
        )
    end

    local useCallback_3 = React.useCallback
    v4 = {u7.registerPopoverAsync}
    v3 = useCallback_3(
        function(a1, a2, a3, a4, a5, a6, a7)
            -- Line: 215
            -- upvalues: u7 (val), Flags (upval)
            -- types: a3: function, a4: number?, a5: string?, a6: boolean?, a7: userdata?
            return u7.registerPopoverAsync(a1, a2, a3, a4, a5, a6, if not Flags.FoundationPopoverPluginPoolReclaim then nil else a7)
        end,
        v4
    )
    local u444 = React.useRef(false)
    local useEffect_3 = React.useEffect
    local v17 = {u5.onPressedOutside}

    useEffect_3(
        function() -- Line: 238; upvalues: u5 (val), u444 (val), Logger (upval)
            if not u5.onPressedOutside and not u444.current then
                u444.current = true
                Logger:warning("PopoverContent rendered in a plugin context without onPressedOutside. In Studio, the QWidget popup will close on focus loss, but the parent's isOpen state will not update. Provide onPressedOutside to stay in sync.")
            end
        end,
        v17
    )

    local useCallback_4 = React.useCallback
    v17 = {u5.onPressedOutside, u16.anchor}
    v4 = useCallback_4(
        function() -- Line: 249; upvalues: u5 (val), u16 (val)
            if u5.onPressedOutside then
                if typeof(u16.anchor) == "Instance"
                    and u16.anchor.GuiState ~= Enum.GuiState.Idle then
                    return
                end

                u5.onPressedOutside()
            end
        end,
        v17
    )
    local v18 = if v10 == nil then 0 else v10
    local u532 = nil

    if Flags.FoundationPopoverPluginPoolReclaim and u91 then
        local v19 = if not hasArrow then 0 else u98
        u532 = (positioning.calculatePopoverBounds(position, offset, offset_2, v19, u91))
            + Vector2.new(PLUGIN_SHADOW_SIZE * 2, PLUGIN_SHADOW_SIZE * 2)
    end

    local v20 = {}
    local v21 = if not Flags.FoundationPopoverPluginPoolReclaim then
        isOpen
    else
        isOpen and u532 ~= nil
    v20.isOpen = v21
    v20.onClose = v4
    v20.anchorUri = v16.uri
    v20.registerPanelAsync = v3
    v20.position = v2
    v20.depth = v18
    v20.parentPopoverId = id
    v20.isFocusable = u5.isFocusable
    v20.initialSize = if not Flags.FoundationPopoverPluginPoolReclaim then nil else u532
    local u630 = usePanel(v20)
    v21 = v13
    local useEffect_4 = React.useEffect
    local v22 = {u630, u33, u5.onPressedOutside}

    useEffect_4(
        function() -- Line: 296; upvalues: u630 (val), u5 (val), u33 (val), isPointInGuiObjectBounds (upval)
            if u630 and u630.container and u5.onPressedOutside then
                local u11 = u630.container.InputBegan:Connect(function(a1)
                    -- Line: 301
                    -- upvalues: u33 (upval), isPointInGuiObjectBounds (upval), u5 (upval)
                    -- types: a1: userdata
                    if a1.UserInputType ~= Enum.UserInputType.MouseButton1 or not u33 then
                        return
                    end

                    local v1 = Vector2.new(a1.Position.X, a1.Position.Y)

                    if not isPointInGuiObjectBounds(u33, v1) then
                        u5.onPressedOutside()
                    end
                end)
                return function() -- Line: 313; upvalues: u11 (val)
                    u11:Disconnect()
                end
            end
        end,
        v22
    )

    if not Flags.FoundationPopoverPluginSettleRenders then
        v22 = {u219, u33}
        React.useLayoutEffect(
            function() -- Line: 318; upvalues: u219 (val), u33 (val), u92 (val)
                if u219 and u33 ~= nil then
                    local AbsoluteSize = u33.AbsoluteSize

                    if 0 < AbsoluteSize.X and 0 < AbsoluteSize.Y then
                        u92(AbsoluteSize)
                    end
                end
            end,
            v22
        )
    end

    if not Flags.FoundationPopoverPluginPoolReclaim then
        v22 = {u91, position, offset, offset_2, hasArrow, u98}
        u789 = React.useMemo(
            function()
                -- Line: 332
                -- upvalues: u91 (val), positioning (upval), position (val), offset (val), offset_2 (val)
                -- upvalues: hasArrow (val), u98 (val), PLUGIN_SHADOW_SIZE (upval)
                if not u91 then
                    return nil
                end

                local v1 = if not hasArrow then 0 else u98

                return (positioning.calculatePopoverBounds(position, offset, offset_2, v1, u91))
                    + Vector2.new(PLUGIN_SHADOW_SIZE * 2, PLUGIN_SHADOW_SIZE * 2)
            end,
            v22
        )
    else
        u789 = nil
    end

    local useLayoutEffect_3 = React.useLayoutEffect
    local v23 = {}
    local v24 = if not Flags.FoundationPopoverPluginPoolReclaim then u789 else u532
    v23[1] = u91
    v23[2] = v24
    v23[3] = u630

    useLayoutEffect_3(
        function()
            -- Line: 349
            -- upvalues: Flags (upval), u532 (ref), u789 (val), u91 (val), u87 (val), u81 (val), u630 (val)
            local v1 = if not Flags.FoundationPopoverPluginPoolReclaim then u789 else u532

            if u91 ~= nil and v1 ~= nil then
                u87(UDim2.fromOffset(u91.X, u91.Y))
                u81(UDim2.fromOffset(v1.X, v1.Y))

                if u630 then
                    u630.setSizeAsync(v1)
                end

                return
            end

            u87(UDim2.new())
            u81(UDim2.new())
        end,
        v23
    )

    local useLayoutEffect_4 = React.useLayoutEffect
    v23 = {}
    local v25 = if not Flags.FoundationPopoverPluginPoolReclaim then u789 else u532
    v23[1] = u204
    v23[2] = u64
    v23[3] = u630
    v23[4] = v25
    v23[5] = u69
    v23[6] = u245
    v23[7] = u5.keepMounted

    useLayoutEffect_4(
        function()
            -- Line: 375
            -- upvalues: u245 (ref), u64 (val), u69 (val), u204 (val), Flags (upval), u532 (ref), u789 (val), u630 (val)
            if u245 and u64 then
                u69.Visible = false
                u69.Position = UDim2.fromOffset(-10000, -10000)
                u69.Parent = u64

                return
            end

            if not u204 then
                u69.Parent = nil
                return
            end

            if Flags.FoundationPopoverPluginSettleRenders then
                u69.Visible = true
            end

            local v1 = if not Flags.FoundationPopoverPluginPoolReclaim then u789 else u532

            if u630 and v1 then
                u69.AutomaticSize = Enum.AutomaticSize.None
                u69.Size = UDim2.fromOffset(v1.X, v1.Y)
                u69.Position = UDim2.new()
                u69.Parent = u630.container

                return
            end

            u69.AutomaticSize = Enum.AutomaticSize.XY
            u69.Size = UDim2.new()
            u69.Position = UDim2.fromOffset(-10000, -10000)
            u69.Parent = u64
        end,
        v23
    )

    if Flags.FoundationPopoverPluginSettleRenders then
        v23 = {u219, u33}
        React.useLayoutEffect(
            function() -- Line: 426; upvalues: u41 (val), u219 (val), u92 (val)
                local current = u41.current

                if u219 and current ~= nil then
                    local AbsoluteSize = current.AbsoluteSize

                    if 0 < AbsoluteSize.X and 0 < AbsoluteSize.Y then
                        u92(AbsoluteSize)
                    end
                end
            end,
            v23
        )
    end

    v22 = useArrowPosition(v21, position, u5.radius, v15, u98, if v16.isVirtual then nil else if typeof(u16.anchor) == "Instance" then u16.anchor else nil)
    local u1114 = false

    if u630 ~= nil then
        local v26 = if not Flags.FoundationPopoverPluginPoolReclaim then u789 else u532
        u1114 = v26 ~= nil
    end

    v25 = {u630, u1114}
    v24 = React.useMemo(
        function() -- Line: 451; upvalues: u630 (val), u1114 (val)
            return {id = if not u630 then nil else u630.popoverId, ready = u1114}
        end,
        v25
    )

    if not u204 and not u245 or not u69 then
        v5 = nil
    else
        local createPortal = ReactRoblox.createPortal
        local createElement = React.createElement
        local Fragment = React.Fragment
        local v27 = {
            StyleLink = React.createElement(
                "StyleLink",
                {StyleSheet = v7}
            ),
        }
        local createElement_3 = React.createElement
        local v28 = {}
        local v29 = if not Flags.FoundationPopoverPluginPoolReclaim then u789 else u532
        v28.AutomaticSize = if v29 ~= nil then nil else Enum.AutomaticSize.XY
        v29 = if not Flags.FoundationPopoverPluginPoolReclaim then u789 else u532
        v28.Size = if v29 ~= nil then v14 else nil
        v28.testId = ("%*--container"):format(u16.testId)
        local v30 = {}
        local createElement_4 = React.createElement
        local v31 = {ZIndex = 1, contentSize = v21}
        local fromOffset = UDim2.fromOffset
        local v32 = PLUGIN_SHADOW_SIZE / 2
        local v33 = if not Flags.FoundationPluginShadowSize then 2 else 0
        v31.position = fromOffset(PLUGIN_SHADOW_SIZE / 2, v32 + v33)
        v31.radiusTag = u168[u5.radius]
        v31.testId = ("%*--shadow"):format(u16.testId)
        v30.Shadow = createElement_4(PopoverShadow, v31)
        v30.Arrow = if not hasArrow then
            nil
        else
            React.createElement(
                PopoverArrow,
                {
                    ZIndex = 2,
                    size = Size_200,
                    position = v22,
                    backgroundStyle = backgroundStyle,
                    testId = ("%*--arrow"):format(u16.testId),
                }
            )
        v30.Content = React.createElement(
            View,
            {
                ZIndex = 3,
                tag = ("auto-xy %*"):format(u168[u5.radius]),
                Position = UDim2.fromOffset(PLUGIN_SHADOW_SIZE, PLUGIN_SHADOW_SIZE),
                ref = if not Flags.FoundationPopoverPluginSettleRenders then u34 else v11,
                onAbsoluteSizeChanged = if u245 then nil else v1,
                backgroundStyle = backgroundStyle,
                testId = ("%*--content"):format(u16.testId),
            },
            React.createElement(
                PluginPopoverParentContext.Provider,
                {value = v24},
                {
                    Nested = React.createElement(
                        ElevationOwnerScope,
                        {owner = v9},
                        u5.children
                    ),
                }
            )
        )
        v27.Container = createElement_3(View, v28, v30)
        v5 = createPortal(createElement(Fragment, nil, v27), u69)
    end

    return (React.createElement(
        React.Fragment,
        nil,
        {Anchor = v16.element, Panel = v5}
    ))
end)
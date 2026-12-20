-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Sheet.SideSheet
-- Decompile time: 24.28 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local Otter = require(Parent.Otter)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local ReactRoblox = require(Parent.ReactRoblox)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local ActionAffordanceAction = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariant = require(Foundation.Enums.ActionAffordanceVariant)
local CloseAffordanceVariant = require(Foundation.Enums.CloseAffordanceVariant)
local Constants = require(Foundation.Constants)
local Flags = require(Foundation.Utility.Flags)
local InternalDrawer = require(Foundation.Components.InternalDrawer)
local InternalDrawerBackdrop = require(Foundation.Enums.InternalDrawerBackdrop)
local InternalDrawerLayout = require(Foundation.Enums.InternalDrawerLayout)
local InternalDrawerShadow = require(Foundation.Enums.InternalDrawerShadow)
local InternalDrawerSide = require(Foundation.Enums.InternalDrawerSide)

require(Foundation.Enums.OnCloseCallbackReason)

local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)
local SheetContext = require(script.Parent.SheetContext)
local Types = require(script.Parent.Types)
local SheetType = require(script.Parent.SheetType)
local useElevation = require(Foundation.Providers.Elevation.useElevation)
local ElevationOwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope
local ElevationLayer = require(Foundation.Enums.ElevationLayer)
local DialogSize = require(Foundation.Enums.DialogSize)
local childrenHasFullBleed = require(script.Parent.childrenHasFullBleed)
local useHardwareInsets = require(script.Parent.useHardwareInsets)
local useScreenSize = require(script.Parent.useScreenSize)
local ActionAffordance = require(Foundation.Components.ActionAffordance)
local Backdrop = require(Foundation.Components.Backdrop)
local CloseAffordance = require(Foundation.Components.CloseAffordance)
local Image = require(Foundation.Components.Image)
local View = require(Foundation.Components.View)
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local u157 = {[DialogSize.Medium] = {TARGET_WIDTH = 0.4, MIN = 360, MAX = 440}}
u157[DialogSize.Large] = {TARGET_WIDTH = 0.5, MIN = 440, MAX = 640}
local u162 = {testId = "--foundation-sheet", size = DialogSize.Medium}
local SHADOW_IMAGE = Constants.SHADOW_IMAGE
local SHADOW_SIZE = Constants.SHADOW_SIZE

return React.memo(
    React.forwardRef(
        if not Flags.FoundationSideSheetInternalDrawer then
            function(a1, a2)
                -- Line: 214
                -- upvalues: withDefaults (val), u162 (val), useOverlay (val), useTokens (val), useElevation (val)
                -- upvalues: ElevationLayer (val), usePreferences (val), useHardwareInsets (val), useScreenSize (val)
                -- upvalues: u157 (val), React (val), useAnimatedBinding (val), childrenHasFullBleed (val), Otter (val)
                -- upvalues: Dash (val), SheetType (val), ReactRoblox (val), View (val), StateLayerAffordance (val)
                -- upvalues: Types (val), SheetContext (val), ElevationOwnerScope (val), Flags (val)
                -- upvalues: ActionAffordance (val), ActionAffordanceAction (val), ActionAffordanceVariant (val)
                -- upvalues: CloseAffordance (val), CloseAffordanceVariant (val), Image (val), SHADOW_IMAGE (val)
                -- upvalues: SHADOW_SIZE (val), Backdrop (val)
                local u5 = withDefaults(a1, u162)
                local v1 = useOverlay()
                local u9 = useTokens()
                local v2 = useElevation(
                    ElevationLayer.Sheet,
                    {stackAboveOwner = false}
                )
                local reducedMotion = usePreferences().reducedMotion
                local v3 = useHardwareInsets(v1)
                local v4 = useScreenSize()
                local right = v3.right
                local u27 = u5.displaySize == Enum.DisplaySize.Small
                local TARGET_WIDTH = u157[u5.size].TARGET_WIDTH
                local v5 = u157[u5.size].MIN * u9.Config.UI.Scale
                local v6 = u157[u5.size].MAX * u9.Config.UI.Scale
                local u56 = math.clamp(v4.X * TARGET_WIDTH, v5, v6)
                local Medium = u9.Padding.Medium
                local u62 = React.useRef(false)
                local v7, u67 = useAnimatedBinding(
                    1,
                    function() -- Line: 236; upvalues: u62 (val), u5 (val)
                        if u62.current then
                            u5.onClose()
                        end
                    end
                )
                local u75 = -(right + (if not u27 then Medium else 0))
                local v8, u79 = useAnimatedBinding(u75)
                local u83, u84 = React.useBinding(false)
                local u88, u89 = React.useBinding(false)
                local u93 = childrenHasFullBleed(u5.children)
                local u97, u98 = React.useBinding(0)
                local u102, u103 = React.useBinding(0)
                local u107 = React.useRef(nil)
                local u111, u112 = React.useState(nil)
                local v9 = {u56, reducedMotion}

                React.useEffect(
                    function()
                        -- Line: 256
                        -- upvalues: reducedMotion (val), u79 (val), Otter (upval), u56 (val), u67 (val), u9 (val)
                        if reducedMotion then
                            u79((Otter.instant(u56)))
                            u67((Otter.instant(0)))

                            return
                        end

                        u79(
                            Otter.ease(
                                u56,
                                {
                                    easingStyle = u9.Ease.StandardOut,
                                    duration = u9.Time.Time_300,
                                }
                            )
                        )

                        u67(
                            Otter.ease(
                                0,
                                {duration = u9.Time.Time_100}
                            )
                        )
                    end,
                    v9
                )

                v9 = {u75, reducedMotion}
                local u132 = React.useCallback(
                    function()
                        -- Line: 272
                        -- upvalues: u62 (val), reducedMotion (val), u79 (val), Otter (upval), u75 (val), u67 (val)
                        -- upvalues: u9 (val)
                        if u62.current then
                            return
                        end

                        if reducedMotion then
                            u62.current = true
                            u79(Otter.instant(u75))
                            u67(Otter.instant(1))

                            return
                        end

                        u79(
                            Otter.ease(
                                u75,
                                {
                                    easingStyle = u9.Ease.StandardIn,
                                    duration = u9.Time.Time_100,
                                }
                            )
                        )

                        u67(
                            Otter.ease(
                                1,
                                {duration = u9.Time.Time_100}
                            )
                        )

                        u62.current = true
                    end,
                    v9
                )

                React.useImperativeHandle(
                    u5.sheetRef,
                    function() -- Line: 293; upvalues: u132 (val)
                        return {close = u132}
                    end,
                    {}
                )

                local new = UDim2.new
                local v10 = if not u27 then -Medium * 2 else 0
                local v11 = new(0, u56 + (if not u27 then 0 else right), 1, v10)
                v9 = v8:map(function(a1) -- Line: 306; upvalues: u27 (val), Medium (val); types: a1: number
                    return UDim2.new(1, if not u27 then -(a1 + Medium) else -a1, 0, if not u27 then Medium else 0)
                end)
                local useMemo = React.useMemo
                v10 = {u5.testId, u132, u111, u107, u93, u27}
                local v12 = useMemo(
                    function()
                        -- Line: 316
                        -- upvalues: Dash (upval), u83 (val), u84 (val), u102 (val), u103 (val), u88 (val), u89 (val)
                        -- upvalues: u93 (val), u97 (val), u98 (val), u132 (val), u27 (val), SheetType (upval), u5 (val)
                        -- upvalues: u107 (val), u111 (val), u112 (val)
                        return {
                            actionsHeight = 0,
                            sheetHeightAvailable = 0,
                            safeAreaPadding = 0,
                            bottomPadding = 0,
                            innerScrollingEnabled = true,
                            setActionsHeight = Dash.noop,
                            hasActionsDivider = u83,
                            setHasActionsDivider = u84,
                            setSheetHeightAvailable = Dash.noop,
                            innerScrollY = u102,
                            setInnerScrollY = u103,
                            hasHeader = u88,
                            setHasHeader = u89,
                            hasFullBleed = u93,
                            fullBleedHeight = u97,
                            setFullBleedHeight = u98,
                            closeSheet = u132,
                            hasRadius = not u27,
                            sheetType = SheetType.Side,
                            testId = u5.testId,
                            closeAffordanceRef = u107,
                            contentStartRef = u111,
                            setContentStartRef = u112,
                        }
                    end,
                    v10
                )
                local v13 = v1

                if v13 then
                    local v14, v15
                    local createPortal = ReactRoblox.createPortal
                    local createElement = React.createElement
                    local v16 = {tag = "size-full", ZIndex = v2.zIndex}
                    v16.testId = ("%*--surface"):format(u5.testId)
                    local v17 = {}
                    local createElement_2 = React.createElement
                    local v18 = {ClipsDescendants = true, ZIndex = 3, Size = v11, Position = v9}
                    v18.padding = if not u27 or not (right > 0) then
                        nil
                    else
                        {right = UDim.new(0, right)}
                    v18.stateLayer = {affordance = StateLayerAffordance.None}
                    v18.onActivated = Dash.noop
                    v18.ref = a2
                    v18.selection = Types.nonSelectable
                    v18.selectionGroup = Types.isolatedSelectionGroup
                    v18.tag = {
                        ["stroke-standard stroke-default bg-surface-100"] = true,
                        ["radius-large"] = not u27,
                    }
                    v18.testId = u5.testId
                    local v19 = {
                        Content = React.createElement(
                            View,
                            {tag = "col items-center size-full-full clip"},
                            React.createElement(
                                SheetContext.Provider,
                                {value = v12},
                                React.createElement(
                                    ElevationOwnerScope,
                                    {owner = v2},
                                    u5.children
                                )
                            )
                        ),
                    }

                    if not Flags.FoundationDeprecateCloseAffordance then
                        local createElement_7 = React.createElement
                        v15 = {onActivated = u132, ref = u107, NextSelectionDown = u111}
                        local OverMedia_2 = if not u93 then
                            CloseAffordanceVariant.Utility
                        else
                            CloseAffordanceVariant.OverMedia
                        v15.variant = OverMedia_2
                        v15.Position = UDim2.new(1, -u9.Margin.Small, 0, u9.Margin.Small)
                        v15.AnchorPoint = Vector2.new(1, 0)
                        v15.Visible = u88:map(function(a1) -- Line: 418; types: a1: boolean
                            return not a1
                        end)
                        v15.testId = ("%*--close-affordance"):format(u5.testId)
                        v14 = createElement_7(CloseAffordance, v15)
                    else
                        local createElement_6 = React.createElement
                        v15 = {
                            onActivated = u132,
                            action = ActionAffordanceAction.Dismiss,
                            ref = u107,
                            NextSelectionDown = u111,
                        }
                        local OverMedia = if not u93 then
                            ActionAffordanceVariant.Utility
                        else
                            ActionAffordanceVariant.OverMedia
                        v15.variant = OverMedia
                        v15.Position = UDim2.new(1, -u9.Margin.Small, 0, u9.Margin.Small)
                        v15.AnchorPoint = Vector2.new(1, 0)
                        v15.Visible = u88:map(function(a1) -- Line: 404; types: a1: boolean
                            return not a1
                        end)
                        v15.testId = ("%*--close-affordance"):format(u5.testId)
                        v14 = createElement_6(ActionAffordance, v15)
                    end

                    v19.CloseAffordance = v14
                    v17.Sheet = createElement_2(View, v18, v19)
                    v17.Shadow = React.createElement(
                        Image,
                        {
                            ZIndex = 2,
                            Image = SHADOW_IMAGE,
                            Size = v11 + UDim2.fromOffset(SHADOW_SIZE * 2, SHADOW_SIZE * 2),
                            Position = v9:map(function(a1) -- Line: 427; upvalues: SHADOW_SIZE (upval); types: a1: userdata
                                return a1 + UDim2.fromOffset(-SHADOW_SIZE, -SHADOW_SIZE)
                            end),
                            slice = {
                                scale = 2,
                                center = Rect.new(SHADOW_SIZE, SHADOW_SIZE, SHADOW_SIZE + 1, SHADOW_SIZE + 1),
                            },
                            imageStyle = u9.Color.Extended.Black.Black_10,
                        }
                    )
                    local v20 = if not Flags.FoundationSideSheetInternalBackdrop then
                        React.createElement(
                            View,
                            {
                                ZIndex = 1,
                                Size = UDim2.fromScale(2, 2),
                                Position = UDim2.fromScale(-0.5, -0.5),
                                stateLayer = {affordance = StateLayerAffordance.None},
                                backgroundStyle = v7:map(function(a1) -- Line: 451; upvalues: u9 (val); types: a1: number
                                    return {
                                        Color3 = u9.Color.Common.Backdrop.Color3,
                                        Transparency = math.lerp(u9.Color.Common.Backdrop.Transparency, 1, a1),
                                    }
                                end),
                                onActivated = u132,
                                testId = ("%*--backdrop"):format(u5.testId),
                            }
                        )
                    else
                        React.createElement(
                            Backdrop,
                            {
                                ZIndex = 1,
                                transparency = v7,
                                onActivated = u132,
                                testId = ("%*--backdrop"):format(u5.testId),
                            }
                        )
                    v17.Backdrop = v20
                    v13 = createPortal(createElement(View, v16, v17), v1)
                end

                return v13
            end
        else
            function(a1, a2)
                -- Line: 76
                -- upvalues: withDefaults (val), u162 (val), useTokens (val), useElevation (val), ElevationLayer (val)
                -- upvalues: useScreenSize (val), useOverlay (val), useHardwareInsets (val), u157 (val), React (val)
                -- upvalues: childrenHasFullBleed (val), Dash (val), SheetType (val), InternalDrawer (val)
                -- upvalues: InternalDrawerSide (val), InternalDrawerBackdrop (val), InternalDrawerLayout (val)
                -- upvalues: InternalDrawerShadow (val), View (val), SheetContext (val), Flags (val)
                -- upvalues: ActionAffordance (val), ActionAffordanceAction (val), ActionAffordanceVariant (val)
                -- upvalues: CloseAffordance (val), CloseAffordanceVariant (val)
                local v1, v2
                local u5 = withDefaults(a1, u162)
                local v3 = useTokens()
                local v4 = useElevation(
                    ElevationLayer.Sheet,
                    {stackAboveOwner = false}
                )
                local v5 = useScreenSize()
                local v6 = useHardwareInsets((useOverlay()))
                local u23 = u5.displaySize == Enum.DisplaySize.Small
                local right = if not u23 then 0 else v6.right
                local v7 = u157[u5.size]
                local v8 = math.clamp(v5.X * v7.TARGET_WIDTH, v7.MIN * v3.Config.UI.Scale, v7.MAX * v3.Config.UI.Scale)
                local v9, u56 = React.useState(true)
                local u61 = React.useCallback(
                    function() -- Line: 94; upvalues: u56 (val)
                        u56(false)
                    end,
                    {}
                )
                local v10 = {u61}
                local v11 = React.useCallback(
                    function(a1) -- Line: 97; upvalues: u61 (val)
                        u61()
                    end,
                    v10
                )
                local v12 = {u61}

                React.useImperativeHandle(
                    u5.sheetRef,
                    function() -- Line: 101; upvalues: u61 (val)
                        return {close = u61}
                    end,
                    v12
                )

                local u78, u79 = React.useBinding(false)
                local u83, u84 = React.useBinding(false)
                local u87 = childrenHasFullBleed(u5.children)
                local u91, u92 = React.useBinding(0)
                local u96, u97 = React.useBinding(0)
                local u101 = React.useRef(nil)
                local u105, u106 = React.useState(nil)
                local useMemo = React.useMemo
                local v13 = {u5.testId, u61, u105, u101, u87, u23}
                local v14 = useMemo(
                    function()
                        -- Line: 117
                        -- upvalues: Dash (upval), u78 (val), u79 (val), u96 (val), u97 (val), u83 (val), u84 (val)
                        -- upvalues: u87 (val), u91 (val), u92 (val), u61 (val), u23 (val), SheetType (upval), u5 (val)
                        -- upvalues: u101 (val), u105 (val), u106 (val)
                        return {
                            actionsHeight = 0,
                            sheetHeightAvailable = 0,
                            safeAreaPadding = 0,
                            bottomPadding = 0,
                            innerScrollingEnabled = true,
                            setActionsHeight = Dash.noop,
                            hasActionsDivider = u78,
                            setHasActionsDivider = u79,
                            setSheetHeightAvailable = Dash.noop,
                            innerScrollY = u96,
                            setInnerScrollY = u97,
                            hasHeader = u83,
                            setHasHeader = u84,
                            hasFullBleed = u87,
                            fullBleedHeight = u91,
                            setFullBleedHeight = u92,
                            closeSheet = u61,
                            hasRadius = not u23,
                            sheetType = SheetType.Side,
                            testId = u5.testId,
                            closeAffordanceRef = u101,
                            contentStartRef = u105,
                            setContentStartRef = u106,
                        }
                    end,
                    v13
                )
                local createElement = React.createElement
                local v15 = {
                    backgroundColor = "bg-surface-100",
                    scrolls = false,
                    elevation = v4,
                    isOpen = v9,
                    onRequestClose = v11,
                    onCloseComplete = u5.onClose,
                    side = InternalDrawerSide.End,
                    backdrop = InternalDrawerBackdrop.Dismissible,
                    width = v8,
                    outerBleed = right,
                }
                local FullBleed = if not u23 then
                    InternalDrawerLayout.Inset
                else
                    InternalDrawerLayout.FullBleed
                v15.layout = FullBleed
                v15.shadow = InternalDrawerShadow.Overlay300
                v15.testId = u5.testId
                v15.ref = a2
                local v16 = {}
                local createElement_2 = React.createElement
                local v17 = {
                    Body = React.createElement(
                        View,
                        {tag = "col items-center size-full-full clip"},
                        React.createElement(
                            SheetContext.Provider,
                            {value = v14},
                            u5.children
                        )
                    ),
                }

                if not Flags.FoundationDeprecateCloseAffordance then
                    local createElement_6 = React.createElement
                    v2 = {onActivated = u61, ref = u101, NextSelectionDown = u105}
                    local OverMedia_2 = if not u87 then
                        CloseAffordanceVariant.Utility
                    else
                        CloseAffordanceVariant.OverMedia
                    v2.variant = OverMedia_2
                    v2.Position = UDim2.new(1, -v3.Margin.Small, 0, v3.Margin.Small)
                    v2.AnchorPoint = Vector2.new(1, 0)
                    v2.Visible = u83:map(function(a1) -- Line: 205; types: a1: boolean
                        return not a1
                    end)
                    v2.testId = ("%*--close-affordance"):format(u5.testId)
                    v1 = createElement_6(CloseAffordance, v2)
                else
                    local createElement_5 = React.createElement
                    v2 = {
                        onActivated = u61,
                        action = ActionAffordanceAction.Dismiss,
                        ref = u101,
                        NextSelectionDown = u105,
                    }
                    local OverMedia = if not u87 then
                        ActionAffordanceVariant.Utility
                    else
                        ActionAffordanceVariant.OverMedia
                    v2.variant = OverMedia
                    v2.Position = UDim2.new(1, -v3.Margin.Small, 0, v3.Margin.Small)
                    v2.AnchorPoint = Vector2.new(1, 0)
                    v2.Visible = u83:map(function(a1) -- Line: 193; types: a1: boolean
                        return not a1
                    end)
                    v2.testId = ("%*--close-affordance"):format(u5.testId)
                    v1 = createElement_5(ActionAffordance, v2)
                end

                v17.CloseAffordance = v1
                v16.Content = createElement_2(
                    View,
                    {tag = "size-full"},
                    v17
                )

                return createElement(InternalDrawer, v15, v16)
            end
    )
)
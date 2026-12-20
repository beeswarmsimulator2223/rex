-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.Sheet.SideSheet
-- Decompile time: 24.76 ms

local Foundation = game:GetService("CorePackages").Packages._Index.Foundation.Foundation
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local Otter = require(Parent.Otter)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local ReactRoblox = require(Parent.ReactRoblox)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local CloseAffordanceVariant = require(Foundation.Enums.CloseAffordanceVariant)
local Constants = require(Foundation.Constants)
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
local CloseAffordance = require(Foundation.Components.CloseAffordance)
local Image = require(Foundation.Components.Image)
local View = require(Foundation.Components.View)
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local u117 = {[DialogSize.Medium] = {TARGET_WIDTH = 0.4, MIN = 360, MAX = 440}}
u117[DialogSize.Large] = {TARGET_WIDTH = 0.5, MIN = 440, MAX = 640}
local u122 = {testId = "--foundation-sheet", size = DialogSize.Medium}
local SHADOW_IMAGE = Constants.SHADOW_IMAGE
local SHADOW_SIZE = Constants.SHADOW_SIZE

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 64
        -- upvalues: withDefaults (val), u122 (val), useOverlay (val), useTokens (val), useElevation (val)
        -- upvalues: ElevationLayer (val), usePreferences (val), useHardwareInsets (val), useScreenSize (val)
        -- upvalues: u117 (val), React (val), useAnimatedBinding (val), childrenHasFullBleed (val), Otter (val)
        -- upvalues: Dash (val), SheetType (val), ReactRoblox (val), View (val), StateLayerAffordance (val), Types (val)
        -- upvalues: SheetContext (val), ElevationOwnerScope (val), CloseAffordance (val), CloseAffordanceVariant (val)
        -- upvalues: Image (val), SHADOW_IMAGE (val), SHADOW_SIZE (val)
        local u5 = withDefaults(a1, u122)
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
        local Scale = u9.Config.UI.Scale
        local TARGET_WIDTH = u117[u5.size].TARGET_WIDTH
        local v5 = u117[u5.size].MIN * Scale
        local v6 = u117[u5.size].MAX * Scale
        local u53 = math.clamp(v4.X * TARGET_WIDTH, v5, v6)
        local Medium = u9.Padding.Medium
        local u59 = React.useRef(false)
        local v7, u64 = useAnimatedBinding(
            1,
            function() -- Line: 87; upvalues: u59 (val), u5 (val)
                if u59.current then
                    u5.onClose()
                end
            end
        )
        local u72 = -(right + (if not u27 then Medium else 0))
        local v8, u76 = useAnimatedBinding(u72)
        local u80, u81 = React.useBinding(false)
        local u85, u86 = React.useBinding(false)
        local u90 = childrenHasFullBleed(u5.children)
        local u94, u95 = React.useBinding(0)
        local u99, u100 = React.useBinding(0)
        local u104 = React.useRef(nil)
        local u108, u109 = React.useState(nil)
        local v9 = {u53, reducedMotion}

        React.useEffect(
            function()
                -- Line: 107
                -- upvalues: reducedMotion (val), u76 (val), Otter (upval), u53 (val), u64 (val), u9 (val)
                if reducedMotion then
                    u76((Otter.instant(u53)))
                    u64((Otter.instant(0)))

                    return
                end

                u76(
                    Otter.ease(
                        u53,
                        {
                            easingStyle = u9.Ease.StandardOut,
                            duration = u9.Time.Time_300,
                        }
                    )
                )

                u64(
                    Otter.ease(
                        0,
                        {duration = u9.Time.Time_100}
                    )
                )
            end,
            v9
        )

        v9 = {u72, reducedMotion}
        local u129 = React.useCallback(
            function()
                -- Line: 123
                -- upvalues: u59 (val), reducedMotion (val), u76 (val), Otter (upval), u72 (val), u64 (val), u9 (val)
                if u59.current then
                    return
                end

                if reducedMotion then
                    u59.current = true
                    u76(Otter.instant(u72))
                    u64(Otter.instant(1))

                    return
                end

                u76(
                    Otter.ease(
                        u72,
                        {
                            easingStyle = u9.Ease.StandardIn,
                            duration = u9.Time.Time_100,
                        }
                    )
                )

                u64(
                    Otter.ease(
                        1,
                        {duration = u9.Time.Time_100}
                    )
                )

                u59.current = true
            end,
            v9
        )

        React.useImperativeHandle(
            u5.sheetRef,
            function() -- Line: 143; upvalues: u129 (val)
                return {close = u129}
            end,
            {}
        )

        local new = UDim2.new
        local v10 = if not u27 then -Medium * 2 else 0
        local v11 = new(0, u53 + (if not u27 then 0 else right), 1, v10)
        v9 = v8:map(function(a1) -- Line: 156; upvalues: u27 (val), Medium (val); types: a1: number
            return UDim2.new(1, if not u27 then -(a1 + Medium) else -a1, 0, if not u27 then Medium else 0)
        end)
        local useMemo = React.useMemo
        v10 = {u5.testId, u129, u108, u104, u90, u27}
        local v12 = useMemo(
            function()
                -- Line: 166
                -- upvalues: Dash (upval), u80 (val), u81 (val), u99 (val), u100 (val), u85 (val), u86 (val), u90 (val)
                -- upvalues: u94 (val), u95 (val), u129 (val), u27 (val), SheetType (upval), u5 (val), u104 (val)
                -- upvalues: u108 (val), u109 (val)
                return {
                    actionsHeight = 0,
                    sheetHeightAvailable = 0,
                    safeAreaPadding = 0,
                    bottomPadding = 0,
                    innerScrollingEnabled = true,
                    setActionsHeight = Dash.noop,
                    hasActionsDivider = u80,
                    setHasActionsDivider = u81,
                    setSheetHeightAvailable = Dash.noop,
                    innerScrollY = u99,
                    setInnerScrollY = u100,
                    hasHeader = u85,
                    setHasHeader = u86,
                    hasFullBleed = u90,
                    fullBleedHeight = u94,
                    setFullBleedHeight = u95,
                    closeSheet = u129,
                    hasRadius = not u27,
                    sheetType = SheetType.Side,
                    testId = u5.testId,
                    closeAffordanceRef = u104,
                    contentStartRef = u108,
                    setContentStartRef = u109,
                }
            end,
            v10
        )
        local v13 = v1

        if v13 then
            local createPortal = ReactRoblox.createPortal
            local createElement = React.createElement
            local v14 = {tag = "size-full", ZIndex = v2.zIndex}
            v14.testId = ("%*--surface"):format(u5.testId)
            local v15 = {}
            local createElement_2 = React.createElement
            local v16 = {ClipsDescendants = true, ZIndex = 3, Size = v11, Position = v9}
            v16.padding = if not u27 or not (right > 0) then nil else {right = UDim.new(0, right)}
            v16.stateLayer = {affordance = StateLayerAffordance.None}
            v16.onActivated = Dash.noop
            v16.ref = a2
            v16.selection = Types.nonSelectable
            v16.selectionGroup = Types.isolatedSelectionGroup
            v16.tag = {["stroke-standard stroke-default bg-surface-100"] = true, ["radius-large"] = not u27}
            v16.testId = u5.testId
            local v17 = {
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
            local createElement_6 = React.createElement
            local v18 = {onActivated = u129, ref = u104, NextSelectionDown = u108}
            local OverMedia = if not u90 then
                CloseAffordanceVariant.Utility
            else
                CloseAffordanceVariant.OverMedia
            v18.variant = OverMedia
            v18.Position = UDim2.new(1, -u9.Margin.Small, 0, u9.Margin.Small)
            v18.AnchorPoint = Vector2.new(1, 0)
            v18.Visible = u85:map(function(a1) -- Line: 252; types: a1: boolean
                return not a1
            end)
            v18.testId = ("%*--close-affordance"):format(u5.testId)
            v17.CloseAffordance = createElement_6(CloseAffordance, v18)
            v15.Sheet = createElement_2(View, v16, v17)
            v15.Shadow = React.createElement(
                Image,
                {
                    ZIndex = 2,
                    Image = SHADOW_IMAGE,
                    Size = v11 + UDim2.fromOffset(SHADOW_SIZE * 2, SHADOW_SIZE * 2),
                    Position = v9:map(function(a1) -- Line: 261; upvalues: SHADOW_SIZE (upval); types: a1: userdata
                        return a1 + UDim2.fromOffset(-SHADOW_SIZE, -SHADOW_SIZE)
                    end),
                    slice = {
                        scale = 2,
                        center = Rect.new(SHADOW_SIZE, SHADOW_SIZE, SHADOW_SIZE + 1, SHADOW_SIZE + 1),
                    },
                    imageStyle = u9.Color.Extended.Black.Black_10,
                }
            )
            v15.Backdrop = React.createElement(
                View,
                {
                    ZIndex = 1,
                    Size = UDim2.fromScale(2, 2),
                    Position = UDim2.fromScale(-0.5, -0.5),
                    stateLayer = {affordance = StateLayerAffordance.None},
                    backgroundStyle = v7:map(function(a1) -- Line: 278; upvalues: u9 (val); types: a1: number
                        return {
                            Color3 = u9.Color.Common.Backdrop.Color3,
                            Transparency = math.lerp(u9.Color.Common.Backdrop.Transparency, 1, a1),
                        }
                    end),
                    onActivated = u129,
                    testId = ("%*--backdrop"):format(u5.testId),
                }
            )
            v13 = createPortal(createElement(View, v14, v15), v1)
        end

        return v13
    end)
)
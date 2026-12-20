-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Sheet.CenterSheet
-- Decompile time: 19.41 ms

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
local Flags = require(Foundation.Utility.Flags)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)
local DIALOG_SIZES = require(Foundation.Components.Dialog.useDialogVariants).DIALOG_SIZES
local Constants = require(Foundation.Constants)
local DialogSize = require(Foundation.Enums.DialogSize)
local ElevationLayer = require(Foundation.Enums.ElevationLayer)
local useElevation = require(Foundation.Providers.Elevation.useElevation)
local ElevationOwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local SheetContext = require(script.Parent.SheetContext)
local Types = require(script.Parent.Types)
local SheetType = require(script.Parent.SheetType)
local childrenHasFullBleed = require(script.Parent.childrenHasFullBleed)
local ActionAffordance = require(Foundation.Components.ActionAffordance)
local Backdrop = require(Foundation.Components.Backdrop)
local CloseAffordance = require(Foundation.Components.CloseAffordance)
local Image = require(Foundation.Components.Image)
local View = require(Foundation.Components.View)
local u133 = {testId = "--foundation-sheet", size = DialogSize.Medium}
local SHADOW_IMAGE = Constants.SHADOW_IMAGE
local SHADOW_SIZE = Constants.SHADOW_SIZE

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 55
        -- upvalues: withDefaults (val), u133 (val), useOverlay (val), useTokens (val), useElevation (val)
        -- upvalues: ElevationLayer (val), usePreferences (val), useScaledValue (val), DIALOG_SIZES (val), React (val)
        -- upvalues: useAnimatedBinding (val), Flags (val), childrenHasFullBleed (val), Otter (val), Dash (val)
        -- upvalues: SheetType (val), View (val), StateLayerAffordance (val), Types (val), SheetContext (val)
        -- upvalues: ElevationOwnerScope (val), ActionAffordance (val), ActionAffordanceAction (val)
        -- upvalues: ActionAffordanceVariant (val), CloseAffordance (val), CloseAffordanceVariant (val), Image (val)
        -- upvalues: SHADOW_IMAGE (val), SHADOW_SIZE (val), ReactRoblox (val), Backdrop (val)
        local v1
        local u5 = withDefaults(a1, u133)
        local v2 = useOverlay()
        local u9 = useTokens()
        local v3 = useElevation(
            ElevationLayer.Sheet,
            {stackAboveOwner = false}
        )
        local reducedMotion = usePreferences().reducedMotion
        local v4 = useScaledValue(DIALOG_SIZES[u5.size])
        local u25 = useScaledValue(600)
        local Size_800 = u9.Size.Size_800
        local v5, u32 = React.useBinding(u25)
        local u37 = if not v5 then
            nil
        else
            v5:map(function(a1) -- Line: 72; upvalues: u5 (val); types: a1: number
                if u5.centerSheetHeight then
                    if 0 < u5.centerSheetHeight and u5.centerSheetHeight <= 1 then
                        return a1 * u5.centerSheetHeight
                    end

                    if 1 < u5.centerSheetHeight then
                        return (math.min(u5.centerSheetHeight, a1))
                    end
                end

                return nil
            end)
        local v6, u42 = React.useState(true)
        local u46 = React.useRef(false)
        local v7, u52 = useAnimatedBinding(
            1,
            function() -- Line: 87; upvalues: u46 (val), u5 (val)
                if u46.current then
                    u5.onClose()
                end
            end
        )
        local v8, u58 = useAnimatedBinding(
            Size_800,
            function() -- Line: 93; upvalues: Flags (upval), u46 (val), u42 (val)
                if Flags.FoundationCenterSheetOverlayShadow and u46.current then
                    return
                end

                u42(false)
            end
        )
        local u62, u63 = React.useBinding(false)
        local u67, u68 = React.useBinding(false)
        local u71 = childrenHasFullBleed(u5.children)
        local u75, u76 = React.useBinding(0)
        local u80, u81 = React.useBinding(0)
        local v9, u86 = React.useBinding(0)
        local u90 = React.useRef(nil)
        local u94, u95 = React.useState(nil)
        local u100 = React.useMemo(
            function() -- Line: 114
                local Frame = Instance.new("Frame")
                Frame.BackgroundTransparency = 1
                Frame.BorderSizePixel = 0
                Frame.AutomaticSize = Enum.AutomaticSize.XY

                return Frame
            end,
            {}
        )

        React.useEffect(
            function() -- Line: 121; upvalues: u100 (val)
                return function() -- Line: 122; upvalues: u100 (upval)
                    u100:Destroy()
                end
            end,
            {}
        )

        local v10 = React.useCallback(
            function(a1) -- Line: 128; upvalues: u100 (val); types: a1: userdata?
                if a1 then
                    u100.Parent = a1
                    return
                end

                u100.Parent = nil
            end,
            {}
        )
        React.useEffect(
            function() -- Line: 139; upvalues: reducedMotion (val), u58 (val), Otter (upval), u52 (val), u9 (val)
                if reducedMotion then
                    u58((Otter.instant(0)))
                    u52((Otter.instant(0)))

                    return
                end

                u58(
                    Otter.ease(
                        0,
                        {
                            easingStyle = u9.Ease.StandardOut,
                            duration = u9.Time.Time_300,
                        }
                    )
                )

                u52(
                    Otter.ease(
                        0,
                        {duration = u9.Time.Time_100}
                    )
                )
            end,
            {}
        )

        local v11 = {Size_800, reducedMotion}
        local u124 = React.useCallback(
            function()
                -- Line: 155
                -- upvalues: u46 (val), reducedMotion (val), u58 (val), Otter (upval), Size_800 (val), u52 (val)
                -- upvalues: u9 (val), u42 (val)
                if u46.current then
                    return
                end

                if reducedMotion then
                    u46.current = true
                    u58(Otter.instant(Size_800))
                    u52(Otter.instant(1))

                    return
                end

                u58(
                    Otter.ease(
                        Size_800,
                        {
                            easingStyle = u9.Ease.StandardIn,
                            duration = u9.Time.Time_100,
                        }
                    )
                )

                u52(
                    Otter.ease(
                        1,
                        {duration = u9.Time.Time_100}
                    )
                )

                u42(true)

                u46.current = true
            end,
            v11
        )

        React.useImperativeHandle(
            u5.sheetRef,
            function() -- Line: 177; upvalues: u124 (val)
                return {close = u124}
            end,
            {}
        )

        local useMemo = React.useMemo
        local v12 = {u5.testId, u124, u94, u90, u37, u71}
        local v13 = useMemo(
            function()
                -- Line: 184
                -- upvalues: Dash (upval), u62 (val), u63 (val), u37 (val), u80 (val), u81 (val), u67 (val), u68 (val)
                -- upvalues: u71 (val), u75 (val), u76 (val), u124 (val), SheetType (upval), u5 (val), u90 (val)
                -- upvalues: u94 (val), u95 (val)
                return {
                    actionsHeight = 0,
                    sheetHeightAvailable = 0,
                    safeAreaPadding = 0,
                    bottomPadding = 0,
                    innerScrollingEnabled = true,
                    hasRadius = true,
                    setActionsHeight = Dash.noop,
                    hasActionsDivider = u62,
                    setHasActionsDivider = u63,
                    sheetContentHeight = u37,
                    setSheetContentHeight = Dash.noop,
                    setSheetHeightAvailable = Dash.noop,
                    innerScrollY = u80,
                    setInnerScrollY = u81,
                    hasHeader = u67,
                    setHasHeader = u68,
                    hasFullBleed = u71,
                    fullBleedHeight = u75,
                    setFullBleedHeight = u76,
                    closeSheet = u124,
                    sheetType = SheetType.Center,
                    testId = u5.testId,
                    closeAffordanceRef = u90,
                    contentStartRef = u94,
                    setContentStartRef = u95,
                }
            end,
            v12
        )
        local createElement = React.createElement
        local v14 = {
            ClipsDescendants = true,
            ZIndex = 2,
            Size = if not u5.centerSheetHeight then
                nil
            else
                if not u37 then
                    nil
                else
                    u37:map(function(a1) -- Line: 219; types: a1: number?
                        if a1 then
                            return (UDim2.new(1, 0, 0, a1))
                        end

                        return nil
                    end),
        }
        v14.sizeConstraint = if not u5.centerSheetHeight or not v5 then
            nil
        else
            {
                MaxSize = v5:map(function(a1) -- Line: 225; types: a1: number
                    return Vector2.new((1 / 0), a1)
                end),
            }
        v14.stateLayer = {affordance = StateLayerAffordance.None}
        v14.onActivated = Dash.noop

        function v14.onAbsoluteSizeChanged(a1) -- Line: 236; upvalues: u86 (val); types: a1: userdata
            u86(a1.AbsoluteSize.Y)
        end

        v14.ref = a2
        v14.selection = Types.nonSelectable
        v14.selectionGroup = Types.isolatedSelectionGroup
        v14.tag = {
            ["bg-surface-100 stroke-default stroke-standard radius-large"] = true,
            ["size-full-0 auto-y"] = u5.centerSheetHeight == nil,
        }
        v14.testId = u5.testId
        local v15 = {}
        local createElement_2 = React.createElement
        local v16 = View
        local v17 = {
            tag = "col items-center size-full-0 auto-y clip",
            Size = if not u5.centerSheetHeight then
                nil
            else
                if not u37 then
                    nil
                else
                    u37:map(function(a1) -- Line: 253; types: a1: number?
                        if a1 then
                            return (UDim2.new(1, 0, 0, a1))
                        end

                        return nil
                    end),
        }
        local v18 = {value = v13}
        v15.Content = createElement_2(
            v16,
            v17,
            React.createElement(
                SheetContext.Provider,
                v18,
                React.createElement(
                    ElevationOwnerScope,
                    {owner = v3},
                    u5.children
                )
            )
        )

        if not Flags.FoundationDeprecateCloseAffordance then
            local createElement_6 = React.createElement
            v17 = {onActivated = u124, ref = u90, NextSelectionDown = u94}
            local OverMedia_2 = if not u71 then
                CloseAffordanceVariant.Utility
            else
                CloseAffordanceVariant.OverMedia
            v17.variant = OverMedia_2
            v17.Position = UDim2.new(1, -u9.Margin.Small, 0, u9.Margin.Small)
            v17.AnchorPoint = Vector2.new(1, 0)
            v17.Visible = u67:map(function(a1) -- Line: 284; types: a1: boolean
                return not a1
            end)
            v17.testId = ("%*--close-affordance"):format(u5.testId)
            v1 = createElement_6(CloseAffordance, v17)
        else
            local createElement_5 = React.createElement
            v17 = {
                onActivated = u124,
                action = ActionAffordanceAction.Dismiss,
                ref = u90,
                NextSelectionDown = u94,
            }
            local OverMedia = if not u71 then
                ActionAffordanceVariant.Utility
            else
                ActionAffordanceVariant.OverMedia
            v17.variant = OverMedia
            v17.Position = UDim2.new(1, -u9.Margin.Small, 0, u9.Margin.Small)
            v17.AnchorPoint = Vector2.new(1, 0)
            v17.Visible = u67:map(function(a1) -- Line: 272; types: a1: boolean
                return not a1
            end)
            v17.testId = ("%*--close-affordance"):format(u5.testId)
            v1 = createElement_5(ActionAffordance, v17)
        end

        v15.CloseAffordance = v1
        v11 = createElement(View, v14, v15)
        v12 = if not Flags.FoundationCenterSheetOverlayShadow then
            React.createElement(
                Image,
                {
                    ZIndex = 1,
                    tag = "anchor-center-left",
                    Image = SHADOW_IMAGE,
                    Size = v9:map(function(a1) -- Line: 303; upvalues: SHADOW_SIZE (upval); types: a1: number
                        return UDim2.new(1, SHADOW_SIZE * 2, 0, a1 + SHADOW_SIZE * 2)
                    end),
                    Position = UDim2.new(0, -SHADOW_SIZE, 0.5, 0),
                    slice = {
                        scale = 2,
                        center = Rect.new(SHADOW_SIZE, SHADOW_SIZE, SHADOW_SIZE + 1, SHADOW_SIZE + 1),
                    },
                    imageStyle = u9.Color.Extended.Black.Black_10,
                }
            )
        else
            React.createElement(
                View,
                {
                    tag = "shadow-overlay-300 radius-large",
                    ZIndex = 1,
                    Size = v9:map(function(a1) -- Line: 295; types: a1: number
                        return UDim2.new(1, 0, 0, a1)
                    end),
                    testId = ("%*--shadow"):format(u5.testId),
                }
            )
        v14 = v2

        if v14 then
            local createElement_9 = React.createElement
            local Fragment = React.Fragment
            v16 = {}
            local createPortal = ReactRoblox.createPortal
            local createElement_10 = React.createElement
            v18 = {tag = "size-full", ZIndex = v3.zIndex}
            v18.testId = ("%*--surface"):format(u5.testId)
            local v19 = {
                ShadowHost = if not Flags.FoundationCenterSheetOverlayShadow then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            ZIndex = 2,
                            tag = "anchor-center-center size-full",
                            sizeConstraint = {
                                MaxSize = Vector2.new(v4 + math.max(0, u9.Size.Size_1400 - u9.Padding.Medium) * 2, u25 + math.max(0, u9.Size.Size_1400 - u9.Padding.Medium) + math.max(0, u9.Size.Size_1400 + u9.Size.Size_1200 - u9.Padding.Medium)),
                            },
                            Position = v8:map(function(a1) -- Line: 338; types: a1: number
                                return UDim2.new(0.5, 0, 0.5, a1)
                            end),
                            testId = ("%*--shadow-host"):format(u5.testId),
                            GroupTransparency = if not v6 then
                                nil
                            else
                                v8:map(function(a1) -- Line: 345; upvalues: Size_800 (val); types: a1: number
                                    return a1 / Size_800
                                end),
                            Visible = v8:map(function(a1) -- Line: 352; upvalues: u46 (val), Size_800 (val); types: a1: number
                                local current = u46.current and Size_800 <= a1
                                return not current
                            end),
                        },
                        {
                            SheetContainer = React.createElement(
                                View,
                                {
                                    ZIndex = 2,
                                    tag = "col align-y-center anchor-center-center size-full padding-medium",
                                    ref = v10,
                                    sizeConstraint = {MaxSize = Vector2.new(v4, u25)},
                                    Position = UDim2.fromScale(0.5, 0.5),
                                    testId = ("%*--center-sheet-container"):format(u5.testId),
                                    onAbsoluteSizeChanged = function(a1)
                                        -- Line: 365
                                        -- upvalues: u9 (val), u32 (val), u25 (val)
                                        -- types: a1: userdata
                                        u32((math.min(a1.AbsoluteSize.Y - u9.Margin.Medium * 2, u25)))
                                    end,
                                },
                                nil
                            ),
                        }
                    ),
            }
            v19.SheetContainer = if not Flags.FoundationCenterSheetOverlayShadow then
                React.createElement(
                    View,
                    {
                        ZIndex = 2,
                        tag = "col align-y-center anchor-center-center size-full padding-medium",
                        ref = v10,
                        sizeConstraint = {MaxSize = Vector2.new(v4, u25)},
                        Position = v8:map(function(a1) -- Line: 380; types: a1: number
                            return UDim2.new(0.5, 0, 0.5, a1)
                        end),
                        testId = ("%*--center-sheet-container"):format(u5.testId),
                        GroupTransparency = if not v6 then
                            nil
                        else
                            v8:map(function(a1) -- Line: 386; upvalues: Size_800 (val); types: a1: number
                                return a1 / Size_800
                            end),
                        onAbsoluteSizeChanged = function(a1) -- Line: 390; upvalues: u9 (val), u32 (val), u25 (val); types: a1: userdata
                            u32((math.min(a1.AbsoluteSize.Y - u9.Margin.Medium * 2, u25)))
                        end,
                    },
                    nil
                )
            else
                nil
            local v20 = if not Flags.FoundationCenterSheetInternalBackdrop then
                React.createElement(
                    View,
                    {
                        ZIndex = 1,
                        Size = UDim2.fromScale(2, 2),
                        Position = UDim2.fromScale(-0.5, -0.5),
                        stateLayer = {affordance = StateLayerAffordance.None},
                        backgroundStyle = v7:map(function(a1) -- Line: 409; upvalues: u9 (val); types: a1: number
                            return {
                                Color3 = u9.Color.Common.Backdrop.Color3,
                                Transparency = math.lerp(u9.Color.Common.Backdrop.Transparency, 1, a1),
                            }
                        end),
                        onActivated = u124,
                        testId = ("%*--backdrop"):format(u5.testId),
                    }
                )
            else
                React.createElement(
                    Backdrop,
                    {
                        ZIndex = 1,
                        transparency = v7,
                        onActivated = u124,
                        testId = ("%*--backdrop"):format(u5.testId),
                    }
                )
            v19.Backdrop = v20
            v16.OverlayPortal = createPortal(createElement_10(View, v18, v19), v2)
            v16.SheetContent = ReactRoblox.createPortal(
                {Sheet = v11, Shadow = v12},
                u100
            )
            v14 = createElement_9(Fragment, nil, v16)
        end

        return v14
    end)
)
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.Sheet.CenterSheet
-- Decompile time: 19.00 ms

local Foundation = game:GetService("CorePackages").Packages._Index.Foundation.Foundation
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local Otter = require(Parent.Otter)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local ReactRoblox = require(Parent.ReactRoblox)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local CloseAffordanceVariant = require(Foundation.Enums.CloseAffordanceVariant)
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
local CloseAffordance = require(Foundation.Components.CloseAffordance)
local Image = require(Foundation.Components.Image)
local View = require(Foundation.Components.View)
local u117 = {testId = "--foundation-sheet", size = DialogSize.Medium}
local SHADOW_IMAGE = Constants.SHADOW_IMAGE
local SHADOW_SIZE = Constants.SHADOW_SIZE

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 50
        -- upvalues: withDefaults (val), u117 (val), useOverlay (val), useTokens (val), useElevation (val)
        -- upvalues: ElevationLayer (val), usePreferences (val), useScaledValue (val), DIALOG_SIZES (val), React (val)
        -- upvalues: useAnimatedBinding (val), childrenHasFullBleed (val), Otter (val), Dash (val), SheetType (val)
        -- upvalues: View (val), StateLayerAffordance (val), Types (val), SheetContext (val), ElevationOwnerScope (val)
        -- upvalues: CloseAffordance (val), CloseAffordanceVariant (val), Image (val), SHADOW_IMAGE (val)
        -- upvalues: SHADOW_SIZE (val), ReactRoblox (val)
        local u5 = withDefaults(a1, u117)
        local v1 = useOverlay()
        local u9 = useTokens()
        local v2 = useElevation(
            ElevationLayer.Sheet,
            {stackAboveOwner = false}
        )
        local reducedMotion = usePreferences().reducedMotion
        local v3 = useScaledValue(DIALOG_SIZES[u5.size])
        local u25 = useScaledValue(600)
        local Size_800 = u9.Size.Size_800
        local v4, u32 = React.useBinding(u25)
        local u37 = if not v4 then
            nil
        else
            v4:map(function(a1) -- Line: 67; upvalues: u5 (val); types: a1: number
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
        local v5, u42 = React.useState(true)
        local u46 = React.useRef(false)
        local v6, u52 = useAnimatedBinding(
            1,
            function() -- Line: 82; upvalues: u46 (val), u5 (val)
                if u46.current then
                    u5.onClose()
                end
            end
        )
        local v7, u58 = useAnimatedBinding(
            Size_800,
            function() -- Line: 88; upvalues: u42 (val)
                u42(false)
            end
        )
        local u62, u63 = React.useBinding(false)
        local u67, u68 = React.useBinding(false)
        local u71 = childrenHasFullBleed(u5.children)
        local u75, u76 = React.useBinding(0)
        local u80, u81 = React.useBinding(0)
        local v8, u86 = React.useBinding(0)
        local u90 = React.useRef(nil)
        local u94, u95 = React.useState(nil)
        local u100 = React.useMemo(
            function() -- Line: 105
                local Frame = Instance.new("Frame")
                Frame.BackgroundTransparency = 1
                Frame.BorderSizePixel = 0
                Frame.AutomaticSize = Enum.AutomaticSize.XY

                return Frame
            end,
            {}
        )
        local v9 = {u100}

        React.useEffect(
            function() -- Line: 113; upvalues: u100 (val)
                return function() -- Line: 114; upvalues: u100 (upval)
                    u100:Destroy()
                end
            end,
            v9
        )

        v9 = {u100}
        local v10 = React.useCallback(
            function(a1) -- Line: 120; upvalues: u100 (val); types: a1: userdata?
                if a1 then
                    u100.Parent = a1
                    return
                end

                u100.Parent = nil
            end,
            v9
        )

        React.useEffect(
            function() -- Line: 131; upvalues: reducedMotion (val), u58 (val), Otter (upval), u52 (val), u9 (val)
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
        local u126 = React.useCallback(
            function()
                -- Line: 147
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
            function() -- Line: 168; upvalues: u126 (val)
                return {close = u126}
            end,
            {}
        )

        local useMemo = React.useMemo
        local v12 = {u5.testId, u126, u94, u90, u37, u71}
        v9 = useMemo(
            function()
                -- Line: 175
                -- upvalues: Dash (upval), u62 (val), u63 (val), u37 (val), u80 (val), u81 (val), u67 (val), u68 (val)
                -- upvalues: u71 (val), u75 (val), u76 (val), u126 (val), SheetType (upval), u5 (val), u90 (val)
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
                    closeSheet = u126,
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
        local v13 = {
            ClipsDescendants = true,
            ZIndex = 2,
            Size = if not u5.centerSheetHeight then
                nil
            else
                if not u37 then
                    nil
                else
                    u37:map(function(a1) -- Line: 210; types: a1: number?
                        if a1 then
                            return (UDim2.new(1, 0, 0, a1))
                        end

                        return nil
                    end),
        }
        v13.sizeConstraint = if not u5.centerSheetHeight or not v4 then
            nil
        else
            {
                MaxSize = v4:map(function(a1) -- Line: 216; types: a1: number
                    return Vector2.new((1 / 0), a1)
                end),
            }
        v13.stateLayer = {affordance = StateLayerAffordance.None}
        v13.onActivated = Dash.noop

        function v13.onAbsoluteSizeChanged(a1) -- Line: 227; upvalues: u86 (val); types: a1: userdata
            u86(a1.AbsoluteSize.Y)
        end

        v13.ref = a2
        v13.selection = Types.nonSelectable
        v13.selectionGroup = Types.isolatedSelectionGroup
        v13.tag = {
            ["bg-surface-100 stroke-default stroke-standard radius-large"] = true,
            ["size-full-0 auto-y"] = u5.centerSheetHeight == nil,
        }
        v13.testId = u5.testId
        local v14 = {
            Content = React.createElement(
                View,
                {
                    tag = "col items-center size-full-0 auto-y clip",
                    Size = if not u5.centerSheetHeight then
                        nil
                    else
                        if not u37 then
                            nil
                        else
                            u37:map(function(a1) -- Line: 243; types: a1: number?
                                if a1 then
                                    return (UDim2.new(1, 0, 0, a1))
                                end

                                return nil
                            end),
                },
                React.createElement(
                    SheetContext.Provider,
                    {value = v9},
                    React.createElement(
                        ElevationOwnerScope,
                        {owner = v2},
                        u5.children
                    )
                )
            ),
        }
        local createElement_5 = React.createElement
        local v15 = {onActivated = u126, ref = u90, NextSelectionDown = u94}
        local OverMedia = if not u71 then
            CloseAffordanceVariant.Utility
        else
            CloseAffordanceVariant.OverMedia
        v15.variant = OverMedia
        v15.Position = UDim2.new(1, -u9.Margin.Small, 0, u9.Margin.Small)
        v15.AnchorPoint = Vector2.new(1, 0)
        v15.Visible = u67:map(function(a1) -- Line: 260; types: a1: boolean
            return not a1
        end)
        v15.testId = ("%*--close-affordance"):format(u5.testId)
        v14.CloseAffordance = createElement_5(CloseAffordance, v15)
        v11 = createElement(View, v13, v14)
        v12 = React.createElement(
            Image,
            {
                ZIndex = 1,
                tag = "anchor-center-left",
                Image = SHADOW_IMAGE,
                Size = v8:map(function(a1) -- Line: 269; upvalues: SHADOW_SIZE (upval); types: a1: number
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
        v13 = v1

        if v13 then
            local createElement_7 = React.createElement
            local Fragment = React.Fragment
            local v16 = {}
            local createPortal = ReactRoblox.createPortal
            local createElement_8 = React.createElement
            local v17 = {tag = "size-full", ZIndex = v2.zIndex}
            v17.testId = ("%*--surface"):format(u5.testId)
            local v18 = {}
            local createElement_9 = React.createElement
            local v19 = {
                ZIndex = 2,
                tag = "col align-y-center anchor-center-center size-full padding-medium",
                ref = v10,
            }
            v19.sizeConstraint = {MaxSize = Vector2.new(v3, u25)}
            v19.Position = v7:map(function(a1) -- Line: 296; types: a1: number
                return UDim2.new(0.5, 0, 0.5, a1)
            end)
            v19.testId = ("%*--center-sheet-container"):format(u5.testId)
            v19.GroupTransparency = if not v5 then
                nil
            else
                v7:map(function(a1) -- Line: 302; upvalues: Size_800 (val); types: a1: number
                    return a1 / Size_800
                end)
            v19.onAbsoluteSizeChanged = if not u5.centerSheetHeight then
                nil
            else
                if not u32 then
                    nil
                else
                    function(a1) -- Line: 307; upvalues: u9 (val), u32 (val), u25 (val); types: a1: userdata
                        u32((math.min(a1.AbsoluteSize.Y - u9.Margin.Medium * 2, u25)))
                    end
            v18.SheetContainer = createElement_9(View, v19)
            v18.Backdrop = React.createElement(
                View,
                {
                    ZIndex = 1,
                    Size = UDim2.fromScale(2, 2),
                    Position = UDim2.fromScale(-0.5, -0.5),
                    stateLayer = {affordance = StateLayerAffordance.None},
                    backgroundStyle = v6:map(function(a1) -- Line: 320; upvalues: u9 (val); types: a1: number
                        return {
                            Color3 = u9.Color.Common.Backdrop.Color3,
                            Transparency = math.lerp(u9.Color.Common.Backdrop.Transparency, 1, a1),
                        }
                    end),
                    onActivated = u126,
                    testId = ("%*--backdrop"):format(u5.testId),
                }
            )
            v16.OverlayPortal = createPortal(createElement_8(View, v17, v18), v1)
            v16.SheetContent = ReactRoblox.createPortal(
                {Sheet = v11, Shadow = v12},
                u100
            )
            v13 = createElement_7(Fragment, nil, v16)
        end

        return v13
    end)
)
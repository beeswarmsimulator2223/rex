-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dialog.Dialog
-- Decompile time: 20.51 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local Otter = require(Parent.Otter)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local ReactRoblox = require(Parent.ReactRoblox)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local ActionAffordance = require(Foundation.Components.ActionAffordance)
local ActionAffordanceAction = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariant = require(Foundation.Enums.ActionAffordanceVariant)
local Backdrop = require(Foundation.Components.Backdrop)
local CloseAffordance = require(Foundation.Components.CloseAffordance)
local Constants = require(Foundation.Constants)
local Image = require(Foundation.Components.Image)
local View = require(Foundation.Components.View)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local DialogSize = require(Foundation.Enums.DialogSize)
local OnCloseCallbackReason = require(Foundation.Enums.OnCloseCallbackReason)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local Flags = require(Foundation.Utility.Flags)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local Types = require(script.Parent.Types)

require(Foundation.Components.Types)

local useDialogVariants = require(script.Parent.useDialogVariants).useDialogVariants
local DialogProvider = require(script.Parent.DialogProvider)
local useDialog = require(script.Parent.useDialog)
local useDialogResponsiveSize = require(script.Parent.useDialogResponsiveSize)
local useElevation = require(Foundation.Providers.Elevation.useElevation)
local ElevationOwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope
local ElevationLayer = require(Foundation.Enums.ElevationLayer)
local u141 = {
    disablePortal = true,
    hasBackdrop = false,
    testId = "--foundation-dialog",
    size = DialogSize.Medium,
}
local SHADOW_IMAGE = Constants.SHADOW_IMAGE
local SHADOW_SIZE = Constants.SHADOW_SIZE

local function Dialog(a1)
    -- Line: 79
    -- upvalues: Dash (val), useDialogVariants (val), useScaledValue (val), React (val), useOverlay (val)
    -- upvalues: useElevation (val), ElevationLayer (val), useDialog (val), useDialogResponsiveSize (val)
    -- upvalues: useTokens (val), usePreferences (val), useAnimatedBinding (val), Otter (val), View (val), Flags (val)
    -- upvalues: Image (val), SHADOW_IMAGE (val), SHADOW_SIZE (val), withCommonProps (val), StateLayerAffordance (val)
    -- upvalues: Types (val), ActionAffordance (val), ActionAffordanceAction (val), ActionAffordanceVariant (val)
    -- upvalues: CloseAffordance (val), ElevationOwnerScope (val), Backdrop (val), OnCloseCallbackReason (val)
    -- upvalues: ReactRoblox (val)
    local u89
    local u6 = Dash.assign(
        {},
        a1,
        {LayoutOrder = 1}
    )
    local u8 = useDialogVariants()
    local v1 = useScaledValue(u8.inner.maxWidth)
    local v2, u20 = React.useBinding(Vector2.new(0, 0))
    local v3 = useOverlay()
    local v4 = useElevation(
        ElevationLayer.Dialog,
        {stackAboveOwner = false}
    )
    local v5 = useDialog()

    useDialogResponsiveSize(u6.size)

    local u34 = useTokens()
    local reducedMotion = usePreferences().reducedMotion
    local Size_800 = u34.Size.Size_800
    local v6, u44 = React.useState(true)
    local u48 = React.useRef(false)
    local u52 = React.useRef(nil)
    local v7, u56 = useAnimatedBinding(1)
    local v8, u61 = useAnimatedBinding(
        Size_800,
        function() -- Line: 104; upvalues: u48 (val), u6 (val), u52 (val), u44 (val)
            if not u48.current then
                u44(false)
                return
            end

            if not u6.onClose then
                return
            end

            u6.onClose(u52.current)
        end
    )

    React.useEffect(
        function() -- Line: 117; upvalues: reducedMotion (val), u61 (val), Otter (upval), u56 (val), u34 (val)
            if reducedMotion then
                u61((Otter.instant(0)))
                u56((Otter.instant(0)))

                return
            end

            u61(
                Otter.ease(
                    0,
                    {
                        easingStyle = u34.Ease.StandardOut,
                        duration = u34.Time.Time_300,
                    }
                )
            )

            u56(
                Otter.ease(
                    0,
                    {duration = u34.Time.Time_100}
                )
            )
        end,
        {}
    )

    local v9 = {Size_800, reducedMotion}
    local u73 = React.useCallback(
        function(a1)
            -- Line: 133
            -- upvalues: u48 (val), u52 (val), reducedMotion (val), u61 (val), Otter (upval), Size_800 (val), u56 (val)
            -- upvalues: u34 (val), u44 (val)
            if u48.current then
                return
            end

            u52.current = a1

            if reducedMotion then
                u48.current = true
                u61(Otter.instant(Size_800))
                u56(Otter.instant(1))

                return
            end

            u61(
                Otter.ease(
                    Size_800,
                    {
                        easingStyle = u34.Ease.StandardIn,
                        duration = u34.Time.Time_200,
                    }
                )
            )

            u56(
                Otter.ease(
                    1,
                    {duration = u34.Time.Time_100}
                )
            )

            u44(true)

            u48.current = true
        end,
        v9
    )
    local u78 = React.useMemo(
        function() -- Line: 155
            return Instance.new("Folder")
        end,
        {}
    )
    local v10 = {u78}

    React.useEffect(
        function() -- Line: 159; upvalues: u78 (val)
            return function() -- Line: 160; upvalues: u78 (upval)
                u78:Destroy()
            end
        end,
        v10
    )

    v9, u89 = React.useState(false)
    local v11 = {u78}
    v10 = React.useCallback(
        function(a1) -- Line: 168; upvalues: u78 (val), u89 (val); types: a1: userdata?
            if a1 then
                u78.Parent = a1
                u89(true)

                return
            end

            u78.Parent = nil
            u89(false)
        end,
        v11
    )
    local createElement = React.createElement
    local v12 = {ZIndex = 2, tag = u8.container.tag}
    local v13 = {}
    local v14 = if not Flags.FoundationDialogOverlayShadow then
        React.createElement(
            Image,
            {
                Image = SHADOW_IMAGE,
                Size = v2:map(function(a1) -- Line: 193; upvalues: SHADOW_SIZE (upval); types: a1: userdata
                    return UDim2.fromOffset(a1.X + SHADOW_SIZE * 2, a1.Y + SHADOW_SIZE * 2)
                end),
                slice = {
                    scale = 2,
                    center = Rect.new(SHADOW_SIZE, SHADOW_SIZE, SHADOW_SIZE, SHADOW_SIZE),
                },
                imageStyle = u8.shadow.imageStyle,
                testId = ("%*--shadow"):format(u6.testId),
            }
        )
    else
        React.createElement(
            View,
            {
                tag = "shadow-overlay-300 radius-large",
                Size = v2:map(function(a1) -- Line: 186; types: a1: userdata
                    return UDim2.fromOffset(a1.X, a1.Y)
                end),
                testId = ("%*--shadow"):format(u6.testId),
            }
        )
    v13.Shadow = v14
    local v15 = createElement(View, v12, v13)
    local createElement_4 = React.createElement
    v13 = {ZIndex = 3, tag = u8.container.tag}
    v14 = {}
    local createElement_5 = React.createElement
    local v16 = View
    local v17 = {
        tag = u8.inner.tag,
        ref = u6.forwardRef,
        sizeConstraint = {MaxSize = Vector2.new(v1, (1 / 0))},
        stateLayer = {affordance = StateLayerAffordance.None},
        selection = Types.nonSelectable,
        selectionGroup = Types.isolatedSelectionGroup,
        onActivated = Dash.noop,
    }
    local v18 = withCommonProps(u6, v17)
    local v19 = {}

    if not u6.onClose then
        v17 = nil
    else
        local v20

        if not Flags.FoundationDeprecateCloseAffordance then
            local createElement_7 = React.createElement
            v20 = {ZIndex = 2}
            local onClose_2 = if not u73 then
                u6.onClose
            else
                if reducedMotion then u6.onClose else u73
            v20.onActivated = onClose_2
            v20.ref = v5.closeAffordanceRef
            v20.NextSelectionDown = v5.contentStartRef
            v20.Position = UDim2.new(1, -u8.closeAffordance.offset, 0, u8.closeAffordance.offset)
            v20.AnchorPoint = Vector2.new(1, 0)
            v20.testId = ("%*--close-affordance"):format(u6.testId)
            v17 = createElement_7(CloseAffordance, v20)
        else
            local createElement_6 = React.createElement
            v20 = {ZIndex = 2}
            local onClose = if not u73 then
                u6.onClose
            else
                if reducedMotion then u6.onClose else u73
            v20.onActivated = onClose
            v20.action = ActionAffordanceAction.Dismiss
            local OverMedia = if not v5.hasHeroMedia then
                ActionAffordanceVariant.Utility
            else
                ActionAffordanceVariant.OverMedia
            v20.variant = OverMedia
            v20.ref = v5.closeAffordanceRef
            v20.NextSelectionDown = v5.contentStartRef
            v20.Position = UDim2.new(1, -u8.closeAffordance.offset, 0, u8.closeAffordance.offset)
            v20.AnchorPoint = Vector2.new(1, 0)
            v20.testId = ("%*--close-affordance"):format(u6.testId)
            v17 = createElement_6(ActionAffordance, v20)
        end
    end

    v19.CloseAffordance = v17
    v19.DialogBody = React.createElement(
        View,
        {
            tag = u8.body.tag,
            onAbsoluteSizeChanged = function(a1) -- Line: 263; upvalues: u20 (val); types: a1: userdata
                local AbsoluteSize = a1.AbsoluteSize

                if 0 < AbsoluteSize.X and 0 < AbsoluteSize.Y then
                    u20(AbsoluteSize)
                end
            end,
            testId = ("%*--body"):format(u6.testId),
        },
        React.createElement(
            ElevationOwnerScope,
            {owner = v4},
            u6.children
        )
    )
    v14.DialogInner = createElement_5(v16, v18, v19)
    v11 = createElement_4(View, v13, v14)
    local createElement_10 = React.createElement
    v14 = {tag = "size-full padding-y-xlarge", ZIndex = v4.zIndex}
    v14.testId = ("%*--container"):format(u6.testId)
    local v21 = {}

    if not u6.hasBackdrop then
        v16 = nil
    elseif not Flags.FoundationDialogInternalBackdrop then
        local createElement_12 = React.createElement
        v19 = {
            tag = "position-center-center anchor-center-center",
            ZIndex = 2,
            Size = UDim2.fromScale(2, 2),
        }
        v19.stateLayer = {affordance = StateLayerAffordance.None}

        function v19.onActivated()
            -- Line: 302
            -- upvalues: u6 (val), u73 (val), reducedMotion (val), OnCloseCallbackReason (upval)
            if u6.onClose then
                if u73 and not reducedMotion then
                    u73(OnCloseCallbackReason.BackdropClick)
                    return
                end

                u6.onClose(OnCloseCallbackReason.BackdropClick)
            end
        end

        local backgroundStyle = if reducedMotion then
            u8.backdrop.backgroundStyle
        else
            if not v7 then
                u8.backdrop.backgroundStyle
            else
                v7:map(function(a1) -- Line: 312; upvalues: u8 (val); types: a1: number
                    return {
                        Color3 = u8.backdrop.backgroundStyle.Color3,
                        Transparency = math.lerp(u8.backdrop.backgroundStyle.Transparency, 1, a1),
                    }
                end)
        v19.backgroundStyle = backgroundStyle
        v19.testId = ("%*--backdrop"):format(u6.testId)
        v16 = createElement_12(View, v19)
    else
        v16 = React.createElement(
            Backdrop,
            {
                ZIndex = 2,
                transparency = if not reducedMotion then v7 else nil,
                onActivated = function()
                    -- Line: 284
                    -- upvalues: u6 (val), u73 (val), reducedMotion (val), OnCloseCallbackReason (upval)
                    if u6.onClose then
                        if u73 and not reducedMotion then
                            u73(OnCloseCallbackReason.BackdropClick)
                            return
                        end

                        u6.onClose(OnCloseCallbackReason.BackdropClick)
                    end
                end,
                testId = ("%*--backdrop"):format(u6.testId),
            }
        )
    end

    v21.Backdrop = v16
    local createElement_13 = React.createElement
    v19 = {ZIndex = 2}
    v19.ref = if reducedMotion then nil else v10
    v19.Position = if reducedMotion then
        nil
    else
        if not v8 then
            nil
        else
            v8:map(function(a1) -- Line: 332; types: a1: number
                return UDim2.new(0.5, 0, 0.5, a1)
            end)
    v19.sizeConstraint = if reducedMotion then
        nil
    else
        {
            MaxSize = Vector2.new(v1 + (if not Flags.FoundationDialogOverlayShadow then SHADOW_SIZE * 2 else u34.Size.Size_1400 * 2), (1 / 0)),
        }
    v19.testId = ("%*--content-wrapper"):format(u6.testId)
    v19.tag = {["anchor-center-center size-full"] = not reducedMotion, ["size-full"] = reducedMotion}
    v19.GroupTransparency = if reducedMotion then
        nil
    else
        if not v6 then
            nil
        else
            v8:map(function(a1) -- Line: 356; upvalues: Size_800 (val); types: a1: number
                return a1 / Size_800
            end)
    v21.DialogContentWrapper = createElement_13(
        View,
        v19,
        if not reducedMotion then nil else {DialogShadowWrapper = v15, Dialog = v11}
    )
    v12 = createElement_10(View, v14, v21)

    if reducedMotion then
        if not u6.disablePortal and v3 ~= nil then
            return ReactRoblox.createPortal(v12, v3)
        end

        return v12
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            Main = if u6.disablePortal then
                v12
            else
                if v3 ~= nil then ReactRoblox.createPortal(v12, v3) else v12,
            StableContent = if not v9 then
                nil
            else
                ReactRoblox.createPortal(
                    React.createElement(
                        React.Fragment,
                        nil,
                        {DialogShadowWrapper = v15, Dialog = v11}
                    ),
                    u78
                ),
        }
    )
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 396
        -- upvalues: withDefaults (val), u141 (val), React (val), DialogProvider (val), Dialog (val), Dash (val)
        local v1 = withDefaults(a1, u141)
        return React.createElement(
            DialogProvider,
            {size = v1.size, responsiveSize = v1.size, testId = v1.testId},
            {
                Dialog = React.createElement(
                    Dialog,
                    Dash.assign(
                        {},
                        v1,
                        {forwardRef = a2}
                    )
                ),
            }
        )
    end)
)
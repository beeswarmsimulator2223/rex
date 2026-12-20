-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.IconButton
-- Decompile time: 12.75 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")

game:GetService("GuiService")

local Signals = require(CorePackages.Packages.Signals)
local Display = require(CorePackages.Workspace.Packages.Display)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagAddUILessMode = SharedFlags.FFlagAddUILessMode
local FIntAddUILessModeVariant = SharedFlags.FIntAddUILessModeVariant
local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Cryo = require(CorePackages.Packages.Cryo)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local withStyle = UIBlox.Core.Style.withStyle
local Interactable = UIBlox.Core.Control.Interactable
local ControlState = UIBlox.Core.Control.Enum.ControlState
local Images = UIBlox.App.ImageSet.Images
local withSelectionCursorProvider = UIBlox.App.SelectionImage.withSelectionCursorProvider
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local ReactOtter = require(CorePackages.Packages.ReactOtter)
local Foundation = require(CorePackages.Packages.Foundation)
local withCursor = Foundation.Hooks.withCursor
local SkinToneCircle = Foundation.Enums.CursorType.SkinToneCircle
local Parent = script.Parent.Parent.Parent
local FlashingDot = require(script.Parent.FlashingDot)
local FlashingDotV2 = require(script.Parent.FlashingDotV2)
local GetFFlagFlashingDotUseAsyncInit = require(CoreGui.RobloxGui.Modules.Flags.GetFFlagFlashingDotUseAsyncInit)
local u113 = require(CorePackages.Workspace.Packages.Chrome).Enabled()
local isNewTiltIconEnabled = require(CoreGui.RobloxGui.Modules.isNewTiltIconEnabled)
local Constants = require(script.Parent.Parent.Parent.Constants)
local u130 = Roact.PureComponent:extend("IconButton")
local u131 = Images["component_assets/circle_17"]
local strictInterface = t.strictInterface
local v1 = {
    icon = t.union(t.string, t.table),
    iconSize = t.union(t.number, t.UDim2, t.table),
    enableFlashingDot = t.optional(t.boolean),
    useIconScaleAnimation = t.optional(t.boolean),
    onActivated = t.callback,
    onHover = t.optional(t.callback),
    onHoverEnd = t.optional(t.callback),
    backgroundTransparency = t.optional(t.number),
    backgroundColor3 = t.optional(t.Color3),
    backgroundCornerRadius = t.optional(t.UDim),
    forwardRef = t.optional(t.any),
}
v1.onSelectionChanged = if not u113 then
    nil
else
    if not FFlagEnableConsoleExpControls then nil else t.optional(t.callback)
v1.nextSelectionRightRef = if not u113 then
    nil
else
    if not FFlagEnableConsoleExpControls then nil else t.optional(t.any)
v1.modal = if not FFlagAddUILessMode then
    nil
else
    if FIntAddUILessModeVariant ~= 2 then nil else t.optional(t.boolean)
v1[Roact.Change.AbsoluteSize] = (t.optional(t.callback))
v1[Roact.Change.AbsolutePosition] = (t.optional(t.callback))
u130.validateProps = strictInterface(v1)

function AnimatedScaleIcon(a1) -- Line: 65; upvalues: ReactOtter (val), React (val), Roact (val), ImageSetLabel (val)
    local v1, u5 = ReactOtter.useAnimatedBinding(a1.iconSize)
    local useEffect = React.useEffect
    local v2 = {a1.iconSize}

    useEffect(
        function() -- Line: 68; upvalues: u5 (val), ReactOtter (upval), a1 (val)
            u5(
                ReactOtter.spring(
                    a1.iconSize,
                    {dampingRatio = 1, frequency = 2.857142857142857}
                )
            )
            return function() -- Line: 73
            end
        end,
        v2
    )

    return Roact.createElement(
        ImageSetLabel,
        {
            BackgroundTransparency = 1,
            ZIndex = 1,
            Size = v1:map(function(a1) -- Line: 77
                return UDim2.fromOffset(a1, a1)
            end),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = a1.icon,
            ImageColor3 = a1.style.Theme.IconEmphasis.Color,
            ImageTransparency = a1.style.Theme.IconEmphasis.Transparency,
        }
    )
end

function u130.init(a1) -- Line: 90; upvalues: ControlState (val), Signals (val), Display (val)
    a1:setState({controlState = ControlState.Default})

    function a1.controlStateUpdated(a1_2, a2) -- Line: 95; upvalues: a1 (val), ControlState (upval)
        if not a1.props.onHover then
            if a1.props.onHoverEnd
                and a1_2 == ControlState.Hover
                and a2 ~= ControlState.Hover then
                a1.props.onHoverEnd()
            end
        elseif a2 == ControlState.Hover then
            a1.props.onHover()
        elseif a1.props.onHoverEnd
            and a1_2 == ControlState.Hover
            and a2 ~= ControlState.Hover then
            a1.props.onHoverEnd()
        end

        a1:setState({controlState = a2})
    end

    a1.disposeUiScaleEffect = Signals.createEffect(function(a1_2) -- Line: 109; upvalues: Display (upval), a1 (val)
        a1:setState({UiScale = (Display.GetDisplayStore(a1_2)).getUIScale(a1_2)})
    end)
end

function u130.render(a1) -- Line: 117; upvalues: u113 (val), withCursor (val), withSelectionCursorProvider (val)
    if u113 then
        return withCursor(function(a1_2) -- Line: 119; upvalues: a1 (val)
            return a1:renderWithCursor(a1_2)
        end)
    end

    return withSelectionCursorProvider(function(a1_2) -- Line: 123; upvalues: a1 (val)
        return a1:renderWithCursor(a1_2)
    end)
end

function u130:renderWithCursor(a2)
    -- Line: 129
    -- upvalues: isNewTiltIconEnabled (val), Constants (val), withStyle (val), ControlState (val), Roact (val)
    -- upvalues: Interactable (val), FFlagAddUILessMode (val), FIntAddUILessModeVariant (val), SkinToneCircle (val)
    -- upvalues: u113 (val), FFlagEnableConsoleExpControls (val), ImageSetLabel (val)
    -- upvalues: GetFFlagFlashingDotUseAsyncInit (val), FlashingDotV2 (val), FlashingDot (val), u131 (val)
    local backgroundColor3 = not isNewTiltIconEnabled()

    if backgroundColor3 then
        backgroundColor3 = self.props.backgroundColor3
    end

    local u12 = Constants.TopBarButtonHeight * self.state.UiScale

    return withStyle(function(a1)
        -- Line: 132
        -- upvalues: self (val), ControlState (upval), Roact (upval), Interactable (upval), FFlagAddUILessMode (upval)
        -- upvalues: FIntAddUILessModeVariant (upval), isNewTiltIconEnabled (upval), u12 (val), a2 (val)
        -- upvalues: SkinToneCircle (upval), u113 (upval), FFlagEnableConsoleExpControls (upval), backgroundColor3 (val)
        -- upvalues: ImageSetLabel (upval), GetFFlagFlashingDotUseAsyncInit (upval), FlashingDotV2 (upval)
        -- upvalues: FlashingDot (upval), u131 (upval)
        local v1
        local BackgroundOnPress = {Transparency = 1, Color = Color3.new(1, 1, 1)}

        if self.state.controlState == ControlState.Pressed then
            BackgroundOnPress = a1.Theme.BackgroundOnPress
        elseif self.state.controlState == ControlState.Hover then
            BackgroundOnPress = a1.Theme.BackgroundOnHover
        end

        local createElement = Roact.createElement
        local v2 = Interactable
        local v3 = {onStateChanged = self.controlStateUpdated, ZIndex = 1}
        v3.Modal = if not FFlagAddUILessMode then
            nil
        else
            if FIntAddUILessModeVariant ~= 2 then nil else self.props.modal
        v3.BackgroundTransparency = if not isNewTiltIconEnabled() then
            1
        else
            a1.Theme.BackgroundUIContrast.Transparency
                * a1.Settings.PreferredTransparency
        v3.Position = UDim2.fromScale(0, if not isNewTiltIconEnabled() then 1 else 0.5)
        v3.AnchorPoint = Vector2.new(0, if not isNewTiltIconEnabled() then 1 else 0.5)
        v3.Size = UDim2.fromOffset(u12, u12)
        v3.Image = if isNewTiltIconEnabled() then nil else "rbxasset://textures/ui/TopBar/iconBase.png"
        v3.BackgroundColor3 = a1.Theme.BackgroundUIContrast.Color
        v3.SelectionImageObject = if not isNewTiltIconEnabled() then
            nil
        else
            a2.getCursor(SkinToneCircle)
        v3.NextSelectionRight = if not u113 then
            nil
        else
            if not FFlagEnableConsoleExpControls then nil else self.props.nextSelectionRightRef
        v3[Roact.Event.Activated] = self.props.onActivated
        local SelectionChanged = Roact.Event.SelectionChanged
        v3[SelectionChanged] = if not u113 then
            nil
        else
            if not FFlagEnableConsoleExpControls then nil else self.props.onSelectionChanged
        v3[Roact.Ref] = self.props.forwardRef
        local v4 = {}
        local v5 = isNewTiltIconEnabled()
            and Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            )
            or nil
        v4.UICorner = v5

        if not backgroundColor3 then
            v5 = nil
        else
            v5 = Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    ZIndex = 0,
                    Size = self.props.iconSize,
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    BackgroundTransparency = self.props.backgroundTransparency,
                    BackgroundColor3 = self.props.backgroundColor3,
                },
                {
                    UICorner = if not self.props.backgroundCornerRadius then
                        nil
                    else
                        Roact.createElement(
                            "UICorner",
                            {CornerRadius = self.props.backgroundCornerRadius}
                        ),
                }
            )
        end

        v4.BackgroundFrame = v5
        v5 = not self.props.useIconScaleAnimation

        if v5 then
            local createElement_5 = Roact.createElement
            v1 = {BackgroundTransparency = 1, ZIndex = 1}
            local iconSize_2 = if typeof(self.props.iconSize) == "number" then
                UDim2.fromOffset(self.props.iconSize, self.props.iconSize)
            else
                self.props.iconSize
            v1.Size = iconSize_2
            v1.Position = UDim2.fromScale(0.5, 0.5)
            v1.AnchorPoint = Vector2.new(0.5, 0.5)
            v1.Image = self.props.icon
            v1.ImageColor3 = a1.Theme.IconEmphasis.Color
            v1.ImageTransparency = a1.Theme.IconEmphasis.Transparency
            v5 = createElement_5(ImageSetLabel, v1)
        end

        v4.Icon = v5
        local useIconScaleAnimation = self.props.useIconScaleAnimation
            and Roact.createElement(
                AnimatedScaleIcon,
                {
                    icon = self.props.icon,
                    iconSize = self.props.iconSize,
                    style = a1,
                }
            )
        v4.ScalingIcon = useIconScaleAnimation
        v4.FlashingDot = if not self.props.enableFlashingDot then
            nil
        else
            Roact.createElement(if not GetFFlagFlashingDotUseAsyncInit() then FlashingDot else FlashingDotV2)

        if not isNewTiltIconEnabled() then
            v5 = nil
        else
            local createElement_8 = Roact.createElement
            v1 = {
                ZIndex = 2,
                BackgroundTransparency = BackgroundOnPress.Transparency,
                BackgroundColor3 = BackgroundOnPress.Color,
                Size = UDim2.fromScale(1, 1),
            }
            local v6 = {}
            local v7 = isNewTiltIconEnabled()
                and Roact.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(1, 0)}
                )
                or nil
            v6.UICorner = v7
            v5 = createElement_8("Frame", v1, v6) or nil
        end

        v4.StateOverlayRound = v5
        v5 = not isNewTiltIconEnabled()
            and Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    Image = u131,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(8, 8, 8, 8),
                    ImageColor3 = BackgroundOnPress.Color,
                    ImageTransparency = BackgroundOnPress.Transparency,
                    Size = UDim2.fromScale(1, 1),
                }
            )
            or nil
        v4.StateOverlay = v5

        return createElement(v2, v3, v4)
    end)
end

function u130.willUnmount(a1) -- Line: 236
    if a1.disposeUiScaleEffect then
        a1.disposeUiScaleEffect()
    end
end

return Roact.forwardRef(function(a1, a2) -- Line: 241; upvalues: Roact (val), u130 (val), Cryo (val)
    return Roact.createElement(
        u130,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2}
        )
    )
end)
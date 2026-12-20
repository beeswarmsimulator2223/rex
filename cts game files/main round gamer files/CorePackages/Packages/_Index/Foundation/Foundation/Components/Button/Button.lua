-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Button.Button
-- Decompile time: 16.13 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Motion = require(Parent.Motion)
local useMotion = Motion.useMotion
local AnimatePresence = Motion.AnimatePresence
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local InputSize = require(Foundation.Enums.InputSize)
local Spinner = require(script.Parent.Spinner)
local endAlignedIcons = require(script.Parent.endAlignedIcons)
local ButtonVariant = require(Foundation.Enums.ButtonVariant)
local FillBehavior = require(Foundation.Enums.FillBehavior)
local ControlState = require(Foundation.Enums.ControlState)
local ButtonIcon = require(script.Parent.ButtonIcon)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local Constants = require(Foundation.Constants)
local Flags = require(Foundation.Utility.Flags)
local withDefaults = require(Foundation.Utility.withDefaults)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local useButtonMotionStates = require(script.Parent.useButtonMotionStates)
local useButtonVariants = require(script.Parent.useButtonVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local usePresentationContext = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local u96 = {}
u96[ButtonVariant.Link] = {format = "<u>%s</u>", controlState = {ControlState.Hover, ControlState.Pressed}}

local function onProgressChange(a1) -- Line: 52; upvalues: Constants (val); types: a1: number
    return NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(math.max(0, a1 - 0.0001), 0),
        NumberSequenceKeypoint.new(math.min(1, a1 + 0.0001), Constants.DISABLED_TRANSPARENCY),
        (NumberSequenceKeypoint.new(1, Constants.DISABLED_TRANSPARENCY)),
    })
end

local function getTransparency(a1, a2) -- Line: 61; types: a1: number?
    return a2:map(function(a1_2) -- Line: 65; upvalues: a1 (val)
        if a1 ~= nil then
            return a1 + (1 - a1) * a1_2
        end

        return a1_2
    end)
end

local u104 = {
    isDisabled = false,
    isLoading = false,
    inputDelay = 0,
    testId = "--foundation-button",
    variant = ButtonVariant.Standard,
    size = InputSize.Medium,
}
u104.width = UDim.new(0, 0)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 107
        -- upvalues: withDefaults (val), u104 (val), React (val), ControlState (val), ReactOtter (val)
        -- upvalues: endAlignedIcons (val), useTokens (val), usePresentationContext (val), useButtonVariants (val)
        -- upvalues: useButtonMotionStates (val), Constants (val), useMotion (val), u96 (val), View (val)
        -- upvalues: withCommonProps (val), FillBehavior (val), AnimatePresence (val), Spinner (val), Flags (val)
        -- upvalues: ButtonIcon (val), Text (val), onProgressChange (val)
        local v1
        local u5 = withDefaults(a1, u104)
        local inputDelay = u5.inputDelay
        local v2, v3 = React.useBinding(ControlState.Initialize)
        local u20, u21 = React.useState(inputDelay > 0)
        local v4, u27 = ReactOtter.useAnimatedBinding(
            0,
            function() -- Line: 113; upvalues: u21 (val)
                u21(false)
            end
        )
        local icon = u5.icon and endAlignedIcons[u5.icon]
        local v5 = {u20}

        React.useEffect(
            function() -- Line: 119; upvalues: u20 (val), u27 (val), ReactOtter (upval)
                if u20 == false then
                    u27(ReactOtter.instant(0))
                end
            end,
            v5
        )

        v5 = {inputDelay}
        React.useEffect(
            function() -- Line: 126; upvalues: u20 (val), u21 (val), inputDelay (val), u27 (val), ReactOtter (upval)
                if u20 then
                    u21(false)
                end

                if inputDelay > 0 then
                    u21(true)

                    u27(
                        (ReactOtter.ease(
                            1,
                            {duration = inputDelay, easingStyle = Enum.EasingStyle.Quad}
                        ))
                    )
                end
            end,
            v5
        )

        local u51 = useTokens()
        local v6 = usePresentationContext()
        local u66 = useButtonVariants(u51, u5.size, u5.variant, if not v6 then nil else v6.colorNamespace)
        local u73 = useButtonMotionStates(u66.content.style.Transparency, Constants.DISABLED_TRANSPARENCY)
        local v7, u77 = useMotion(u73.Default)
        local v8, u81 = useMotion(u73.Default)
        local useEffect_3 = React.useEffect
        local v9 = {u5.isLoading}

        useEffect_3(
            function() -- Line: 156; upvalues: u5 (val), u81 (val), u73 (val)
                if u5.isLoading then
                    u81(u73.Loading)
                    return
                end

                u81(u73.Default)
            end,
            v9
        )

        local useEffect_4 = React.useEffect
        v9 = {u5.isDisabled}

        useEffect_4(
            function() -- Line: 165; upvalues: u5 (val), u77 (val), u73 (val)
                if u5.isDisabled then
                    u77(u73.Disabled)
                    return
                end

                u77(u73.Default)
            end,
            v9
        )

        local useMemo = React.useMemo
        v9 = {u51, u66.container.radius}
        local v10 = useMemo(
            function() -- Line: 173; upvalues: u66 (val), u51 (val)
                return {
                    radius = UDim.new(0, u66.container.radius),
                    offset = u51.Size.Size_200,
                    borderWidth = u51.Stroke.Thicker,
                }
            end,
            v9
        )
        local text = u5.text

        if text then
            text = u5.text ~= ""
        end

        local useCallback = React.useCallback
        local v11 = {u5.text, u5.variant, text}
        v9 = useCallback(
            function(a1) -- Line: 183; upvalues: u96 (upval), u5 (val), text (val)
                local v1 = u96[u5.variant]

                if text and v1 and table.find(v1.controlState, a1) then
                    return (v1.format:format(u5.text))
                end

                return u5.text
            end,
            v11
        )
        local createElement = React.createElement
        local v12 = {
            AutomaticSize = if u5.width.Scale ~= 0 then
                nil
            else
                if u5.width.Offset ~= 0 then nil else Enum.AutomaticSize.X,
            cornerRadius = UDim.new(0, u66.container.radius),
        }

        if not u66.container.style then
            v1 = nil
        else
            local Transparency = u66.container.style.Transparency
            v1 = (v7.transparency:map(function(a1) -- Line: 65; upvalues: Transparency (val)
                if Transparency ~= nil then
                    return Transparency + (1 - Transparency) * a1
                end

                return a1
            end)):map(function(a1) -- Line: 198; upvalues: u66 (val)
                return {Color3 = u66.container.style.Color3, Transparency = a1}
            end)
        end

        v12.backgroundStyle = v1
        v1 = if not u5.fillBehavior then
            nil
        else
            {
                FlexMode = if u5.fillBehavior ~= FillBehavior.Fill then
                    Enum.UIFlexMode.Shrink
                else
                    Enum.UIFlexMode.Fill,
            }
        v12.flexItem = v1

        if not u66.container.stroke then
            v1 = nil
        else
            v1 = {Color = u66.container.stroke.Color}
            local Transparency_2 = u66.container.stroke.Transparency
            v1.Transparency = v7.transparency:map(function(a1) -- Line: 65; upvalues: Transparency_2 (val)
                if Transparency_2 ~= nil then
                    return Transparency_2 + (1 - Transparency_2) * a1
                end

                return a1
            end)
        end

        v12.stroke = v1
        v12.Size = UDim2.new(if u5.fillBehavior ~= FillBehavior.Fill then u5.width.Scale else 1, if u5.fillBehavior ~= FillBehavior.Fill then u5.width.Offset else 0, 0, u66.container.height)
        v12.selection = {
            Selectable = if not u5.isDisabled then u5.Selectable else false,
            NextSelectionUp = u5.NextSelectionUp,
            NextSelectionDown = u5.NextSelectionDown,
            NextSelectionLeft = u5.NextSelectionLeft,
            NextSelectionRight = u5.NextSelectionRight,
        }
        v12.cursor = v10
        v12.onActivated = u5.onActivated
        v12.onStateChanged = v3
        local isDisabled = u5.isDisabled or u5.isLoading or u20
        v12.isDisabled = isDisabled
        v12.stateLayer = u66.container.stateLayer
        v12.tag = u66.container.tag
        v12.ref = a2
        local v13 = withCommonProps(u5, v12)
        local v14 = {}

        if not u5.isLoading then
            v12 = nil
        else
            local createElement_2 = React.createElement
            local v15 = {}
            local createElement_3 = React.createElement
            local v16 = {}
            local createElement_4 = React.createElement
            local v17 = {}
            local size_2 = u66.icon.size
            local v18 = if not Flags.FoundationUsePath2DSpinner then
                UDim2.fromOffset(0, 0)
            else
                UDim2.fromOffset(u51.Padding.XSmall, u51.Padding.XSmall)
            v17.Size = size_2 - v18
            v17.style = v7.transparency:map(function(a1) -- Line: 252; upvalues: u66 (val)
                return {Color3 = u66.content.style.Color3, Transparency = a1}
            end)
            v17.testId = ("%*--spinner"):format(u5.testId)
            v16.Spinner = createElement_4(Spinner, v17)
            v15.PresenceWrapper = createElement_3(
                AnimatePresence,
                {},
                v16
            )
            v12 = createElement_2(
                "Folder",
                {},
                v15
            )
        end

        v14.Loading = v12

        if not u5.icon then
            v12 = nil
        else
            v12 = React.createElement(
                View,
                {
                    Size = if not u5.icon then nil else u66.icon.size,
                    LayoutOrder = if not u5.icon then nil else if not icon then 1 else 3,
                    testId = if not u5.icon then nil else ("%*--icon-wrapper"):format(u5.testId),
                },
                {
                    Icon = React.createElement(
                        ButtonIcon,
                        {
                            icon = u5.icon,
                            isLoading = u5.isLoading,
                            variant = u5.variant,
                            size = u5.size,
                            disabledTransparencyBinding = v7.transparency,
                            textTransparencyBinding = v8.textTransparency,
                            testId = u5.testId,
                        }
                    ),
                }
            )
        end

        v14.IconWrapper = v12
        v14.Text = if not text then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    Text = v2:map(v9),
                    RichText = not (u96[u5.variant] == nil),
                    tag = u66.text.tag,
                    textStyle = (React.joinBindings({v7.transparency, v8.textTransparency})):map(function(a1)
                        -- Line: 290
                        -- upvalues: u66 (val)
                        local v1 = a1[1]
                        return {
                            Color3 = u66.content.style.Color3,
                            Transparency = a1[2] + v1,
                        }
                    end),
                    testId = ("%*--text"):format(u5.testId),
                }
            )
        v14.Gradient = if not u20 then
            nil
        else
            React.createElement(
                "UIGradient",
                {Transparency = v4:map(onProgressChange)}
            )

        return createElement(View, v13, v14)
    end)
)
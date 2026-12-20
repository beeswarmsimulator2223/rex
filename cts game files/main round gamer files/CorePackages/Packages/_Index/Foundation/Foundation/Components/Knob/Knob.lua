-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Knob.Knob
-- Decompile time: 5.09 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.BuilderIcons)

local Dash = require(Parent.Dash)
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local Components = Foundation.Components
local Constants = require(Foundation.Constants)
local Icon = require(Components.Icon)

require(Components.Types)

local View = require(Components.View)
local blendTransparencies = require(Foundation.Utility.blendTransparencies)
local mapBindable = require(Foundation.Utility.mapBindable)
local useBindable = require(Foundation.Utility.useBindable)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local useKnobVariants = require(script.Parent.useKnobVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local usePresentationContext = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local u75 = {
    hasShadow = true,
    isDisabled = false,
    testId = "--foundation-knob",
    size = (require(Foundation.Enums.InputSize)).Medium,
}

return React.memo(function(a1)
    -- Line: 52
    -- upvalues: withDefaults (val), u75 (val), useTokens (val), usePresentationContext (val), useKnobVariants (val)
    -- upvalues: ColorNamespace (val), mapBindable (val), useBindable (val), React (val), ReactIs (val), View (val)
    -- upvalues: withCommonProps (val), Icon (val), blendTransparencies (val), Constants (val), Dash (val)
    local u4 = withDefaults(a1, u75)
    local v1 = useTokens()
    local v2 = usePresentationContext()
    local u22 = useKnobVariants(v1, u4.size, v2 and v2.colorNamespace == ColorNamespace.Inverse)
    local style = u4.style or u22.knob.style
    local v3 = mapBindable(
        style,
        function(a1) -- Line: 62
            return a1.Transparency or 0
        end
    )
    local v4 = useBindable(if not u4.stroke then nil else u4.stroke.Transparency)
    local v5 = useBindable(style)
    local v6 = useBindable(u22.knob.style)
    local useMemo = React.useMemo
    local v7 = {u22, u4.stroke}
    local v8 = useMemo(
        function() -- Line: 70; upvalues: u22 (val), u4 (val), ReactIs (upval)
            local size = u22.knob.size

            if u4.stroke and u4.stroke.Thickness then
                if ReactIs.isBinding(u4.stroke.Thickness) then
                    return (u4.stroke.Thickness:map(function(a1) -- Line: 74; upvalues: size (ref); types: a1: number
                        return size - UDim2.fromOffset(a1 * 2, a1 * 2)
                    end))
                end

                local Thickness_2 = u4.stroke.Thickness
                size = size - UDim2.fromOffset(Thickness_2 * 2, Thickness_2 * 2)
            end

            return size
        end,
        v7
    )
    local createElement = React.createElement
    local v9 = {Size = u22.knob.size, isDisabled = u4.isDisabled}
    local v10 = withCommonProps(u4, v9)
    local v11 = {}

    if not u4.icon then
        v9 = React.createElement(
            View,
            {
                ZIndex = 4,
                tag = u22.knob.tag,
                backgroundStyle = if not u4.isDisabled then
                    style
                else
                    v5:map(function(a1) -- Line: 123; upvalues: blendTransparencies (upval), Constants (upval)
                        return {
                            Color3 = a1.Color3,
                            Transparency = blendTransparencies(a1.Transparency, Constants.DISABLED_TRANSPARENCY),
                        }
                    end),
                Size = v8,
                stroke = v4:map(function(a1)
                    -- Line: 132
                    -- upvalues: u4 (val), Dash (upval), blendTransparencies (upval), Constants (upval)
                    local stroke = u4.stroke

                    if u4.stroke and a1 ~= nil and u4.isDisabled then
                        stroke = Dash.join(
                            stroke,
                            {
                                Transparency = blendTransparencies(a1, Constants.DISABLED_TRANSPARENCY),
                            }
                        )
                    end

                    return stroke
                end):getValue(),
                testId = ("%*--circle"):format(u4.testId),
            }
        )
    else
        local createElement_2 = React.createElement
        local v12 = {
            ZIndex = 4,
            tag = u22.knob.tag,
            Size = v8,
            backgroundStyle = u22.iconContainer.backgroundStyle,
        }
        local createElement_3 = React.createElement
        local v13 = {name = u4.icon.name, variant = u4.icon.variant}
        local style_2 = if not u4.isDisabled then
            u22.knob.style
        else
            v6:map(function(a1) -- Line: 106; upvalues: blendTransparencies (upval), Constants (upval)
                return {
                    Color3 = a1.Color3,
                    Transparency = blendTransparencies(a1.Transparency, Constants.DISABLED_TRANSPARENCY),
                }
            end)
        v13.style = style_2
        v13.size = u22.knob.iconSize
        v13.testId = ("%*--icon"):format(u4.testId)
        v9 = createElement_2(View, v12, createElement_3(Icon, v13))
    end

    v11.Icon = v9
    v11.Shadow = if not u4.hasShadow or u4.isDisabled then
        nil
    else
        React.createElement(
            View,
            {
                tag = "position-center-center anchor-center-center radius-circle shadow-raised-100",
                ZIndex = 3,
                GroupTransparency = v3,
                Size = v8,
                Visible = mapBindable(
                    v3,
                    function(a1) -- Line: 157; types: a1: number
                        return a1 < 1
                    end
                ),
                testId = ("%*--shadow"):format(u4.testId),
            }
        )

    return createElement(View, v10, v11)
end)
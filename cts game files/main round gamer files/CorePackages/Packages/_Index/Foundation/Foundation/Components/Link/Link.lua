-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Link.Link
-- Decompile time: 4.93 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ControlState = require(Foundation.Enums.ControlState)
local InputSize = require(Foundation.Enums.InputSize)
local LinkVariant = require(Foundation.Enums.LinkVariant)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local TextOverflow = require(Foundation.Enums.TextOverflow)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local escapeRichText = require(Foundation.Utility.escapeRichText)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local useLinkVariants = require(script.Parent.useLinkVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local u63 = {
    [ControlState.Hover] = true,
    [ControlState.Pressed] = true,
    [ControlState.Selected] = true,
    [ControlState.SelectedPressed] = true,
}
local u72 = {
    hasUnderline = false,
    testId = "--foundation-link",
    variant = LinkVariant.Standard,
    size = InputSize.Medium,
    textOverflow = TextOverflow.None,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 61
        -- upvalues: withDefaults (val), u72 (val), useTokens (val), useLinkVariants (val), React (val), u63 (val)
        -- upvalues: View (val), withCommonProps (val), StateLayerAffordance (val), Text (val), escapeRichText (val)
        local v1 = withDefaults(a1, u72)
        local u7 = useTokens()
        local v2 = useLinkVariants(u7, v1.size, v1.variant, v1.textOverflow)
        local style = v2.content.style
        local v3, u20 = React.useState(false)
        local v4 = React.useCallback(
            function(a1) -- Line: 69; upvalues: u20 (val), u63 (upval)
                u20(u63[a1] == true)
            end,
            {}
        )
        local v5 = {u7}
        local v6 = React.useMemo(
            function() -- Line: 73; upvalues: u7 (val)
                return {
                    radius = UDim.new(0, u7.Radius.XSmall),
                    offset = u7.Size.Size_50,
                    borderWidth = u7.Stroke.Standard,
                }
            end,
            v5
        )
        local v7 = v1.hasUnderline or v3
        local createElement = React.createElement
        local v8 = withCommonProps(
            v1,
            {
                tag = v2.container.tag,
                cursor = v6,
                stateLayer = {affordance = StateLayerAffordance.None},
                onActivated = v1.onActivated,
                onStateChanged = v4,
                selection = {
                    Selectable = v1.Selectable,
                    NextSelectionUp = v1.NextSelectionUp,
                    NextSelectionDown = v1.NextSelectionDown,
                    NextSelectionLeft = v1.NextSelectionLeft,
                    NextSelectionRight = v1.NextSelectionRight,
                },
                ref = a2,
            }
        )
        local v9 = {}
        local createElement_2 = React.createElement
        local v10 = {LayoutOrder = 1}
        local text_2 = if not v7 then v1.text else ("<u>%*</u>"):format((escapeRichText(v1.text)))
        v10.Text = text_2
        v10.RichText = v7
        v10.tag = v2.text.tag
        v10.textStyle = {Color3 = style.Color3, Transparency = style.Transparency}
        v10.testId = ("%*--text"):format(v1.testId)
        v9.Text = createElement_2(Text, v10)

        return createElement(View, v8, v9)
    end)
)
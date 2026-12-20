-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DataSlider.DataSliderAccessory
-- Decompile time: 2.04 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.BuilderIcons)

local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local Icon = require(Foundation.Components.Icon)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)

require(Foundation.Enums.DataSliderAccessoryPlacement)
require(script.Parent.getDataSliderAccessoryForm)

local useDataSliderAccessoryVariants = require(script.Parent.useDataSliderAccessoryVariants)

return function(a1)
    -- Line: 37
    -- upvalues: useTokens (val), useDataSliderAccessoryVariants (val), React (val), View (val), Constants (val)
    -- upvalues: Icon (val), Text (val)
    -- types: a1: table
    local v1 = useDataSliderAccessoryVariants(useTokens(), a1.placement, a1.position)
    local icon = if a1.form == "Icon" then
        a1.icon
    else
        if a1.text ~= nil then nil else a1.icon
    local createElement = React.createElement
    local v2 = {tag = v1.container.tag}
    v2.GroupTransparency = if not a1.isDisabled then nil else Constants.DISABLED_TRANSPARENCY
    v2.LayoutOrder = a1.LayoutOrder
    v2.testId = a1.testId
    local v3 = {
        Icon = if not icon then
            nil
        else
            React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = icon,
                    variant = a1.iconVariant,
                    testId = ("%*--icon"):format(a1.testId),
                }
            ),
    }
    v3.Text = if icon ~= nil or not a1.text then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                Text = a1.text,
                tag = v1.text.tag,
                testId = ("%*--text"):format(a1.testId),
            }
        )

    return createElement(View, v2, v3)
end
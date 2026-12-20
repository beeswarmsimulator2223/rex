-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Empty.Empty
-- Decompile time: 3.03 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local Icon_2 = BuilderIcons.Icon
local Button = require(Foundation.Components.Button)
local Icon = require(Foundation.Components.Icon)
local IconSize = require(Foundation.Enums.IconSize)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local Translator = require(Foundation.Utility.Localization.Translator)

require(Foundation.Components.Types)

local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u55 = {testId = "--foundation-empty"}
u55.icon = {name = "icons/status/oof_xlarge", size = IconSize.Large}
u55.text = Translator:FormatByKey("CommonUI.Controls.NoResultsFound")
u55.button = {
    icon = Icon_2.TwoArrowsSpinClockwise,
    text = Translator:FormatByKey("CommonUI.Controls.Action.Refresh"),
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 57
        -- upvalues: withDefaults (val), u55 (val), useTokens (val), React (val), View (val), withCommonProps (val)
        -- upvalues: Icon (val), Text (val), Button (val)
        local v1 = withDefaults(a1, u55)
        local v2 = useTokens()
        local createElement = React.createElement
        local v3 = withCommonProps(
            v1,
            {tag = "col align-x-center align-y-center gap-small size-full auto-xy", ref = a2}
        )
        local v4 = {
            Icon = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = v1.icon.name,
                    size = v1.icon.size,
                    style = v2.Color.Content.Default,
                }
            ),
        }
        v4.Text = React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-center content-default",
                Text = v1.text,
                testId = ("%*--text"):format(v1.testId),
            }
        )
        v4.Button = if not v1.button or not v1.button.onActivated then
            nil
        else
            React.createElement(
                Button,
                {
                    LayoutOrder = 3,
                    text = v1.button.text,
                    icon = v1.button.icon,
                    onActivated = v1.button.onActivated,
                }
            )

        return createElement(View, v3, v4)
    end)
)
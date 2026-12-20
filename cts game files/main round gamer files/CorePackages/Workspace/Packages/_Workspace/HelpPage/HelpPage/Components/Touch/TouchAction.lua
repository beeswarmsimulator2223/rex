-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.Touch.TouchAction
-- Decompile time: 2.70 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Constants = require(Parent_2.Constants)
local Foundation = require(Parent.Foundation)

require(Parent_2.Enums.TouchControlsEnum)

local Text = Foundation.Text
local View = Foundation.View
local Icon = Foundation.Icon
local useTokens = Foundation.Hooks.useTokens
local useLocalizedLabels = require(Parent_2.Hooks.useLocalizedLabels)

return function(a1)
    -- Line: 25
    -- upvalues: useTokens (val), useLocalizedLabels (val), React (val), View (val), Text (val), Constants (val)
    -- upvalues: Icon (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useLocalizedLabels({action = a1.action})
    local v3 = React.createElement(
        View,
        {
            tag = "auto-xy padding-x-large padding-y-xsmall radius-large",
            LayoutOrder = 1,
            backgroundStyle = v1.Color.Extended.Gray.Gray_600,
        },
        {
            InnerAction = React.createElement(
                Text,
                {
                    tag = "auto-xy text-title-small text-align-x-center",
                    textStyle = v1.Color.Extended.White.White_100,
                    Text = v2.action,
                }
            ),
        }
    )
    local v4 = Constants.HELP_PAGE.TOUCH_ENUM_TO_ICON[a1.touchInput]

    return React.createElement(
        View,
        {tag = "col align-x-center gap-small auto-xy", LayoutOrder = a1.layoutOrder},
        {
            actionComponent = v3,
            iconComponent = v4
                and React.createElement(
                    View,
                    {tag = "auto-xy", LayoutOrder = 2},
                    {
                        InnerIcon = v4
                            and React.createElement(
                                Icon,
                                {name = v4, size = v1.Size.Size_1200}
                            ),
                    }
                )
                or nil,
        }
    )
end
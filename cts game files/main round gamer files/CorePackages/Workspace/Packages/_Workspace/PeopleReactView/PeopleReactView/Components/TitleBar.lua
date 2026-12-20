-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.TitleBar
-- Decompile time: 1.61 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Text = Foundation.Text
local View = Foundation.View
local LayoutToggleButton = require(PeopleReactView.Components.Buttons.LayoutToggleButton)
local Constants = require(PeopleReactView.Constants)

return React.memo(function(a1)
    -- Line: 23
    -- upvalues: useLocalization (val), Constants (val), React (val), View (val), Text (val), LayoutToggleButton (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "row size-full-0 auto-y align-y-center flex-x-between",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Title = React.createElement(
                Text,
                {
                    tag = "auto-xy content-default text-heading-small text-align-x-left",
                    LayoutOrder = 1,
                    Text = (useLocalization({header = Constants.PEOPLEPAGE.PEOPLE_LIST.HEADER})).header,
                }
            ),
            LayoutToggleButton = React.createElement(
                LayoutToggleButton,
                {LayoutOrder = 2, layout = a1.layout, setLayout = a1.setLayout}
            ),
        }
    )
end)
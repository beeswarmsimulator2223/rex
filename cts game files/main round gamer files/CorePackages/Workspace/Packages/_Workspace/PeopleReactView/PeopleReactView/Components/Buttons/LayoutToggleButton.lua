-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.Buttons.LayoutToggleButton
-- Decompile time: 4.50 ms

local Parent = script:FindFirstAncestor("PeopleReactView").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local Icon = Foundation.Icon
local View = Foundation.View
local GameSettings = (UserSettings()).GameSettings

return React.memo(function(a1)
    -- Line: 20
    -- upvalues: React (val), GameSettings (val), View (val), Icon (val), IconName (val), InputSize (val)
    -- types: a1: table
    local v1 = React.useCallback(
        function(a1_2) -- Line: 21; upvalues: GameSettings (upval), a1 (val)
            return function() -- Line: 22; upvalues: GameSettings (upval), a1_2 (val), a1 (upval)
                GameSettings.PeoplePageLayout = a1_2
                a1.setLayout(a1_2)
            end
        end,
        {}
    )
    return React.createElement(
        View,
        {
            tag = "row auto-xy bg-shift-100 radius-medium gap-xxsmall padding-xsmall",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            CardLayoutButton = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = {
                        ["row align-x-center align-y-center size-1000-1000 radius-medium"] = true,
                        ["bg-shift-300"] = a1.layout == Enum.PeoplePageLayout.Card,
                    },
                    onActivated = v1(Enum.PeoplePageLayout.Card),
                },
                {
                    Icon = React.createElement(
                        Icon,
                        {name = IconName.Grid, size = InputSize.Medium}
                    ),
                }
            ),
            ListLayoutButton = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = {
                        ["row align-x-center align-y-center size-1000-1000 radius-medium"] = true,
                        ["bg-shift-300"] = a1.layout == Enum.PeoplePageLayout.List,
                    },
                    onActivated = v1(Enum.PeoplePageLayout.List),
                },
                {
                    Icon = React.createElement(
                        Icon,
                        {name = IconName.ListBulleted, size = InputSize.Medium}
                    ),
                }
            ),
        }
    )
end)
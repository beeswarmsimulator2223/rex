-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Components.UserListFooter
-- Decompile time: 1.84 ms

local Parent = script:FindFirstAncestor("UserList").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local Enums = Foundation.Enums
local View = Foundation.View
local Button = Foundation.Button
local InputSize = Enums.InputSize

return function(a1)
    -- Line: 19
    -- upvalues: useLocalization (val), React (val), View (val), Button (val), InputSize (val), Enums (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "size-full-0 auto-y padding-top-medium padding-bottom-medium",
            LayoutOrder = a1.layoutOrder,
        },
        {
            ShowMoreButton = if not a1.hasMore or not a1.onLoadMore then
                nil
            else
                React.createElement(
                    Button,
                    {
                        size = InputSize.Small,
                        onActivated = a1.onLoadMore,
                        text = (useLocalization({showMore = "Feature.Friends.Action.ViewMore"})).showMore,
                        fillBehavior = Enums.FillBehavior.Fill,
                    }
                ),
        }
    )
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.PeoplePicker.PeoplePickerList.PeoplePickerListView
-- Decompile time: 22.43 ms

local Parent = script:FindFirstAncestor("ShareSheet").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local UserTile_2 = require(Parent.UserTile)
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local Radius = Foundation.Enums.Radius
local UserTile = UserTile_2.UserTile
local LayoutMode = UserTile_2.LayoutMode
local useTokens = Foundation.Hooks.useTokens

return {
    getItemLayoutMetrics = function(a1) -- Line: 30
        local Size_1400 = a1.Size.Size_1400
        local Small = a1.Padding.Small
        local XSmall = a1.Padding.XSmall

        return {
            avatarSize = Size_1400,
            rowVerticalPadding = Small,
            wrapperVerticalPadding = XSmall,
            estimatedRowHeight = Size_1400 + 2 * Small + 2 * XSmall,
        }
    end,
    Item = function(a1)
        -- Line: 61
        -- upvalues: useTokens (val), React (val), View (val), Skeleton (val), Radius (val), UserTile (val)
        -- upvalues: LayoutMode (val), Text (val)
        -- types: a1: table
        local v1 = useTokens()
        local Size_1400 = v1.Size.Size_1400
        local Small = v1.Padding.Small
        local XSmall = v1.Padding.XSmall
        local v2 = {
            avatarSize = Size_1400,
            rowVerticalPadding = Small,
            wrapperVerticalPadding = XSmall,
            estimatedRowHeight = Size_1400 + 2 * Small + 2 * XSmall,
        }
        local v3 = a1.testId or "people-picker-list-item"
        local v4 = a1.isLoading == true
        local leading = a1.leading
        local createElement = React.createElement
        local v5 = {}
        local createElement_2 = React.createElement
        local v6 = {
            tag = "size-full-0 auto-y",
            padding = {
                top = UDim.new(0, v2.wrapperVerticalPadding),
                bottom = UDim.new(0, v2.wrapperVerticalPadding),
            },
        }
        local v7 = {}
        local createElement_3 = React.createElement
        local v8 = {
            tag = "row align-y-center gap-medium size-full-0 auto-y radius-medium",
            padding = {
                top = UDim.new(0, v2.rowVerticalPadding),
                bottom = UDim.new(0, v2.rowVerticalPadding),
            },
        }
        v8.onActivated = if not v4 then a1.onActivated else nil
        v8.selection = {Selectable = not v4}
        v8.testId = v3
        local v9 = {}
        local createElement_4 = React.createElement
        local v10 = {LayoutOrder = 1, Size = UDim2.fromOffset(v2.avatarSize, v2.avatarSize)}
        local v11 = if not leading.secondUserId then
            ("%*--avatar"):format(v3)
        else
            ("%*--avatar-pile"):format(v3)
        v10.testId = v11
        v11 = {}
        local v12 = if not v4 then
            React.createElement(
                UserTile,
                {
                    userId = leading.userId,
                    facePileSecondUserId = leading.secondUserId,
                    layoutMode = LayoutMode.compact,
                    userPresenceType = leading.userPresence,
                }
            )
        else
            React.createElement(
                Skeleton,
                {radius = Radius.Circle, testId = ("%*--avatar-skeleton"):format(v3)}
            )
        v11.Tile = v12
        v9.Leading = createElement_4(View, v10, v11)
        local createElement_7 = React.createElement
        v11 = {}
        local createElement_8 = React.createElement
        local v13 = {}
        local v14 = if not v4 then
            React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-title-large text-wrap text-align-x-left content-emphasis",
                    LayoutOrder = 1,
                    Text = a1.title,
                }
            )
        else
            React.createElement(
                View,
                {tag = "size-full-500", LayoutOrder = 1},
                {
                    Shimmer = React.createElement(
                        Skeleton,
                        {
                            Size = UDim2.new(0.5, 0, 1, 0),
                            radius = Radius.Small,
                            testId = ("%*--title-skeleton"):format(v3),
                        }
                    ),
                }
            )
        v13.Title = v14
        v13.Description = if v4 then
            React.createElement(
                View,
                {tag = "size-full-400", LayoutOrder = 2},
                {
                    Shimmer = React.createElement(
                        Skeleton,
                        {
                            Size = UDim2.new(0.3, 0, 1, 0),
                            radius = Radius.Small,
                            testId = ("%*--description-skeleton"):format(v3),
                        }
                    ),
                }
            )
        else
            if a1.description == nil then
                nil
            else
                React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-body-medium text-align-x-left text-truncate-split",
                        LayoutOrder = 2,
                        Text = a1.description,
                    }
                )
        v11.TextContainer = createElement_8(
            View,
            {tag = "col fill gap-xsmall auto-y", LayoutOrder = 1},
            v13
        )
        v11.Trailing = if a1.trailing == nil or v4 then
            nil
        else
            React.createElement(
                View,
                {tag = "align-x-center align-y-center auto-xy", LayoutOrder = 2},
                a1.trailing
            )
        v9.Content = createElement_7(
            View,
            {tag = "row align-y-center fill gap-medium auto-y", LayoutOrder = 2},
            v11
        )
        v7.Row = createElement_3(View, v8, v9)
        v5.Wrapper = createElement_2(View, v6, v7)

        return createElement(
            View,
            {tag = "col size-full-0 auto-y"},
            v5
        )
    end,
}
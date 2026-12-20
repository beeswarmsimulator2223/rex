-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Components.UserListHeader
-- Decompile time: 6.69 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Enums = Foundation.Enums
local Icon = Foundation.Icon
local View = Foundation.View
local Text = Foundation.Text
local IconButton = Foundation.IconButton
local IconName = Enums.IconName
local IconSize = Enums.IconSize
local IconVariant = Enums.IconVariant

require(UserList.Common.Types)

return function(a1)
    -- Line: 30
    -- upvalues: React (val), View (val), Text (val), Enums (val), Icon (val), IconName (val), IconSize (val)
    -- upvalues: IconVariant (val), IconButton (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {tag = "size-full-0 auto-y col gap-xxsmall align-x-left", LayoutOrder = a1.layoutOrder}
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {}
    local createElement_3 = React.createElement
    local v4 = {
        tag = "auto-xy row align-y-center gap-xxsmall",
        LayoutOrder = 1,
        onActivated = if not a1.onTitleActivated then nil else a1.onTitleActivated,
    }
    local v5 = {}
    local title = a1.title
        and React.createElement(
            Text,
            {
                tag = "text-title-large auto-xy text-align-x-left content-emphasis",
                LayoutOrder = 1,
                Text = a1.title,
                stateLayer = {affordance = Enums.StateLayerAffordance.None},
            }
        )
    v5.Title = title
    local hasChevron = a1.hasChevron
        and React.createElement(
            Icon,
            {
                LayoutOrder = 2,
                name = IconName.ChevronLargeRight,
                size = IconSize.Small,
                variant = IconVariant.Filled,
            }
        )
    v5.Chevron = hasChevron
    v3.TitleRow = createElement_3(View, v4, v5)
    local trailingIcon = a1.trailingIcon
        and a1.onTrailingIconActivated
            and React.createElement(
                IconButton,
                {
                    LayoutOrder = 2,
                    icon = a1.trailingIcon,
                    size = IconSize.Small,
                    onActivated = a1.onTrailingIconActivated,
                    ref = a1.trailingIconRef,
                }
            )
    v3.TrailingIcon = trailingIcon
    v2.HeaderRow = createElement_2(
        View,
        {
            tag = "size-full-0 auto-y row align-y-center flex-x-between padding-right-xsmall",
            LayoutOrder = 1,
        },
        v3
    )
    local subtitle = a1.subtitle
        and React.createElement(
            Text,
            {
                tag = "text-body-medium auto-xy text-align-x-left content-default text-wrap",
                LayoutOrder = 2,
                Text = a1.subtitle,
            }
        )
    v2.Subtitle = subtitle

    return createElement(View, v1, v2)
end
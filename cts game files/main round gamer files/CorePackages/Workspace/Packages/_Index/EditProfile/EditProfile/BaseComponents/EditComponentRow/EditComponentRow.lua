-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.BaseComponents.EditComponentRow.EditComponentRow
-- Decompile time: 2.71 ms

local Parent = script:FindFirstAncestor("EditProfile").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 26
    -- upvalues: useTokens (val), React (val), View (val), Text (val), Skeleton (val), Radius (val), Icon (val)
    -- upvalues: IconName (val), IconSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = string.gsub(a1.currentValue, "\n", " ")
    local createElement = React.createElement
    local v3 = {
        tag = "row size-full-1100 padding-medium align-y-center flex-x-between gap-medium",
        LayoutOrder = a1.layoutOrder,
        onActivated = a1.onActivated,
        ref = a1.forwardRef,
    }
    local v4 = {
        TitleText = React.createElement(
            Text,
            {
                tag = "text-title-medium content-emphasis auto-xy",
                LayoutOrder = 1,
                Text = a1.label,
            }
        ),
    }
    local v5 = if not a1.shouldShimmer then
        React.createElement(
            View,
            {tag = "row size-0-full fill align-y-center align-x-right gap-xsmall", LayoutOrder = 2},
            {
                CurrentText = React.createElement(
                    View,
                    {tag = "row size-0-full fill align-y-center align-x-right", LayoutOrder = 1},
                    {
                        React.createElement(
                            Text,
                            {tag = "text-body-small text-truncate-end size-0-full auto-x", Text = v2}
                        ),
                    }
                ),
                EditIcon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 2,
                        name = IconName.ChevronLargeRight,
                        size = IconSize.Medium,
                    }
                ),
            }
        )
    else
        React.createElement(
            Skeleton,
            {
                LayoutOrder = 3,
                Size = UDim2.new(0.3, 0, 0, v1.Size.Size_400),
                radius = Radius.Medium,
            }
        )
    v4.EditButton = v5

    return createElement(View, v3, v4)
end
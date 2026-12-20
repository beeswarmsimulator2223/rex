-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Deprecated.Components.UserRow
-- Decompile time: 5.01 ms

local Parent = script:FindFirstAncestor("UserList").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local Avatar = Foundation.Avatar
local InputSize = Foundation.Enums.InputSize
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 26
    -- upvalues: useTokens (val), React (val), Avatar (val), InputSize (val), Foundation (val), Skeleton (val)
    -- upvalues: Radius (val)
    -- types: a1: table
    local v1 = true

    if a1.displayName ~= "" then
        v1 = a1.username == ""
    end

    local displayName = a1.displayName
    local v2 = ("@%*"):format(a1.username)
    local v3 = tonumber(a1.userId)
    local v4 = useTokens()

    if v3 == nil then
        return nil
    end

    local createElement = React.createElement
    local v5 = {Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 1, Text = "", BorderSizePixel = 0}
    v5[React.Event.Activated] = a1.onActivated

    return createElement(
        "TextButton",
        v5,
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 12),
                }
            ),
            Avatar = React.createElement(
                Avatar,
                {
                    LayoutOrder = 1,
                    userId = v3,
                    size = InputSize.Large,
                    userPresence = a1.userPresence,
                    backgroundStyle = v4.Color.Shift.Shift_300,
                }
            ),
            UserInfo = React.createElement(
                Foundation.View,
                {tag = "size-full-0 auto-y col gap-xsmall align-x-left align-y-center", LayoutOrder = 2},
                {
                    DisplayName = if v1 then
                        nil
                    else
                        React.createElement(
                            Foundation.Text,
                            {
                                LayoutOrder = 1,
                                tag = "auto-xy text-title-medium content-emphasis text-align-x-left",
                                Text = displayName,
                            }
                        ),
                    Username = if v1 then
                        nil
                    else
                        React.createElement(
                            Foundation.Text,
                            {
                                LayoutOrder = 2,
                                tag = "auto-xy text-body-medium content-default text-align-x-left",
                                Text = v2,
                            }
                        ),
                    ShimmerDisplayName = if not v1 then
                        nil
                    else
                        React.createElement(
                            Skeleton,
                            {
                                LayoutOrder = 1,
                                Size = UDim2.new(0.8, 0, 0, v4.Typography.TitleMedium.FontSize + v4.Typography.BodyMedium.FontSize),
                                radius = Radius.Circle,
                            }
                        ),
                }
            ),
        }
    )
end
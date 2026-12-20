-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Components.RecipientPicker.RecipientRowView
-- Decompile time: 2.65 ms

local Parent = script:FindFirstAncestor("Gifting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AvatarSize = Foundation.Enums.AvatarSize

return React.memo(function(a1)
    -- Line: 20
    -- upvalues: React (val), Foundation (val), AvatarSize (val)
    -- types: a1: table
    local v1 = tonumber(a1.userId)
    return React.createElement(
        Foundation.View,
        {tag = "size-full-0 auto-y padding-y-xsmall", LayoutOrder = a1.LayoutOrder},
        {
            HoverSurface = React.createElement(
                Foundation.View,
                {
                    tag = "size-full-0 auto-y padding-x-small radius-medium",
                    onActivated = if not a1.isAvailable then nil else a1.onActivated,
                },
                {
                    Row = React.createElement(
                        Foundation.View,
                        {
                            tag = "row align-y-center gap-large size-full-0 auto-y padding-y-small",
                            testId = ("recipient-row-%*"):format(a1.userId),
                        },
                        {
                            Avatar = if not v1 then
                                nil
                            else
                                React.createElement(
                                    Foundation.Avatar,
                                    {
                                        LayoutOrder = 1,
                                        userId = v1,
                                        backgroundStyle = a1.avatarBackgroundStyle,
                                        size = AvatarSize.Large,
                                    }
                                ),
                            Names = React.createElement(
                                Foundation.View,
                                {tag = "col fill auto-y padding-y-xsmall", LayoutOrder = 2},
                                {
                                    DisplayName = React.createElement(
                                        Foundation.Text,
                                        {
                                            tag = "size-full-0 auto-y text-title-large text-wrap text-align-x-left content-emphasis",
                                            LayoutOrder = 1,
                                            Text = a1.displayName,
                                        }
                                    ),
                                    Username = if a1.username == "" then
                                        nil
                                    else
                                        React.createElement(
                                            Foundation.Text,
                                            {
                                                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left",
                                                LayoutOrder = 2,
                                                Text = ("@%*"):format(a1.username),
                                            }
                                        ),
                                }
                            ),
                            Unavailable = if a1.isAvailable then
                                nil
                            else
                                React.createElement(
                                    Foundation.Text,
                                    {
                                        tag = "auto-xy text-body-small content-default",
                                        LayoutOrder = 3,
                                        Text = a1.unavailableLabel,
                                        testId = ("recipient-row-unavailable-%*"):format(a1.userId),
                                    }
                                ),
                        }
                    ),
                }
            ),
        }
    )
end)
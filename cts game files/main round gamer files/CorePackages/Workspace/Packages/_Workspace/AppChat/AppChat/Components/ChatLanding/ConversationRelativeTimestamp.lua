-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationRelativeTimestamp
-- Decompile time: 1.20 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

return function(a1) -- Line: 12; upvalues: React (val), Foundation (val); types: a1: table
    return React.createElement(
        Foundation.View,
        {tag = "row auto-xy align-y-center gap-xsmall"},
        {
            timestamp = React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy text-body-small content-default",
                    LayoutOrder = 1,
                    Text = a1.timestampText,
                }
            ),
            unreadDot = if not a1.hasUnreadMessages then
                nil
            else
                React.createElement(
                    Foundation.View,
                    {tag = "size-200-200 radius-circle bg-action-emphasis", LayoutOrder = 2}
                ),
        }
    )
end
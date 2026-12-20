-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ReplyComposeBarText
-- Decompile time: 1.59 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local u17 = {layoutOrder = 2, userText = "", contentText = ""}

function ReplyComposeBarText(a1)
    -- Line: 22
    -- upvalues: Cryo (val), u17 (val), React (val), View (val), Text (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.union(u17, a1)
    return React.createElement(
        View,
        {tag = "col fill auto-y align-x-left clip", LayoutOrder = v1.layoutOrder},
        {
            UserReplyingTo = React.createElement(
                Text,
                {
                    tag = "text-caption-medium content-muted text-truncate-end text-align-x-left auto-xy",
                    LayoutOrder = 1,
                    Text = v1.userText,
                }
            ),
            ContentReplyingTo = React.createElement(
                Text,
                {
                    tag = "text-body-medium content-emphasis text-truncate-end text-align-x-left auto-xy",
                    LayoutOrder = 2,
                    Text = v1.contentText,
                }
            ),
        }
    )
end

return React.memo(ReplyComposeBarText)
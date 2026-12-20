-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Components.ChatLineReportVerbatim
-- Decompile time: 1.21 ms

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local Parent = ChatLineReporting.Parent
local Constants = require(ChatLineReporting.Common.Constants)
local getMessageText = require(ChatLineReporting.Common.getMessageText)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text

return function(a1)
    -- Line: 36
    -- upvalues: React (val), getMessageText (val), View (val), Constants (val), Text (val)
    -- types: a1: table
    local v1, v2 = React.useState(nil)
    local v3 = getMessageText(a1.selectedMessage.useTranslation, a1.selectedMessage.translation, a1.selectedMessage.text)
    local prefixText = a1.selectedMessage.prefixText
    local v4 = v1 or prefixText or ""
    local userId = a1.selectedMessage.userId

    if userId and userId.data then
        local names = userId.data.userProfiles[1].names
        v2((string.gsub(v4, names.displayName, names.combinedName)))
    end

    return React.createElement(
        View,
        {
            tag = "radius-medium padding-left-medium padding-right-medium stroke-neutral stroke-standard",
            Size = UDim2.new(1, 0, 0, Constants.SelectableChatLineHeight),
        },
        {
            messageFrame = React.createElement(
                View,
                {tag = "auto-xy position-center-left anchor-center-left"},
                {
                    messageText = React.createElement(
                        Text,
                        {
                            TextScaled = false,
                            RichText = true,
                            tag = "auto-xy content-muted",
                            Text = ("%* %*"):format(v4, v3),
                            TextTruncate = Enum.TextTruncate.SplitWord,
                            TextXAlignment = Enum.TextXAlignment.Left,
                        }
                    ),
                }
            ),
        }
    )
end
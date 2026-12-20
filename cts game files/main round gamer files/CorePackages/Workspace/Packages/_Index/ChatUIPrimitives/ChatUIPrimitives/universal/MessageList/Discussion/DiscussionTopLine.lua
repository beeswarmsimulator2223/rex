-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Discussion.DiscussionTopLine
-- Decompile time: 1.23 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
require(script.Parent.Parent.Parent.Types)

local MessageTimestamp = require(script.Parent.Parent.Parent.Adornments.MessageTimestamp)
local useIdentityNameStyle = require(script.Parent.Parent.Parent.Identity.useIdentityNameStyle)

local function toDisplayName(a1) -- Line: 23
    if a1 then
        return a1.displayName
    end

    return ""
end

return React.memo(function(a1)
    -- Line: 27
    -- upvalues: SignalsReact (val), React (val), toDisplayName (val), useIdentityNameStyle (val), Foundation (val)
    -- upvalues: MessageTimestamp (val)
    -- types: a1: table
    local u4 = SignalsReact.useSignalBinding(a1.getIdentity)
    return React.createElement(
        Foundation.View,
        {tag = a1.tag, LayoutOrder = a1.LayoutOrder, testId = a1.testId},
        {
            Name = React.createElement(
                Foundation.Text,
                {
                    LayoutOrder = 1,
                    testId = "discussion-name",
                    tag = a1.nameTag,
                    Text = React.useMemo(
                        function() -- Line: 29; upvalues: u4 (val), toDisplayName (upval)
                            return u4:map(toDisplayName)
                        end,
                        {u4}
                    ),
                    textStyle = useIdentityNameStyle(u4),
                }
            ),
            Timestamp = React.createElement(
                MessageTimestamp,
                {
                    LayoutOrder = 2,
                    testId = "discussion-timestamp",
                    getSentAtUnixMilliseconds = a1.getSentAtUnixMilliseconds,
                    tag = a1.timestampTag,
                }
            ),
        }
    )
end)
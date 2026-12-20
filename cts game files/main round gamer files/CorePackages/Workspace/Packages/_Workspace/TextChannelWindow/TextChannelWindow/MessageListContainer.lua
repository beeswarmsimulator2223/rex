-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.MessageListContainer
-- Decompile time: 0.87 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local MessageList = require(Parent.ChatUIPrimitives.MessageList)
local useMessageListViewModel = require(script.Parent.useMessageListViewModel)

return React.memo(function(a1)
    -- Line: 10
    -- upvalues: useMessageListViewModel (val), React (val), Foundation (val), MessageList (val)
    return React.createElement(
        Foundation.View,
        {
            tag = "size-full",
            testId = "--social-exp-chat-message-list",
            padding = a1.contentPadding,
        },
        {MessageList = React.createElement(MessageList, (useMessageListViewModel(a1)))}
    )
end)
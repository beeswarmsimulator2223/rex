-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageComposer.MessageComposer
-- Decompile time: 0.49 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local ChatInputBarView = require(ChatUIPrimitives.Components.ChatInputBar.ChatInputBarView)
local useMessageComposerViewModel = require(script.Parent.useMessageComposerViewModel)

return function(a1) -- Line: 19; upvalues: useMessageComposerViewModel (val), React (val), ChatInputBarView (val)
    return React.createElement(ChatInputBarView, (useMessageComposerViewModel(a1)))
end
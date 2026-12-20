-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Discussion.DiscussionItemFrame
-- Decompile time: 0.49 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Sizing = require(script.Parent.Parent.Parent.Sizing)

return function(a1) -- Line: 12; upvalues: Sizing (val), React (val), Foundation (val); types: a1: table
    return React.createElement(
        Foundation.View,
        {tag = (Sizing.useSizing()).discussion.frameTag},
        a1.children
    )
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Bubble.BubbleItemFrame
-- Decompile time: 0.59 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Sizing = require(script.Parent.Parent.Parent.Sizing)

return function(a1) -- Line: 15; upvalues: Sizing (val), Foundation (val), React (val); types: a1: table
    return React.createElement(
        Foundation.View,
        {
            tag = Foundation.Hooks.useDefaultTags((Sizing.useSizing()).row.tag, "col size-full-0 auto-y"),
        },
        a1.children
    )
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Inline.InlineItemFrame
-- Decompile time: 0.55 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local MessageInlineItemMetrics = require(script.Parent.MessageInlineItemMetrics)

return function(a1)
    -- Line: 16
    -- upvalues: React (val), Foundation (val), MessageInlineItemMetrics (val)
    -- types: a1: table
    return React.createElement(
        Foundation.View,
        {
            tag = "col size-full-0 auto-y",
            sizeConstraint = {MinSize = Vector2.new(0, MessageInlineItemMetrics.MIN_HEIGHT)},
        },
        a1.children
    )
end
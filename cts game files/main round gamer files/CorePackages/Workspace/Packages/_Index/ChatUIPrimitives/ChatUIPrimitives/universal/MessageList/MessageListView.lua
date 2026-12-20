-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.MessageListView
-- Decompile time: 0.34 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local ViewRecycler = require(Parent.ViewRecycler)

return React.memo(function(a1) -- Line: 10; upvalues: React (val), ViewRecycler (val); types: a1: table
    return React.createElement(ViewRecycler.VirtualList, a1.listProps)
end)
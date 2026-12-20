-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.HeaderItem
-- Decompile time: 0.82 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local Sizing = require(script.Parent.Parent.Sizing)
require(script.Parent.groupMessages)

local u28 = React.createContext(nil)

return {
    Context = u28,
    Component = function(a1) -- Line: 19; upvalues: React (val), u28 (val), Sizing (val), Foundation (val); types: a1: table
        return React.createElement(
            Foundation.View,
            {
                testId = "message-list-header",
                tag = Foundation.Hooks.useDefaultTags((Sizing.useSizing()).row.tag, "size-full-0 auto-y"),
            },
            {Header = React.useContext(u28)}
        )
    end,
}
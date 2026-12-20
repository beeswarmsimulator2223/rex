-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.MessageListClock
-- Decompile time: 0.75 ms

local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
local React = require(Parent.React)
local MessageClockContext = require(script.Parent.Parent.Adornments.MessageClockContext)
local useMessageClock = require(script.Parent.Parent.Adornments.useMessageClock)

return function(a1)
    -- Line: 14
    -- upvalues: React (val), MessageClockContext (val), useMessageClock (val)
    -- types: a1: table
    local v1 = React.useContext(MessageClockContext)
    local enabled = a1.enabled and v1 == nil

    return React.createElement(
        MessageClockContext.Provider,
        {
            value = if v1 == nil then
                if not enabled then nil else (useMessageClock({enabled = enabled}))
            else
                v1,
        },
        a1.children
    )
end
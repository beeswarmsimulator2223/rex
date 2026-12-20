-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.MessageLayoutContainer.useMessagesMap
-- Decompile time: 0.87 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

return function(a1, a2) -- Line: 28; upvalues: React (val), Signals (val); types: a2: function?
    return React.useMemo(
        function() -- Line: 32; upvalues: Signals (upval), a1 (val), a2 (val)
            return Signals.createComputed(function(a1_2) -- Line: 33; upvalues: a1 (upval), a2 (upval)
                local messageId
                local v1 = {}
                local v2 = (a1(a1_2))
                local v3 = nil
                local v4 = nil

                for i, j in v2, v3, v4 do
                    messageId = if not a2 then j.messageId else a2(j)
                    v1[messageId] = j
                end

                return v1
            end)
        end,
        {a1, a2}
    )
end
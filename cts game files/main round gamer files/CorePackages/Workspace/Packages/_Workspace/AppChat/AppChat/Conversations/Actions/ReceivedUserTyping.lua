-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Actions.ReceivedUserTyping
-- Decompile time: 3.08 ms

local SetUserTyping = require(script.Parent.SetUserTyping)
local u5 = 0

return function(a1, a2) -- Line: 7; upvalues: u5 (ref), SetUserTyping (val)
    return function(a1_2) -- Line: 8; upvalues: u5 (upval), SetUserTyping (upval), a1 (val), a2 (val)
        spawn(function() -- Line: 9; upvalues: u5 (upval), a1_2 (val), SetUserTyping (upval), a1 (upval), a2 (upval)
            u5 = u5 + 1
            local v1 = u5

            a1_2:dispatch((SetUserTyping(a1, a2, true)))
            wait(8)

            if u5 == v1 then
                a1_2:dispatch((SetUserTyping(a1, a2, false)))
            end
        end)
    end
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Events.bindableEventQueue
-- Decompile time: 1.36 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local DispatchBindableEvent = require(ExpChat.DispatchBindableEvent)

return {
    queue = {},
    add = function(a1, a2) -- Line: 8
        a1.queue[#a1.queue + 1] = a2
    end,
    flush = function(a1) -- Line: 12; upvalues: DispatchBindableEvent (val)
        if #a1.queue then
            for k, v in pairs(a1.queue) do
                DispatchBindableEvent:Fire(v)
            end
        end
    end,
}
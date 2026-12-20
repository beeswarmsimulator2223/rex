-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.unreadStoreTelemetry
-- Decompile time: 0.77 ms

require(script.Parent.types)

local u5 = nil

return {
    setReporter = function(a1) -- Line: 12; upvalues: u5 (ref)
        u5 = a1
    end,
    reportAck = function(a1) -- Line: 17; upvalues: u5 (ref)
        if u5 ~= nil then
            task.spawn(u5.ack, a1)
        end
    end,
    reportRefresh = function(a1) -- Line: 23; upvalues: u5 (ref)
        if u5 ~= nil then
            task.spawn(u5.refresh, a1)
        end
    end,
}
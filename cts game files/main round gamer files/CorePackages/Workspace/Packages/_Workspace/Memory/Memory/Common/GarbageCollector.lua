-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Memory.Memory.Common.GarbageCollector
-- Decompile time: 0.79 ms

local v1 = {}

function trigger() -- Line: 3
    return collectgarbage("collect")
end

function v1.collect() -- Line: 8
    pcall(trigger)
    pcall(trigger)
    task.wait()
end

return v1
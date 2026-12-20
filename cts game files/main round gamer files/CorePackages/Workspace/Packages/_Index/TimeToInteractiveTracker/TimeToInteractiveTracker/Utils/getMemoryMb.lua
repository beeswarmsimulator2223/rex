-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Utils.getMemoryMb
-- Decompile time: 3.39 ms

local Parent = (script:FindFirstAncestor("TimeToInteractiveTracker")).Parent
local MemoryTracker = require(Parent.Memory).MemoryTracker

return function() -- Line: 14; upvalues: MemoryTracker (val)
    local v1 = MemoryTracker()

    if not v1 then
        return {}
    end

    local v2 = v1.getSnapshot()

    return {
        totalMemoryMB = if not v2.totalMemory then nil else tonumber(v2.totalMemory),
        luaHeapMB = tonumber(v2.luaHeapMb),
    }
end
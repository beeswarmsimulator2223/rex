-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Memory.Memory
-- Decompile time: 1.10 ms

local MemoryTracker = require(script.Common.MemoryTracker)
local MemoryScope = require(script.Common.MemoryScope)
local MemoryShell = require(script.Profiling.MemoryShell)
local FFlagEnableMemoryShell = require(script.Flags.FFlagEnableMemoryShell)

return {
    ["jest.config"] = script["jest.config"],
    MemoryTracker = MemoryTracker,
    MemoryScope = MemoryScope,
    start = function(a1, a2, a3)
        -- Line: 6
        -- upvalues: MemoryTracker (val), FFlagEnableMemoryShell (val), MemoryShell (val)
        -- types: a1: boolean?, a2: string?
        if a1 then
            local v1 = MemoryTracker(a2, a3)

            if v1 then
                v1:start()
            end
        end

        if FFlagEnableMemoryShell then
            MemoryShell.start(a2 or "app")
        end
    end,
}
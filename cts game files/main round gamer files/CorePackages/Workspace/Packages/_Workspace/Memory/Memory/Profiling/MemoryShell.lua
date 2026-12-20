-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Memory.Memory.Profiling.MemoryShell
-- Decompile time: 2.54 ms

local Parent = (script:FindFirstAncestor("Memory")).Parent
local DevShell = require(Parent.DevShell)
local MemoryTracker = require(script.Parent.Parent.Common.MemoryTracker)
local GarbageCollector = require(script.Parent.Parent.Common.GarbageCollector)

local function getMemoryTracker() -- Line: 9; upvalues: MemoryTracker (val)
    return MemoryTracker()
end

local u24 = {}

function u24.getLuaHeap() -- Line: 15; upvalues: GarbageCollector (val), MemoryTracker (val)
    GarbageCollector.collect()

    local v1 = MemoryTracker()

    if v1 then
        return v1.getLuaHeapOnly()
    end

    return {luaHeapMb = "-1"}
end

function u24.getSnapshot() -- Line: 23; upvalues: GarbageCollector (val), MemoryTracker (val)
    GarbageCollector.collect()

    local v1 = MemoryTracker()

    if v1 then
        return v1.getSnapshot()
    end

    return {luaHeapMb = "-1"}
end

function u24.forceGC() -- Line: 31; upvalues: GarbageCollector (val)
    GarbageCollector.collect()
    return "ok"
end

return {
    methods = u24,
    start = function(a1) -- Line: 37; upvalues: DevShell (val), u24 (val); types: a1: string
        DevShell.registerMethods("memory", u24)
        DevShell.start({context = a1})
    end,
}
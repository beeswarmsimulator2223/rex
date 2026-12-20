-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Reducers.MicroProfiler
-- Decompile time: 0.73 ms

local Immutable = require(script.Parent.Parent.Immutable)
local AppendRecentDumpPath = require(script.Parent.Parent.Actions.AppendRecentDumpPath)
local SetRCCProfilerState = require(script.Parent.Parent.Actions.SetRCCProfilerState)

return function(a1, a2)
    -- Line: 12
    -- upvalues: SetRCCProfilerState (val), Immutable (val), AppendRecentDumpPath (val)
    -- types: a1: table?, a2: table
    local v1 = a1 or {waitingForRecording = false, lastFileOutputLocation = "", recentDumpPaths = {}}

    if a2.type == SetRCCProfilerState.name then
        return (Immutable.JoinDictionaries(
            v1,
            {
                waitingForRecording = a2.waitingForRecording,
                lastFileOutputLocation = a2.lastFileOutputLocation,
                recentDumpPaths = v1.recentDumpPaths,
            }
        ))
    end

    if a2.type == AppendRecentDumpPath.name then
        return (Immutable.JoinDictionaries(
            v1,
            {
                waitingForRecording = v1.waitingForRecording,
                lastFileOutputLocation = v1.lastFileOutputLocation,
                recentDumpPaths = Immutable.Append(v1.recentDumpPaths, a2.dumpPath),
            }
        ))
    end

    return v1
end
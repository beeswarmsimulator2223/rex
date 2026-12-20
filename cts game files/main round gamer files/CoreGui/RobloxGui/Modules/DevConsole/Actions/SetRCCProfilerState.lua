-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Actions.SetRCCProfilerState
-- Decompile time: 0.32 ms

return require(script.Parent.Parent.Action)(
    script.Name,
    function(a1, a2) -- Line: 4
        return {waitingForRecording = a1, lastFileOutputLocation = a2 or ""}
    end
)
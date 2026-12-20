-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ScriptProfiler.Actions.SetThreads
-- Decompile time: 0.62 ms

return require(script.Parent.Parent.Parent.Parent.Action)(
    "ScriptProfiler" .. script.Name,
    function(a1, a2) -- Line: 4
        return {isClient = a1, state = a2}
    end
)
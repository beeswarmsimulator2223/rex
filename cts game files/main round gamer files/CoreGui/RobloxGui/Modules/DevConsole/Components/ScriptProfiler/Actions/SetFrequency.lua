-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ScriptProfiler.Actions.SetFrequency
-- Decompile time: 0.53 ms

return require(script.Parent.Parent.Parent.Parent.Action)(
    "ScriptProfiler" .. script.Name,
    function(a1, a2) -- Line: 4
        return {isClient = a1, frequency = a2}
    end
)
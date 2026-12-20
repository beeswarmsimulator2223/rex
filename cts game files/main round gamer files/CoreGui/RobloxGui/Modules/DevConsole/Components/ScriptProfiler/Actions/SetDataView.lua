-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ScriptProfiler.Actions.SetDataView
-- Decompile time: 0.35 ms

return require(script.Parent.Parent.Parent.Parent.Action)(
    "ScriptProfiler" .. script.Name,
    function(a1, a2) -- Line: 4
        return {isClient = a1, isFunctionsView = a2}
    end
)
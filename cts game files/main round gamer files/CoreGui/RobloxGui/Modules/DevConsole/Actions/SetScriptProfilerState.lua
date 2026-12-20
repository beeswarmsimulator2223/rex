-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Actions.SetScriptProfilerState
-- Decompile time: 0.31 ms

return require(script.Parent.Parent.Action)(
    script.Name,
    function(a1, a2, a3, a4, a5, a6) -- Line: 6
        return {
            isClientView = a1,
            usePercentages = a2,
            clientSessionState = a3,
            serverSessionState = a4,
            isExporting = a5,
            isShowingMobileSettings = a6,
        }
    end
)
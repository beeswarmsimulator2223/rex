-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Actions.SetSettings
-- Decompile time: 0.37 ms

return require(script.Parent.Parent.ActionCreator)(
    "SetSettings",
    function(a1) -- Line: 4
        return {
            preferredTransparency = a1.preferredTransparency,
            reducedMotion = a1.reducedMotion,
        }
    end
)
-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Flags.GetFIntFullscreenTitleBarTriggerDelayMillis
-- Decompile time: 0.60 ms

game:DefineFastInt("FullscreenTitleBarTriggerDelayMillis", 0)
return function() -- Line: 5
    local FastInt = game:GetFastInt("FullscreenTitleBarTriggerDelayMillis")

    if FastInt < 0 then
        FastInt = 0
    end

    return FastInt
end
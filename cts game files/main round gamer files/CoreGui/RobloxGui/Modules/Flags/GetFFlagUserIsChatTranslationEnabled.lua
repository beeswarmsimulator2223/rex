-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagUserIsChatTranslationEnabled
-- Decompile time: 0.38 ms

local success, err = pcall(function() -- Line: 1
    return UserSettings():IsUserFeatureEnabled("UserIsChatTranslationEnabled2")
end)
return function() -- Line: 5; upvalues: success (val), err (val)
    return success and err
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DictationCore.DictationCore.Dictation.disableDictationVoiceDetection
-- Decompile time: 0.35 ms

return function(a1) -- Line: 5; types: a1: userdata
    local success, err = pcall(function() -- Line: 6; upvalues: a1 (val)
        if not game:GetFastFlag("EnableManualVad") then
            return false
        end

        a1.DisableVoiceDetection = true

        return true
    end)
    return success and err
end
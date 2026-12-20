-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.finishDictationInput
-- Decompile time: 0.62 ms

return function(a1) -- Line: 1; types: a1: userdata?
    if a1 == nil then
        return false
    end

    local success, err = pcall(function() -- Line: 6; upvalues: a1 (val)
        if not game:GetFastFlag("EnableManualVad") then
            return false
        end

        a1.VoiceDetectedOverride = false
        a1.DisableVoiceDetection = true

        return true
    end)

    return success and err
end
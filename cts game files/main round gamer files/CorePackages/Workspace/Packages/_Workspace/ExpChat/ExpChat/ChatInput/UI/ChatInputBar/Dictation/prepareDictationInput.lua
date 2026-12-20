-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.prepareDictationInput
-- Decompile time: 0.73 ms

return function(a1) -- Line: 1; types: a1: userdata
    local success, err = pcall(function() -- Line: 2; upvalues: a1 (val)
        if not game:GetFastFlag("EnableManualVad") then
            return false
        end

        a1.VoiceDetectedOverride = true

        return true
    end)
    return success and err
end
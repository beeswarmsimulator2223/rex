-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.setDictationUsageType
-- Decompile time: 0.48 ms

return function(a1, a2) -- Line: 1; types: a1: userdata, a2: boolean
    return (pcall(function() -- Line: 3; upvalues: a1 (val), a2 (val)
        a1.UsageType = if not a2 then "dictation" else "continuous"
    end))
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.isFullyFilteredText
-- Decompile time: 0.50 ms

return function(a1, a2) -- Line: 7; types: a1: string, a2: string
    if a2 == a1 or string.find(a2, "#", 1, true) == nil then
        return false
    end

    return string.find(a2, "[^#%s]") == nil
end
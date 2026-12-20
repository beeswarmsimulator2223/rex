-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Conversation.getConversationDisplayTitle
-- Decompile time: 0.88 ms

return function(a1) -- Line: 1
    if a1 then
        local title = a1.title or a1.titleForViewer

        if title then
            return string.gsub(tostring(title), "\n", "")
        end
    end

    return ""
end
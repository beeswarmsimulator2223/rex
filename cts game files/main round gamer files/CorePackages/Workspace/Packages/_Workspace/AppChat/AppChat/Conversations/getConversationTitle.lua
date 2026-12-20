-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.getConversationTitle
-- Decompile time: 0.78 ms

return function(a1) -- Line: 1; types: a1: table?
    if a1 then
        local title = a1.title or a1.titleForViewer

        if title then
            return (string.gsub(tostring(title), "\n", ""))
        end
    end

    return ""
end
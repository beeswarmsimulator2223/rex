-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.Helpers.getMessageText
-- Decompile time: 0.44 ms

return function(a1, a2, a3) -- Line: 1; types: a1: boolean?, a2: string?, a3: string?
    if a2 ~= nil and a2 ~= "" then
        if a1 then
            return a2 or ""
        end

        return a3 or ""
    end

    return a3 or ""
end
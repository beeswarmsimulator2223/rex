-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.SelectChatMembers.Utils.searchFilterPredicate
-- Decompile time: 0.81 ms

return function(a1, a2) -- Line: 8; types: a2: table
    if a1 and a1 ~= "" then
        local displayName = a2.displayName

        if a2.alias ~= nil then
            displayName = displayName .. a2.alias
        end

        return string.find(string.lower(displayName), string.lower(a1), 1, true)
            ~= nil
    end

    return true
end
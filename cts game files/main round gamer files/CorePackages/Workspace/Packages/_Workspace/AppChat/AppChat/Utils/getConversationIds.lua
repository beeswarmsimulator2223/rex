-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getConversationIds
-- Decompile time: 0.41 ms

return function(a1) -- Line: 2; types: a1: table
    local v1 = {}

    for i, j in a1 do
        v1[i] = (tostring(j.id))
    end

    return v1
end
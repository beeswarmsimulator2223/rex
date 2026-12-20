-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.isUserChatEnabled
-- Decompile time: 0.59 ms

return function(a1) -- Line: 4; types: a1: string
    local v1 = true

    if string.sub(a1, 1, 7) ~= "Enabled" then
        v1 = a1 == "AllUsers"
    end

    return v1
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Users.getCombinedNameFromProfileNames
-- Decompile time: 0.71 ms

local AppChat = script:FindFirstAncestor("AppChat")
require(AppChat.Hooks.useProfileNames)

return function(a1, a2) -- Line: 7
    if a1 ~= nil and a2 ~= nil then
        local v1 = a1.namesByUserId[tostring(a2)]

        if v1 then
            return v1.combinedName
        end

        return nil
    end

    return nil
end
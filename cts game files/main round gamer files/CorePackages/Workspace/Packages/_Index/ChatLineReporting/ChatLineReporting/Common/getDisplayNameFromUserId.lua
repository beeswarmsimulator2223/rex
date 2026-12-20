-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Common.getDisplayNameFromUserId
-- Decompile time: 0.74 ms

local UserService = game:GetService("UserService")

function getDisplayNameFromUserId(a1) -- Line: 3; upvalues: UserService (val); types: a1: string
    local success, err = pcall(function() -- Line: 4; upvalues: UserService (upval), a1 (val)
        return UserService:GetUserInfosByUserIdsAsync({(tonumber(a1))})[1]
    end)

    if success then
        return err.DisplayName
    end

    return ""
end

return getDisplayNameFromUserId
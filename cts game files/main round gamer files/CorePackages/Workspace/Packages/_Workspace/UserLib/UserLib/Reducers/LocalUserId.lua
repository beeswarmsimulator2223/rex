-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Reducers.LocalUserId
-- Decompile time: 1.53 ms

local UserLib = script:FindFirstAncestor("UserLib")
local SetLocalUserId = require(UserLib.Actions.SetLocalUserId)

return function(a1, a2) -- Line: 5; upvalues: SetLocalUserId (val); types: a1: string?
    if a2.type == SetLocalUserId.name then
        return a2.userId
    end

    return a1 or ""
end
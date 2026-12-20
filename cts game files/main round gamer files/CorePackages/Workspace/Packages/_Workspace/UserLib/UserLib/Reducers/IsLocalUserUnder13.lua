-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Reducers.IsLocalUserUnder13
-- Decompile time: 0.83 ms

local UserLib = script:FindFirstAncestor("UserLib")
local SetLocalUserUnder13 = require(UserLib.Actions.SetLocalUserUnder13)

return function(a1, a2) -- Line: 4; upvalues: SetLocalUserUnder13 (val)
    local v1 = true

    if a1 ~= true then
        v1 = false
    end

    if a2.type == SetLocalUserUnder13.name then
        return a2.isUnder13
    end

    return v1
end
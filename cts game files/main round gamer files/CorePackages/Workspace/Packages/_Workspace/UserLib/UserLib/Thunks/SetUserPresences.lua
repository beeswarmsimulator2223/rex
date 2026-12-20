-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Thunks.SetUserPresences
-- Decompile time: 5.03 ms

local UserLib = script:FindFirstAncestor("UserLib")
local receiveUsersPresence = require(UserLib.Utils.receiveUsersPresence)

return function(a1) -- Line: 4; upvalues: receiveUsersPresence (val)
    return function(a1_2) -- Line: 5; upvalues: receiveUsersPresence (upval), a1 (val)
        receiveUsersPresence(a1, a1_2)
    end
end
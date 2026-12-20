-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserBlockingRodux.UserBlockingRodux.Reducers.UserBlockingReducer
-- Decompile time: 1.32 ms

local UserBlockingRodux = script:FindFirstAncestor("UserBlockingRodux")
local isBlockedByMe = require(UserBlockingRodux.Reducers.UserBlocking.isBlockedByMe)
local u10 = {isBlockedByMe = {}}

return function(a1) -- Line: 9; upvalues: isBlockedByMe (val), u10 (val)
    local u3 = isBlockedByMe(a1)
    return function(a1, a2) -- Line: 12; upvalues: u10 (upval), u3 (val)
        return {isBlockedByMe = u3((a1 or u10).isBlockedByMe, a2)}
    end
end
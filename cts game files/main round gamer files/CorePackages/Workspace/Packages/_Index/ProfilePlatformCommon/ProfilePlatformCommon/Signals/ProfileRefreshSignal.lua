-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfilePlatformCommon.ProfilePlatformCommon.Signals.ProfileRefreshSignal
-- Decompile time: 0.51 ms

local Parent = (script:FindFirstAncestor("ProfilePlatformCommon")).Parent
local v1, u12 = require(Parent.Signals).createSignal(0)

return {
    notifyProfileRefresh = function() -- Line: 7; upvalues: u12 (val)
        u12(os.clock())
    end,
    getProfileRefreshSignal = v1,
}
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.LocalUserIdStore.LocalUserIdStore.LocalUserIdStore
-- Decompile time: 0.40 ms

local Parent = (script:FindFirstAncestor("LocalUserIdStore")).Parent
local v1, u12 = require(Parent.Signals).createSignal("")

return {
    getCurrentUserId = v1,
    setCurrentUserId = u12,
    reset = function() -- Line: 26; upvalues: u12 (val)
        u12("")
    end,
}
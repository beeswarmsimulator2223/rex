-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.shouldSkipLegacyPasswordSaveEvent
-- Decompile time: 0.78 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local isIosAuthServiceEnabled = require(AuthCommon.Utils.isIosAuthServiceEnabled)

return function(a1) -- Line: 5; upvalues: isIosAuthServiceEnabled (val); types: a1: boolean
    return a1 and isIosAuthServiceEnabled()
end
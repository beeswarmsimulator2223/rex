-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.isIosAuthServiceEnabled
-- Decompile time: 0.84 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local AuthLocalStorageKeys = require(AuthCommon.Enums.AuthLocalStorageKeys)
local AppStorageService = game:GetService("AppStorageService")

return function() -- Line: 7; upvalues: AppStorageService (val), AuthLocalStorageKeys (val)
    return AppStorageService:GetItem(AuthLocalStorageKeys.IosAuthServiceEnabled) == "true"
end
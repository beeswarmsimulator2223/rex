-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Lib.CartIdService
-- Decompile time: 0.94 ms

local HttpService = game:GetService("HttpService")
local u8 = HttpService:GenerateGUID(false)

return {
    getCartId = function() -- Line: 5; upvalues: u8 (ref)
        return u8
    end,
    refreshCartId = function() -- Line: 9; upvalues: u8 (ref), HttpService (val)
        u8 = HttpService:GenerateGUID(false)
    end,
}
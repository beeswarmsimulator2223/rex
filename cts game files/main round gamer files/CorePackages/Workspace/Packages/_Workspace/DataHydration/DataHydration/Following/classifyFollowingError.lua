-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Following.classifyFollowingError
-- Decompile time: 0.88 ms

require(script.Parent.FollowingStoreTypes)

local FollowingUpdateErrorTypeEnum = require(script.Parent.FollowingUpdateErrorTypeEnum)
local u10 = {
    [2] = FollowingUpdateErrorTypeEnum.Blocked,
    [3] = FollowingUpdateErrorTypeEnum.Blocked,
    [8] = FollowingUpdateErrorTypeEnum.SelfFollow,
    [9] = FollowingUpdateErrorTypeEnum.FloodLimit,
    [14] = FollowingUpdateErrorTypeEnum.Captcha,
    [429] = FollowingUpdateErrorTypeEnum.FloodLimit,
    [503] = FollowingUpdateErrorTypeEnum.Unavailable,
}

return function(a1) -- Line: 19; upvalues: u10 (val), FollowingUpdateErrorTypeEnum (val)
    local responseCode = if type(a1) ~= "table" then nil else a1.responseCode
    local v1 = if type(responseCode) ~= "number" then nil else u10[responseCode]

    return {
        type = "error",
        errorType = if v1 == nil then FollowingUpdateErrorTypeEnum.NetworkError else v1,
        responseCode = responseCode,
    }
end
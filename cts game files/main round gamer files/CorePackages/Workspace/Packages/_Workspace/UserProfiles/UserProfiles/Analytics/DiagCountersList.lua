-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Analytics.DiagCountersList
-- Decompile time: 12.93 ms

local EventNames = require(script.Parent.EventNames)
local Parent = (script:FindFirstAncestor("UserProfiles")).Parent
local DiagEventTypes = require(Parent.SocialLuaAnalytics).Analytics.Enums.DiagEventTypes
local ErrorCodesForLogging = require(script.Parent.ErrorCodesForLogging)
local v1 = {}
v1[EventNames.UserProfilesRequestBegin] = {name = game:DefineFastString("UserProfilesRequestBegin", "UserProfilesRequestBegin")}
v1[EventNames.UserProfilesRequestSuccess] = {name = game:DefineFastString("UserProfilesRequestSuccess", "UserProfilesRequestSuccess")}
v1[EventNames.UserProfilesRequestFail] = {name = game:DefineFastString("UserProfilesRequestFail", "UserProfilesRequestFail")}
v1[EventNames.UserProfilesRequestFailAfterRetry] = {
    name = game:DefineFastString("UserProfilesRequestFailAfterRetry", "UserProfilesRequestFailAfterRetry"),
}
v1[EventNames.UserProfilesRequestSuccessAfterRetry] = {
    name = game:DefineFastString("UserProfilesRequestSuccessAfterRetry", "UserProfilesRequestSuccessAfterRetry"),
}
v1[EventNames.UserProfilesErrorCode] = {
    type = DiagEventTypes.Counter,
    name = function(a1) -- Line: 31; upvalues: EventNames (val), ErrorCodesForLogging (val)
        local v1 = tostring(a1.status)
        local UserProfilesErrorCode = EventNames.UserProfilesErrorCode

        if ErrorCodesForLogging[v1] then
            return UserProfilesErrorCode .. v1
        end

        return UserProfilesErrorCode .. "Other"
    end,
}
v1[EventNames.UserProfilesUnmountEarly] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("UserProfilesUnmountEarly", "UserProfilesUnmountEarly"),
}

return v1
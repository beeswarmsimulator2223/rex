-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.UserPicker.useUserProfileInfo
-- Decompile time: 1.36 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local UserProfile = require(Parent.DataHydration.UserProfile)

return function(a1) -- Line: 21; upvalues: React (val), UserProfile (val), SignalsReact (val); types: a1: number
    local v1 = {a1}
    local v2 = React.useMemo(
        function() -- Line: 22; upvalues: UserProfile (upval), a1 (val)
            return UserProfile.getAndFetchUserInfo(a1)
        end,
        v1
    )
    local v3 = SignalsReact.useSignalState(v2.info)
    v1 = SignalsReact.useSignalState(v2.status)

    return {
        displayName = if v3 == nil then "" else v3.displayName,
        username = if v3 == nil then "" else v3.username,
        hasVerifiedBadge = if v3 == nil then false else v3.hasVerifiedBadge,
        isLoading = v1 ~= "Ready",
    }
end
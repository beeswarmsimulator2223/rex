-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useCreatorVerified
-- Decompile time: 0.99 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local React = require(Parent.React)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local UserProfile = require(Parent.DataHydration.UserProfile)
local useSignalState = SignalsReact.useSignalState

return function(a1) -- Line: 21; upvalues: React (val), UserProfile (val), useSignalState (val); types: a1: number
    local v1 = {a1}
    local v2 = useSignalState(
        (React.useMemo(
            function() -- Line: 22; upvalues: UserProfile (upval), a1 (val)
                return UserProfile.getAndFetchUserInfo(a1).info
            end,
            v1
        ))
    )

    if v2 ~= nil then
        return v2.hasVerifiedBadge
    end

    return false
end
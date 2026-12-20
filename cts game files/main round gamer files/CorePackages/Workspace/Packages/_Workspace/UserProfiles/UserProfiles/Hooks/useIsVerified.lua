-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Hooks.useIsVerified
-- Decompile time: 17.92 ms

local UserProfiles = script:FindFirstAncestor("UserProfiles")
local Parent = UserProfiles.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local FFlagEnableVerifiedBadgeStore = require(Parent.SharedFlags).FFlagEnableVerifiedBadgeStore
local UserProfileStore = require(UserProfiles.Stores.UserProfileStore)
local createComputed = Signals.createComputed

local function createIsVerifiedGetter(a1)
    -- Line: 16
    -- upvalues: FFlagEnableVerifiedBadgeStore (val), createComputed (val), UserProfileStore (val)
    -- types: a1: string?
    if FFlagEnableVerifiedBadgeStore and a1 ~= nil and a1 ~= "" then
        local u8 = (UserProfileStore.get()).fetchNamesByUserIds({a1})
        return createComputed(function(a1) -- Line: 25; upvalues: u8 (val)
            local success, err = pcall(u8, a1)

            if success and err.status == "success" then
                local v1 = #err.data

                if v1 > 0 then
                    v1 = err.data[1]

                    if v1.getIsVerified ~= nil then
                        return v1.getIsVerified(a1)
                    end
                end
            end

            return false
        end)
    end

    return createComputed(function() -- Line: 18
        return false
    end)
end

return function(a1)
    -- Line: 37
    -- upvalues: React (val), createIsVerifiedGetter (val), useSignalState (val)
    -- types: a1: string?
    return useSignalState(
        (React.useMemo(
            function() -- Line: 38; upvalues: createIsVerifiedGetter (upval), a1 (val)
                return createIsVerifiedGetter(a1)
            end,
            {a1}
        ))
    )
end
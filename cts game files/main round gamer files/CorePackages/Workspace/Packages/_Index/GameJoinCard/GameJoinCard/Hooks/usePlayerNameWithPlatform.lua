-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Hooks.usePlayerNameWithPlatform
-- Decompile time: 3.18 ms

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local UserProfiles = require(Parent.UserProfiles)
local SharedFlags = require(Parent.SharedFlags)
local FFlagSocialCarouselUseProfileStore = SharedFlags.FFlagSocialCarouselUseProfileStore
local FFlagUserProfilePlatformProfile = SharedFlags.FFlagUserProfilePlatformProfile

return function(a1)
    -- Line: 19
    -- upvalues: FFlagSocialCarouselUseProfileStore (val), React (val), UserProfiles (val)
    -- upvalues: FFlagUserProfilePlatformProfile (val), Signals (val), SignalsReact (val)
    -- types: a1: string
    local v1, v2, v3, v4

    if not FFlagSocialCarouselUseProfileStore then
        local u53 = UserProfiles.Hooks.useUserProfilesFetch({
            userIds = {a1},
            query = UserProfiles.Queries.userProfilesDisplayUserPlatformNamesByUserIds,
        })
        local useMemo_5 = React.useMemo
        v4 = {u53.data, a1}
        v1 = useMemo_5(
            function() -- Line: 66; upvalues: u53 (val), UserProfiles (upval), a1 (val)
                if not u53.data then
                    return nil
                end

                return UserProfiles.Selectors.getCombinedNameFromId(u53.data, a1)
            end,
            v4
        )
        local useMemo_6 = React.useMemo
        v4 = {u53.data, a1}
        v2 = useMemo_6(
            function() -- Line: 73; upvalues: u53 (val), UserProfiles (upval), a1 (val)
                if not u53.data then
                    return nil
                end

                return UserProfiles.Selectors.getPlatformNameFromId(u53.data, a1)
            end,
            v4
        )
        local useMemo_7 = React.useMemo
        v4 = {u53.data, a1}
        v3 = useMemo_7(
            function() -- Line: 80; upvalues: u53 (val), UserProfiles (upval), a1 (val)
                if not u53.data then
                    return nil
                end

                return UserProfiles.Selectors.getPlatformProfileIdFromId(u53.data, a1)
            end,
            v4
        )
    else
        local v5 = {a1}
        local u10 = React.useMemo(
            function() -- Line: 23; upvalues: UserProfiles (upval), a1 (val), FFlagUserProfilePlatformProfile (upval)
                return (UserProfiles.Stores.UserProfileStore.get()).fetchNamesByUserIds(
                    {a1},
                    nil,
                    FFlagUserProfilePlatformProfile
                )
            end,
            v5
        )
        v4 = {u10}
        local v6 = React.useMemo(
            function() -- Line: 29; upvalues: Signals (upval), u10 (val)
                return Signals.createComputed(function(a1) -- Line: 30; upvalues: u10 (upval)
                    local v1 = u10(a1)
                    local data = v1 and v1.data and v1.data[1]

                    if data and data.names then
                        return (data.names.getCombinedName(a1))
                    end

                    return nil
                end)
            end,
            v4
        )
        local v7 = {u10}
        v5 = React.useMemo(
            function() -- Line: 37; upvalues: Signals (upval), u10 (val)
                return Signals.createComputed(function(a1) -- Line: 38; upvalues: u10 (upval)
                    local v1 = u10(a1)
                    local data = v1 and v1.data and v1.data[1]

                    if data and data.names then
                        return (data.names.getPlatformName(a1))
                    end

                    return nil
                end)
            end,
            v7
        )
        local v8 = {u10}
        v4 = React.useMemo(
            function() -- Line: 45; upvalues: Signals (upval), u10 (val)
                return Signals.createComputed(function(a1) -- Line: 46; upvalues: u10 (upval)
                    local v1 = u10(a1)
                    local data = v1 and v1.data and v1.data[1]

                    if data then
                        return (data.getPlatformProfileId(a1))
                    end

                    return nil
                end)
            end,
            v8
        )
        v1 = SignalsReact.useSignalState(v6)
        v2 = SignalsReact.useSignalState(v5)
        v3 = SignalsReact.useSignalState(v4)
    end

    if v3 == "" then
        v3 = nil
    end

    return {combinedName = v1, platformName = v2, platformProfileId = v3}
end
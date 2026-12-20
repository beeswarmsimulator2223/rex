-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Hooks.usePlayerName
-- Decompile time: 1.87 ms

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local UserProfiles = require(Parent.UserProfiles)
local SharedFlags = require(Parent.SharedFlags)
local FFlagSocialCarouselUseProfileStore = SharedFlags.FFlagSocialCarouselUseProfileStore
local FFlagUserProfilePlatformProfile = SharedFlags.FFlagUserProfilePlatformProfile

return function(a1)
    -- Line: 13
    -- upvalues: FFlagSocialCarouselUseProfileStore (val), React (val), UserProfiles (val), Signals (val)
    -- upvalues: SignalsReact (val), FFlagUserProfilePlatformProfile (val)
    -- types: a1: string
    if FFlagSocialCarouselUseProfileStore then
        local v1 = {a1}
        local u7 = React.useMemo(
            function() -- Line: 15; upvalues: UserProfiles (upval), a1 (val)
                return (UserProfiles.Stores.UserProfileStore.get()).fetchNamesByUserIds({a1})
            end,
            v1
        )
        local v2 = {u7}

        return SignalsReact.useSignalState(
            (React.useMemo(
                function() -- Line: 19; upvalues: Signals (upval), u7 (val)
                    return Signals.createComputed(function(a1) -- Line: 20; upvalues: u7 (upval)
                        local v1 = u7(a1)
                        local data = v1 and v1.data and v1.data[1]

                        if data and data.names then
                            return (data.names.getCombinedName(a1))
                        end

                        return nil
                    end)
                end,
                v2
            ))
        )
            or ""
    end

    local useUserProfilesFetch = UserProfiles.Hooks.useUserProfilesFetch
    local v3 = {userIds = {a1}}
    local userProfilesCombinedNameByUserIds = if not FFlagUserProfilePlatformProfile then
        UserProfiles.Queries.userProfilesCombinedAndPlatformByUserIds
    else
        UserProfiles.Queries.userProfilesCombinedNameByUserIds
    v3.query = userProfilesCombinedNameByUserIds
    local u35 = useUserProfilesFetch(v3)

    return React.useMemo(
        function() -- Line: 37; upvalues: u35 (val), UserProfiles (upval), a1 (val)
            if not u35.data then
                return ""
            end

            return UserProfiles.Selectors.getCombinedNameFromId(u35.data, a1) or ""
        end,
        {u35.data, a1}
    )
end
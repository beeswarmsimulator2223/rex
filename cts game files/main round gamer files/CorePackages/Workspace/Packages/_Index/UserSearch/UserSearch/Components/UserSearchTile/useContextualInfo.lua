-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Components.UserSearchTile.useContextualInfo
-- Decompile time: 8.67 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useRelationshipSelector = require(script.Parent.useRelationshipSelector)

require(UserSearch.Common.LocalTypes)
require(Parent.GraphQLServer)

local Images = require(Parent.UIBlox).App.ImageSet.Images
local SocialCommon = require(Parent.SocialCommon)
local useMutualFriendsText = SocialCommon.Hooks.useMutualFriendsText
local ContextualInfoTypes = SocialCommon.Enums.ContextualInfoTypes
local PresenceType = require(UserSearch.Rodux.RoduxPresence).Enums.PresenceType
local FFlagUserSearchPresenceStoreMigration = require(UserSearch.Flags.FFlagUserSearchPresenceStoreMigration)
local PresenceType_2 = if not FFlagUserSearchPresenceStoreMigration then
    nil
else
    require(Parent.DataHydration).Presence.PresenceEnums.PresenceType
local FFlagUserSearchUsePreviousUsernameMatch = require(Parent.SharedFlags).FFlagUserSearchUsePreviousUsernameMatch
local FFlagUserSearchUseThisIsYou = require(Parent.SharedFlags).FFlagUserSearchUseThisIsYou
local FFlagUserSearchClassmatesInsight = (require(Parent.SharedFlags)).FFlagUserSearchClassmatesInsight
local u67 = Images["icons/status/player/friend"]
local u68 = Images["icons/status/player/following"]

local function u69(a1, a2) -- Line: 35; types: a2: string
    if a1 and #a1 ~= 0 then
        local v1 = #a1

        for i = 1, v1 do
            if (string.lower(a1[i])) == string.lower(a2) then
                return a1[i]
            end
        end

        return false
    end

    return false
end

return function(a1)
    -- Line: 65
    -- upvalues: useRelationshipSelector (val), useLocalization (val), FFlagUserSearchUseThisIsYou (val)
    -- upvalues: FFlagUserSearchClassmatesInsight (val), useMutualFriendsText (val), ContextualInfoTypes (val)
    -- upvalues: FFlagUserSearchUsePreviousUsernameMatch (val), u69 (val), FFlagUserSearchPresenceStoreMigration (val)
    -- upvalues: PresenceType_2 (val), PresenceType (val), u67 (val), u68 (val)
    -- types: a1: table
    local v1
    local v2 = useRelationshipSelector(a1.userId)
    local shouldUseCompactTiles_2 = a1.shouldUseCompactTiles
    local shouldUseCompactTiles = a1.shouldUseCompactTiles
    local v3 = useLocalization({
        newUsername = "Feature.PlayerSearchResults.Label.NewUsername",
        frequents = "Feature.Friends.Label.Frequent",
        youAreFriends = if not shouldUseCompactTiles_2 then "Feature.PlayerSearchResults.Label.YouAreFriends" else nil,
        youAreFollowing = if not shouldUseCompactTiles_2 then "Feature.PlayerSearchResults.Label.YouAreFollowing" else nil,
        thisIsYou = if not FFlagUserSearchUseThisIsYou then
            if not shouldUseCompactTiles_2 then "Feature.PlayerSearchResults.Label.ThisIsYou" else nil
        else
            "Feature.PlayerSearchResults.Label.ThisIsYou",
        friend = if not shouldUseCompactTiles_2 then nil else "Feature.Friends.Label.Friend",
        following = if not shouldUseCompactTiles_2 then nil else "Feature.Friends.Label.Following",
        you = if not shouldUseCompactTiles_2 then nil else "Feature.PlayerSearchResults.Label.You",
        classmates = if not FFlagUserSearchClassmatesInsight then nil else "Feature.Schools.Label.Classmates",
    })
    local profileInsight = a1.profileInsight
    local v4 = profileInsight and profileInsight.mutualFriends and #profileInsight.mutualFriends
        or 0
    local v5 = useMutualFriendsText(v4)

    if v2.isMyself then
        local v6 = {}
        local thisIsYou = if not FFlagUserSearchUseThisIsYou then
            if not shouldUseCompactTiles_2 then v3.thisIsYou else v3.you
        else
            v3.thisIsYou
        v6.text = thisIsYou

        return v6, ContextualInfoTypes.IsMyself
    end

    local isPreviousUsernameMatch = if not FFlagUserSearchUsePreviousUsernameMatch then
        u69(a1.previousUsernames, a1.searchKeyword)
    else
        a1.isPreviousUsernameMatch

    if isPreviousUsernameMatch then
        return {text = v3.newUsername}, ContextualInfoTypes.PreviousUsername
    end

    if v2.status == Enum.FriendStatus.Friend then
        if a1.shouldUseCompactTiles then
            local userPresence = if not FFlagUserSearchPresenceStoreMigration then
                a1.userPresence
                    and a1.userPresence.userPresenceType == PresenceType.InGame
            else
                a1.userPresence
                    and a1.userPresence.userPresenceType == PresenceType_2.InGame

            if userPresence
                and a1.userPresence
                and a1.userPresence.lastLocation
                and a1.userPresence.universeId then
                return {text = a1.userPresence.lastLocation}, ContextualInfoTypes.ExperienceLastLocation
            end
        end

        v1 = {}
        local friend = if not shouldUseCompactTiles_2 then v3.youAreFriends else v3.friend
        v1.text = friend
        v1.icon = if not shouldUseCompactTiles then u67 else nil

        return v1, ContextualInfoTypes.Friend
    end

    if v2.following == true then
        v1 = {}
        local following = if not shouldUseCompactTiles_2 then v3.youAreFollowing else v3.following
        v1.text = following
        v1.icon = if not shouldUseCompactTiles then u68 else nil

        return v1, ContextualInfoTypes.Following
    end

    if profileInsight then
        if v4 > 0 then
            return {text = v5, icon = if not shouldUseCompactTiles then u67 else nil},
                ContextualInfoTypes.MutualFriends
        end

        if profileInsight.isOfflineFrequents then
            return {text = v3.frequents}, ContextualInfoTypes.Frequents
        end
    end

    if FFlagUserSearchClassmatesInsight and profileInsight and profileInsight.isClassmate then
        return {text = v3.classmates}, ContextualInfoTypes.Classmates
    end

    return nil, nil
end
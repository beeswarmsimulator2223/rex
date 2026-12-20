-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.ContextualInformation.ContextualMutualFriends
-- Decompile time: 7.21 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local PlayerContext = UIBlox.App.Indicator.PlayerContext
local UserProfiles = require(Parent.UserProfiles)

local function truncateSomeNames(a1, a2) -- Line: 29; types: a1: string, a2: table
    if a2.shouldTruncateLongNames and #a1 >= 13 then
        return string.format("%s%s", string.sub(a1, 1, 12), "…")
    end

    return a1
end

local function getNamesListText(a1, a2)
    -- Line: 36
    -- upvalues: Cryo (val), truncateSomeNames (val)
    -- types: a1: table, a2: table
    local v1 = {}

    for i = 1, (math.min(#a1, 3)) do
        table.insert(v1, a1[i])
    end

    return table.concat(
        Cryo.List.map(
            v1,
            function(a1) -- Line: 44; upvalues: truncateSomeNames (upval), a2 (val)
                return truncateSomeNames(a1, a2)
            end
        ),
        ", "
    )
end

local function getOthersText(a1, a2, a3) -- Line: 51; types: a1: number, a2: number, a3: table
    local oneMutualFriendText = a3.oneMutualFriendText
    local pluralMutualFriendsText = a3.pluralMutualFriendsText
    local oneOtherMutualFriendText = a3.oneOtherMutualFriendText
    local pluralOtherMutualFriendsText = a3.pluralOtherMutualFriendsText

    if a1 == 1 then
        return oneMutualFriendText
    end

    if a1 <= 3 then
        return pluralMutualFriendsText
    end

    local v1 = a1 - a2

    return (("+ %* %*"):format(v1, if v1 ~= 1 then pluralOtherMutualFriendsText else oneOtherMutualFriendText))
end

local function getText(a1, a2, a3, a4)
    -- Line: 74
    -- upvalues: getNamesListText (val)
    -- types: a1: number, a2: table, a3: table
    local v1
    local v2 = getNamesListText(a2, a3)
    local v3 = math.min(#a2, 3)
    local oneMutualFriendText = a4.oneMutualFriendText
    local pluralMutualFriendsText = a4.pluralMutualFriendsText
    local oneOtherMutualFriendText = a4.oneOtherMutualFriendText
    local pluralOtherMutualFriendsText = a4.pluralOtherMutualFriendsText

    if a1 == 1 then
        v1 = oneMutualFriendText
    elseif not (a1 <= 3) then
        local v4 = a1 - v3
        v1 = ("+ %* %*"):format(v4, if v4 ~= 1 then pluralOtherMutualFriendsText else oneOtherMutualFriendText)
    else
        v1 = pluralMutualFriendsText
    end

    return (("%* %*"):format(v2, v1))
end

return function(a1)
    -- Line: 83
    -- upvalues: useLocalization (val), TextKeys (val), Cryo (val), UserProfiles (val), getNamesListText (val)
    -- upvalues: React (val), PlayerContext (val), Images (val)
    -- types: a1: table
    local v1
    local v2 = useLocalization({
        oneMutualFriendText = TextKeys.OneMutualFriend,
        pluralMutualFriendsText = TextKeys.PluralMutualFriends,
        oneOtherMutualFriendText = TextKeys.OneOtherMutualFriend,
        pluralOtherMutualFriendsText = TextKeys.PluralOtherMutualFriends,
    })
    local mutualFriendsCount = a1.mutualFriendsCount
    local v3 = Cryo.List.map(
        a1.mutualFriends,
        function(a1) -- Line: 93
            return (tostring(a1))
        end
    )
    local v4 = UserProfiles.Hooks.useUserProfilesFetch({userIds = v3, query = UserProfiles.Queries.userProfilesCombinedNameByUserIds})
    local v5 = {}
    local v6 = ""
    local v7 = #a1.mutualFriends

    if v4.data then
        for i, v in ipairs(v3) do
            v1 = UserProfiles.Selectors.getCombinedNameFromId(v4.data, v)
            v6 = v6 .. v1

            if i ~= v7 then
                v6 = v6 .. ", "
            end

            v5[i] = v1
        end
    end

    local v8 = getNamesListText(
        v5,
        {shouldTruncateLongNames = mutualFriendsCount > 1}
    )
    local v9 = math.min(#v5, 3)
    local oneMutualFriendText = v2.oneMutualFriendText
    local pluralMutualFriendsText = v2.pluralMutualFriendsText
    local oneOtherMutualFriendText = v2.oneOtherMutualFriendText
    local pluralOtherMutualFriendsText = v2.pluralOtherMutualFriendsText

    if mutualFriendsCount == 1 then
        v1 = oneMutualFriendText
    elseif not (mutualFriendsCount <= 3) then
        local v10 = mutualFriendsCount - v9
        v1 = ("+ %* %*"):format(v10, if v10 ~= 1 then pluralOtherMutualFriendsText else oneOtherMutualFriendText)
    else
        v1 = pluralMutualFriendsText
    end

    return React.createElement(
        PlayerContext,
        {
            textHeight = 30,
            icon = Images["icons/status/player/friend"],
            text = ("%* %*"):format(v8, v1),
        }
    )
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Hooks.useContextualInfoFromSource
-- Decompile time: 4.32 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local Localization = require(Parent.Localization)
local SocialCommon = require(Parent.SocialCommon)
local Enums = require(UserList.Common.Enums)

require(UserList.Common.Types)

local TextKeys = require(UserList.Common.TextKeys)
local escapeRichText = require(UserList.Common.escapeRichText)
local useLocalization = Localization.Hooks.useLocalization
local getMutualFriendsText = SocialCommon.Utils.getMutualFriendsText
local ContextInfoTypes = Enums.ContextInfoTypes

local function isEmpty(a1) -- Line: 20; types: a1: string?
    local v1 = true

    if a1 ~= nil then
        v1 = a1 == ""
    end

    return v1
end

local u37 = {}

u37[ContextInfoTypes.MutualFriends] = function(a1) -- Line: 25; upvalues: TextKeys (val)
    return {TextKeys.MutualFriends, numConnections = a1.mutualFriendsCount or 0}
end

u37[ContextInfoTypes.HaveContact] = function(a1) -- Line: 28; upvalues: TextKeys (val), escapeRichText (val)
    local contactName = a1.contactName
    local v1 = true

    if contactName ~= nil then
        v1 = contactName == ""
    end

    if v1 then
        return nil
    end

    return {TextKeys.FromContactName, contactName = escapeRichText(a1.contactName)}
end

u37[ContextInfoTypes.FromCI] = function() -- Line: 33; upvalues: TextKeys (val)
    return TextKeys.FoundFromContactImporter
end

u37[ContextInfoTypes.FromQR] = function() -- Line: 36; upvalues: TextKeys (val)
    return TextKeys.FoundThroughQRCode
end

u37[ContextInfoTypes.FromExperience] = function(a1) -- Line: 39; upvalues: TextKeys (val), escapeRichText (val)
    local sentFromExperienceName = a1.sentFromExperienceName
    local v1 = true

    if sentFromExperienceName ~= nil then
        v1 = sentFromExperienceName == ""
    end

    if v1 then
        return nil
    end

    return {
        TextKeys.SentFromExperience,
        gameName = escapeRichText(a1.sentFromExperienceName),
    }
end

u37[ContextInfoTypes.OffNetworkFriendRequest] = function() -- Line: 44; upvalues: TextKeys (val)
    return TextKeys.ConnectionRequest
end

u37[ContextInfoTypes.NewFriend] = function() -- Line: 47; upvalues: TextKeys (val)
    return TextKeys.NewFriend
end

u37[ContextInfoTypes.SchoolMemberList] = function() -- Line: 50; upvalues: TextKeys (val)
    return TextKeys.Classmates
end

u37[ContextInfoTypes.FollowingUser] = function() -- Line: 53; upvalues: TextKeys (val)
    return TextKeys.YouAreFollowing
end

u37[ContextInfoTypes.FollowingMe] = function() -- Line: 56; upvalues: TextKeys (val)
    return TextKeys.FollowsYou
end

return function(a1)
    -- Line: 61
    -- upvalues: u37 (val), ContextInfoTypes (val), useLocalization (val), TextKeys (val), getMutualFriendsText (val)
    -- upvalues: React (val)
    local type = if not a1 then nil else a1.type
    local v1 = if not type then nil else u37[type]
    local v2 = type == ContextInfoTypes.MutualFriends
    local v3 = a1 and a1.mutualFriendsCount or 0
    local v4 = {text = if not a1 then nil else if not v1 then nil else v1(a1)}
    v4.singularMutualFriend = if not v2 then nil else TextKeys.MutualFriend
    local v5 = useLocalization(v4)
    local text = if not v2 then
        v5.text
    else
        getMutualFriendsText({
            mutualFriendsCount = v3,
            localized = {
                mutualConnections = v5.text,
                singularMutualConnection = v5.singularMutualFriend,
            },
        })

    return React.useMemo(
        function() -- Line: 81; upvalues: text (val)
            if text ~= nil and text ~= "" then
                return {text = text}
            end

            return nil
        end,
        {text}
    )
end
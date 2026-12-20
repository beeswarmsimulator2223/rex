-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedFriendCandidates.TrustedFriendCandidates.Components.TrustedFriendCandidateRow.getCandidateContextText
-- Decompile time: 2.83 ms

local Parent = script:FindFirstAncestor("TrustedFriendCandidates").Parent
local ProfileInsights = require(Parent.ProfileInsights)
local SocialCommon = require(Parent.SocialCommon)
local getMutualFriendsText = SocialCommon.Utils.getMutualFriendsText
local getFriendRequestOriginText = ProfileInsights.Formatters.getFriendRequestOriginText
local ContextualInfoTypes = SocialCommon.Enums.ContextualInfoTypes

return function(a1, a2)
    -- Line: 21
    -- upvalues: getMutualFriendsText (val), ContextualInfoTypes (val), getFriendRequestOriginText (val)
    local rankedInsightKeys = if not a1 then nil else a1.rankedInsightKeys
    local v1 = if not rankedInsightKeys then nil else rankedInsightKeys[1]

    if a1 ~= nil and v1 ~= nil then
        local v2

        if v1 == "mutualFriends" then
            v2 = #a1.mutualFriends

            if v2 > 0 then
                return (getMutualFriendsText({mutualFriendsCount = v2, localized = a2})),
                    ContextualInfoTypes.MutualFriends
            end

            return nil, nil
        end

        if v1 == "friendRequestOriginSource" then
            v2 = getFriendRequestOriginText(a1.friendRequestOriginSource, a2)

            if v2 then
                return v2, ContextualInfoTypes.FriendRequestOrigin
            end
        end

        return nil, nil
    end

    return nil, nil
end
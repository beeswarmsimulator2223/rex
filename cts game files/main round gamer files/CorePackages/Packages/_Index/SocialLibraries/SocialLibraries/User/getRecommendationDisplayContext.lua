-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.User.getRecommendationDisplayContext
-- Decompile time: 1.98 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local RecommendationContextType = require(SocialLibraries.dependencies).RoduxFriends.Enums.RecommendationContextType

local function v1(a1) -- Line: 49; types: a1: table
    if a1.mutualFriendsCount then
        return a1.mutualFriendsCount
    end

    return a1.mutualFriendsList and #a1.mutualFriendsList or 0
end

return function(a1) -- Line: 55; upvalues: RecommendationContextType (val); types: a1: table
    local mutualFriendsCount
    local v1 = nil
    local v2 = nil
    local v3 = nil
    local v4 = a1.contextType and a1.contextType.rawValue() or nil

    if a1.mutualFriendsCount then
        mutualFriendsCount = a1.mutualFriendsCount
    elseif not a1.mutualFriendsList then
        mutualFriendsCount = 0
    else
        mutualFriendsCount = #a1.mutualFriendsList

        if not mutualFriendsCount then
            mutualFriendsCount = 0
        end
    end

    if v4 ~= RecommendationContextType.MutualFriends.rawValue() then
        if v4 == RecommendationContextType.Frequents.rawValue() then
            v2 = "Feature.Friends.Label.Frequent"
        end
    elseif mutualFriendsCount > 0 then
        function v3(a1) -- Line: 65; upvalues: mutualFriendsCount (val)
            if a1 then
                return (tostring(mutualFriendsCount)) .. " " .. string.lower(a1)
            end

            return nil
        end

        v2 = if mutualFriendsCount ~= 1 then
            "Feature.Friends.Label.MutualFriends"
        else
            "Feature.Friends.Label.SingularMutualFriend"
        v1 = {path = "icons/status/player/friend"}
    elseif v4 == RecommendationContextType.Frequents.rawValue() then
        v2 = "Feature.Friends.Label.Frequent"
    end

    return {icon = v1, label = {formatter = v3, textKey = v2}}
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Utils.getRecommendationContextualInfoDisplay
-- Decompile time: 4.70 ms

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local getMutualFriendsText = require(SocialCommon.Utils.getMutualFriendsText)
local RecommendationContextType = require(SocialCommon.Enums.RecommendationContextType)
local FFlagShowClassmatesOnPYMK = require(Parent.SharedFlags.FFlagShowClassmatesOnPYMK)
local FFlagProfilePlatformSeededPymk = require(Parent.SharedFlags).FFlagProfilePlatformSeededPymk
local Images = (require(Parent.UIBlox)).App.ImageSet.Images

return function(a1)
    -- Line: 47
    -- upvalues: FFlagProfilePlatformSeededPymk (val), RecommendationContextType (val), Images (val)
    -- upvalues: getMutualFriendsText (val), FFlagShowClassmatesOnPYMK (val)
    -- types: a1: table
    local connectionRequests = nil
    local v1 = nil
    local contextType = a1.recommendation.contextType
        and a1.recommendation.contextType.rawValue()
    local v2 = a1.recommendation.mutualFriendsCount or 0

    if a1.recommendation.hasIncomingFriendRequest then
        connectionRequests = a1.localized.connectionRequests
        v1 = nil
    end

    if not FFlagProfilePlatformSeededPymk then
        if contextType == RecommendationContextType.Contacts.rawValue() then
            connectionRequests = a1.localized.contacts
        elseif contextType ~= RecommendationContextType.MutualFriends.rawValue() then
            if contextType == RecommendationContextType.Frequents.rawValue() then
                connectionRequests = a1.localized.frequents
            elseif FFlagShowClassmatesOnPYMK
                and contextType == RecommendationContextType.Classmates.rawValue() then
                connectionRequests = a1.localized.classmates
            end
        elseif v2 > 0 then
            connectionRequests = getMutualFriendsText({
                mutualFriendsCount = v2,
                localized = {
                    mutualConnections = a1.localized.mutualConnections,
                    singularMutualConnection = a1.localized.singularMutualConnection,
                },
            })
            v1 = Images["icons/status/player/friend"]
        elseif contextType == RecommendationContextType.Frequents.rawValue() then
            connectionRequests = a1.localized.frequents
        elseif FFlagShowClassmatesOnPYMK
            and contextType == RecommendationContextType.Classmates.rawValue() then
            connectionRequests = a1.localized.classmates
        end
    elseif contextType == RecommendationContextType.FriendOfSeed.rawValue() then
        connectionRequests = a1.localized.friendOfSeed
        v1 = Images["icons/status/player/friend"]
    elseif contextType == RecommendationContextType.Contacts.rawValue() then
        connectionRequests = a1.localized.contacts
    elseif contextType ~= RecommendationContextType.MutualFriends.rawValue() then
        if contextType == RecommendationContextType.Frequents.rawValue() then
            connectionRequests = a1.localized.frequents
        elseif FFlagShowClassmatesOnPYMK
            and contextType == RecommendationContextType.Classmates.rawValue() then
            connectionRequests = a1.localized.classmates
        end
    elseif v2 > 0 then
        connectionRequests = getMutualFriendsText({
            mutualFriendsCount = v2,
            localized = {
                mutualConnections = a1.localized.mutualConnections,
                singularMutualConnection = a1.localized.singularMutualConnection,
            },
        })
        v1 = Images["icons/status/player/friend"]
    elseif contextType == RecommendationContextType.Frequents.rawValue() then
        connectionRequests = a1.localized.frequents
    elseif FFlagShowClassmatesOnPYMK and contextType == RecommendationContextType.Classmates.rawValue() then
        connectionRequests = a1.localized.classmates
    end

    return {text = connectionRequests, icon = v1}
end
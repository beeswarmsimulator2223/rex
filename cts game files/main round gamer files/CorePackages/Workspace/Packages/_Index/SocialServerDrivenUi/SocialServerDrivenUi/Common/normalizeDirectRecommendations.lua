-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Common.normalizeDirectRecommendations
-- Decompile time: 3.87 ms

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
require(Parent.PYMKCarousel)

local FriendsRecommendations = require(Parent.DataHydration.FriendsRecommendations)
local ContextType = FriendsRecommendations.Enums.ContextType
local FFlagShowClassmatesOnPYMK = require(Parent.SharedFlags.FFlagShowClassmatesOnPYMK)
local FFlagProfilePlatformSeededPymk = (require(Parent.SharedFlags)).FFlagProfilePlatformSeededPymk
local RecommendationType = FriendsRecommendations.FriendRecommendations.RecommendationType

return function(a1, a2)
    -- Line: 22
    -- upvalues: RecommendationType (val), ContextType (val), FFlagShowClassmatesOnPYMK (val)
    -- upvalues: FFlagProfilePlatformSeededPymk (val)
    -- types: a1: table, a2: table
    local MutualFriends, v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        v1 = a2[j.id]

        if v1 ~= nil then
            if v1.recommendationType == RecommendationType.User then
                v2 = v1.mutualFriendsCount or 0
                MutualFriends = if v1.contextType ~= ContextType.MutualFriends then
                    if v1.contextType ~= ContextType.Frequents then
                        if not FFlagShowClassmatesOnPYMK then
                            if not FFlagProfilePlatformSeededPymk then
                                ContextType.None
                            else
                                if v1.contextType ~= ContextType.FriendOfSeed then
                                    ContextType.None
                                else
                                    ContextType.FriendOfSeed
                        else
                            if v1.contextType ~= ContextType.Classmates then
                                if not FFlagProfilePlatformSeededPymk then
                                    ContextType.None
                                else
                                    if v1.contextType ~= ContextType.FriendOfSeed then
                                        ContextType.None
                                    else
                                        ContextType.FriendOfSeed
                            else
                                ContextType.Classmates
                    else
                        ContextType.Frequents
                else
                    if not (v2 > 0) then
                        if v1.contextType ~= ContextType.Frequents then
                            if not FFlagShowClassmatesOnPYMK then
                                if not FFlagProfilePlatformSeededPymk then
                                    ContextType.None
                                else
                                    if v1.contextType ~= ContextType.FriendOfSeed then
                                        ContextType.None
                                    else
                                        ContextType.FriendOfSeed
                            else
                                if v1.contextType ~= ContextType.Classmates then
                                    if not FFlagProfilePlatformSeededPymk then
                                        ContextType.None
                                    else
                                        if v1.contextType ~= ContextType.FriendOfSeed then
                                            ContextType.None
                                        else
                                            ContextType.FriendOfSeed
                                else
                                    ContextType.Classmates
                        else
                            ContextType.Frequents
                    else
                        ContextType.MutualFriends

                table.insert(
                    v3,
                    {
                        id = j.id,
                        rank = j.rank,
                        contextType = MutualFriends,
                        mutualFriendsCount = v2,
                        hasIncomingFriendRequest = j.hasPendingFriendRequest,
                    }
                )
            elseif v1.recommendationType == RecommendationType.Contact then
                table.insert(
                    v3,
                    {
                        mutualFriendsCount = 0,
                        id = j.id,
                        rank = j.rank,
                        contextType = ContextType.Contacts,
                        hasIncomingFriendRequest = j.hasPendingFriendRequest,
                        entityDisplayName = v1.contactName,
                        thumbnailEntities = {
                            avatarImageUrl = v1.avatarThumbnailUrl,
                            headshotImageUrl = v1.headshotThumbnailUrl,
                        },
                    }
                )
            end
        end
    end

    return v3
end
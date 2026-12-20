-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.resolvers.ProfileInsightsResolver
-- Decompile time: 12.82 ms

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local HttpService = game:GetService("HttpService")
local Cryo = require(Parent.Cryo)

require(script.Parent.Parent.generatedTypes)
require(Parent.LuauPolyfill)

local ProfileInsightsConnector = require(script.Parent.Parent.connectors.ProfileInsightsConnector)
local findProfileInsightsByUserIds = ProfileInsightsConnector.findProfileInsightsByUserIds
local findProfileInsightsByUserIdsFeed = ProfileInsightsConnector.findProfileInsightsByUserIdsFeed
local FFlagPlayerSearchEnableOnlineFrequents = require(Parent.SharedFlags).FFlagPlayerSearchEnableOnlineFrequents

local function v1(a1, a2) -- Line: 25; types: a2: string
    for i, j in a1.profileInsights do
        if j[a2] then
            return j[a2]
        end
    end

    return {}
end

return {
    ProfileInsights = {
        targetUserId = function(a1) -- Line: 39
            return a1.targetUser
        end,
        mutualFriends = function(a1) -- Line: 42; upvalues: Cryo (val)
            local mutualFriendInsight, mutualFriends, u21

            for i, j in a1.profileInsights do
                if j.mutualFriendInsight then
                    mutualFriendInsight = j.mutualFriendInsight

                    if not (if not mutualFriendInsight then {} else mutualFriendInsight.mutualFriends) then
                        return {}
                    end

                    u21 = mutualFriends

                    return Cryo.List.foldLeft(
                        Cryo.Dictionary.keys(u21),
                        function(a1, a2) -- Line: 53; upvalues: u21 (val)
                            local v1 = u21[a2]
                            table.insert(
                                a1,
                                {
                                    id = a2,
                                    username = v1.username,
                                    displayName = v1.displayName,
                                }
                            )

                            return a1
                        end,
                        {}
                    )
                end
            end

            mutualFriendInsight = {}

            if not (if not mutualFriendInsight then {} else mutualFriendInsight.mutualFriends) then
                return {}
            end

            u21 = mutualFriends

            return Cryo.List.foldLeft(
                Cryo.Dictionary.keys(u21),
                function(a1, a2) -- Line: 53; upvalues: u21 (val)
                    local v1 = u21[a2]
                    table.insert(
                        a1,
                        {id = a2, username = v1.username, displayName = v1.displayName}
                    )

                    return a1
                end,
                {}
            )
        end,
        isOfflineFrequents = function(a1) -- Line: 64; upvalues: FFlagPlayerSearchEnableOnlineFrequents (val)
            local offlineFrequentsInsight, playedTogetherInsight

            for i, j in a1.profileInsights do
                if j.offlineFrequentsInsight then
                    offlineFrequentsInsight = j.offlineFrequentsInsight

                    if not FFlagPlayerSearchEnableOnlineFrequents then
                        playedTogetherInsight = nil
                    else
                        for k, n in a1.profileInsights do
                            if n.playedTogetherInsight then
                                playedTogetherInsight = n.playedTogetherInsight

                                if not FFlagPlayerSearchEnableOnlineFrequents then
                                    if offlineFrequentsInsight and offlineFrequentsInsight.havePlayedTogether then
                                        return true
                                    end

                                    return false
                                end

                                if offlineFrequentsInsight and offlineFrequentsInsight.havePlayedTogether then
                                    return true
                                end

                                if playedTogetherInsight and playedTogetherInsight.havePlayedTogether then
                                    return true
                                end

                                return false
                            end
                        end

                        playedTogetherInsight = {}
                    end

                    if not FFlagPlayerSearchEnableOnlineFrequents then
                        if offlineFrequentsInsight and offlineFrequentsInsight.havePlayedTogether then
                            return true
                        end

                        return false
                    end

                    if offlineFrequentsInsight and offlineFrequentsInsight.havePlayedTogether then
                        return true
                    end

                    if playedTogetherInsight and playedTogetherInsight.havePlayedTogether then
                        return true
                    end

                    return false
                end
            end

            offlineFrequentsInsight = {}

            if not FFlagPlayerSearchEnableOnlineFrequents then
                playedTogetherInsight = nil
            else
                for m, i5 in a1.profileInsights do
                    if i5.playedTogetherInsight then
                        playedTogetherInsight = i5.playedTogetherInsight

                        if not FFlagPlayerSearchEnableOnlineFrequents then
                            if offlineFrequentsInsight and offlineFrequentsInsight.havePlayedTogether then
                                return true
                            end

                            return false
                        end

                        if offlineFrequentsInsight and offlineFrequentsInsight.havePlayedTogether then
                            return true
                        end

                        if playedTogetherInsight and playedTogetherInsight.havePlayedTogether then
                            return true
                        end

                        return false
                    end
                end

                playedTogetherInsight = {}
            end

            if not FFlagPlayerSearchEnableOnlineFrequents then
                if offlineFrequentsInsight and offlineFrequentsInsight.havePlayedTogether then
                    return true
                end

                return false
            end

            if offlineFrequentsInsight and offlineFrequentsInsight.havePlayedTogether then
                return true
            end

            if playedTogetherInsight and playedTogetherInsight.havePlayedTogether then
                return true
            end

            return false
        end,
        friendshipAgeUnixSeconds = function(a1) -- Line: 80
            local friendshipAgeInsight

            for i, j in a1.profileInsights do
                if j.friendshipAgeInsight then
                    friendshipAgeInsight = j.friendshipAgeInsight
                    return friendshipAgeInsight.friendsSinceDateTime
                        and friendshipAgeInsight.friendsSinceDateTime.seconds
                        or -1
                end
            end

            friendshipAgeInsight = {}

            return friendshipAgeInsight.friendsSinceDateTime
                and friendshipAgeInsight.friendsSinceDateTime.seconds
                or -1
        end,
        friendRequestOriginSource = function(a1) -- Line: 85
            local friendRequestOriginInsight

            for i, j in a1.profileInsights do
                if j.friendRequestOriginInsight then
                    friendRequestOriginInsight = j.friendRequestOriginInsight
                    return friendRequestOriginInsight.friendRequestOriginSource or -1
                end
            end

            friendRequestOriginInsight = {}

            return friendRequestOriginInsight.friendRequestOriginSource or -1
        end,
        accountCreationDateUnixSeconds = function(a1) -- Line: 90
            local accountCreationDateInsight

            for i, j in a1.profileInsights do
                if j.accountCreationDateInsight then
                    accountCreationDateInsight = j.accountCreationDateInsight
                    return accountCreationDateInsight.accountCreatedDateTime
                        and accountCreationDateInsight.accountCreatedDateTime.seconds
                        or -1
                end
            end

            accountCreationDateInsight = {}

            return accountCreationDateInsight.accountCreatedDateTime
                and accountCreationDateInsight.accountCreatedDateTime.seconds
                or -1
        end,
        localizedCountryName = function(a1) -- Line: 98
            local accountLocationInsight

            for i, j in a1.profileInsights do
                if j.accountLocationInsight then
                    accountLocationInsight = j.accountLocationInsight
                    return accountLocationInsight and accountLocationInsight.localizedCountryName or ""
                end
            end

            accountLocationInsight = {}

            return accountLocationInsight and accountLocationInsight.localizedCountryName or ""
        end,
        userAgeVerifiedBracket = function(a1) -- Line: 102
            local userAgeVerifiedInsight

            for i, j in a1.profileInsights do
                if j.userAgeVerifiedInsight then
                    userAgeVerifiedInsight = j.userAgeVerifiedInsight

                    if userAgeVerifiedInsight
                        and userAgeVerifiedInsight.namespace
                        and userAgeVerifiedInsight.verifiedAgeBandLabel then
                        return (("%*.%*"):format(userAgeVerifiedInsight.namespace, userAgeVerifiedInsight.verifiedAgeBandLabel))
                    end

                    return ""
                end
            end

            userAgeVerifiedInsight = {}

            if userAgeVerifiedInsight
                and userAgeVerifiedInsight.namespace
                and userAgeVerifiedInsight.verifiedAgeBandLabel then
                return (("%*.%*"):format(userAgeVerifiedInsight.namespace, userAgeVerifiedInsight.verifiedAgeBandLabel))
            end

            return ""
        end,
    },
    ProfileInsightsPages = {
        id = function(a1) -- Line: 118; upvalues: HttpService (val)
            if a1.pageId then
                return a1.pageId
            end

            return (HttpService:GenerateGUID(false))
        end,
        profileInsights = function(a1) -- Line: 121
            return a1.profileInsights
        end,
    },
    Query = {
        profilesInsights = function(a1, a2, a3)
            -- Line: 127
            -- upvalues: findProfileInsightsByUserIdsFeed (val), FFlagPlayerSearchEnableOnlineFrequents (val)
            return findProfileInsightsByUserIdsFeed(a2.userIds, a2.count, a2.pageId, if not FFlagPlayerSearchEnableOnlineFrequents then nil else a2.rankingStrategy, a3.fetchImpl)
        end,
        profilesInsightsByUserIds = function(a1, a2, a3) -- Line: 136; upvalues: findProfileInsightsByUserIds (val)
            return findProfileInsightsByUserIds(a2.userIds, a2.count, a2.rankingStrategy, a3.fetchImpl)
        end,
    },
}
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileInsights.ProfileInsights["data-hydration"].ProfileInsightsModel
-- Decompile time: 8.39 ms

local v1
local Parent = script:FindFirstAncestor("ProfileInsights").Parent
local Cryo = require(Parent.Cryo)
local createSignal = require(Parent.Signals).createSignal
local FFlagPlayerSearchEnableOnlineFrequents = require(Parent.SharedFlags).FFlagPlayerSearchEnableOnlineFrequents
local FFlagProfileInsightsParseClassmates = require(Parent.SharedFlags).FFlagProfileInsightsParseClassmates
local FFlagProfileInsightsKeyByRankingStrategy = require(Parent.SharedFlags).FFlagProfileInsightsKeyByRankingStrategy
local FFlagTrustedFriendCandidatesSection = require(Parent.SharedFlags).FFlagTrustedFriendCandidatesSection
local FFlagCoplayHistoryGameJoinCard = require(Parent.SharedFlags).FFlagCoplayHistoryGameJoinCard

local function hasNumberValue(a1) -- Line: 53; types: a1: number?
    local v1 = false

    if a1 ~= nil then
        v1 = a1 ~= -1
    end

    return v1
end

local u34 = {}
u34.mutualFriendInsight = {
    field = "mutualFriends",
    hasValue = function(a1) -- Line: 61
        return #a1.mutualFriends > 0
    end,
}
u34.offlineFrequentsInsight = {
    field = "isOfflineFrequents",
    hasValue = function(a1) -- Line: 67
        return a1.isOfflineFrequents == true
    end,
}
u34.playedTogetherInsight = if not FFlagPlayerSearchEnableOnlineFrequents then
    nil
else
    {
        field = "isOfflineFrequents",
        hasValue = function(a1) -- Line: 74
            return a1.isOfflineFrequents == true
        end,
    }
u34.friendshipAgeInsight = {
    field = "friendshipAgeUnixSeconds",
    hasValue = function(a1) -- Line: 81
        local friendshipAgeUnixSeconds = a1.friendshipAgeUnixSeconds
        local v1 = false

        if friendshipAgeUnixSeconds ~= nil then
            v1 = friendshipAgeUnixSeconds ~= -1
        end

        return v1
    end,
}
u34.friendRequestOriginInsight = {
    field = "friendRequestOriginSource",
    hasValue = function(a1) -- Line: 87; upvalues: FFlagTrustedFriendCandidatesSection (val)
        if FFlagTrustedFriendCandidatesSection then
            local friendRequestOriginSource = a1.friendRequestOriginSource
            local v1 = false

            if friendRequestOriginSource ~= nil then
                v1 = friendRequestOriginSource ~= -1
            end

            return v1
        end

        local friendRequestOriginSource_2 = a1.friendRequestOriginSource
        local v2 = false

        if friendRequestOriginSource_2 ~= nil then
            v2 = friendRequestOriginSource_2 ~= -1
        end

        return v2
    end,
}
u34.accountCreationDateInsight = {
    field = "accountCreationDateUnixSeconds",
    hasValue = function(a1) -- Line: 98
        local accountCreationDateUnixSeconds = a1.accountCreationDateUnixSeconds
        local v1 = false

        if accountCreationDateUnixSeconds ~= nil then
            v1 = accountCreationDateUnixSeconds ~= -1
        end

        return v1
    end,
}
u34.accountLocationInsight = {
    field = "localizedCountryName",
    hasValue = function(a1) -- Line: 104
        local localizedCountryName = a1.localizedCountryName
        local v1 = false

        if localizedCountryName ~= nil then
            v1 = localizedCountryName ~= ""
        end

        return v1
    end,
}
u34.classmatesInsight = if not FFlagProfileInsightsParseClassmates then
    nil
else
    {
        field = "isClassmate",
        hasValue = function(a1) -- Line: 112
            return a1.isClassmate == true
        end,
    }

local function getRankedInsightKeys(a1, a2) -- Line: 120; upvalues: u34 (val); types: a1: table, a2: table
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        for k, n in u34 do
            if j[k]
                and n
                and table.find(v1, n.field) == nil
                and n.hasValue(v4) then
                table.insert(v1, n.field)
            end
        end
    end

    return v1
end

local function createProfileInsight(a1, a2)
    -- Line: 137
    -- upvalues: Cryo (val), FFlagPlayerSearchEnableOnlineFrequents (val), FFlagCoplayHistoryGameJoinCard (val)
    -- upvalues: FFlagProfileInsightsParseClassmates (val), FFlagProfileInsightsKeyByRankingStrategy (val)
    -- upvalues: getRankedInsightKeys (val)
    -- types: a1: string
    local v1 = {targetUserId = "", isOfflineFrequents = false, userId = a1}
    v1.mutualFriends = {}

    if a2 and type(a2) == "table" then
        local accountCreationDateInsight, accountCreationDateInsight_2, accountLocationInsight, friendshipAgeInsight,
            isOfflineFrequents, playedTogetherInsight, playedTogetherInsight_2, v2

        if a2.targetUser then
            v1.targetUserId = tostring(a2.targetUser)
        end

        local v3 = nil
        local v4 = nil

        for i, j in a2.profileInsights, v3, v4 do
            if j.mutualFriendInsight and j.mutualFriendInsight.mutualFriends then
                local mutualFriends = j.mutualFriendInsight.mutualFriends
                v1.mutualFriends = Cryo.List.foldLeft(
                    Cryo.Dictionary.keys(mutualFriends),
                    function(a1, a2) -- Line: 156; upvalues: mutualFriends (val)
                        local v1 = mutualFriends[a2]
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

            if j.offlineFrequentsInsight then
                v1.isOfflineFrequents = j.offlineFrequentsInsight.havePlayedTogether
            end

            if FFlagPlayerSearchEnableOnlineFrequents and j.playedTogetherInsight then
                playedTogetherInsight = j.playedTogetherInsight
                isOfflineFrequents = v1.isOfflineFrequents or playedTogetherInsight.havePlayedTogether
                v1.isOfflineFrequents = isOfflineFrequents
            end

            if FFlagCoplayHistoryGameJoinCard then
                playedTogetherInsight_2 = j.playedTogetherInsight

                if playedTogetherInsight_2 and playedTogetherInsight_2.havePlayedTogether then
                    v2 = tonumber(playedTogetherInsight_2.mostFrequentUniverseId)

                    if v2 ~= nil and v2 > 0 then
                        v1.mostFrequentUniverseId = tostring(playedTogetherInsight_2.mostFrequentUniverseId)
                    end
                end
            end

            if j.friendshipAgeInsight then
                friendshipAgeInsight = j.friendshipAgeInsight
                v1.friendshipAgeUnixSeconds = friendshipAgeInsight.friendsSinceDateTime
                    and friendshipAgeInsight.friendsSinceDateTime.seconds
                    or -1
            end

            if j.friendRequestOriginInsight then
                v1.friendRequestOriginSource = j.friendRequestOriginInsight.friendRequestOriginSource
                    or -1
            end

            if j.accountCreationDateInsight then
                accountCreationDateInsight = j.accountCreationDateInsight
                v1.accountCreationDateUnixSeconds = accountCreationDateInsight.accountCreatedDateTime
                    and accountCreationDateInsight.accountCreatedDateTime.seconds
                    or -1
            end

            if j.accountLocationInsight then
                accountLocationInsight = j.accountLocationInsight
                v1.localizedCountryName = accountLocationInsight
                    and accountLocationInsight.localizedCountryName
                    or ""
            end

            if FFlagProfileInsightsParseClassmates and j.classmatesInsight then
                v1.isClassmate = j.classmatesInsight.isClassmate == true
            end

            if j.accountCreationDateInsight then
                accountCreationDateInsight_2 = j.accountCreationDateInsight

                if accountCreationDateInsight_2
                    and accountCreationDateInsight_2.namespace
                    and accountCreationDateInsight_2.verifiedAgeBandLabel then
                    v1.userAgeVerifiedBracket = ("%*.%*"):format(accountCreationDateInsight_2.namespace, accountCreationDateInsight_2.verifiedAgeBandLabel)
                end
            end
        end

        if FFlagProfileInsightsKeyByRankingStrategy then
            v1.rankedInsightKeys = getRankedInsightKeys(a2.profileInsights, v1)
        end

        return v1
    end

    return v1
end

return {
    createProfileInsightsSignalList = function() -- Line: 248; upvalues: createSignal (val)
        local v1, v2 = createSignal({})
        return {getProfileInsights = v1, setProfileInsights = v2}
    end,
    createProfileInsightsList = function(a1) -- Line: 233; upvalues: createProfileInsight (val)
        local v1 = {}

        if a1 and type(a1) == "table" then
            for i, j in a1 do
                table.insert(v1, (createProfileInsight(j.targetUser, j)))
            end

            return v1
        end

        return v1
    end,
    createProfileInsight = createProfileInsight,
}
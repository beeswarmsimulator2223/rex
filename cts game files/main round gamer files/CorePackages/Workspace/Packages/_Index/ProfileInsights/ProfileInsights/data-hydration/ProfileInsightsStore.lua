-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileInsights.ProfileInsights["data-hydration"].ProfileInsightsStore
-- Decompile time: 6.83 ms

local Parent = script:FindFirstAncestor("ProfileInsights").Parent
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local ProfileInsightsModel = require(script.Parent.ProfileInsightsModel)
local HttpService = game:GetService("HttpService")
local u26 = game:DefineFastInt("ProfileInsightsStoreHttpTimeout", 1500)
local FFlagAddFriendsPageTrustedFriendRequestSection = require(Parent.SharedFlags).FFlagAddFriendsPageTrustedFriendRequestSection
local FFlagUserSearchClassmatesInsight = require(Parent.SharedFlags).FFlagUserSearchClassmatesInsight
local UrlBuilder = require(Parent.UrlBuilder)
local u44 = UrlBuilder.UrlBuilder.new({path = "profile-insights-api/v1/multiProfileInsights", base = UrlBuilder.UrlBase.APIS})()

local function makeHttpCall(a1, a2, a3, a4)
    -- Line: 51
    -- upvalues: HttpService (val), u44 (val), FFlagUserSearchClassmatesInsight (val), u26 (val)
    -- types: a1: table, a2: number?, a3: string?, a4: function
    local v1 = HttpService
    local v2 = {Method = "POST", Priority = 0, Url = u44}
    local v3 = HttpService
    local v4 = {userIds = a1}
    v4.count = if not FFlagUserSearchClassmatesInsight then
        if not a3 then a2 or 2 else nil
    else
        if not a2 then if not a3 then a2 or 2 else nil else a2
    v4.rankingStrategy = a3
    v2.Body = v3:JSONEncode(v4)
    v2.Timeout = u26
    v2.CachePolicy = Enum.HttpCachePolicy.None
    v2.Headers = {["Content-Type"] = "application/json", Accept = "application/json"}
    v2.RequestType = Enum.HttpRequestType.Default
    v1 = v1:RequestInternal(v2)

    v1:Start(function(a1, a2) -- Line: 77; upvalues: HttpService (upval), a4 (val)
        local v1 = nil
        local v2 = false

        if a2 and a2.Body then
            local success, err = pcall(function() -- Line: 81; upvalues: HttpService (upval), a2 (val)
                return HttpService:JSONDecode(a2.Body)
            end)
            v2 = success
            v1 = err
        end

        a4(if not a1 then false else v2, v1)
    end)
end

local function createFetchResult(a1, a2) -- Line: 89; types: a1: string
    return {status = a1, data = a2}
end

return createComputed(function(a1)
    -- Line: 100
    -- upvalues: ProfileInsightsModel (val), createSignal (val), FFlagAddFriendsPageTrustedFriendRequestSection (val)
    -- upvalues: makeHttpCall (val), HttpService (val)
    local u1 = {}
    local u2 = {}
    local u5 = ProfileInsightsModel.createProfileInsightsSignalList()

    local function getCacheKey(a1, a2, a3) -- Line: 109; types: a1: table, a2: number?, a3: string?
        return (table.concat(a1, ",")) .. (tostring(a2)) .. tostring(a3)
    end

    local function mergeWithExisting(a1, a2) -- Line: 113; upvalues: u2 (val); types: a1: string, a2: table
        local v1 = u2[a1]

        if not v1 then
            return a2
        end

        local v2 = {}
        local v3 = {table.unpack((v1.getProfileInsights(false)))}
        local v4 = false

        for i, j in v3 do
            v2[j.targetUserId] = true
        end

        for k, n in a2 do
            if not v2[n.targetUserId] then
                v2[n.targetUserId] = true
                table.insert(v3, n)

                v4 = true
            end
        end

        if v4 then
            return v3
        end

        return (v1.getProfileInsights(false))
    end

    return {
        getProfileInsightsByUserId = function(a1)
            -- Line: 140
            -- upvalues: createSignal (upval), FFlagAddFriendsPageTrustedFriendRequestSection (upval), u1 (val)
            -- upvalues: u5 (val), ProfileInsightsModel (upval), makeHttpCall (upval)
            -- types: a1: table
            local userIds = a1.userIds
            local count = a1.count
            local rankingStrategy = a1.rankingStrategy

            if userIds and #userIds ~= 0 then
                local u15 = (table.concat(userIds, ","))
                    .. (tostring(count)) .. tostring(rankingStrategy)

                if FFlagAddFriendsPageTrustedFriendRequestSection and a1.skipFetch and not u1[u15] then
                    return createSignal({status = "success", data = u5})
                end

                if u1[u15] and not a1.forceFetch then
                    return createSignal({status = "success", data = u1[u15]})
                end

                if not u1[u15] then
                    u1[u15] = (ProfileInsightsModel.createProfileInsightsSignalList())
                end

                if FFlagAddFriendsPageTrustedFriendRequestSection and a1.skipFetch then
                    return createSignal({status = "success", data = u1[u15]})
                end

                local v1 = {status = "fetching", data = u1[u15]}
                local v2, u58 = createSignal(v1)

                makeHttpCall(
                    userIds,
                    count,
                    rankingStrategy,
                    function(a1, a2)
                        -- Line: 168
                        -- upvalues: u1 (upval), u15 (val), ProfileInsightsModel (upval), u58 (val)
                        if a1 and a2.userInsights then
                            u1[u15].setProfileInsights(ProfileInsightsModel.createProfileInsightsList(a2.userInsights))
                            u58({status = "success", data = u1[u15]})

                            return
                        end

                        u58({status = "failed", data = u1[u15]})
                    end
                )

                return v2
            end

            return createSignal({status = "success", data = {}})
        end,
        getProfileInsightsByPage = function(a1)
            -- Line: 182
            -- upvalues: HttpService (upval), u2 (val), ProfileInsightsModel (upval), createSignal (upval), u1 (val)
            -- upvalues: mergeWithExisting (val), makeHttpCall (upval)
            -- types: a1: table
            local pageId = if not a1.pageId then HttpService:GenerateGUID(false) else a1.pageId
            local userIds = a1.userIds
            local count = a1.count
            local rankingStrategy = a1.rankingStrategy

            if not u2[pageId] then
                u2[pageId] = (ProfileInsightsModel.createProfileInsightsSignalList())
            end

            if userIds and #userIds ~= 0 then
                local u33 = (table.concat(userIds, ","))
                    .. (tostring(count)) .. tostring(rankingStrategy)

                if u1[u33] then
                    u2[pageId].setProfileInsights((mergeWithExisting(pageId, u1[u33].getProfileInsights(false))))
                    return createSignal({status = "success", data = u2[pageId]})
                end

                u1[u33] = (ProfileInsightsModel.createProfileInsightsSignalList())
                local v1, u63 = createSignal({status = "success", data = u2[pageId]})

                makeHttpCall(
                    userIds,
                    count,
                    rankingStrategy,
                    function(a1, a2)
                        -- Line: 204
                        -- upvalues: ProfileInsightsModel (upval), u1 (upval), u33 (val), u2 (upval), pageId (val)
                        -- upvalues: mergeWithExisting (upval), u63 (val)
                        if a1 and a2.userInsights then
                            local v1 = ProfileInsightsModel.createProfileInsightsList(a2.userInsights)
                            u1[u33].setProfileInsights(v1)
                            u2[pageId].setProfileInsights((mergeWithExisting(pageId, v1)))
                            u63({status = "success", data = u2[pageId]})

                            return
                        end

                        u63({status = "failed", data = {}})
                    end
                )

                return v1
            end

            return createSignal({status = "success", data = u2[pageId]})
        end,
    }
end)
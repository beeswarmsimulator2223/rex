-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Comments.createCommentsMockNetwork
-- Decompile time: 36.09 ms

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)

require(Parent.MomentsTypes)
require(DataHydration.Moments.MomentsStoreTypes)

local isCanonicalNonzeroUuid = require(DataHydration.Moments.Util.isCanonicalNonzeroUuid)
local CommentFixtures = require(script.Parent.CommentFixtures)
local MockCommentsPages = require(script.Parent.MockCommentsPages)

local function parseQuery(a1) -- Line: 39; types: a1: string
    local v1, v2
    local v3 = {}
    local v4 = string.find(a1, "?", 1, true)

    if v4 == nil then
        return v3
    end

    for i in string.gmatch(string.sub(a1, v4 + 1), "[^&]+") do
        v1, v2 = string.match(i, "([^=]+)=?(.*)")

        if v1 ~= nil then
            v3[v1] = v2 or ""
        end
    end

    return v3
end

local function feedItemIdFromCommentsUrl(a1) -- Line: 54; types: a1: string
    return string.match(a1, "/moments/([^/]+)/comments") or "feed-1"
end

local function commentIdFromDeleteUrl(a1) -- Line: 59; types: a1: string
    return string.match(a1, "/comments/([^/?]+)$")
end

local function reactionIdsFromUrl(a1) -- Line: 63; types: a1: string
    return string.match(a1, "/moments/([^/]+)/comments/([^/]+)/reactions$")
end

local function commentKey(a1, a2) -- Line: 67; types: a1: string, a2: string
    return (("%*:%*"):format(a1, a2))
end

local function decodeBody(a1) -- Line: 71; upvalues: HttpService (val)
    if type(a1) == "string" and a1 ~= "" then
        local success, err = pcall(HttpService.JSONDecode, HttpService, a1)

        if success then
            return err
        end

        return {}
    end

    return {}
end

local function json(a1, a2, a3) -- Line: 82; upvalues: HttpService (val); types: a1: number
    return {
        statusCode = a1,
        headers = a3,
        responseBody = if a2 ~= nil then HttpService:JSONEncode(a2) else nil,
    }
end

local function toApiComment(a1) -- Line: 90
    return {
        commentId = a1.commentId,
        feedItemId = a1.feedItemId,
        authorUserId = if a1.author == nil then nil else a1.author.userId,
        text = a1.text,
        translatedText = a1.translatedText,
        createdAt = a1.createdAt,
        isAuthoredByViewer = a1.isAuthoredByViewer,
        reactions = a1.reactions,
    }
end

local function cloneReactions(a1) -- Line: 103
    local v1 = table.create(#a1.counts)

    for i, j in a1.counts do
        table.insert(v1, (table.clone(j)))
    end

    return {
        counts = v1,
        userReaction = if a1.userReaction == nil then nil else table.clone(a1.userReaction),
    }
end

local function scheduleDelay(a1, a2) -- Line: 114; types: a1: number, a2: function
    local u5 = task.delay(a1, a2)
    return function() -- Line: 116; upvalues: u5 (val)
        if coroutine.status(u5) == "suspended" then
            task.cancel(u5)
        end
    end
end

return function(a1)
    -- Line: 123
    -- upvalues: CommentFixtures (val), MockCommentsPages (val), toApiComment (val), cloneReactions (val)
    -- upvalues: HttpClient (val), decodeBody (val), isCanonicalNonzeroUuid (val), HttpService (val), parseQuery (val)
    -- upvalues: scheduleDelay (val)
    -- types: a1: table?
    local comments, v1, v2, v3
    local u84 = a1

    if not u84 then
        u84 = {}
    end

    local UnixTimestamp = DateTime.now().UnixTimestamp
    local u86 = {}
    local u87 = {}
    local u88 = {}
    local u89 = {}
    local u90 = {}

    local function indexVisibleComment(a1) -- Line: 132; upvalues: u89 (val)
        local v1 = u89[a1.feedItemId]

        if v1 == nil then
            u89[a1.feedItemId] = {}
        end

        v1[a1.commentId] = a1
    end

    local function visibleComment(a1, a2)
        -- Line: 141
        -- upvalues: u89 (val), u88 (val)
        -- types: a1: string, a2: string
        local v1 = u89[a1]

        if v1 ~= nil and not u88[("%*:%*"):format(a1, a2)] then
            return v1[a2]
        end

        return nil
    end

    local v4 = {
        CommentFixtures.REACTION_IDS.feedItemId,
        CommentFixtures.REACTION_IDS.otherFeedItemId,
    }
    local v5 = nil
    local v6 = nil

    for i, j in v4, v5, v6 do
        comments = MockCommentsPages.reactionPage(j, UnixTimestamp).comments
        v1 = nil
        v2 = nil

        for k, n in comments, v1, v2 do
            v3 = u89[n.feedItemId]

            if v3 == nil then
                u89[n.feedItemId] = {}
            end

            v3[n.commentId] = n
        end
    end

    local function findComment(a1, a2)
        -- Line: 161
        -- upvalues: u88 (val), u89 (val), MockCommentsPages (upval), UnixTimestamp (val)
        -- types: a1: string, a2: string
        if u88[("%*:%*"):format(a1, a2)] then
            return nil
        end

        local v1 = u89[a1]
        local v2 = if v1 == nil then
            nil
        else
            if not u88[("%*:%*"):format(a1, a2)] then v1[a2] else nil

        if v2 ~= nil then
            return v2
        end

        v1 = {"", MockCommentsPages.EMPTY_HAS_MORE_CURSOR, MockCommentsPages.PAGE_3_CURSOR}
        local v3 = nil
        local v4 = nil

        for i, j in v1, v3, v4 do
            for k, n in MockCommentsPages.pageForCursor(a1, j, UnixTimestamp).comments do
                if n.commentId == a2 then
                    return n
                end
            end
        end

        return nil
    end

    local function pageWithMutations(a1, a2, a3)
        -- Line: 179
        -- upvalues: u87 (val), u88 (val), u89 (val), toApiComment (upval), u90 (val), u84 (val), cloneReactions (upval)
        -- types: a1: string, a2: string?
        local reactionProjectionsByCommentId, v1, v2, v3
        local v4 = {}

        if a2 == nil then
            v3 = u87[a1]

            if v3 ~= nil then
                for i, j in v3 do
                    if not u88[("%*:%*"):format(j.feedItemId, j.commentId)] then
                        table.insert(v4, j)
                    end
                end
            end
        elseif a2 == "" then
            v3 = u87[a1]

            if v3 ~= nil then
                for k, n in v3 do
                    if not u88[("%*:%*"):format(n.feedItemId, n.commentId)] then
                        table.insert(v4, n)
                    end
                end
            end
        end

        for m, i5 in a3.comments do
            if not u88[("%*:%*"):format(i5.feedItemId, i5.commentId)] then
                table.insert(v4, i5)
            end
        end

        v3 = {}
        local v5 = nil
        local v6 = nil

        for i6, i7 in v4, v5, v6 do
            v1 = u89[i7.feedItemId]

            if v1 == nil then
                u89[i7.feedItemId] = {}
            end

            v1[i7.commentId] = i7
            v1 = toApiComment(i7)
            v2 = u90[("%*:%*"):format(i7.feedItemId, i7.commentId)]

            if not v2 then
                reactionProjectionsByCommentId = u84.reactionProjectionsByCommentId or {}
                v2 = reactionProjectionsByCommentId[i7.commentId]
            end

            if v2 ~= nil then
                v1.reactions = cloneReactions(v2)
            end

            table.insert(v3, v1)
        end

        return {comments = v3, nextCursor = a3.nextCursor, hasMore = a3.hasMore}
    end

    local u46 = HttpClient.createMockNetwork({
        routes = {
            {
                pattern = "/reactions",
                respond = function(a1)
                    -- Line: 222
                    -- upvalues: decodeBody (upval), isCanonicalNonzeroUuid (upval), HttpService (upval), u89 (val)
                    -- upvalues: u88 (val), u84 (val), CommentFixtures (upval), u90 (val), cloneReactions (upval)
                    local v1, v2 = string.match(a1.url, "/moments/([^/]+)/comments/([^/]+)/reactions$")
                    local v3 = v1
                    local v4 = v2
                    local v5 = decodeBody(a1.body)

                    if v3 ~= nil
                        and v4 ~= nil
                        and isCanonicalNonzeroUuid(v3)
                        and isCanonicalNonzeroUuid(v4)
                        and v5.reactionType == "thumbsup"
                        and isCanonicalNonzeroUuid(v5.emoteId) then
                        local v6, v7
                        v2 = u89[v3]

                        if (if v2 == nil then
                            nil
                        else
                            if not u88[("%*:%*"):format(v3, v4)] then v2[v4] else nil)
                            == nil then
                            v7 = {
                                errorCode = "CommentNotFound",
                                message = "comment was not found for the requested moment",
                            }
                            return {
                                statusCode = 404,
                                responseBody = if v7 ~= nil then HttpService:JSONEncode(v7) else nil,
                            }
                        end

                        v2 = u84.reactionOutcome or "success"

                        if v2 == "timeout" then
                            error("createCommentsMockNetwork: simulated reaction timeout")
                        end

                        if v2 == "ViewerNotEligibleToReact" then
                            local ViewerNotEligibleToReact = CommentFixtures.ERRORS.ViewerNotEligibleToReact
                            return {
                                statusCode = 403,
                                responseBody = if ViewerNotEligibleToReact ~= nil then
                                    HttpService:JSONEncode(ViewerNotEligibleToReact)
                                else
                                    nil,
                            }
                        end

                        if v2 == "RateLimited" then
                            local RateLimited = CommentFixtures.ERRORS.RateLimited
                            return {
                                statusCode = 429,
                                headers = {["retry-after"] = u84.reactionRetryAfter or "10"},
                                responseBody = if RateLimited ~= nil then HttpService:JSONEncode(RateLimited) else nil,
                            }
                        end

                        v7 = ("%*:%*"):format(v3, v4)
                        local reactions = u90[v7]

                        if not reactions then
                            local reactionProjectionsByCommentId = u84.reactionProjectionsByCommentId or {}
                            reactions = reactionProjectionsByCommentId[v4]
                                or v1.reactions or {counts = {}}
                        end

                        local v8 = cloneReactions(reactions)
                        local emoteId = if v8.userReaction == nil then
                            nil
                        else
                            v8.userReaction.emoteId

                        if a1.method ~= "PUT" then
                            if a1.method == "DELETE" then
                                if emoteId == v5.emoteId then
                                    local v9

                                    for i, j in v8.counts do
                                        if j.emoteId == v5.emoteId then
                                            v9 = j.count - 1
                                            j.count = math.max(0, v9)
                                        end
                                    end

                                    v8.userReaction = nil
                                end

                                u90[v7] = v8

                                return {statusCode = 204}
                            end

                            v6 = {
                                errorCode = "CommentsUnavailable",
                                message = ("unsupported reaction method %*"):format(a1.method),
                            }

                            return {
                                statusCode = 405,
                                responseBody = if v6 ~= nil then HttpService:JSONEncode(v6) else nil,
                            }
                        end

                        if emoteId ~= nil and emoteId ~= v5.emoteId then
                            v6 = {
                                errorCode = "ReactionTypeConflict",
                                message = "a different reaction is selected",
                            }
                            return {
                                statusCode = 409,
                                responseBody = if v6 ~= nil then HttpService:JSONEncode(v6) else nil,
                            }
                        end

                        if emoteId == nil then
                            local v10 = false

                            for k, n in v8.counts do
                                if n.emoteId == v5.emoteId then
                                    n.count = n.count + 1
                                    v10 = true
                                end
                            end

                            if not v10 then
                                table.insert(
                                    v8.counts,
                                    {count = 1, emoteId = v5.emoteId}
                                )
                            end

                            v8.userReaction = {emoteId = v5.emoteId}
                        end

                        u90[v7] = v8

                        return {statusCode = 204}
                    end

                    v2 = {errorCode = "InvalidRequest", message = "invalid reaction request"}

                    return {
                        statusCode = 400,
                        responseBody = if v2 ~= nil then HttpService:JSONEncode(v2) else nil,
                    }
                end,
            },
            {
                pattern = "/comments",
                respond = function(a1)
                    -- Line: 315
                    -- upvalues: findComment (val), HttpService (upval), u89 (val), toApiComment (upval), u90 (val)
                    -- upvalues: u84 (val), cloneReactions (upval), parseQuery (upval), MockCommentsPages (upval)
                    -- upvalues: UnixTimestamp (val), pageWithMutations (val), decodeBody (upval)
                    -- upvalues: CommentFixtures (upval), u86 (val), u87 (val), u88 (val)
                    local v1, v2, v3, v4, v5, v6, v7, v8
                    local method = a1.method

                    if method == "GET" then
                        v2 = string.match(a1.url, "/moments/([^/]+)/comments") or "feed-1"
                        v3 = string.match(a1.url, "/comments/([^/?]+)$")

                        if v3 == nil then
                            v4 = parseQuery(a1.url)
                            v7 = pageWithMutations(v2, v4.cursor, (MockCommentsPages.pageForCursor(v2, v4.cursor, UnixTimestamp)))

                            return {
                                statusCode = 200,
                                responseBody = if v7 ~= nil then HttpService:JSONEncode(v7) else nil,
                            }
                        end

                        v4 = findComment(v2, v3)

                        if v4 == nil then
                            v6 = {
                                errorCode = "CommentNotFound",
                                message = "comment was not found for the requested moment",
                            }
                            return {
                                statusCode = 404,
                                responseBody = if v6 ~= nil then HttpService:JSONEncode(v6) else nil,
                            }
                        end

                        v5 = u89[v4.feedItemId]

                        if v5 == nil then
                            u89[v4.feedItemId] = {}
                        end

                        v5[v4.commentId] = v4
                        v5 = toApiComment(v4)
                        v6 = u90[("%*:%*"):format(v2, v3)]

                        if not v6 then
                            local reactionProjectionsByCommentId = u84.reactionProjectionsByCommentId or {}
                            v6 = reactionProjectionsByCommentId[v3]
                        end

                        if v6 ~= nil then
                            v5.reactions = cloneReactions(v6)
                        end

                        return {
                            statusCode = 200,
                            responseBody = if v5 ~= nil then HttpService:JSONEncode(v5) else nil,
                        }
                    end

                    if method ~= "POST" then
                        if method == "DELETE" then
                            v2 = string.match(a1.url, "/moments/([^/]+)/comments") or "feed-1"
                            v3 = string.match(a1.url, "/comments/([^/?]+)$")

                            if v3 == nil then
                                v5 = {
                                    errorCode = "CommentsUnavailable",
                                    message = "invalid author-comment DELETE path",
                                }
                                return {
                                    statusCode = 405,
                                    responseBody = if v5 ~= nil then HttpService:JSONEncode(v5) else nil,
                                }
                            end

                            u88[(("%*:%*"):format(v2, v3))] = true
                            v5 = u89[v2]

                            if v5 ~= nil then
                                v5[v3] = nil
                            end

                            return {statusCode = 204}
                        end

                        v3 = {
                            errorCode = "CommentsUnavailable",
                            message = ("unsupported method %*"):format(method),
                        }

                        return {
                            statusCode = 405,
                            responseBody = if v3 ~= nil then HttpService:JSONEncode(v3) else nil,
                        }
                    end

                    v2 = decodeBody(a1.body)
                    local clientRequestId = v2.clientRequestId
                    v4 = string.match(a1.url, "/moments/([^/]+)/comments") or "feed-1"
                    v5 = if type(clientRequestId) ~= "string" then
                        nil
                    else
                        ("%*:%*"):format(v4, clientRequestId)
                    v6 = u84.postOutcome or "success"

                    if v6 == "timeout" then
                        error("createCommentsMockNetwork: simulated timeout")
                    end

                    if v6 == "TextFilterRejected" then
                        local TextFilterRejected = CommentFixtures.ERRORS.TextFilterRejected
                        return {
                            statusCode = 422,
                            responseBody = if TextFilterRejected ~= nil then
                                HttpService:JSONEncode(TextFilterRejected)
                            else
                                nil,
                        }
                    end

                    if v6 == "RateLimited" then
                        local RateLimited = CommentFixtures.ERRORS.RateLimited
                        return {
                            statusCode = 429,
                            responseBody = if RateLimited ~= nil then HttpService:JSONEncode(RateLimited) else nil,
                        }
                    end

                    if v5 ~= nil and u86[v5] ~= nil then
                        v8 = toApiComment(u86[v5])
                        return {
                            statusCode = 200,
                            responseBody = if v8 ~= nil then HttpService:JSONEncode(v8) else nil,
                        }
                    end

                    v7 = table.clone(CommentFixtures.AUTHORS.roblox)
                    local postAuthorUserId = u84.postAuthorUserId or v7.userId
                    v7.userId = postAuthorUserId
                    v8 = CommentFixtures.makeComment({
                        isAuthoredByViewer = true,
                        commentId = ("posted-%*-%*"):format(v4, clientRequestId or HttpService:GenerateGUID(false)),
                        feedItemId = v4,
                        text = if type(v2.text) ~= "string" then "" else v2.text,
                        createdAt = DateTime.now():ToIsoDate(),
                        author = v7,
                    })

                    if v5 ~= nil then
                        u86[v5] = v8
                    end

                    local v9 = u87[v4] or {}
                    table.insert(v9, 1, v8)

                    u87[v4] = v9
                    local v10 = u89[v8.feedItemId]

                    if v10 == nil then
                        u89[v8.feedItemId] = {}
                    end

                    v10[v8.commentId] = v8

                    if v6 == "replay" then
                        v1 = toApiComment(v8)
                        return {
                            statusCode = 200,
                            responseBody = if v1 ~= nil then HttpService:JSONEncode(v1) else nil,
                        }
                    end

                    v1 = toApiComment(v8)

                    return {
                        statusCode = 201,
                        responseBody = if v1 ~= nil then HttpService:JSONEncode(v1) else nil,
                    }
                end,
            },
        },
    })

    local function latencyForRequest(a1) -- Line: 414; upvalues: u84 (val)
        if string.find(a1.url, "/reactions", 1, true) then
            return u84.reactionLatencySeconds or u84.latencySeconds
        end

        local method = a1.method

        if method == "GET" then
            return u84.fetchLatencySeconds or u84.latencySeconds
        end

        if method == "POST" then
            return u84.postLatencySeconds or u84.latencySeconds
        end

        return u84.latencySeconds
    end

    return {
        request = function(a1, a2) -- Line: 429; upvalues: u84 (val), u46 (val), scheduleDelay (upval); types: a2: function
            local reactionLatencySeconds

            if not string.find(a1.url, "/reactions", 1, true) then
                local method = a1.method
                reactionLatencySeconds = if method ~= "GET" then
                    not (method ~= "POST") and u84.postLatencySeconds or u84.latencySeconds
                else
                    u84.fetchLatencySeconds or u84.latencySeconds
            else
                reactionLatencySeconds = u84.reactionLatencySeconds or u84.latencySeconds
            end

            if type(reactionLatencySeconds) == "number" and not (reactionLatencySeconds <= 0) then
                local u28 = false
                local u29 = nil
                local u43 = (u84.schedule or scheduleDelay)(
                    reactionLatencySeconds,
                    function() -- Line: 440; upvalues: u28 (ref), u29 (ref), u46 (upval), a1 (val), a2 (val)
                        if not u28 then
                            u29 = u46.request(a1, a2)
                        end
                    end
                )

                return function() -- Line: 446; upvalues: u28 (ref), u43 (val), u29 (ref)
                    if u28 then
                        return
                    end

                    u28 = true
                    u43()

                    if u29 ~= nil then
                        u29()
                    end
                end
            end

            return u46.request(a1, a2)
        end,
    }
end
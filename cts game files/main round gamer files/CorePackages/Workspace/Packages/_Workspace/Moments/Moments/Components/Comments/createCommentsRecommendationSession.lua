-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.createCommentsRecommendationSession
-- Decompile time: 8.06 ms

local Moments = script:FindFirstAncestor("Moments")
require(Moments.Components.Feed.FeedTypes)

local FFlagMomentsCommentLevelEvents = require(Moments.Flags.FFlagMomentsCommentLevelEvents)

local function defaultGenerateEventId() -- Line: 51
    return (game:GetService("HttpService")):GenerateGUID(false)
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 55
    -- upvalues: defaultGenerateEventId (val), FFlagMomentsCommentLevelEvents (val)
    -- types: a1: function, a3: string, a4: function?, a5: table?, a6: function?
    local u24
    local clock = a4

    if not clock then
        clock = os.clock
    end

    local u10 = a6

    if not u10 then
        u10 = defaultGenerateEventId
    end

    local u15 = table.clone(a2)
    local u16 = nil
    local u17 = false

    if not FFlagMomentsCommentLevelEvents or a5 == nil then
        u24 = nil
    else
        u24 = {sink = a5}
        u24.visibleComments = {}
        u24.openImpressions = {}
    end

    local function syncImpressions()
        -- Line: 77
        -- upvalues: u24 (val), u16 (ref), u17 (ref), clock (val), u15 (val), u10 (val)
        if u24 == nil then
            return
        end

        local sink = u24.sink
        local visibleComments = u24.visibleComments
        local openImpressions = u24.openImpressions
        local v1 = false

        if u16 ~= nil then
            v1 = not u17
        end

        local v2 = clock()
        local v3 = nil
        local v4 = nil

        for i, j in openImpressions, v3, v4 do
            if not v1 or visibleComments[i] == nil then
                openImpressions[i] = nil
                sink.logImpression({
                    eventId = j.eventId,
                    commentId = i,
                    feedItemId = u15.itemId,
                    commentPosition = j.position,
                    durationSeconds = math.max(0, v2 - j.startedAt),
                    sourceSurface = sink.sourceSurface,
                })
            end
        end

        if v1 then
            local v5

            for k, n in visibleComments do
                if openImpressions[k] == nil then
                    v5 = {eventId = u10(), position = n, startedAt = v2}
                    openImpressions[k] = v5
                end
            end
        end
    end

    return {
        startView = function()
            -- Line: 128
            -- upvalues: u17 (ref), u16 (ref), clock (val), FFlagMomentsCommentLevelEvents (upval)
            -- upvalues: syncImpressions (val)
            if not u17 and u16 == nil then
                u16 = clock()

                if FFlagMomentsCommentLevelEvents then
                    syncImpressions()
                end
            end
        end,
        finishView = function()
            -- Line: 112
            -- upvalues: u16 (ref), FFlagMomentsCommentLevelEvents (upval), syncImpressions (val), u17 (ref), a1 (val)
            -- upvalues: u15 (val), a3 (val), clock (val)
            local v1 = u16
            u16 = nil

            if FFlagMomentsCommentLevelEvents then
                syncImpressions()
            end

            if v1 ~= nil and not u17 then
                a1(
                    "CommentSectionOpen",
                    u15,
                    {
                        momentsSessionId = a3,
                        commentSectionOpenDurationSeconds = math.max(0, (clock()) - v1),
                    }
                )
            end
        end,
        cancel = function() -- Line: 137; upvalues: u17 (ref), u16 (ref), FFlagMomentsCommentLevelEvents (upval), u24 (val)
            u17 = true
            u16 = nil

            if FFlagMomentsCommentLevelEvents and u24 ~= nil then
                table.clear(u24.openImpressions)
                table.clear(u24.visibleComments)
            end
        end,
        logComment = function(a1_2) -- Line: 146; upvalues: u17 (ref), a1 (val), u15 (val), a3 (val); types: a1_2: string?
            if not u17 then
                a1(
                    "Comment",
                    u15,
                    {momentsSessionId = a3, commentText = a1_2}
                )
            end
        end,
        logCommentDelete = function() -- Line: 154; upvalues: u17 (ref), a1 (val), u15 (val), a3 (val)
            if not u17 then
                a1(
                    "CommentDelete",
                    u15,
                    {momentsSessionId = a3}
                )
            end
        end,
        setVisibleComments = function(a1) -- Line: 159; upvalues: u17 (ref), u24 (val), syncImpressions (val); types: a1: table
            if not u17 and u24 ~= nil then
                local visibleComments = u24.visibleComments
                table.clear(visibleComments)

                for i, j in a1 do
                    visibleComments[j.commentId] = j.position
                end

                syncImpressions()
            end
        end,
        logCommentAction = function(a1, a2, a3, a4)
            -- Line: 170
            -- upvalues: u17 (ref), a5 (val), u10 (val), u15 (val)
            -- types: a1: string, a3: string?, a4: boolean
            if not u17 and a5 ~= nil then
                a5.logAction({
                    eventId = u10(),
                    commentId = a1,
                    feedItemId = u15.itemId,
                    actionType = a2,
                    reactionType = a3,
                    isOwnComment = a4,
                    sourceSurface = a5.sourceSurface,
                })
            end
        end,
    }
end
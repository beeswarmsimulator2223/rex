-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Comments.CommentFixtures
-- Decompile time: 4.53 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
require(Parent.MomentsTypes)

local v1 = {
    feedItemId = "aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa",
    commentId = "bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb",
    secondCommentId = "cccccccc-cccc-cccc-cccc-cccccccccccc",
    otherFeedItemId = "dddddddd-dddd-dddd-dddd-dddddddddddd",
    otherCommentId = "eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee",
    nonexistentCommentId = "ffffffff-ffff-ffff-ffff-ffffffffffff",
    thumbsUpEmoteId = "ceaa4d10-c6e5-4dbe-97ef-9c2ee37f9a30",
    unknownEmoteId = "b19f82d3-774b-45a3-a9f7-729d643d126e",
}
local v2 = {
    empty = {counts = {}},
    selectedThumbsUp = {
        counts = {{count = 3, emoteId = v1.thumbsUpEmoteId}},
        userReaction = {emoteId = v1.thumbsUpEmoteId},
    },
    selectedUnknown = {
        counts = {{count = 1, emoteId = v1.unknownEmoteId}},
        userReaction = {emoteId = v1.unknownEmoteId},
    },
}
local u25 = {
    roblox = {userId = "1", username = "Roblox", displayName = "Roblox", hasVerifiedBadge = true},
    builderman = {userId = "156", username = "builderman", displayName = "builderman", hasVerifiedBadge = true},
    shedletsky = {userId = "261", username = "Shedletsky", displayName = "Shedletsky"},
    sceleratis = {userId = "1237666", username = "Sceleratis", displayName = "Sceleratis"},
    webGL3D = {userId = "48103520", username = "WebGL3D", displayName = "WebGL3D"},
    unavailableAvatar = {userId = "999999999999999"},
    malformedAvatar = {userId = "not-a-user-id"},
}
local v3 = {
    AUTHORS = u25,
    ERRORS = {
        TextFilterRejected = {errorCode = "TextFilterRejected", message = "text did not pass filter"},
        RateLimited = {errorCode = "RateLimited", message = "too many requests"},
        ViewerNotEligibleToReact = {errorCode = "ViewerNotEligibleToReact", message = "the viewer cannot react to comments"},
    },
    REACTION_IDS = v1,
    REACTIONS = v2,
    makeComment = function(a1) -- Line: 98; upvalues: u25 (val); types: a1: table?
        local v1 = {
            commentId = "c-1",
            feedItemId = "feed-1",
            status = "Active",
            text = "This moment is fire",
            createdAt = "2026-08-12T12:00:00Z",
            isAuthoredByViewer = false,
            author = u25.roblox,
        }

        if a1 then
            for i, j in a1 do
                v1[i] = j
            end
        end

        return v1
    end,
    makeEnvelope = function(a1) -- Line: 116; types: a1: table?
        local v1 = {
            count = 25,
            countIsCapped = false,
            creatorEnabled = true,
            viewerCanRead = true,
            viewerCanWrite = true,
        }

        if a1 then
            for i, j in a1 do
                v1[i] = j
            end
        end

        return v1
    end,
}
local v4 = {count = 99, countIsCapped = true}
local v5 = {
    count = 25,
    countIsCapped = false,
    creatorEnabled = true,
    viewerCanRead = true,
    viewerCanWrite = true,
}

if v4 then
    for i, j in v4 do
        v5[i] = j
    end
end

v3.cappedEnvelope = v5

return v3
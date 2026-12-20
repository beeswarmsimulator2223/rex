-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Comments.MockCommentsPages
-- Decompile time: 12.86 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
require(Parent.MomentsTypes)

local CommentFixtures = require(script.Parent.CommentFixtures)
local u14 = {}
local v1 = {
    commentId = "c-3",
    text = "okay the camera turn at the end was actually perfect",
    ageSeconds = 64800,
    author = CommentFixtures.AUTHORS.shedletsky,
}
local v2 = {
    commentId = "c-4",
    text = "i tried this and immediately fell off the map 😭",
    ageSeconds = 86400,
    author = CommentFixtures.AUTHORS.webGL3D,
}
local v3 = {
    commentId = "c-5",
    text = "¿qué configuración usas para esto?",
    translatedText = "what settings are you using for this?",
    ageSeconds = 172800,
    author = CommentFixtures.AUTHORS.sceleratis,
}
local v4 = {
    commentId = "c-6",
    text = "avatar service said no, but this comment should still render normally",
    ageSeconds = 259200,
    author = CommentFixtures.AUTHORS.unavailableAvatar,
}
local v5 = {
    commentId = "c-7",
    text = "no way you landed that first try",
    ageSeconds = 432000,
    author = CommentFixtures.AUTHORS.roblox,
}
local v6 = {
    commentId = "c-8",
    text = "saving this so i can practice later",
    ageSeconds = 518400,
    author = CommentFixtures.AUTHORS.webGL3D,
}
local v7 = {
    commentId = "c-9",
    text = "the sound effect took me out 💀",
    ageSeconds = 604800,
    author = CommentFixtures.AUTHORS.shedletsky,
}
local v8 = {
    commentId = "c-10",
    text = "full tutorial please — camera sensitivity, keybinds, timing cues, practice route, and how you recover when the second jump goes wrong 🙏",
    ageSeconds = 864000,
    author = CommentFixtures.AUTHORS.sceleratis,
}
local v9 = {
    commentId = "c-25",
    text = "okay i have watched this an unreasonable number of times and i still cannot figure out how you kept enough momentum after the first turn to clear the second platform, because every time i try it i either clip the corner, lose all my speed, or launch in completely the wrong direction. i changed my sensitivity, copied the camera angle, slowed the clip down frame by frame, and even practiced the opening section for an entire evening, but the closest i got was landing on the edge and immediately sliding off. please make a full breakdown that shows the inputs, camera movement, timing, backup route, and what to do when the setup is slightly off, because this one clip has somehow become my personal final boss and i refuse to give up until i can land it consistently.",
    ageSeconds = 1036800,
    author = CommentFixtures.AUTHORS.roblox,
}
local v10 = {
    commentId = "c-11",
    text = "first attempt: fell instantly\nsecond attempt: missed the ledge\nthird attempt: somehow landed it 😭",
    ageSeconds = 1209600,
    author = CommentFixtures.AUTHORS.builderman,
}
local v11 = {
    commentId = "c-12",
    text = "あのリカバリーは信じられないほどきれいだった",
    translatedText = "that recovery was unbelievably clean",
    ageSeconds = 1728000,
    author = CommentFixtures.AUTHORS.roblox,
}
local v12 = {
    commentId = "c-13",
    text = "i keep coming back to watch the last five seconds",
    ageSeconds = 2505600,
    author = CommentFixtures.AUTHORS.webGL3D,
}
local v13 = {
    commentId = "c-14",
    text = "this convinced me to try the game again",
    ageSeconds = 2592000,
    author = CommentFixtures.AUTHORS.shedletsky,
}
local v14 = {
    commentId = "c-15",
    text = "the movement looks so smooth here",
    ageSeconds = 3888000,
    author = CommentFixtures.AUTHORS.sceleratis,
}
local v15 = {
    commentId = "c-16",
    text = "still one of the best clips from this update",
    ageSeconds = 5184000,
    author = CommentFixtures.AUTHORS.builderman,
}
local v16 = {
    commentId = "c-17",
    text = "this author id is malformed, so the row should use its fallback avatar and name",
    ageSeconds = 10368000,
    author = CommentFixtures.AUTHORS.malformedAvatar,
}
u14[1] = v1
u14[2] = v2
u14[3] = v3
u14[4] = v4
u14[5] = v5
u14[6] = v6
u14[7] = v7
u14[8] = v8
u14[9] = v9
u14[10] = v10
u14[11] = v11
u14[12] = v12
u14[13] = v13
u14[14] = v14
u14[15] = v15
u14[16] = v16
v1 = {
    commentId = "c-18",
    text = "the timing on every jump is so satisfying",
    ageSeconds = 20736000,
    author = CommentFixtures.AUTHORS.webGL3D,
}
v2 = {
    commentId = "c-19",
    text = "almost a year later and this strategy still works",
    ageSeconds = 31449600,
    author = CommentFixtures.AUTHORS.shedletsky,
}
v3 = {
    commentId = "c-20",
    text = "this was the clip that got me into speedrunning",
    ageSeconds = 31536000,
    author = CommentFixtures.AUTHORS.sceleratis,
}
v4 = {
    commentId = "c-21",
    text = "two years later and i finally managed to do it",
    ageSeconds = 63072000,
    author = CommentFixtures.AUTHORS.builderman,
}
v5 = {
    commentId = "c-22",
    text = "the nostalgia in this comment section is unreal",
    ageSeconds = 94608000,
    author = CommentFixtures.AUTHORS.roblox,
}
v6 = {
    commentId = "c-23",
    text = "this moment aged perfectly",
    ageSeconds = 157680000,
    author = CommentFixtures.AUTHORS.webGL3D,
}
v7 = {
    commentId = "c-24",
    text = "an all-time classic",
    ageSeconds = 252288000,
    author = CommentFixtures.AUTHORS.shedletsky,
}
u14[17] = v1
u14[18] = v2
u14[19] = v3
u14[20] = v4
u14[21] = v5
u14[22] = v6
u14[23] = v7

local function createdAtAgo(a1, a2) -- Line: 173; types: a1: number, a2: number?
    local UnixTimestamp = a2 or DateTime.now().UnixTimestamp
    return DateTime.fromUnixTimestamp(UnixTimestamp - a1):ToIsoDate()
end

local function namespacedCommentId(a1, a2) -- Line: 178; types: a1: string, a2: string
    return (("%*:%*"):format(a1, a2))
end

local function page1(a1, a2) -- Line: 182; upvalues: CommentFixtures (val); types: a1: string, a2: number?
    local v1 = {nextCursor = "page-empty", hasMore = true}
    local v2 = {}
    local makeComment = CommentFixtures.makeComment
    local v3 = {
        text = "can't believe that worked on the first try lol",
        commentId = ("%*:c-1"):format(a1),
        feedItemId = a1,
    }
    local UnixTimestamp = a2 or DateTime.now().UnixTimestamp
    v3.createdAt = DateTime.fromUnixTimestamp(UnixTimestamp - 7200):ToIsoDate()
    v3.author = CommentFixtures.AUTHORS.roblox
    local v4 = makeComment(v3)
    local makeComment_2 = CommentFixtures.makeComment
    local v5 = {
        text = "the music sync at the end is so good",
        commentId = ("%*:c-2"):format(a1),
        feedItemId = a1,
    }
    local UnixTimestamp_2 = a2 or DateTime.now().UnixTimestamp
    v5.createdAt = DateTime.fromUnixTimestamp(UnixTimestamp_2 - 25200):ToIsoDate()
    v5.author = CommentFixtures.AUTHORS.builderman
    v2[1] = v4
    v2[2] = makeComment_2(v5)
    v1.comments = v2

    return v1
end

local function reactionPage(a1, a2) -- Line: 213; upvalues: CommentFixtures (val); types: a1: string, a2: number?
    local v1, v2
    local REACTION_IDS = CommentFixtures.REACTION_IDS

    if a1 ~= REACTION_IDS.feedItemId then
        v1 = {}
        local makeComment_3 = CommentFixtures.makeComment
        v2 = {
            text = "canonical wrong-parent reaction fixture",
            commentId = REACTION_IDS.otherCommentId,
            feedItemId = a1,
        }
        local UnixTimestamp_3 = a2 or DateTime.now().UnixTimestamp
        v2.createdAt = DateTime.fromUnixTimestamp(UnixTimestamp_3 - 3600):ToIsoDate()
        v2.author = CommentFixtures.AUTHORS.shedletsky
        v2.reactions = CommentFixtures.REACTIONS.empty
        v1[1] = makeComment_3(v2)
    else
        v1 = {}
        local makeComment = CommentFixtures.makeComment
        v2 = {
            text = "canonical comment reaction fixture",
            commentId = REACTION_IDS.commentId,
            feedItemId = a1,
        }
        local UnixTimestamp = a2 or DateTime.now().UnixTimestamp
        v2.createdAt = DateTime.fromUnixTimestamp(UnixTimestamp - 3600):ToIsoDate()
        v2.author = CommentFixtures.AUTHORS.roblox
        v2.reactions = CommentFixtures.REACTIONS.empty
        local v3 = makeComment(v2)
        local makeComment_2 = CommentFixtures.makeComment
        local v4 = {
            text = "canonical selected reaction fixture",
            commentId = REACTION_IDS.secondCommentId,
            feedItemId = a1,
        }
        local UnixTimestamp_2 = a2 or DateTime.now().UnixTimestamp
        v4.createdAt = DateTime.fromUnixTimestamp(UnixTimestamp_2 - 7200):ToIsoDate()
        v4.author = CommentFixtures.AUTHORS.builderman
        v4.reactions = CommentFixtures.REACTIONS.selectedUnknown
        v1[1] = v3
        v1[2] = makeComment_2(v4)
    end

    return {hasMore = false, comments = v1}
end

local function page3(a1, a2)
    -- Line: 252
    -- upvalues: u14 (val), CommentFixtures (val)
    -- types: a1: string, a2: number?
    local UnixTimestamp, ageSeconds, makeComment, v1
    local v2 = table.create(#u14)
    local v3 = nil
    local v4 = nil
    local v5, v6 = a1, a2

    for i, j in u14, v3, v4 do
        makeComment = CommentFixtures.makeComment
        v1 = {
            commentId = ("%*:%*"):format(v5, j.commentId),
            feedItemId = v5,
            text = j.text,
            translatedText = j.translatedText,
        }
        ageSeconds = j.ageSeconds
        UnixTimestamp = v6 or DateTime.now().UnixTimestamp
        v1.createdAt = DateTime.fromUnixTimestamp(UnixTimestamp - ageSeconds):ToIsoDate()
        v1.author = j.author

        table.insert(v2, (makeComment(v1)))
    end

    return {hasMore = false, comments = v2}
end

return {
    EMPTY_HAS_MORE_CURSOR = "page-empty",
    PAGE_3_CURSOR = "page-3",
    page1 = page1,
    reactionPage = reactionPage,
    emptyHasMorePage = function() -- Line: 205
        return {nextCursor = "page-3", hasMore = true, comments = {}}
    end,
    page3 = page3,
    pageForCursor = function(a1, a2, a3)
        -- Line: 274
        -- upvalues: CommentFixtures (val), reactionPage (val), page1 (val), page3 (val)
        -- types: a1: string, a2: string?, a3: number?
        if a2 ~= nil and a2 ~= "" then
            if a2 ~= nil and a2 ~= "" then
                if a2 == "page-empty" then
                    return {nextCursor = "page-3", hasMore = true, comments = {}}
                end

                if a2 == "page-3" then
                    return (page3(a1, a3))
                end

                return {hasMore = false, comments = {}}
            end

            return (page1(a1, a3))
        end

        if a1 ~= CommentFixtures.REACTION_IDS.feedItemId
            and a1 ~= CommentFixtures.REACTION_IDS.otherFeedItemId then
            if a2 ~= nil and a2 ~= "" then
                if a2 == "page-empty" then
                    return {nextCursor = "page-3", hasMore = true, comments = {}}
                end

                if a2 == "page-3" then
                    return (page3(a1, a3))
                end

                return {hasMore = false, comments = {}}
            end

            return (page1(a1, a3))
        end

        return (reactionPage(a1, a3))
    end,
}
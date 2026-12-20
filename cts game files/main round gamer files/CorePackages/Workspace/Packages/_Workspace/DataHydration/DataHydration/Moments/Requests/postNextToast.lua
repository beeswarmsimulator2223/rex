-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Requests.postNextToast
-- Decompile time: 4.64 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)

require(Parent.MomentsTypes)
require(DataHydration.Moments.MomentsStoreTypes)

local constructApiUrl = require(DataHydration.Moments.Util.constructApiUrl)
local u21 = {comments = true, reactionMilestone = true, likes = true, rollup = true}
local u22 = {creator = true, commenter = true}

local function optionalNumber(a1) -- Line: 34
    if type(a1) == "number" then
        return a1
    end

    return nil
end

local function asObject(a1) -- Line: 38
    if type(a1) == "table" then
        return a1
    end

    return {}
end

local function decodeToast(a1) -- Line: 42; upvalues: u21 (val), u22 (val)
    assert(type(a1) == "table", "postNextToast: toast was not an object")

    local kind = a1.kind
    local v1 = false

    if type(kind) == "string" then
        v1 = u21[kind]
    end

    assert(v1, (("postNextToast: unknown toast kind %*"):format((tostring(kind)))))

    local feedItemId = a1.feedItemId
    assert(type(feedItemId) == "string", "postNextToast: toast had no feedItemId")

    v1 = {}
    local actorUserIds = a1.actorUserIds

    if type(actorUserIds) == "table" then
        for i, j in actorUserIds do
            if type(j) == "number" then
                table.insert(v1, j)
            end
        end
    end

    local category = a1.category
    local v2 = if type(category) ~= "string" then
        nil
    else
        if not u22[category] then nil else category
    local counts = a1.counts
    local v3 = if type(counts) ~= "table" then {} else counts
    local v4 = {}
    local comments = v3.comments
    v4.comments = if type(comments) ~= "number" then nil else comments
    local commenters = v3.commenters
    v4.commenters = if type(commenters) ~= "number" then nil else commenters
    local milestone = v3.milestone
    v4.milestone = if type(milestone) ~= "number" then nil else milestone
    local moments = v3.moments
    v4.moments = if type(moments) ~= "number" then nil else moments
    local reactionMilestones = v3.reactionMilestones
    v4.reactionMilestones = if type(reactionMilestones) ~= "number" then nil else reactionMilestones
    local likedComments = v3.likedComments
    v4.likedComments = if type(likedComments) ~= "number" then nil else likedComments
    local commentId = a1.commentId

    return {
        kind = kind,
        category = v2,
        feedItemId = feedItemId,
        commentId = if type(commentId) ~= "string" then nil else commentId,
        actorUserIds = v1,
        counts = v4,
        truncated = a1.truncated == true,
    }
end

return function(a1, a2) -- Line: 87; upvalues: constructApiUrl (val), HttpClient (val), decodeToast (val)
    local v1, v2 = constructApiUrl("engagement-activity-api/v1/activity/next-toast")
    return HttpClient.fetch({
        method = "POST",
        analyticsKey = "moments.next-toast",
        retry = false,
        url = v1,
        headers = v2,
        body = a1,
        network = a2,
        decode = function(a1) -- Line: 99; upvalues: decodeToast (upval)
            local v1 = if type(a1) ~= "table" then {} else a1
            local v2 = {toast = if v1.toast == nil then nil else decodeToast(v1.toast)}
            local retryAfter = v1.retryAfter
            v2.retryAfter = if type(retryAfter) ~= "number" then nil else retryAfter

            return v2
        end,
    })
end
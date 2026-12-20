-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.makeEngagementToastEventFields
-- Decompile time: 2.78 ms

local Parent = script:FindFirstAncestor("Moments").Parent
require(Parent.MomentsCommon)
require(Parent.MomentsTypes)

local function getDigestVariant(a1) -- Line: 22
    if a1.kind ~= "rollup" then
        return nil
    end

    if a1.category == "commenter" then
        return "commenterLikedComments"
    end

    if a1.category ~= "creator" then
        return nil
    end

    if (a1.counts.moments or 1) <= 1 then
        return "creatorMoment"
    end

    return "creatorMoments"
end

return function(a1, a2) -- Line: 33
    local commenters = a1.counts.commenters or #a1.actorUserIds
    local v1 = if a1.kind ~= "rollup" then
        nil
    else
        if a1.category == "commenter" then
            "commenterLikedComments"
        else
            if a1.category == "creator" then
                if not ((a1.counts.moments or 1) <= 1) then "creatorMoments" else "creatorMoment"
            else
                nil

    return {
        kind = a1.kind,
        feedItemId = if a1.feedItemId == "" then nil else a1.feedItemId,
        commentId = a1.commentId,
        actorCount = tostring(commenters),
        trigger = if a2 == nil then nil else a2,
        digestVariant = if v1 == nil then nil else v1,
    }
end
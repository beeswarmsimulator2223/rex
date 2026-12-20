-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Engagement.selectEngagementToastCopy
-- Decompile time: 3.80 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
require(Parent.MomentsTypes)

local function selectDigestCopy(a1, a2) -- Line: 17; types: a2: function
    local counts = a1.counts

    if a1.category == "commenter" then
        return {
            titleKey = "Feature.Moments.Title.EngagementLikedCommentsDigest",
            textKey = "Feature.Moments.Description.EngagementLikedCommentsDigest",
            args = {likedComments = a2(counts.likedComments or 0)},
        }
    end

    if a1.category ~= "creator" then
        return nil
    end

    local v1 = counts.comments or 0
    local v2 = counts.milestone or 0
    local v3 = v2 > 1
    local v4 = {comments = a2(v1), milestone = a2(v2)}
    local v5 = counts.moments or 1

    if v5 <= 1 then
        v5 = "Feature.Moments.Description.EngagementMomentDigest"

        if v1 == 1 then
            v5 = if not v3 then
                "Feature.Moments.Description.EngagementOneCommentFirstReactionDigest"
            else
                "Feature.Moments.Description.EngagementOneCommentDigest"
        elseif not v3 then
            v5 = "Feature.Moments.Description.EngagementMomentFirstReactionDigest"
        end

        return {titleKey = "Feature.Moments.Title.EngagementMomentDigest", textKey = v5, args = v4}
    end

    v5 = "Feature.Moments.Description.EngagementMomentsDigest"

    if v1 == 0 then
        v5 = "Feature.Moments.Description.EngagementMomentsReactionsDigest"
    elseif v1 ~= 1 then
        if v1 == 1 then
            v5 = "Feature.Moments.Description.EngagementOneCommentDigest"
        elseif not v3 then
            v5 = "Feature.Moments.Description.EngagementMomentsCommentsDigest"
        end
    elseif not v3 then
        v5 = "Feature.Moments.Description.EngagementMomentsReactionsDigest"
    elseif v1 == 1 then
        v5 = "Feature.Moments.Description.EngagementOneCommentDigest"
    elseif not v3 then
        v5 = "Feature.Moments.Description.EngagementMomentsCommentsDigest"
    end

    return {titleKey = "Feature.Moments.Title.EngagementMomentsDigest", textKey = v5, args = v4}
end

return function(a1, a2, a3) -- Line: 73; upvalues: selectDigestCopy (val); types: a2: string?, a3: function
    local v1

    if a1.kind == "comments" then
        if a2 == nil then
            return nil
        end

        v1 = a1.counts.commenters or 1

        if v1 <= 1 then
            return {
                titleKey = "Feature.Moments.Title.EngagementNewComment",
                textKey = "Feature.Moments.Description.EngagementNewComment",
                args = {name = a2},
            }
        end

        if v1 == 2 then
            return {
                titleKey = "Feature.Moments.Title.EngagementNewComments",
                textKey = "Feature.Moments.Description.EngagementNewCommentsOneOther",
                args = {name = a2},
            }
        end

        return {
            titleKey = "Feature.Moments.Title.EngagementNewComments",
            textKey = "Feature.Moments.Description.EngagementNewComments",
            args = {name = a2, count = a3(v1 - 1)},
        }
    end

    if a1.kind == "reactionMilestone" then
        v1 = a1.counts.milestone or 1

        if v1 <= 1 then
            return {
                titleKey = "Feature.Moments.Title.EngagementFirstReaction",
                textKey = "Feature.Moments.Description.EngagementFirstReaction",
                args = {},
            }
        end

        return {
            titleKey = "Feature.Moments.Title.EngagementReactionMilestone",
            textKey = "Feature.Moments.Description.EngagementReactionMilestone",
            args = {count = a3(v1)},
        }
    end

    if a1.kind == "likes" then
        return {
            titleKey = "Feature.Moments.Title.EngagementFirstLike",
            textKey = "Feature.Moments.Description.EngagementFirstLike",
            args = {},
        }
    end

    if a1.kind == "rollup" then
        return (selectDigestCopy(a1, a3))
    end

    return nil
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.CommentsList.getImpressionComments
-- Decompile time: 1.74 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.MomentsTypes)
require(Parent.ViewRecycler)
require(script.Parent.Parent.Rows.CommentRowTypes)
require(Moments.Components.Comments.createCommentsRecommendationSession)

return function(a1) -- Line: 22; types: a1: table
    local v1
    local v2 = {}
    local visibleRange = a1.visibleRange
    local v3 = a1

    for i = (math.max(visibleRange.firstIndex, 1)), (math.min(visibleRange.lastIndex, #a1.items)) do
        v1 = v3.items[i]

        if v1.type == "comment" and v3.resolveComment(v1.commentId) ~= nil then
            table.insert(
                v2,
                {commentId = v1.commentId, position = i}
            )
        end
    end

    return v2
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Utils.getPostFeedItemId
-- Decompile time: 0.88 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
require(Parent.MomentsTypes)

return function(a1) -- Line: 21
    if a1 == nil then
        return nil
    end

    local recommendationMetadata = a1.recommendationMetadata
    local feedItemId = if recommendationMetadata == nil then nil else recommendationMetadata.feedItemId

    if feedItemId ~= nil and feedItemId ~= "" then
        if a1.momentId == feedItemId then
            return feedItemId
        end

        return nil
    end

    return nil
end
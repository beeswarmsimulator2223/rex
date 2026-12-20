-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.makePostFeedbackEventFields
-- Decompile time: 1.36 ms

local Parent = script:FindFirstAncestor("Moments").Parent
require(Parent.MomentsCommon)
require(Parent.MomentsTypes)

return function(a1) -- Line: 25; types: a1: table
    local publishedMoment = a1.publishedMoment
    local feedItemId = if publishedMoment == nil then
        nil
    else
        publishedMoment.recommendationMetadata.feedItemId
    local v1 = {creationSessionId = a1.creationSessionId, localId = a1.localId}
    v1.captureType = if a1.captureType == nil then nil else a1.captureType.Name
    v1.momentId = if publishedMoment == nil then nil else publishedMoment.momentId
    v1.feedItemId = if feedItemId == nil then nil else if feedItemId == "" then nil else feedItemId

    return v1
end
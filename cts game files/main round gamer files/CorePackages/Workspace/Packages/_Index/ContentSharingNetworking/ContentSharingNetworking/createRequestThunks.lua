-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContentSharingNetworking.ContentSharingNetworking.createRequestThunks
-- Decompile time: 1.35 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local networkRequests = Parent_2.networkRequests
local FFlagContentFeedEnableReactions = require(Parent.SharedFlags).FFlagContentFeedEnableReactions
local createAddReaction = require(networkRequests.createAddReaction)
local createCheckMomentsEligibility = require(networkRequests.createCheckMomentsEligibility)
local createDeletePost = require(networkRequests.createDeletePost)
local createGetPostsByCursor = require(networkRequests.createGetPostsByCursor)
local createGetPostsByPostId = require(networkRequests.createGetPostsByPostId)
local createGetPostsByUserId = require(networkRequests.createGetPostsByUserId)
local createGetThumbnailByAssetId = require(networkRequests.createGetThumbnailByAssetId)
local createRemoveReaction = require(networkRequests.createRemoveReaction)

return function(a1)
    -- Line: 16
    -- upvalues: FFlagContentFeedEnableReactions (val), createAddReaction (val), createCheckMomentsEligibility (val)
    -- upvalues: createDeletePost (val), networkRequests (val), createGetPostsByCursor (val)
    -- upvalues: createGetPostsByPostId (val), createGetPostsByUserId (val), createGetThumbnailByAssetId (val)
    -- upvalues: createRemoveReaction (val)
    -- types: a1: table
    return {
        AddReaction = if not FFlagContentFeedEnableReactions then nil else createAddReaction(a1),
        CheckMomentsEligibility = createCheckMomentsEligibility(a1),
        DeletePost = createDeletePost(a1),
        GetActiveCategories = require(networkRequests.createGetActiveCategories)(a1),
        GetPostsByCursor = createGetPostsByCursor(a1),
        GetPostsByPostId = createGetPostsByPostId(a1),
        GetPostsByUserId = createGetPostsByUserId(a1),
        GetThumbnailByAssetId = createGetThumbnailByAssetId(a1),
        RemoveReaction = if not FFlagContentFeedEnableReactions then nil else createRemoveReaction(a1),
    }
end
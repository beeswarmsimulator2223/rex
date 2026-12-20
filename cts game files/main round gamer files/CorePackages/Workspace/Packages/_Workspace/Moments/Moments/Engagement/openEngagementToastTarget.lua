-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Engagement.openEngagementToastTarget
-- Decompile time: 1.89 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local MomentsTypes = require(Parent.MomentsTypes)
local RobloxAppEvents = require(Parent.RobloxAppEvents)
local GetDeepLinkStore = require(Moments.Stores.GetDeepLinkStore)
local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

return function(a1)
    -- Line: 17
    -- upvalues: GetDeepLinkStore (val), ShareLinkTargetIdType (val), RobloxAppEvents (val), AppPage (val)
    local v1

    if a1.kind == "comments" or a1.kind == "likes" then
        v1 = a1.commentId ~= nil
    else
        v1 = false

        if a1.kind == "rollup" then
            v1 = false

            if a1.category == "commenter" then
                v1 = a1.commentId ~= nil
            end
        end
    end

    GetDeepLinkStore().setDeepLinkedMoment(
        a1.feedItemId,
        ShareLinkTargetIdType.FeedItemId,
        if not v1 then nil else {commentId = a1.commentId}
    )

    RobloxAppEvents.ReloadPage:fire(AppPage.Moments)
end
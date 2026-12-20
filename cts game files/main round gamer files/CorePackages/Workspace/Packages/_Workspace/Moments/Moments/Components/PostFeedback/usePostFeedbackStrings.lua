-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.usePostFeedbackStrings
-- Decompile time: 1.07 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local u11 = {
    postingSnackbar = "Feature.Moments.Label.PostFeedbackPostingSnackbar",
    postingTitle = "Feature.Moments.Label.PostFeedbackPostingTitle",
    postingBody = "Feature.Moments.Label.PostFeedbackPostingBody",
    postingBadge = "Feature.Moments.Label.PostFeedbackPostingBadge",
    moderatedBadge = "Feature.Moments.Label.PostFeedbackModeratedBadge",
    liveTitle = "Notifications.Moments.Title.MomentPostSuccess",
    liveBody = "Notifications.Moments.Body.MomentPostSuccess",
    failedTitle = "Notifications.Moments.Title.MomentPostFailed",
    failedBody = "Notifications.Moments.Body.MomentPostFailed",
    moderatedTitle = "Notifications.Moments.Title.MomentPostModerated",
    moderatedBody = "Notifications.Moments.Body.MomentPostModerated",
    share = "Feature.SocialShare.Action.Share",
    dismiss = "CommonUI.Messages.Action.Dismiss",
}

return function() -- Line: 51; upvalues: useLocalization (val), u11 (val)
    local v1 = useLocalization(u11)
    return {
        postingSnackbar = v1.postingSnackbar,
        postingTitle = v1.postingTitle,
        postingBody = v1.postingBody,
        moderatedTitle = v1.moderatedTitle,
        moderatedBody = v1.moderatedBody,
        postingBadge = v1.postingBadge,
        moderatedBadge = v1.moderatedBadge,
        liveTitle = v1.liveTitle,
        liveBody = v1.liveBody,
        failedTitle = v1.failedTitle,
        failedBody = v1.failedBody,
        share = v1.share,
        dismiss = v1.dismiss,
    }
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Analytics.Actions.OnFormCommentUpdated
-- Decompile time: 0.83 ms

return require((script:FindFirstAncestor("GenericAbuseReporting")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 13; types: a1: table
        return {comment_added = a1.comment_added}
    end
)
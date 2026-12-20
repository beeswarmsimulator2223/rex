-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.GetCommentCollectionStore.CommentCollectionTypes
-- Decompile time: 1.09 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
require(Parent.MomentsTypes)

return {
    LoadStatus = {Idle = "Idle", Loading = "Loading", Success = "Success", Failed = "Failed"},
    pendingSentinel = function(a1) -- Line: 57; types: a1: string
        return (("pending:%*"):format(a1))
    end,
    isPendingSentinel = function(a1) -- Line: 61; types: a1: string
        return string.sub(a1, 1, 8) == "pending:"
    end,
}
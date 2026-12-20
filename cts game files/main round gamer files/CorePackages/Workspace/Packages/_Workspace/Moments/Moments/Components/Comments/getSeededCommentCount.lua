-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.getSeededCommentCount
-- Decompile time: 0.56 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
require(Parent.MomentsTypes)

return function(a1) -- Line: 7
    if a1 == nil then
        return nil
    end

    return a1.count
end
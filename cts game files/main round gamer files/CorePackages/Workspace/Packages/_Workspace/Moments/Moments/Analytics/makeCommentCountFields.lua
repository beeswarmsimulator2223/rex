-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.makeCommentCountFields
-- Decompile time: 1.02 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
require(Parent.MomentsTypes)

return function(a1) -- Line: 12
    if a1 ~= nil and a1.count ~= nil then
        return {totalCommentCount = tostring(a1.count)}
    end

    return {}
end
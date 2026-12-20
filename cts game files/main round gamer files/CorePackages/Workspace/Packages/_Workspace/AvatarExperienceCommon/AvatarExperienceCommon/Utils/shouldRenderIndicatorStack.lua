-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.shouldRenderIndicatorStack
-- Decompile time: 0.88 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
require(Parent.AvatarExperienceUIKit)

return function(a1, a2) -- Line: 13; types: a1: table?, a2: table?
    local v1 = true

    if a1 == nil then
        v1 = a2 ~= nil
    end

    return v1
end
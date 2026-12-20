-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.DescriptionWithChips.getCollapsedTextHeight
-- Decompile time: 0.38 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceUIKit")).Parent
require(Parent.Foundation)

return function(a1, a2) -- Line: 7; types: a2: number
    local BodyLarge = a1.Typography.BodyLarge
    return BodyLarge.FontSize + (a2 - 1) * BodyLarge.FontSize * BodyLarge.LineHeight
end
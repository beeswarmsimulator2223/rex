-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.Utils.getFixedTabHeight
-- Decompile time: 0.40 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
require(Parent.Foundation)

local FFlagAXCategoryTabFullRowTapArea = require(Parent.AvatarExperienceFlags).FFlagAXCategoryTabFullRowTapArea

return function(a1) -- Line: 14; upvalues: FFlagAXCategoryTabFullRowTapArea (val)
    if FFlagAXCategoryTabFullRowTapArea then
        return a1.Size.Size_1000
    end

    return a1.Size.Size_800
end
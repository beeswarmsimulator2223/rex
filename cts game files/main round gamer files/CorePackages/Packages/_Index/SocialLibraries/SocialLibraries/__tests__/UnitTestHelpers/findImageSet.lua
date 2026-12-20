-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.__tests__.UnitTestHelpers.findImageSet
-- Decompile time: 0.43 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local UIBlox = require(SocialLibraries.dependencies).UIBlox

return function(a1) -- Line: 5; upvalues: UIBlox (val)
    local v1 = UIBlox.App.ImageSet.Images[a1]
    return {
        Image = v1.Image,
        ImageRectSize = v1.ImageRectSize,
        ImageRectOffset = v1.ImageRectOffset,
    }
end
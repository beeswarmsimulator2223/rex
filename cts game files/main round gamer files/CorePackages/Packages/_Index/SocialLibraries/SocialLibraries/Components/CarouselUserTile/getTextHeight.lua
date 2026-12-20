-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.CarouselUserTile.getTextHeight
-- Decompile time: 0.39 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local Text = require(SocialLibraries.dependencies).Text

return function(a1, a2, a3) -- Line: 5; upvalues: Text (val); types: a1: string, a3: number
    return Text.GetTextHeight(a1, a2, a3)
end
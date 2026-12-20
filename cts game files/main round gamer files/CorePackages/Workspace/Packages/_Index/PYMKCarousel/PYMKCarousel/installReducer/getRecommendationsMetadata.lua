-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.installReducer.getRecommendationsMetadata
-- Decompile time: 0.61 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local getDeepValue = require(PYMKCarousel.dependencies).SocialLibraries.Dictionary.getDeepValue

return function(a1, a2) -- Line: 7; upvalues: getDeepValue (val); types: a2: string
    return getDeepValue(a1, string.format("metadata.%s", a2)) or {}
end
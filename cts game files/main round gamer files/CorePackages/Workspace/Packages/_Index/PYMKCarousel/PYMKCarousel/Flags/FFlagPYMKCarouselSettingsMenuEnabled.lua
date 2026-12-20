-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Flags.FFlagPYMKCarouselSettingsMenuEnabled
-- Decompile time: 0.30 ms

local Parent = (script:FindFirstAncestor("PYMKCarousel")).Parent
return game:DefineFastFlag("PYMKCarouselSettingsMenuEnabled", false)
    and require(Parent.SharedFlags).FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint
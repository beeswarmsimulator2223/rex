-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagEnablePaidAds
-- Decompile time: 1.20 ms

local FFlagBuildAdUpsell = require(script.Parent.FFlagBuildAdUpsell)
local FFlagEnableBuildAdPromotion = require(script.Parent.FFlagEnableBuildAdPromotion)

return game:DefineFastFlag("EnablePaidAds4", false) and FFlagBuildAdUpsell and FFlagEnableBuildAdPromotion
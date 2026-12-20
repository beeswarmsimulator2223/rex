-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Flags.FFlagEnablePlusReferralTelemetry
-- Decompile time: 0.78 ms

local Parent = (script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")).Parent
local FFlagEnablePlusReferralLandingSheet = (require(Parent.SharedFlags)).FFlagEnablePlusReferralLandingSheet

return game:DefineFastFlag("EnablePlusReferralTelemetry", false) and FFlagEnablePlusReferralLandingSheet
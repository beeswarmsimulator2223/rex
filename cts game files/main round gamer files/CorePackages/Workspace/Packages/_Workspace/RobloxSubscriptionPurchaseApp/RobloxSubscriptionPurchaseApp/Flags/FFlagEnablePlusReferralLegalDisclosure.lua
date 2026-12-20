-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Flags.FFlagEnablePlusReferralLegalDisclosure
-- Decompile time: 0.88 ms

local Parent = (script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")).Parent
local FFlagEnablePlusReferralLandingSheet = (require(Parent.SharedFlags)).FFlagEnablePlusReferralLandingSheet

return game:DefineFastFlag("EnablePlusReferralLegalDisclosure", false) and FFlagEnablePlusReferralLandingSheet
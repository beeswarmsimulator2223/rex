-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Flags.FFlagClaimSheetWaitForCampaignStrings
-- Decompile time: 5.60 ms

local Parent = (script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")).Parent
local FFlagTTOnboardingSheet = require(script.Parent.FFlagTTOnboardingSheet)
local FFlagAppIaHomeShowCampaignTab = (require(Parent.SharedFlags)).FFlagAppIaHomeShowCampaignTab

return game:DefineFastFlag("ClaimSheetWaitForCampaignStrings", false)
    and FFlagTTOnboardingSheet and FFlagAppIaHomeShowCampaignTab
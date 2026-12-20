-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagCampaignDeepLinkRefreshEligibility
-- Decompile time: 0.66 ms

local FFlagAppIaHomeCampaignDeepLink_2 = require(script.Parent.FFlagAppIaHomeCampaignDeepLink)
return game:DefineFastFlag("CampaignDeepLinkRefreshEligibility", false) and FFlagAppIaHomeCampaignDeepLink_2
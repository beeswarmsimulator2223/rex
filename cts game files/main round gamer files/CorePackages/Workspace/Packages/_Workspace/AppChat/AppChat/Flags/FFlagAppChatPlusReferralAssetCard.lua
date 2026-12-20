-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Flags.FFlagAppChatPlusReferralAssetCard
-- Decompile time: 0.82 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local FFlagAppChatResolveShareLinkV2 = require(script.Parent.FFlagAppChatResolveShareLinkV2)
local FFlagEnablePlusReferralLandingSheet = (require(Parent.SharedFlags)).FFlagEnablePlusReferralLandingSheet

return game:DefineFastFlag("AppChatPlusReferralAssetCard", false)
    and FFlagAppChatResolveShareLinkV2 and FFlagEnablePlusReferralLandingSheet
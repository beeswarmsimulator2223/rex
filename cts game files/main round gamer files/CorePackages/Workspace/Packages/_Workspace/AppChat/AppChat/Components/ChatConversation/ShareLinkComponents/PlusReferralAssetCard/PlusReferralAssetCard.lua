-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.PlusReferralAssetCard.PlusReferralAssetCard
-- Decompile time: 3.93 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local AssetCardView = require(AppChat.Components.ChatConversation.AssetCardView.AssetCardView)
local usePlusReferralAssetCardViewModel = require(script.Parent.usePlusReferralAssetCardViewModel)

return React.memo(function(a1)
    -- Line: 11
    -- upvalues: usePlusReferralAssetCardViewModel (val), React (val), AssetCardView (val)
    return React.createElement(AssetCardView, (usePlusReferralAssetCardViewModel(a1)))
end)
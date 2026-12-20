-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.GenericShareLinkAssetCard.GenericShareLinkAssetCard
-- Decompile time: 1.44 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local AssetCardView = require(AppChat.Components.ChatConversation.AssetCardView.AssetCardView)
local useGenericShareLinkAssetCardViewModel = require(script.Parent.useGenericShareLinkAssetCardViewModel)

return React.memo(function(a1)
    -- Line: 11
    -- upvalues: useGenericShareLinkAssetCardViewModel (val), React (val), AssetCardView (val)
    return React.createElement(AssetCardView, (useGenericShareLinkAssetCardViewModel(a1)))
end)
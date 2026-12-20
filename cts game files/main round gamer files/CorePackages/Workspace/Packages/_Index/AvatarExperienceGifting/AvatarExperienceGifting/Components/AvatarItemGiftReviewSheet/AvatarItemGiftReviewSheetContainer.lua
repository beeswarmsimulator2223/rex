-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceGifting.AvatarExperienceGifting.Components.AvatarItemGiftReviewSheet.AvatarItemGiftReviewSheetContainer
-- Decompile time: 0.67 ms

local AvatarExperienceGifting = script:FindFirstAncestor("AvatarExperienceGifting")
local Parent = AvatarExperienceGifting.Parent
local React = require(Parent.React)

require(AvatarExperienceGifting.Types.GiftSendFlowNavigationOverrides)

local AvatarItemGiftReviewSheetPlaceholderView = require(script.Parent.AvatarItemGiftReviewSheetPlaceholderView)
local useAvatarItemGiftReviewSheetViewModel = require(script.Parent.useAvatarItemGiftReviewSheetViewModel)

return function(a1)
    -- Line: 14
    -- upvalues: useAvatarItemGiftReviewSheetViewModel (val), React (val)
    -- upvalues: AvatarItemGiftReviewSheetPlaceholderView (val)
    -- types: a1: table
    return React.createElement(AvatarItemGiftReviewSheetPlaceholderView, (useAvatarItemGiftReviewSheetViewModel(a1.navigationOverrides)))
end
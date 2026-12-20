-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceGifting.AvatarExperienceGifting.Components.AvatarItemGiftReviewSheet.AvatarItemGiftReviewSheetPlaceholderView
-- Decompile time: 0.49 ms

local Parent = script:FindFirstAncestor("AvatarExperienceGifting").Parent
local React = require(Parent.React)
local GiftSheetLayoutView = (require(Parent.Gifting)).Components.GiftSheetLayoutView

return function(a1) -- Line: 16; upvalues: React (val), GiftSheetLayoutView (val); types: a1: table
    if not a1.isVisible then
        return nil
    end

    return React.createElement(
        GiftSheetLayoutView,
        {
            isOpen = true,
            titleText = "Purchase prompt",
            onBack = a1.onBack,
            onClose = a1.onClose,
        }
    )
end
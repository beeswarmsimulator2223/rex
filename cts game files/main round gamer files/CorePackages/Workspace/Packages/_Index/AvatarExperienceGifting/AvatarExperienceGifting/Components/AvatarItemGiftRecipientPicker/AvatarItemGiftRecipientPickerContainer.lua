-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceGifting.AvatarExperienceGifting.Components.AvatarItemGiftRecipientPicker.AvatarItemGiftRecipientPickerContainer
-- Decompile time: 0.61 ms

local AvatarExperienceGifting = script:FindFirstAncestor("AvatarExperienceGifting")
local Parent = AvatarExperienceGifting.Parent
local React = require(Parent.React)

require(AvatarExperienceGifting.Types.GiftSendFlowNavigationOverrides)

local AvatarItemGiftRecipientPickerView = require(script.Parent.AvatarItemGiftRecipientPickerView)
local useAvatarItemGiftRecipientPickerViewModel = require(script.Parent.useAvatarItemGiftRecipientPickerViewModel)

return function(a1)
    -- Line: 14
    -- upvalues: useAvatarItemGiftRecipientPickerViewModel (val), React (val), AvatarItemGiftRecipientPickerView (val)
    -- types: a1: table
    return React.createElement(AvatarItemGiftRecipientPickerView, (useAvatarItemGiftRecipientPickerViewModel(a1.navigationOverrides)))
end
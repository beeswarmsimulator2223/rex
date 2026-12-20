-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceGifting.AvatarExperienceGifting.Components.AvatarItemGiftRecipientPicker.AvatarItemGiftRecipientPickerView
-- Decompile time: 0.45 ms

local Parent = script:FindFirstAncestor("AvatarExperienceGifting").Parent
local React = require(Parent.React)
local RecipientPickerView = (require(Parent.Gifting)).Components.RecipientPickerView

return function(a1) -- Line: 14; upvalues: React (val), RecipientPickerView (val); types: a1: table
    if not a1.isVisible then
        return nil
    end

    return React.createElement(RecipientPickerView, a1.pickerProps)
end
-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceGifting.AvatarExperienceGifting.Components.AvatarItemGiftEntryPoint.AvatarItemGiftEntryPointView
-- Decompile time: 0.49 ms

local Parent = script:FindFirstAncestor("AvatarExperienceGifting").Parent
local React = require(Parent.React)
local GiftIconButtonView = (require(Parent.Gifting)).Components.GiftIconButtonView

return function(a1) -- Line: 14; upvalues: React (val), GiftIconButtonView (val); types: a1: table
    if not a1.isVisible then
        return nil
    end

    return React.createElement(GiftIconButtonView, a1.buttonProps)
end
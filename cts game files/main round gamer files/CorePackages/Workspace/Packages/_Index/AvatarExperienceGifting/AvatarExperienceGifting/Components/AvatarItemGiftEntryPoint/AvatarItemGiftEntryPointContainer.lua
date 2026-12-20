-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceGifting.AvatarExperienceGifting.Components.AvatarItemGiftEntryPoint.AvatarItemGiftEntryPointContainer
-- Decompile time: 1.29 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceGifting")).Parent
local React = require(Parent.React)
local AvatarItemGiftEntryPointView = require(script.Parent.AvatarItemGiftEntryPointView)
local useAvatarItemGiftEntryPointViewModel = require(script.Parent.useAvatarItemGiftEntryPointViewModel)

return function(a1)
    -- Line: 11
    -- upvalues: useAvatarItemGiftEntryPointViewModel (val), React (val), AvatarItemGiftEntryPointView (val)
    return React.createElement(AvatarItemGiftEntryPointView, (useAvatarItemGiftEntryPointViewModel(a1)))
end